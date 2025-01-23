-- @testpoint: 匿名块加入异常处理，异常场合(插入异常数据）后回滚，未插入数据
-- @owner: fanfada

--step1:建表;expect:成功
drop table if exists t_abort_045;
create table t_abort_045
(
    id int
);
--step2:匿名块加入异常处理，异常场合;expect:抛出异常信息
do
$$
    begin
        -- 第一次插入操作
        insert into t_abort_045 values (5);

        -- 第二次插入操作
        insert into t_abort_045 values (a);

        -- 如果希望模拟回滚，可以在这里引发一个异常
--         RAISE EXCEPTION 'Simulating rollback';

        -- 第三次插入操作，现在这条语句将会被执行，除非上面引发了异常
        insert into t_abort_045 values (6);
    exception
        when others then
            -- 捕获所有异常，输出 SQLSTATE 和错误信息
            raise notice 'Error state: %', SQLSTATE;
            raise notice 'Error message: %', SQLERRM;
    end
$$;
/
select *
from t_abort_045;
--step3:环境清理;expect:成功
drop table t_abort_045;
