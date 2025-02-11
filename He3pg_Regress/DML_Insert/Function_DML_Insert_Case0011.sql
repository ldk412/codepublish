-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例11：创建复杂类型表并插入数据，成功
DROP TABLE IF EXISTS inserttest;
CREATE TYPE insert_test_type AS (if1 int, if2 text[]);
CREATE TABLE inserttest (
    f1 int,
    f2 int[],
    f3 insert_test_type,
    f4 insert_test_type[]
);

