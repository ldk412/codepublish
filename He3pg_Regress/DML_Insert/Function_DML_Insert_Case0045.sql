-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例45：插入数据到分区表，成功
INSERT INTO range_parted VALUES (NULL, NULL);
INSERT INTO range_parted VALUES ('a', NULL);
INSERT INTO range_parted VALUES (NULL, 19);
INSERT INTO range_parted VALUES ('b', 20);

