-- @owner: lvweijie
-- @testpoint:删除重载函数不带函数参数，合理报错

-- 删除可能存在的函数，指定参数类型
DROP FUNCTION IF EXISTS package_func_overload1(int, int);
-- 创建第一个重载函数
CREATE FUNCTION package_func_overload1(col int, col2 int)
RETURNS int
AS $$
    SELECT $1 + $2;
$$
LANGUAGE SQL
RETURNS NULL ON NULL INPUT;

-- 查询函数信息
SELECT proname, prolang, prosrc
FROM pg_proc
WHERE proname = 'package_func_overload1';

-- 删除可能存在的函数，指定参数类型
DROP FUNCTION IF EXISTS package_func_overload1(int, smallint);
-- 创建第二个重载函数
CREATE FUNCTION package_func_overload1(col int, col2 smallint)
RETURNS int
AS $$
    SELECT $1 + $2;
$$
LANGUAGE SQL
RETURNS NULL ON NULL INPUT;

-- 再次查询函数信息
SELECT proname, prolang, prosrc
FROM pg_proc
WHERE proname = 'package_func_overload1';

-- 调用函数，使用 SELECT 语句
SELECT package_func_overload1(1, 1);
SELECT package_func_overload1(1, 1000);

-- 删除重载函数不带参数，会合理报错
DROP FUNCTION package_func_overload1;

-- 删除函数带参数
DROP FUNCTION package_func_overload1(int, int);
DROP FUNCTION package_func_overload1(int, smallint);