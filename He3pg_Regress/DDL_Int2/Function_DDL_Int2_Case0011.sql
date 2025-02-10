-- @testpoint: Regress, Function, DDL_Int2
-- @owner: zhangwenlin

-- 测试用例11：验证取模操作
-- 用例描述：验证表INT2_TBL中的数据是否满足取模条件。
-- Step1：验证取模条件
SELECT '' AS one, i.* FROM INT2_TBL i WHERE (i.f1 % int2 '2') = int2 '1';
SELECT '' AS three, i.* FROM INT2_TBL i WHERE (i.f1 % int4 '2') = int2 '0';
-- 预期结果：查询成功，返回满足条件的数据
测试用例12：验证乘法操作

