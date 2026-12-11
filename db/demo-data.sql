-- ============================================================
-- fuint-food 示例数据（可直接复制到 MySQL 执行）
-- 库名：fuint-food
-- 说明：
--   1. 商户编号 10001，与小程序 config.js 的 merchantNo 对应
--   2. 若之前已插入过默认商户/门店，会跳过（INSERT IGNORE）
--   3. 商品均挂到商户1/门店1，小程序即可正常展示点单
-- ============================================================
USE `fuint-food`;

-- ---------- 商户 & 门店 ----------
INSERT IGNORE INTO mt_merchant (ID,TYPE,NO,NAME,CONTACT,PHONE,ADDRESS,STATUS,CREATE_TIME,UPDATE_TIME)
VALUES (1,'common','10001','示例商户','admin','10000000000','广东省深圳市南山区科技园','A',NOW(),NOW());

INSERT IGNORE INTO mt_store (ID,MERCHANT_ID,NAME,IS_DEFAULT,LOGO,PHONE,ADDRESS,LATITUDE,LONGITUDE,HOURS,STATUS,CREATE_TIME,UPDATE_TIME)
VALUES (1,1,'示例门店（南山店）','Y','','10000000000','广东省深圳市南山区科技园南一道','22.540000','113.940000','09:00-22:00','A',NOW(),NOW());

-- ---------- 商品分类 ----------
INSERT INTO mt_goods_cate (ID,MERCHANT_ID,STORE_ID,NAME,DESCRIPTION,SORT,STATUS,CREATE_TIME,UPDATE_TIME,OPERATOR) VALUES
(1,1,0,'热销推荐','',1,'A',NOW(),NOW(),'demo'),
(2,1,0,'招牌咖啡','',2,'A',NOW(),NOW(),'demo'),
(3,1,0,'特色饮品','',3,'A',NOW(),NOW(),'demo'),
(4,1,0,'美味小食','',4,'A',NOW(),NOW(),'demo');

-- ---------- 商品 ----------
INSERT INTO mt_goods (ID,TYPE,MERCHANT_ID,STORE_ID,NAME,CATE_ID,GOODS_NO,IS_SINGLE_SPEC,PRICE,LINE_PRICE,COST_PRICE,STOCK,INIT_SALE,SORT,DESCRIPTION,STATUS,CREATE_TIME,UPDATE_TIME,OPERATOR) VALUES
(1,'goods',1,0,'经典拿铁',2,'G001','Y',18.00,22.00,8.00,100,56,1,'香浓浓缩咖啡与丝滑牛奶','A',NOW(),NOW(),'demo'),
(2,'goods',1,0,'美式咖啡',2,'G002','Y',15.00,18.00,6.00,100,48,2,'经典美式，醇香回甘','A',NOW(),NOW(),'demo'),
(3,'goods',1,0,'卡布奇诺',2,'G003','Y',19.00,23.00,9.00,100,32,3,'绵密奶泡与意式浓缩','A',NOW(),NOW(),'demo'),
(4,'goods',1,0,'杨枝甘露',3,'G004','Y',16.00,20.00,7.00,100,66,4,'芒果西柚西米露','A',NOW(),NOW(),'demo'),
(5,'goods',1,0,'茉莉奶绿',3,'G005','Y',14.00,17.00,6.00,100,41,5,'茉莉花茶底，清香不腻','A',NOW(),NOW(),'demo'),
(6,'goods',1,0,'珍珠奶茶',3,'G006','Y',13.00,16.00,5.50,100,88,6,'经典珍珠，Q弹有嚼劲','A',NOW(),NOW(),'demo'),
(7,'goods',1,0,'薯条',4,'G007','Y',9.90,12.00,3.00,100,73,7,'金黄酥脆','A',NOW(),NOW(),'demo'),
(8,'goods',1,0,'提拉米苏',4,'G008','Y',22.00,26.00,10.00,50,25,8,'意式经典甜点','A',NOW(),NOW(),'demo'),
(9,'goods',1,0,'店内招牌套餐',1,'G009','N',39.90,49.00,18.00,50,18,1,'拿铁+薯条+提拉米苏 套餐','A',NOW(),NOW(),'demo');

-- ---------- 商品 SKU（多规格商品：招牌套餐 大/中杯） ----------
INSERT INTO mt_goods_sku (ID,GOODS_ID,SKU_NO,PRICE,LINE_PRICE,COST_PRICE,STOCK,STATUS) VALUES
(1,9,'SKU001',39.90,49.00,18.00,30,'A'),
(2,9,'SKU002',45.90,55.00,21.00,20,'A');

-- ---------- 门店-商品关联（让门店能卖这些商品） ----------
INSERT INTO mt_store_goods (MERCHANT_ID,STORE_ID,GOODS_ID,STATUS,CREATE_TIME,UPDATE_TIME,OPERATOR) VALUES
(1,1,1,'A',NOW(),NOW(),'demo'),
(1,1,2,'A',NOW(),NOW(),'demo'),
(1,1,3,'A',NOW(),NOW(),'demo'),
(1,1,4,'A',NOW(),NOW(),'demo'),
(1,1,5,'A',NOW(),NOW(),'demo'),
(1,1,6,'A',NOW(),NOW(),'demo'),
(1,1,7,'A',NOW(),NOW(),'demo'),
(1,1,8,'A',NOW(),NOW(),'demo'),
(1,1,9,'A',NOW(),NOW(),'demo');

-- ---------- 首页轮播图 ----------
INSERT INTO mt_banner (TITLE,MERCHANT_ID,STORE_ID,URL,DESCRIPTION,SORT,STATUS,POSITION,CREATE_TIME,UPDATE_TIME,OPERATOR) VALUES
('新店开业 全场9折',1,1,'','示例轮播图1',1,'A','index',NOW(),NOW(),'demo'),
('会员日 双倍积分',1,1,'','示例轮播图2',2,'A','index',NOW(),NOW(),'demo');

-- ---------- 订单相关基础设置 ----------
INSERT INTO mt_setting (MERCHANT_ID,STORE_ID,TYPE,NAME,VALUE,DESCRIPTION,STATUS,CREATE_TIME,UPDATE_TIME,OPERATOR) VALUES
(1,0,'order','PAY_FIRST','N','支付模式：N先支付后用餐','A',NOW(),NOW(),'demo'),
(1,0,'order','PEOPLE_NUM','N','是否显示就餐人数','A',NOW(),NOW(),'demo'),
(1,0,'pay','BALANCE','open','余额支付开关','A',NOW(),NOW(),'demo');

-- ---------- 完成提示 ----------
SELECT '示例数据导入完成' AS RESULT,
       (SELECT COUNT(*) FROM mt_goods)   AS 商品数,
       (SELECT COUNT(*) FROM mt_store)   AS 门店数,
       (SELECT COUNT(*) FROM mt_banner)  AS 轮播图数;
