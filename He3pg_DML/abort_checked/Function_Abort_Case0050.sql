

-- @testpoint: 存储过程调用函数,合理报错
-- @owner: fanfada

--step1:建表;expect:成功
drop table if exists t_abort_050;
create table t_abort_050(a int);
--step2:存储过程调用函数;expect:失败
create or replace function fun_abort_050
return  int
as
begin
    insert into t_abort_050 values (100);
    commit;
    return 1;
end;
/
create or replace procedure proc_abort_050_01
as
begin
    insert into t_abort_050 values (200);
    commit;
    fun_abort_050();
end;
/
create or replace procedure proc_abort_050_02
as
begin
    insert into t_abort_050 values (300);
    abort;
    proc_abort_050_01();
end;
/
call proc_abort_050_02();
select * from t_abort_050;
--step3:环境清理;expect:成功
drop table t_abort_050;
drop function fun_abort_050();
drop procedure proc_abort_050_01();
drop procedure proc_abort_050_02();
