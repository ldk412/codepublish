-- @owner chenyingrui
-- @testpoint:修改函数的返回函数-函数返回不是集合

--创建返回不是集合的函数
drop FUNCTION if EXISTS test_func1(integer,integer);
CREATE FUNCTION test_func1(integer,integer) RETURNS integer
AS 'select $1 + $2;'
    LANGUAGE SQL
    IMMUTABLE
    RETURNS NULL ON NULL INPUT
    cost 100;
/

--修改函数的返回行数是20,合理报错ERROR: ROWS is not applicable when function does not return a set
ALTER FUNCTION test_func1(integer,integer) rows 20;
drop function test_func1(integer,integer);