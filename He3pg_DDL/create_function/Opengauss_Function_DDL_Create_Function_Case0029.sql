-- @owner: opentestcase005
-- @date: 2020/8/6
-- @testpoint: 函数参数名无效值测试，以汉字开头，合理报错
-- @modified: by opentestcase018 at 2022.05.20:优化用例，删除敏感信息
drop function if exists t_func9( "参数1" integer, "参数2" integer);
CREATE FUNCTION t_func9( "参数1" integer,"参数2" integer) RETURNS integer
    AS 'select $1 + $2;'
    LANGUAGE SQL
    IMMUTABLE
    RETURNS NULL ON NULL INPUT;
 /
select proargnames from pg_proc where proname='t_func9';
call t_func9(999,1);
drop FUNCTION t_func9;