

-- @testpoint: 匿名块commit/abort加入异常处理，异常场合(插入已存在数据,主键约束列)
-- @owner: fanfada

--step1:建表;expect:成功
drop table IF exists t_abort_049;
create table t_abort_049(id int primary key);
--step2:匿名块commit/abort加入异常处理，异常场合;expect:抛出异常信息
declare
begin
    insert into t_abort_049 values(5);
    commit;
    insert into t_abort_049 values(6);
    abort;
    UPDATE t_abort_049 set id =6;
    commit;
    insert into t_abort_049 values(6);
    commit;
    insert into t_abort_049 values(7);
    commit;
exception when others then
    raise info 'error state:%',sqlstate;
    raise info 'error msg:%',sqlerrm;
end;
/
--step3:环境清理;expect:成功
drop table t_abort_049;
