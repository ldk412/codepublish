-- @testpoint: Regress, Function, DDL_Tidscan
-- @owner: chaiziqi

-- 测试用例2：查询表的ctid和数据，预期成功
SELECT ctid, * FROM tidscan;

