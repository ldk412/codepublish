-- @owner: opentestcase004
-- @date: 2022-04-26
-- @testpoint: package定义函数时调用自治事务的同时递归使用package中含cursor变量的函数,合理报错

--step1:建表并插入数据 expect:成功
drop table if exists t_package_0024;
create table t_package_0024(num int,name varchar(10));
insert into t_package_0024 values(50,'test'),(50,'tom'),(100,'john'),(60,'kitty');

--step2:声明package expect:成功
create or replace package p_test_0024 is
type ref_cursor is ref cursor;
function f_package_0024() return ref_cursor;
function f_function_test1_0024() return ref_cursor;
end p_test_0024;
/

--step3:定义package body expect:合理报错
create or replace package body p_test_0024 is
function f_package_0024() return ref_cursor is
    pragma autonomous_transaction;
    v_cursor ref_cursor;
    v_sql_statement varchar(2000);
begin
    v_sql_statement := 'select name from t_package_0024 where num = 60';
    open v_cursor for v_sql_statement;
    return v_cursor;
end;
function f_function_test1_0024() return ref_cursor is
    pragma autonomous_transaction;
    v1_cursor ref_cursor;
    v2_cursor ref_cursor;
begin
    v2_cursor := select f_package_0024();
    while count<5 then
      v2_cursor := (select f_function_test1_0024());
      count++;
    return v2_cursor;
end;
end p_test_0024;
/

--step4:清理环境 expect:成功
drop table t_package_0024;
drop package p_test_0024;