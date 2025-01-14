-- @owner: zou_jialiang050
-- @date: 2024-08-06
-- @testpoint: 表清理后，oid文件也清理

--step1:建表; expect:成功
alter system set enable_recyclebin = on;
drop table if exists ptb;
create table ptb(
    a int, b int, c int, d text
) partition by range(a) (
    partition p1 values less than(100000),
    partition p2 values less than(200000)
);
insert into ptb select generate_series(1, 199999);

--step2:查看相关的文件名; expect:成功
select oid, relname, relfilenode from pg_partition where parentid = (select oid from pg_class where relname = 'ptb') order by relname;
truncate ptb;
checkpoint;
alter system set enable_recyclebin = off;
drop table if exists ptb;
