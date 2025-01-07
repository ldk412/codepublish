
-- @testpoint:8.测试被表引用的序列的修改

--step1：创建一个序列;expect:成功
drop large sequence if exists seqopengauss_alter_sequence_quotation_case0008_1;
create large sequence seqopengauss_alter_sequence_quotation_case0008_1;

--step2：创建一个表，引用序列;expect:成功
drop table if exists t_serial_opengauss_alter_sequence_quotation_case0008_1;
create table t_serial_opengauss_alter_sequence_quotation_case0008_1(col1 int default nextval('seqopengauss_alter_sequence_quotation_case0008_1'),col2 int);

--step3：查看序列属性;expect:成功(1 row)
select * from seqopengauss_alter_sequence_quotation_case0008_1;

--step4:向表中插入数据，查看序列引用是否正常;expect:成功
insert into t_serial_opengauss_alter_sequence_quotation_case0008_1(col2) values (1),(2),(3);

--step5:查看表数据;expect:成功(3 rows)
select * from t_serial_opengauss_alter_sequence_quotation_case0008_1 order by col2;

--step6:更改序列属性为，最小值为-10，步长为5，最大值为10，序列循环
alter large sequence seqopengauss_alter_sequence_quotation_case0008_1 minvalue -10 increment 5 maxvalue 10 cycle;

--step7：查看序列属性;expect:成功(1 row)
select min_value,increment_by,max_value from seqopengauss_alter_sequence_quotation_case0008_1;

--step8:向表中插入数据，查看序列修改是否生效;expect:成功
insert into t_serial_opengauss_alter_sequence_quotation_case0008_1(col2) values (4),(5),(6);

--step9:查看表数据;expect:成功(6 rows)
select * from t_serial_opengauss_alter_sequence_quotation_case0008_1 order by col2;

--step10：清理环境;expect:成功
drop table t_serial_opengauss_alter_sequence_quotation_case0008_1;
drop large sequence seqopengauss_alter_sequence_quotation_case0008_1;