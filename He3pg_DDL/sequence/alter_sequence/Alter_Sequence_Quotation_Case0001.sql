-- @owner:ruanxiaodong

-- @testpoint:1.测试serial数据类型自动生成的序列能否正常修改

--step1：创建一个表，带有serial列;expect:成功
drop table if exists t_serial_opengauss_alter_sequence_quotation_case0001_1;
create table t_serial_opengauss_alter_sequence_quotation_case0001_1(col1 serial,col2 int);

--step2：修改serial列自动创建序列步长为2，最小值为-1，最大值为3，序列循坏;expect:成功
-- 修改序列的步长为 2
ALTER SEQUENCE t_serial_opengauss_alter_sequence_quotation_case0001_1_col1_seq INCREMENT BY 2;

-- 修改序列的最小值为 -1
ALTER SEQUENCE t_serial_opengauss_alter_sequence_quotation_case0001_1_col1_seq MINVALUE -1;

-- 修改序列的最大值为 3
ALTER SEQUENCE t_serial_opengauss_alter_sequence_quotation_case0001_1_col1_seq MAXVALUE 3;

-- 设置序列循环
ALTER SEQUENCE t_serial_opengauss_alter_sequence_quotation_case0001_1_col1_seq CYCLE;

-- 设置序列的起始值为 -1
SELECT setval('t_serial_opengauss_alter_sequence_quotation_case0001_1_col1_seq', -1);

--step3：向表中插入数据，查看序列调用是否正常;expect:成功
insert into t_serial_opengauss_alter_sequence_quotation_case0001_1(col2) values (1) ,(2),(3),(4),(5);

--step4：查看表数据;expect:成功(3 row)
select col1 from t_serial_opengauss_alter_sequence_quotation_case0001_1 order by col1;

--step5：清理环境;expect:成功
drop table t_serial_opengauss_alter_sequence_quotation_case0001_1;