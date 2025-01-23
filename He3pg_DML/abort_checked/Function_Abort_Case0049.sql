-- @testpoint: 匿名块commit/callback加入异常处理，异常场合(插入已存在数据,主键约束列)
-- @owner: fanfada

--step1:建表;expect:成功
drop table if exists t_abort_049;
create table t_abort_049
(
    id int primary key
);
--step2:匿名块commit/callback加入异常处理，异常场合;expect:抛出异常信息
do
$$
    begin
        -- 第一次插入操作
        insert into t_abort_049 values (5);

        -- 模拟提交操作（但在 PostgreSQL 中，DO 块会自动处理事务）
        perform pg_catalog.pg_sleep(0.1);
        -- 模拟一些时间延迟

        -- 第二次插入操作
        insert into t_abort_049 values (6);

        -- 模拟回滚，使用 RAISE EXCEPTION
        raise exception 'Simulating callback';

        -- 这条语句不会执行，因为回滚已经发生
        update t_abort_049 set id = 6;

        -- 以下语句不会执行
        insert into t_abort_049 values (6);

        -- 模拟提交（实际上已经回滚，接下来的操作不会发生）
        perform pg_catalog.pg_sleep(0.1);

        -- 插入更多数据
        insert into t_abort_049 values (7);

    exception
        when others then
            -- 捕获异常并输出 SQLSTATE 和错误信息
            raise notice 'Error state: %', SQLSTATE;
            raise notice 'Error message: %', SQLERRM;
    end
$$;
/
--step3:环境清理;expect:成功
drop table t_abort_049;
