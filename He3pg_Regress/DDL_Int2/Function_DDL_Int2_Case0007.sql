-- @testpoint: Regress, Function, DDL_Int2
-- @owner: zhangwenlin

-- 测试用例7：验证小于操作
-- 用例描述：验证表INT2_TBL中的数据是否满足小于条件。
-- Step1：验证小于条件
SELECT '' AS two, i.* FROM INT2_TBL i WHERE i.f1 < int2 '0';
SELECT '' AS two, i.* FROM INT2_TBL i WHERE i.f1 < int4 '0';
-- 预期结果：查询成功，返回满足条件的数据
测试用例8：验证小于等于操作

