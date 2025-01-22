-- @owner: opentestcase005
-- @date: 2020/8/6
-- @testpoint: 函数参数名以大写字母开头，创建成功，但是根据开发者指南必须以字母（a-z）开头)
-- @modified: by opentestcase018 at 2022.05.20:优化用例，删除敏感信息
drop FUNCTION if EXISTS test_func3(A_func1 integer, A_func2 integer);

CREATE FUNCTION test_func3(A_func1 integer, A_func2 integer) RETURNS integer
    AS 'select $1 + $2;'
    LANGUAGE SQL
    IMMUTABLE
    RETURNS NULL ON NULL INPUT;
/
 select proargnames  from pg_proc where proname='test_func3';
drop FUNCTION test_func3;