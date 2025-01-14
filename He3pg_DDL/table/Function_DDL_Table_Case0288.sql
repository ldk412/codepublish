-- @owner: zou_jialiang050
-- @date: 2024-08-06
-- @testpoint: 验证使用like..including建表时，复制压缩类型的值

--step1:创建表;expect:成功
drop table if exists t_table_0288_1;
create table t_table_0288_1(
c1 int,
c2 int,
c3 NVARCHAR2(10),
c4 REGOPER,
c5 REGOPERATOR,
c6 REGPROC,
c7 REGPROCEDURE,
c8 REGCLASS
)with(
compresstype=2,compress_level=20,compress_chunk_size=1024,
compress_prealloc_chunks=5,
compress_byte_convert=true,
compress_diff_convert=true
);

--step2:创建表;expect:成功
drop table if exists t_table_0288_2;
create table t_table_0288_2(
like t_table_0288_1 including all
);

--step3:清理环境;expect:成功
drop table if exists t_table_0288_1;
drop table if exists t_table_0288_2;
