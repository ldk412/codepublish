

-- @testpoint: 验证使用like..including建表时，复制压缩类型的值
-- @owner: jikang

--step1:创建表;expect:成功
drop table if exists t_table_0288_1;
create table t_table_0288_1(
c1 int,
c2 int,
c3 VARCHAR(10),
c4 REGOPER,
c5 REGOPERATOR,
c6 REGPROC,
c7 REGPROCEDURE,
c8 REGCLASS
);

--step2:创建表;expect:成功
drop table if exists t_table_0288_2;
create table t_table_0288_2(
like t_table_0288_1 including all
);

--step3:清理环境;expect:成功
drop table if exists t_table_0288_1;
drop table if exists t_table_0288_2;
