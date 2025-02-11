-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例35：插入数据到默认分区表，成功
INSERT INTO part_default VALUES ('Zz', 2);
DROP TABLE part_default;

