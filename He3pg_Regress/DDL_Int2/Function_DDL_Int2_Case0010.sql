-- @testpoint: Regress, Function, DDL_Int2
-- @owner: zhangwenlin

-- 测试用例10：验证大于等于操作
-- 用例描述：验证表INT2_TBL中的数据是否满足大于等于条件。
-- Step1：验证大于等于条件
SELECT '' AS three, i.* FROM INT2_TBL i WHERE i.f1 >= int2 '0';
SELECT '' AS three, i.* FROM INT2_TBL i WHERE i.f1 >= int4 '0';
-- 预期结果：查询成功，返回满足条件的数据
测试用例11：验证取模操作

