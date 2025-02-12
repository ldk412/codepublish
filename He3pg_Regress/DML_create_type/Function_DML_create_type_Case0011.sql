-- @testpoint: Regress, Function, DML_create_type
-- @owner: xuhaixia 
-- 插入数据到表 mytab，成功
INSERT INTO mytab VALUES ('(1,2,3)'), ('(-44,5.5,12)');

-- 查询表 mytab 的数据，成功
TABLE mytab;
-- 输出：
--      foo      
-- --------------
--  (1,2,3)
--  (-44,5.5,12)
-- (2 rows)