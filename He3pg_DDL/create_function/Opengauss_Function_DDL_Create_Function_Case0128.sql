-- @owner: opentestcase005
-- @date: 2020/8/14
-- @testpoint: 创建函数指定参数DETERMINISTIC
-- @modified: by opentestcase018 at 2022.05.20:优化用例，删除敏感信息
drop FUNCTION if exists func_add_sqld;
CREATE FUNCTION func_add_sqld(integer, integer) RETURNS integer DETERMINISTIC
    AS 'select $1 + $2;'
    LANGUAGE SQL
    STABLE
    RETURNS NULL ON NULL INPUT;
/

call func_add_sqld(999,1);
drop FUNCTION func_add_sqld;