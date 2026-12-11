# -*- coding: utf-8 -*-
"""根据后端实体类生成并执行结构补齐 SQL（对齐实体与 fuint-food 库表）"""
import re, glob, subprocess, sys

TYPE = {
    'Integer': 'int DEFAULT NULL',
    'Long': 'bigint DEFAULT NULL',
    'String': 'varchar(255) DEFAULT NULL',
    'Date': 'datetime DEFAULT NULL',
    'BigDecimal': 'decimal(10,2) DEFAULT NULL',
    'Boolean': 'tinyint(1) DEFAULT NULL',
}

def camel2snake(s):
    return re.sub(r'(?<=[a-z0-9])([A-Z])', r'_\1', s).lower()

ents = {}
for f in glob.glob('fuintBackend/fuint-repository/src/main/java/com/fuint/repository/model/*.java'):
    txt = open(f, encoding='utf-8', errors='ignore').read()
    m = re.search(r'@TableName\("([^"]+)"\)', txt)
    if not m:
        continue
    table = m.group(1)
    cols = []
    body = txt[txt.find('{'):]
    for em in re.finditer(r'(Integer|Long|String|Date|BigDecimal|Boolean)\s+(\w+)\s*;', body):
        t, n = em.group(1), em.group(2)
        if n == 'serialVersionUID':
            continue
        cols.append((camel2snake(n), TYPE.get(t, 'varchar(255) DEFAULT NULL')))
    ents[table] = cols

out = subprocess.run(
    ['mysql', '-uroot', '-p1234', '-N', '-e',
     "SELECT TABLE_NAME,COLUMN_NAME FROM information_schema.columns WHERE table_schema='fuint-food'"],
    capture_output=True, text=True)
db = {}
for line in out.stdout.splitlines():
    t, c = line.split('\t')
    db.setdefault(t, set()).add(c.lower())

sqls = ['-- 自动补齐脚本：使 fuint-food 库表结构与后端实体类一致（2026-10-27）']
for t, cols in sorted(ents.items()):
    if t not in db:
        defs = []
        for c, ty in cols:
            if c == 'id':
                defs.append('`ID` int NOT NULL AUTO_INCREMENT')
            else:
                defs.append('`%s` %s' % (c.upper(), ty))
        sqls.append('CREATE TABLE IF NOT EXISTS `%s` (\n  %s,\n  PRIMARY KEY (`ID`)\n) ENGINE=InnoDB DEFAULT CHARSET=utf8;'
                    % (t, ',\n  '.join(defs)))
    else:
        for c, ty in cols:
            if c not in db[t]:
                sqls.append('ALTER TABLE `%s` ADD COLUMN `%s` %s;' % (t, c.upper(), ty))

open('db/upgrade-2026-10-27.sql', 'w', encoding='utf-8').write('\n'.join(sqls) + '\n')
print('generated %d statements' % (len(sqls) - 1))

# 执行
r = subprocess.run(['mysql', '-uroot', '-p1234', '--default-character-set=utf8', 'fuint-food'],
                   stdin=open('db/upgrade-2026-10-27.sql', encoding='utf-8'), capture_output=True, text=True)
err = (r.stderr or '').strip()
err = '\n'.join(l for l in err.splitlines() if 'Warning' not in l)
if err:
    print('EXEC ERROR:', err)
    sys.exit(1)
print('applied OK')

# 复检
out = subprocess.run(
    ['mysql', '-uroot', '-p1234', '-N', '-e',
     "SELECT TABLE_NAME,COLUMN_NAME FROM information_schema.columns WHERE table_schema='fuint-food'"],
    capture_output=True, text=True)
db = {}
for line in out.stdout.splitlines():
    t, c = line.split('\t')
    db.setdefault(t, set()).add(c.lower())
bad = [(t, [c for c, _ in cols if c not in db.get(t, set())])
       for t, cols in ents.items() if t not in db or any(c not in db[t] for c, _ in cols)]
print('remaining problems:', bad if bad else 'NONE - schema now matches entities')
