-- ============================================================
-- 黄焖鸡米饭（济南长清丹凤小区店）示例数据
-- 库名：fuint-food   可直接复制到 MySQL 执行，可重复执行
-- 说明：会清掉之前的演示商品（ID<=100 的 demo 数据），换成本店菜单
-- ============================================================
USE `fuint-food`;

-- ---------- 商户信息 ----------
UPDATE mt_merchant SET
  NAME='老济南黄焖鸡米饭', NO='10001', TYPE='common',
  CONTACT='王老板', PHONE='15666668888',
  ADDRESS='山东省济南市长清区丹凤小区111室',
  STATUS='A', UPDATE_TIME=NOW(), OPERATOR='demo'
WHERE ID=1;
INSERT IGNORE INTO mt_merchant (ID,TYPE,NO,NAME,CONTACT,PHONE,ADDRESS,STATUS,CREATE_TIME,UPDATE_TIME)
VALUES (1,'common','10001','老济南黄焖鸡米饭','王老板','15666668888','山东省济南市长清区丹凤小区111室','A',NOW(),NOW());

-- ---------- 门店信息（经纬度为长清区丹凤小区附近） ----------
UPDATE mt_store SET
  MERCHANT_ID=1, NAME='黄焖鸡米饭（丹凤小区店）', IS_DEFAULT='Y',
  PHONE='15666668888', ADDRESS='山东省济南市长清区丹凤小区111室',
  LATITUDE='36.554200', LONGITUDE='116.751800', HOURS='10:00-21:30',
  STATUS='A', UPDATE_TIME=NOW(), OPERATOR='demo'
WHERE ID=1;
INSERT IGNORE INTO mt_store (ID,MERCHANT_ID,NAME,IS_DEFAULT,PHONE,ADDRESS,LATITUDE,LONGITUDE,HOURS,STATUS,CREATE_TIME,UPDATE_TIME)
VALUES (1,1,'黄焖鸡米饭（丹凤小区店）','Y','15666668888','山东省济南市长清区丹凤小区111室','36.554200','116.751800','10:00-21:30','A',NOW(),NOW());

-- 平台字段: 0=全平台可用(小程序SQL按 platform IN(0,1) 过滤, 置NULL会被过滤掉)
UPDATE mt_goods SET PLATFORM=0 WHERE PLATFORM IS NULL;

-- ---------- 清理旧演示商品 ----------
DELETE FROM mt_store_goods WHERE GOODS_ID<=100;
DELETE FROM mt_goods_sku   WHERE GOODS_ID<=100;
DELETE FROM mt_goods       WHERE ID<=100;
DELETE FROM mt_goods_cate  WHERE ID<=100;
DELETE FROM mt_banner      WHERE ID<=100;

-- ---------- 商品分类 ----------
INSERT INTO mt_goods_cate (ID,MERCHANT_ID,STORE_ID,NAME,DESCRIPTION,SORT,STATUS,CREATE_TIME,UPDATE_TIME,OPERATOR) VALUES
(1,1,0,'招牌黄焖', '镇店之宝 砂锅现焖',1,'A',NOW(),NOW(),'demo'),
(2,1,0,'配菜加料', '焖进锅里更入味',   2,'A',NOW(),NOW(),'demo'),
(3,1,0,'凉菜小吃', '解腻开胃',         3,'A',NOW(),NOW(),'demo'),
(4,1,0,'饮品',     '冰镇畅饮',         4,'A',NOW(),NOW(),'demo'),
(5,1,0,'套餐优惠', '更划算的组合',     5,'A',NOW(),NOW(),'demo');

