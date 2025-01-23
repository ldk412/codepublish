-- @testpoint: 创建函数指定参数 STABLE 或 IMMUTABLE;成功创建
-- @owner: lvweijie
-- 先删除可能存在的同名函数
DROP FUNCTION IF EXISTS func_add_sqld;
-- 创建函数，使用 STABLE 关键字
CREATE FUNCTION func_add_sqld(integer, integer) RETURNS integer
    AS 'select $1 + $2;'
    LANGUAGE SQL
    STABLE
    RETURNS NULL ON NULL INPUT;


-- 调用函数
SELECT func_add_sqld(999, 1);


-- 删除函数
DROP FUNCTION func_add_sqld;