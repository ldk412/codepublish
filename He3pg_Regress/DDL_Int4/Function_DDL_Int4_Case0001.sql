-- @testpoint: Regress, Function, DDL_Int4
-- @owner: zhangwenlin

-- 测试用例1：创建表 INT4_TBL 并插入有效数据
-- 用例描述：创建一个名为 INT4_TBL 的表，其中包含一个 int4 类型的字段 f1，并插入有效数据。
-- Step1：创建表
DROP TABLE IF EXISTS INT4_TBL;
CREATE TABLE INT4_TBL(f1 int4);
-- Step2：插入有效数据
INSERT INTO INT4_TBL(f1) VALUES ('   0  ');
INSERT INTO INT4_TBL(f1) VALUES ('123456     ');
INSERT INTO INT4_TBL(f1) VALUES ('    -123456');
INSERT INTO INT4_TBL(f1) VALUES ('2147483647'); -- 最大值
INSERT INTO INT4_TBL(f1) VALUES ('-2147483647'); -- 最小值
-- 预期结果：表创建成功，数据插入成功
测试用例 2：插入无效数据（预期失败）

