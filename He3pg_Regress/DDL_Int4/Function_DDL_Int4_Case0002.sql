-- @testpoint: Regress, Function, DDL_Int4
-- @owner: zhangwenlin

-- 测试用例2：插入无效数据
-- 用例描述：尝试插入无效数据到 INT4_TBL 表中，预期会失败。
-- Step1：插入超出范围的值
-- INSERT INTO INT4_TBL(f1) VALUES ('1000000000000'); -- [22003] ERROR: value out of range: overflow
-- Step2：插入非数字字符串
-- INSERT INTO INT4_TBL(f1) VALUES ('asdf'); -- [22P02] ERROR: invalid input syntax for integer
-- Step3：插入空字符串
-- INSERT INTO INT4_TBL(f1) VALUES ('     '); -- [22P02] ERROR: invalid input syntax for integer
-- Step4：插入带空格的非数字字符串
-- INSERT INTO INT4_TBL(f1) VALUES ('   asdf   '); -- [22P02] ERROR: invalid input syntax for integer
-- Step5：插入带有多个符号的数字
-- INSERT INTO INT4_TBL(f1) VALUES ('- 1234'); -- [22P02] ERROR: invalid input syntax for integer
-- Step6：插入带有多个空格的数字
-- INSERT INTO INT4_TBL(f1) VALUES ('123       5'); -- [22P02] ERROR: invalid input syntax for integer
-- Step7：插入空值
-- INSERT INTO INT4_TBL(f1) VALUES (''); -- [22P02] ERROR: invalid input syntax for integer
-- 预期结果：插入失败，报错


