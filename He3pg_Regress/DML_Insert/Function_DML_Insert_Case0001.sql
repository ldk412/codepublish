-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例1：创建表并插入数据，验证 DEFAULT 的使用，成功
DROP TABLE IF EXISTS inserttest;
CREATE TABLE inserttest (
    col1 int4,
    col2 int4 NOT NULL,
    col3 text DEFAULT 'testing'
);

