-- @testpoint:添加正确的参数，创建重载的函数;成功创建
-- @owner: lvweijie
-- 先删除可能存在的同名函数
DROP FUNCTION IF EXISTS package_func_overload;
-- 创建第一个函数
CREATE FUNCTION package_func_overload(col int, col2 int)
RETURNS int
    AS 'select $1 + $2;'
    LANGUAGE SQL
    RETURNS NULL ON NULL INPUT;

/
-- 查询函数信息
SELECT proname, provolatile, prorettype FROM pg_proc WHERE proname='package_func_overload';


-- 创建同名函数，实现重载
CREATE FUNCTION package_func_overload(col int, col2 smallint)
RETURNS int
    AS 'select $1 + $2;'
    LANGUAGE SQL
    RETURNS NULL ON NULL INPUT;

/
-- 查询函数信息
SELECT proname, provolatile, prorettype FROM pg_proc WHERE proname='package_func_overload';


-- 调用函数
SELECT package_func_overload(1, 1);
SELECT package_func_overload(1, 1000);


-- 删除重载函数
DROP FUNCTION package_func_overload(col int, col2 smallint);
DROP FUNCTION package_func_overload(col int, col2 int);