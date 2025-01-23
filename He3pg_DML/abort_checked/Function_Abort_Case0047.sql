-- @testpoint: 匿名块中for循环使用rollback,合理报错
-- @owner: fanfada

--step1:建表;expect:成功
drop table if exists t_abort_047;
create table t_abort_047
(
    id int
);
--step2:匿名块中for循环;expect:失败
do
$$
    declare
        i INT;
    begin
        for i in 0..9
            loop
                if i % 2 = 0 then
                    -- 如果i是偶数，则插入值
                    insert into t_abort_047 values (i);
                else
                    -- 如果i是奇数，则跳过插入
                    rollback;
                end if;
            end loop;

        -- 如果有任何异常发生，事务将自动回滚。
        -- 如果没有异常，当DO块结束时，事务将自动提交。
    exception
        when others then
            -- 捕获所有异常，输出 SQLSTATE 和错误信息
            raise notice 'Error state: %', SQLSTATE;
            raise notice 'Error message: %', SQLERRM;
    end
$$;
/
--step3:环境清理;expect:成功
drop table t_abort_047;
