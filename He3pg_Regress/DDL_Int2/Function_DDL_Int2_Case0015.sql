-- @testpoint: Regress, Function, DDL_Int2
-- @owner: zhangwenlin

-- 测试用例15：验证除法操作
-- 用例描述：验证表INT2_TBL中的数据是否满足除法条件。
-- Step1：验证除法条件
SELECT '' AS five, i.f1, i.f1 / int2 '2' AS x FROM INT2_TBL i;
SELECT '' AS five, i.f1, i.f1 / int4 '2' AS x FROM INT2_TBL i;
-- 预期结果：查询成功，返回满足条件的数据
测试用例16：验证特殊边界值

