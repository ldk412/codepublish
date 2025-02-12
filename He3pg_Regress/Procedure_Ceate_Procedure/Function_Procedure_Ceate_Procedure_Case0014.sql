-- @testpoint: Regress, Function, Procedure_Ceate_Procedure
-- @owner: zhongshikang 
-- 查询表内容
SELECT * FROM cp_test ORDER BY b COLLATE "C";
-- 预期结果：成功，输出表内容