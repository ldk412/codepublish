-- @owner: opentestcase005
-- @date: 2020/8/6
-- @testpoint: 函数名称无效值测试，以汉字开头，合理报错
-- @modified: by opentestcase018 at 2022.05.20:优化用例，删除敏感信息
drop function if exists "函数func1"(integer, integer);
CREATE FUNCTION "函数func1"(integer, integer) RETURNS integer
    AS 'select $1 + $2;'
    LANGUAGE SQL
    IMMUTABLE
    RETURNS NULL ON NULL INPUT;
 /
select proname from pg_proc where proname='函数func1';
call "函数func1"(999,1);
drop FUNCTION "函数func1";