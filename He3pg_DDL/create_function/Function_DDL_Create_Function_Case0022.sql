-- @owner: lvweijie
-- @testpoint:省略函数的参数名;成功创建
drop function if exists fun_test2(int1, int2);
CREATE FUNCTION fun_test2(int1 integer, int2 integer) RETURNS double precision
    AS 'select $1 + $2;'
    LANGUAGE SQL
    IMMUTABLE
    RETURNS NULL ON NULL INPUT;
/
select proargnames from pg_proc where proname='fun_test2';
SELECT fun_test2(10,10);
drop FUNCTION fun_test2;