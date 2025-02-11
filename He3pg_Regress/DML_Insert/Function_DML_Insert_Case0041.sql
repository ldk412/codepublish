-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例41：验证分区表的元组，成功
INSERT INTO range_parted VALUES ('a', 1);
INSERT INTO range_parted VALUES ('a', 10);
INSERT INTO range_parted VALUES ('b', 1);
INSERT INTO range_parted VALUES ('b', 10);

