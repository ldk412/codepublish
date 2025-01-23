

-- @testpoint: 匿名块加入异常处理，正常场合(插入正常数据）后回滚,合理报错
-- @owner: fanfada

--step1:建表;expect:成功
drop table if exists t_abort_044;
create table t_abort_044(id int);
--step2:匿名块加入异常处理，正常场合;expect:失败
declare
begin
    insert into t_abort_044 values(5);
    commit;
    insert into t_abort_044 values(7);
    abort;
    insert into t_abort_044 values(6);
    commit;
    exception when others then
    raise info 'error state:%',sqlstate;
    raise info 'error msg:%',sqlerrm;
end;
/
--step3:环境清理;expect:成功
drop table t_abort_044;
