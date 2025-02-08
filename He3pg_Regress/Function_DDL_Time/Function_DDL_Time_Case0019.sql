-- @testpoint: Regress, Function, DDL_Time
-- @owner: chaiziqi

-- 测试用例 19：尝试对时间进行非法运算，预期失败
-- 查询失败：时间不能直接相加
SELECT f1 + time '00:01' AS "Illegal" FROM TIME_TBL;