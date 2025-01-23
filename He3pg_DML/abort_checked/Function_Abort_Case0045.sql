

-- @testpoint: 匿名块加入异常处理，异常场合(插入异常数据）后回滚
-- @owner: fanfada

--step1:建表;expect:成功
drop table if exists t_abort_045;
create table t_abort_045(id int);
--step2:匿名块加入异常处理，异常场合;expect:抛出异常信息
declare
begin
    insert into t_abort_045 values(5);
    commit;
    insert into t_abort_045 values(a);
    abort;
    insert into t_abort_045 values(6);
    commit;
    exception when others then
    raise info 'error state:%',sqlstate;
    raise info 'error msg:%',sqlerrm;
end;
/
select * from t_abort_045;
--step3:环境清理;expect:成功
drop table t_abort_045;
