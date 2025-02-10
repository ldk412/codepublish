-- @testpoint: Regress, Function, DDL_Int2
-- @owner: zhangwenlin

-- 测试用例13：验证加法操作
-- 用例描述：验证表INT2_TBL中的数据是否满足加法条件。
-- Step1：验证加法条件
SELECT '' AS five, i.f1, i.f1 + int2 '2' AS x FROM INT2_TBL i;
SELECT '' AS five, i.f1, i.f1 + int2 '2' AS x FROM INT2_TBL i WHERE f1 < 32766;
SELECT '' AS five, i.f1, i.f1 + int4 '2' AS x FROM INT2_TBL i;
-- 预期结果：查询成功，返回满足条件的数据
测试用例14：验证减法操作

