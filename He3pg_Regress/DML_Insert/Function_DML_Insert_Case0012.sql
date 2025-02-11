-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例12：插入数据到数组和复合类型字段，成功
INSERT INTO inserttest (f2[1], f2[2]) VALUES (1, 2);
INSERT INTO inserttest (f2[1], f2[2]) VALUES (3, 4), (5, 6);
INSERT INTO inserttest (f2[1], f2[2]) SELECT 7, 8;

