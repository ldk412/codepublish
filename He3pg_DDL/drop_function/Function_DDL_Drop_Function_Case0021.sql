-- @owner: lvweijie
-- @testpoint:删除重载函数带函数参数，删除成功

-- 删除可能存在的同名函数
DROP FUNCTION IF EXISTS package_func_overload(int, int);
DROP FUNCTION IF EXISTS package_func_overload(int, smallint);

-- 创建第一个重载函数
CREATE FUNCTION package_func_overload(col int, col2 int)
RETURNS int
    AS $$
        SELECT $1 + $2;
    $$
    LANGUAGE SQL
    RETURNS NULL ON NULL INPUT;

-- 查询函数信息
SELECT proname, prolang, prosrc
FROM pg_proc
WHERE proname = 'package_func_overload';

-- 创建第二个重载函数
CREATE FUNCTION package_func_overload(col int, col2 smallint)
RETURNS int
    AS $$
        SELECT $1 + $2;
    $$
    LANGUAGE SQL
    RETURNS NULL ON NULL INPUT;

-- 再次查询函数信息
SELECT proname, prolang, prosrc
FROM pg_proc
WHERE proname = 'package_func_overload';

-- 调用函数
SELECT package_func_overload(1, 1);
SELECT package_func_overload(1, 1000);

-- 删除重载函数带参数
DROP FUNCTION package_func_overload(int, smallint);
DROP FUNCTION package_func_overload(int, int);