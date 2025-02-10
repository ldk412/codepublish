-- @testpoint: Regress, Function, Tsrf
-- @owner: lijing3 
-- GROUP BY 增加结果行数，预期成功
SELECT few.dataa, count(*) FROM few WHERE dataa = 'a' GROUP BY few.dataa ORDER BY 2;
SELECT few.dataa, count(*) FROM few WHERE dataa = 'a' GROUP BY few.dataa, unnest('{1,1,3}'::int[]) ORDER BY 2;