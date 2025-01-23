-- @testpoint: 存储过程调用函数
-- @owner: fanfada

--step1:建表;expect:成功
drop table if exists t_abort_050;
create table t_abort_050
(
    a int
);
--step2:存储过程调用函数;expect:失败
-- 创建或替换一个返回整数的函数
create or replace function fun_abort_050() returns INT as
$$
begin
    insert into t_abort_050 values (100);

    -- 在 PostgreSQL 中，事务管理是自动的，不需要显式的 COMMIT
    -- 如果想要模拟回滚，可以使用 RAISE EXCEPTION 来模拟失败
    return 1;
end;
$$ language plpgsql;
/

-- 创建或替换第一个存储过程
create or replace procedure proc_abort_050_01()
    language plpgsql as
$$
begin
    insert into t_abort_050 values (200);

    -- PostgreSQL 不需要显式的 COMMIT
    -- 调用函数
    perform fun_abort_050();
end;
$$;
/
-- 创建或替换第二个存储过程，模拟回滚
create or replace procedure proc_abort_050_02()
    language plpgsql as
$$
begin
    insert into t_abort_050 values (300);

    -- 使用 RAISE EXCEPTION 模拟回滚
    raise exception 'Simulating rollback';

    -- 调用存储过程 proc_abort_050_01
    call proc_abort_050_01();
end;
$$;
/
call proc_abort_050_02();
select *
from t_abort_050;
--step3:环境清理;expect:成功
drop table t_abort_050;
drop function fun_abort_050();
drop procedure proc_abort_050_01();
drop procedure proc_abort_050_02();
