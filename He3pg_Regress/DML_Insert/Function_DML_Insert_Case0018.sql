-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例18：验证插入数据后的结果，成功
SELECT * FROM inserttest;
-- 预期结果：
--  f1 |  f2   |        f3        |           f4           
-- ----+-------+------------------+------------------------
--     | {1,2} |                  | 
--     | {3,4} |                  | 
--     | {5,6} |                  | 
--     | {7,8} |                  | 
--     |       | (1,{foo})        | 
--     |       | (1,{foo})        | 
--     |       | (2,{bar})        | 
--     |       | (3,"{baz,quux}") | 
--     |       | (,"{foo,bar}")   | 
--     |       | (,"{foo,bar}")   | 
--     |       | (,"{baz,quux}")  | 
--     |       | (,"{bear,beer}") | 
--     |       |                  | {"(,\"{foo,bar}\")"}
--     |       |                  | {"(,\"{foo,bar}\")"}
--     |       |                  | {"(,\"{baz,quux}\")"}
--     |       |                  | {"(,\"{bear,beer}\")"}