-- ---------- 商品：招牌黄焖 ----------
INSERT INTO mt_goods (ID,TYPE,MERCHANT_ID,STORE_ID,NAME,CATE_ID,GOODS_NO,IS_SINGLE_SPEC,PRICE,LINE_PRICE,COST_PRICE,STOCK,INIT_SALE,SORT,DESCRIPTION,STATUS,CREATE_TIME,UPDATE_TIME,OPERATOR) VALUES
(1,'goods',1,0,'黄焖鸡米饭(中辣)',1,'HMJ001','Y',22.00,26.00,9.00,999,1286,1,'镇店招牌 鸡腿肉砂锅现焖 配米饭+免费例汤','A',NOW(),NOW(),'demo'),
(2,'goods',1,0,'黄焖鸡米饭(微辣)',1,'HMJ002','Y',22.00,26.00,9.00,999,865,2,'微辣口 孩子老人都能吃','A',NOW(),NOW(),'demo'),
(3,'goods',1,0,'黄焖鸡米饭(特辣)',1,'HMJ003','Y',22.00,26.00,9.00,999,432,3,'无辣不欢  challenge级辣度','A',NOW(),NOW(),'demo'),
(4,'goods',1,0,'黄焖排骨米饭',1,'HMJ004','Y',28.00,32.00,12.00,200,356,4,'肋排代替鸡块 肉食爱好者首选','A',NOW(),NOW(),'demo'),
(5,'goods',1,0,'黄焖鸡+排骨双拼饭',1,'HMJ005','Y',32.00,38.00,14.00,150,210,5,'一次吃两种 过瘾','A',NOW(),NOW(),'demo'),
(6,'goods',1,0,'黄焖鸡块(单点不加饭)',1,'HMJ006','Y',18.00,0.00,8.00,200,98,6,'纯砂锅鸡块 适合两人分食加菜','A',NOW(),NOW(),'demo');

-- ---------- 商品：配菜加料 ----------
INSERT INTO mt_goods (ID,TYPE,MERCHANT_ID,STORE_ID,NAME,CATE_ID,GOODS_NO,IS_SINGLE_SPEC,PRICE,LINE_PRICE,COST_PRICE,STOCK,INIT_SALE,SORT,DESCRIPTION,STATUS,CREATE_TIME,UPDATE_TIME,OPERATOR) VALUES
(10,'goods',1,0,'加份土豆',2,'PC001','Y',3.00,0.00,1.00,999,520,1,'焖得软糯 吸满汤汁','A',NOW(),NOW(),'demo'),
(11,'goods',1,0,'加份金针菇',2,'PC002','Y',4.00,0.00,1.50,999,488,2,'鲜嫩爽滑','A',NOW(),NOW(),'demo'),
(12,'goods',1,0,'加份宽粉',2,'PC003','Y',3.00,0.00,1.00,999,466,3,'宽粉吸汤 一绝','A',NOW(),NOW(),'demo'),
(13,'goods',1,0,'加份豆腐皮',2,'PC004','Y',3.00,0.00,1.00,999,301,4,'豆香浓郁','A',NOW(),NOW(),'demo'),
(14,'goods',1,0,'加份鹌鹑蛋',2,'PC005','Y',5.00,0.00,2.00,999,377,5,'卤制入味 一口一个','A',NOW(),NOW(),'demo'),
(15,'goods',1,0,'加份青菜',2,'PC006','Y',3.00,0.00,1.00,999,289,6,'时令绿叶菜 荤素搭配','A',NOW(),NOW(),'demo'),
(16,'goods',1,0,'加米饭',2,'PC007','Y',2.00,0.00,0.60,999,640,7,'东北五常大米 米香浓郁','A',NOW(),NOW(),'demo');

-- ---------- 商品：凉菜小吃 ----------
INSERT INTO mt_goods (ID,TYPE,MERCHANT_ID,STORE_ID,NAME,CATE_ID,GOODS_NO,IS_SINGLE_SPEC,PRICE,LINE_PRICE,COST_PRICE,STOCK,INIT_SALE,SORT,DESCRIPTION,STATUS,CREATE_TIME,UPDATE_TIME,OPERATOR) VALUES
(20,'goods',1,0,'凉拌黄瓜',3,'LC001','Y',6.00,0.00,2.00,100,156,1,'拍蒜现拌 清脆爽口','A',NOW(),NOW(),'demo'),
(21,'goods',1,0,'凉拌豆芽',3,'LC002','Y',5.00,0.00,1.50,100,98,2,'酸辣开胃','A',NOW(),NOW(),'demo'),
(22,'goods',1,0,'卤香鸡爪',3,'LC003','Y',8.00,0.00,3.50,80,143,3,'卤香入味 软糯脱骨','A',NOW(),NOW(),'demo'),
(23,'goods',1,0,'炸鸡腿',3,'LC004','Y',9.00,0.00,4.00,80,201,4,'现点现炸 外酥里嫩','A',NOW(),NOW(),'demo');

