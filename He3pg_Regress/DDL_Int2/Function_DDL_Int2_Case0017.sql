-- @testpoint: Regress, Function, DDL_Int2
-- @owner: zhangwenlin

-- 测试用例17：验证溢出处理
-- 用例描述：验证表INT2_TBL中的数据是否满足溢出处理条件。
-- Step1：验证溢出处理条件
SELECT (-32768)::int2 * (-1)::int2;
SELECT (-32768)::int2 / (-1)::int2;
SELECT (-32768)::int2 % (-1)::int2;
-- 预期结果：查询成功，返回满足条件的数据
测试用例18：验证浮点数到int2的转换

