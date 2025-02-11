-- @testpoint: Regress, Function, Rangefuncs
-- @owner: zhangtao
-- 设置搜索路径
SET search_path = collate_tests;

-- 创建返回单条文本的函数，成功
CREATE FUNCTION getrngfunc3(int) RETURNS setof text AS 'SELECT rngfuncname FROM rngfunc WHERE rngfuncid = $1;' LANGUAGE SQL;