-- ---------- 商品：饮品 ----------
INSERT INTO mt_goods (ID,TYPE,MERCHANT_ID,STORE_ID,NAME,CATE_ID,GOODS_NO,IS_SINGLE_SPEC,PRICE,LINE_PRICE,COST_PRICE,STOCK,INIT_SALE,SORT,DESCRIPTION,STATUS,CREATE_TIME,UPDATE_TIME,OPERATOR) VALUES
(30,'goods',1,0,'酸梅汤(冰)',4,'YP001','Y',5.00,0.00,1.50,200,389,1,'熬制酸梅汤 辣锅绝配','A',NOW(),NOW(),'demo'),
(31,'goods',1,0,'可乐(冰)',4,'YP002','Y',3.00,0.00,1.50,200,456,2,'冰镇可口可乐 330ml','A',NOW(),NOW(),'demo'),
(32,'goods',1,0,'雪碧(冰)',4,'YP003','Y',3.00,0.00,1.50,200,312,3,'冰镇雪碧 330ml','A',NOW(),NOW(),'demo'),
(33,'goods',1,0,'大窑嘉宾',4,'YP004','Y',6.00,0.00,3.00,150,167,4,'520ml 大容量过瘾','A',NOW(),NOW(),'demo');

-- ---------- 商品：套餐（多规格） ----------
INSERT INTO mt_goods (ID,TYPE,MERCHANT_ID,STORE_ID,NAME,CATE_ID,GOODS_NO,IS_SINGLE_SPEC,PRICE,LINE_PRICE,COST_PRICE,STOCK,INIT_SALE,SORT,DESCRIPTION,STATUS,CREATE_TIME,UPDATE_TIME,OPERATOR) VALUES
(40,'goods',1,0,'双人黄焖套餐',5,'TC001','N',52.00,68.00,22.00,50,123,1,'黄焖鸡米饭2份+配菜2份+饮品2瓶','A',NOW(),NOW(),'demo'),
(41,'goods',1,0,'单人超值套餐',5,'TC002','N',26.00,33.00,11.00,80,267,2,'黄焖鸡米饭+配菜1份+饮品1瓶','A',NOW(),NOW(),'demo');

INSERT INTO mt_goods_sku (ID,GOODS_ID,SKU_NO,PRICE,LINE_PRICE,COST_PRICE,STOCK,STATUS) VALUES
(1,40,'SKU-A（中辣）',52.00,68.00,22.00,30,'A'),
(2,40,'SKU-B（特辣）',52.00,68.00,22.00,20,'A'),
(3,41,'SKU-A（微辣）',26.00,33.00,11.00,50,'A'),
(4,41,'SKU-B（中辣）',26.00,33.00,11.00,30,'A');

-- ---------- 门店-商品关联 ----------
INSERT INTO mt_store_goods (MERCHANT_ID,STORE_ID,GOODS_ID,STATUS,CREATE_TIME,UPDATE_TIME,OPERATOR)
SELECT 1,1,ID,'A',NOW(),NOW(),'demo' FROM mt_goods WHERE ID IN (1,2,3,4,5,6,10,11,12,13,14,15,16,20,21,22,23,30,31,32,33,40,41);

-- ---------- 首页轮播图 ----------
DELETE FROM mt_banner;
INSERT INTO mt_banner (TITLE,MERCHANT_ID,STORE_ID,URL,DESCRIPTION,SORT,STATUS,POSITION,CREATE_TIME,UPDATE_TIME,OPERATOR) VALUES
('砂锅现焖 20年老手艺',1,1,'','招牌黄焖鸡米饭 中辣最畅销',1,'A','m_home_banner',NOW(),NOW(),'demo'),
('外卖满25减4',1,1,'','堂食外卖同享',2,'A','m_home_banner',NOW(),NOW(),'demo'),
('双人套餐立省16元',1,1,'','套餐更划算',3,'A','m_home_banner',NOW(),NOW(),'demo');

