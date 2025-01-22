-- @owner: opentestcase005
-- @date: 2020/8/6
-- @testpoint: 函数名由数字，字母，特殊符号组成
-- @modified: by opentestcase018 at 2022.05.20:优化用例，删除敏感信息
drop function if exists "func_test1*#"(integer, integer);
CREATE FUNCTION "func_test1*#"(integer, integer) RETURNS integer
    AS 'select $1 + $2;'
    LANGUAGE SQL
    IMMUTABLE
    RETURNS NULL ON NULL INPUT;
 /
select proname from pg_proc where proname='func_test1*#';
call "func_test1*#"(999,1);
drop FUNCTION "func_test1*#";
