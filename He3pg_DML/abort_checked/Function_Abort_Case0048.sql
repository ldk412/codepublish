

-- @testpoint: 匿名块中使用using子句abort回滚，合理报错
-- @owner: fanfada

--step1:建表;expect:成功
drop table if exists t_abort_048;
create table t_abort_048
(
   section       number(4) ,
   section_name  varchar2(30),
   manager_id    number(6),
   place_id      number(4)
) ;
--step2:匿名块中使用using子句;expect:失败
declare
   section       number(4) := 280;
   section_name  varchar2(30) := 'info support';
   manager_id    number(6) := 103;
   place_id      number(4) := 1400;
   new_colname   varchar2(10) := 'sec_name';
begin
    execute immediate 'insert into T_ABORT_048 values(:1, :2, :3, :4)'
       using section, section_name, manager_id,place_id;
    abort;
    execute immediate 'insert into T_ABORT_048 values(:1, :2, :3, :1)'
       using section, section_name, manager_id;
    execute immediate 'alter table T_ABORT_048 rename section_name to ' || new_colname;
    commit;
end;
/
--step3:环境清理;expect:成功
drop table t_abort_048;
