-- @testpoint: Regress, Function, DML_create_view
-- @owner: xuhaixia 
-- 给不存在的视图 noview 添加注释，失败
-- 预期失败：关系 "noview" 不存在
COMMENT ON VIEW noview IS 'no view';
ERROR:  relation "noview" does not exist

-- 给视图 toyemp 添加注释，成功
COMMENT ON VIEW toyemp IS 'is a view';

-- 将视图 toyemp 的注释设置为 NULL，成功
COMMENT ON VIEW toyemp IS NULL;