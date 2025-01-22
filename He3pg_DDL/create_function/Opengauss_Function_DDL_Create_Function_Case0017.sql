-- @owner: opentestcase005
-- @date: 2020/8/6
-- @testpoint: 函数名由数字（非0-9），字母，下划线组成，应该报错
-- @modified: by opentestcase018 at 2022.05.20:优化用例，删除敏感信息
drop function if exists func_15(integer, integer);
CREATE FUNCTION func_15(integer, integer) RETURNS integer
    AS 'select $1 + $2;'
    LANGUAGE SQL
    IMMUTABLE
    RETURNS NULL ON NULL INPUT;
 /
select proname from pg_proc where proname='func_15';
drop FUNCTION func_15;