-- ---------- 桌码（堂食扫码点餐用） ----------
-- mt_table 已含 USE_STATUS/USE_TIME 字段
INSERT INTO mt_table (ID,CODE,AREA_ID,MERCHANT_ID,STORE_ID,MAX_PEOPLE,DESCRIPTION,USE_STATUS,STATUS,SORT,CREATE_TIME,UPDATE_TIME,OPERATOR) VALUES
(1,'A01',0,1,1,2,'大厅A区 01桌','A','A',1,NOW(),NOW(),'demo'),
(2,'A02',0,1,1,2,'大厅A区 02桌','A','A',2,NOW(),NOW(),'demo'),
(3,'A03',0,1,1,4,'大厅A区 03桌','A','A',3,NOW(),NOW(),'demo'),
(4,'B01',0,1,1,4,'包间B区 01桌','A','A',4,NOW(),NOW(),'demo'),
(5,'B02',0,1,1,6,'包间B区 02桌','A','A',5,NOW(),NOW(),'demo');


-- ---------- 商品/分类/门店/轮播图图片 ----------
UPDATE mt_goods SET LOGO='/static/uploadFiles/demo/hmj.png', IMAGES='["/static/uploadFiles/demo/hmj.png"]' WHERE ID IN (1,2,3,6);
UPDATE mt_goods SET LOGO='/static/uploadFiles/demo/paigu.png' WHERE ID=4;
UPDATE mt_goods SET LOGO='/static/uploadFiles/demo/shuangpin.png' WHERE ID=5;
UPDATE mt_goods SET LOGO='/static/uploadFiles/demo/tudou.png' WHERE ID=10;
UPDATE mt_goods SET LOGO='/static/uploadFiles/demo/jinzhen.png' WHERE ID=11;
UPDATE mt_goods SET LOGO='/static/uploadFiles/demo/kuanfen.png' WHERE ID=12;
UPDATE mt_goods SET LOGO='/static/uploadFiles/demo/doufupi.png' WHERE ID=13;
UPDATE mt_goods SET LOGO='/static/uploadFiles/demo/anchun.png' WHERE ID=14;
UPDATE mt_goods SET LOGO='/static/uploadFiles/demo/qingcai.png' WHERE ID=15;
UPDATE mt_goods SET LOGO='/static/uploadFiles/demo/mifan.png' WHERE ID=16;
UPDATE mt_goods SET LOGO='/static/uploadFiles/demo/huanggua.png' WHERE ID IN (20,21);
UPDATE mt_goods SET LOGO='/static/uploadFiles/demo/jizhua.png' WHERE ID=22;
UPDATE mt_goods SET LOGO='/static/uploadFiles/demo/jitui.png' WHERE ID=23;
UPDATE mt_goods SET LOGO='/static/uploadFiles/demo/suanmeitang.png' WHERE ID=30;
UPDATE mt_goods SET LOGO='/static/uploadFiles/demo/kele.png' WHERE ID IN (31,32);
UPDATE mt_goods SET LOGO='/static/uploadFiles/demo/dayao.png' WHERE ID=33;
UPDATE mt_goods SET LOGO='/static/uploadFiles/demo/taocan2.png' WHERE ID IN (40,41);
UPDATE mt_goods_cate SET LOGO='/static/uploadFiles/demo/hmj.png' WHERE ID=1;
UPDATE mt_goods_cate SET LOGO='/static/uploadFiles/demo/mifan.png' WHERE ID=2;
UPDATE mt_goods_cate SET LOGO='/static/uploadFiles/demo/huanggua.png' WHERE ID=3;
UPDATE mt_goods_cate SET LOGO='/static/uploadFiles/demo/suanmeitang.png' WHERE ID=4;
UPDATE mt_goods_cate SET LOGO='/static/uploadFiles/demo/taocan2.png' WHERE ID=5;
UPDATE mt_store SET LOGO='/static/uploadFiles/demo/hmj.png', QR_CODE='/static/uploadFiles/demo/hmj.png' WHERE ID=1;
UPDATE mt_banner SET IMAGE='/static/uploadFiles/demo/banner.png';

-- ---------- 完成提示 ----------
SELECT '黄焖鸡示例数据导入完成' AS RESULT,
       (SELECT COUNT(*) FROM mt_goods)  AS 商品数,
       (SELECT COUNT(*) FROM mt_goods_cate) AS 分类数,
       (SELECT COUNT(*) FROM mt_banner) AS 轮播图数,
       (SELECT COUNT(*) FROM mt_table)  AS 桌码数;
