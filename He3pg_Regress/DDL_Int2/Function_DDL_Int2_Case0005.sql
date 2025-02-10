-- @testpoint: Regress, Function, DDL_Int2
-- @owner: zhangwenlin

-- 测试用例5：验证不等于操作
-- 用例描述：验证表INT2_TBL中的数据是否满足不等于条件。
-- Step1：验证不等于条件
SELECT '' AS four, i.* FROM INT2_TBL i WHERE i.f1 <> int2 '0';
SELECT '' AS four, i.* FROM INT2_TBL i WHERE i.f1 <> int4 '0';
-- 预期结果：查询成功，返回满足条件的数据
测试用例6：验证等于操作

