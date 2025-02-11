-- @testpoint: Regress, Function, DDL_Horology
-- @owner: chaiziqi

-- 测试用例 16：清理测试表
-- 用例描述：清理测试表以避免干扰后续测试。
-- Step1：删除表
DROP TABLE abstime_tbl;
DROP TABLE reltime_tbl;
DROP TABLE tinterval_tbl;
-- 预期结果：所有表删除成功