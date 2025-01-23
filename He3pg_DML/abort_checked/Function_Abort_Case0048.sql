-- @testpoint: 匿名块中使用using子句rollback回滚，合理报错
-- @owner: fanfada

--step1:建表;expect:成功
drop table if exists t_abort_048;
create table t_abort_048
(
    section      INTEGER,     -- 替换为INTEGER
    section_name VARCHAR(30), -- 替换为VARCHAR
    manager_id   INTEGER,     -- 替换为INTEGER
    place_id     INTEGER      -- 替换为INTEGER
);
--step2:匿名块中使用using子句;expect:失败
do
$$
    declare
        section      INTEGER := 280;
        section_name VARCHAR := 'info support';
        manager_id   INTEGER := 103;
        place_id     INTEGER := 1400;
        new_colname  VARCHAR := 'sec_name';
    begin
        -- 动态插入第一行数据
        execute 'INSERT INTO t_abort_048 VALUES ($1, $2, $3, $4)' using section, section_name, manager_id, place_id;

        -- 模拟回滚：这里通过引发异常来实现
        rollback;

        -- 下面的语句不会被执行，因为上面引发了异常
        execute 'INSERT INTO t_abort_048 VALUES ($1, $2, $3, $1)' using section, section_name, manager_id;

        -- 动态修改列名
        execute 'ALTER TABLE t_abort_048 RENAME COLUMN section_name TO ' || quote_ident(new_colname);

    exception
        when others then
            -- 捕获所有异常，输出 SQLSTATE 和错误信息
            raise notice 'Error state: %', SQLSTATE;
            raise notice 'Error message: %', SQLERRM;
    end
$$;
/
--step3:环境清理;expect:成功
drop table t_abort_048;
