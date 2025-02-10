-- @testpoint: Regress, Function, Tsrf
-- @owner: lijing3 
-- 创建表 fewmore，预期成功
DROP TABLE IF EXISTS fewmore;
CREATE TABLE fewmore AS SELECT generate_series(1, 3) AS data;