-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例103：插入数据到分区表，失败（无分区）
GRANT SELECT (a) ON key_desc_1 TO regress_insert_other_user;
GRANT INSERT ON key_desc TO regress_insert_other_user;
SET ROLE regress_insert_other_user;
-- 不显示分区键信息
INSERT INTO key_desc VALUES (1, 1);
-- 预期错误：ERROR:  no partition of relation "key_desc_1" found for row

