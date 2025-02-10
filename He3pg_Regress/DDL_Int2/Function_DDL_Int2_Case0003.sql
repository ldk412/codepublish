-- @testpoint: Regress, Function, DDL_Int2
-- @owner: zhangwenlin

-- 测试用例3：插入无效整数值（预期失败）
-- 用例描述：尝试向表INT2_TBL中插入无效整数值，这些值应该导致错误。
-- Step1：插入无效整数值
-- 下列语句预期失败
-- INSERT INTO INT2_TBL(f1) VALUES ('100000'); -- 超出int2范围
-- INSERT INTO INT2_TBL(f1) VALUES ('asdf'); -- 非数字
-- INSERT INTO INT2_TBL(f1) VALUES ('    '); -- 空字符串
-- INSERT INTO INT2_TBL(f1) VALUES ('- 1234'); -- 格式错误
-- INSERT INTO INT2_TBL(f1) VALUES ('4 444'); -- 格式错误
-- INSERT INTO INT2_TBL(f1) VALUES ('123 dt'); -- 非数字
-- INSERT INTO INT2_TBL(f1) VALUES (''); -- 空字符串
-- 预期结果：插入失败，报错
测试用例4：验证数据查询

