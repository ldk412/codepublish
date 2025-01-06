
-- @testpoint:6.测试serial数据类型自动生成的序列能否正常修改

--step1：创建一个表，带有serial列;expect:成功
drop table if exists t_serial_opengauss_alter_sequence_quotation_case0006_1;
create table t_serial_opengauss_alter_sequence_quotation_case0006_1(col1 serial,col2 int);

--step2：修改serial列自动创建序列步长为2，最小值为-1，最大值为3，序列循坏;expect:成功
alter sequence t_serial_opengauss_alter_sequence_quotation_case0006_1_col1_seq increment 2 minvalue -1 maxvalue 3 cycle start with -1;

--step3：查看修改是否成功;expect:成功(1 row)
select increment_by,min_value,max_value,is_cycled start_value from t_serial_opengauss_alter_sequence_quotation_case0006_1_col1_seq;

--step4：向表中插入数据，查看序列调用是否正常;expect:成功
insert into t_serial_opengauss_alter_sequence_quotation_case0006_1(col2) values (1) ,(2),(3),(4),(5);

--step5：查看表数据;expect:成功(3 row)
select col1 from t_serial_opengauss_alter_sequence_quotation_case0006_1 order by col2;

--step6：清理环境;expect:成功
drop table t_serial_opengauss_alter_sequence_quotation_case0006_1;