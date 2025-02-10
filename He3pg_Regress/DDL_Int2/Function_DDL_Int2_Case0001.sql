-- @testpoint: Regress, Function, DDL_Int2
-- @owner: zhangwenlin

-- 测试用例1：创建表
-- 用例描述：创建一个名为INT2_TBL的表，其中包含一个int2类型的字段f1。
-- Step1：创建表
DROP TABLE IF EXISTS INT2_TBL;
CREATE TABLE INT2_TBL(f1 int2);
-- 预期结果：表创建成功


