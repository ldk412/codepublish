-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例47：插入数据到列表分区表，成功
INSERT INTO list_parted VALUES (NULL, 1);
INSERT INTO list_parted (a) VALUES ('aA');

