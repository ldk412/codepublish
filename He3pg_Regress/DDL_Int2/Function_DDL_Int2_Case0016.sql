-- @testpoint: Regress, Function, DDL_Int2
-- @owner: zhangwenlin

-- 测试用例16：验证特殊边界值
-- 用例描述：验证表INT2_TBL中的数据是否满足特殊边界值条件。
-- Step1：验证特殊边界值条件
SELECT (-1::int2<<15)::text;
SELECT ((-1::int2<<15)+1::int2)::text;
-- 预期结果：查询成功，返回特殊边界值
测试用例17：验证溢出处理

