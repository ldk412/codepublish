-- @testpoint: Regress, Function, SQL_Regproc
-- @owner: zhangrongzhen 
-- 测试用例35：测试不存在的对象，失败
SELECT regproc('know');
-- 预期结果：ERROR: function "know" does not exist

