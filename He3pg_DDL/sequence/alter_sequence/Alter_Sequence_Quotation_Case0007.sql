
-- @testpoint:7.测试列归属序列是否可以生效，部分测试点合理报错

--step1：创建一个表;expect:成功
drop table if exists t_serial_opengauss_alter_sequence_quotation_case0007_1;
create table t_serial_opengauss_alter_sequence_quotation_case0007_1(col1 int,col2 int);

--step2：创建一个序列，与表col1列关联;expect:成功
drop large sequence if exists seqopengauss_alter_sequence_quotation_case0007_1;
create large sequence seqopengauss_alter_sequence_quotation_case0007_1;

--step3：查看序列各属性;expect:成功(1 row)
select * from seqopengauss_alter_sequence_quotation_case0007_1;

--step4：将序列和表的col1列关联;expect:成功
alter large sequence seqopengauss_alter_sequence_quotation_case0007_1 owned by t_serial_opengauss_alter_sequence_quotation_case0007_1.col1;

--step5：删除关联列;expect:成功
alter table t_serial_opengauss_alter_sequence_quotation_case0007_1 drop column col1;

--step6：验证序列是否随之删除;expect:报错：ERROR：relation don’t exsit
select * from seqopengauss_alter_sequence_quotation_case0007_1;

--step7：创建一个表;expect:成功
drop table if exists t_serial_opengauss_alter_sequence_quotation_case0007_2;
create table t_serial_opengauss_alter_sequence_quotation_case0007_2(col1 int,col2 int);

--step8：创建一个序列，与表col1列关联;expect:成功
drop large sequence if exists seqopengauss_alter_sequence_quotation_case0007_2;
create large sequence seqopengauss_alter_sequence_quotation_case0007_2;

--step9：查看序列各属性;expect:成功(1 row)
select * from seqopengauss_alter_sequence_quotation_case0007_2;

--step10：将序列和表的col1列关联;expect:成功
alter large sequence seqopengauss_alter_sequence_quotation_case0007_2 owned by t_serial_opengauss_alter_sequence_quotation_case0007_2.col1;

--step11：删除关联表;expect:成功
drop table t_serial_opengauss_alter_sequence_quotation_case0007_2;

--step12：验证序列是否随之删除;expect:报错：ERROR：relation don’t exsit
select * from seqopengauss_alter_sequence_quotation_case0007_2;

--step13：创建一个表;expect:成功
drop table if exists t_serial_opengauss_alter_sequence_quotation_case0007_3;
create table t_serial_opengauss_alter_sequence_quotation_case0007_3(col1 int,col2 int);

--step14：创建一个序列，与表col1列关联;expect:成功
drop large sequence if exists seqopengauss_alter_sequence_quotation_case0007_3;
create large sequence seqopengauss_alter_sequence_quotation_case0007_3;

--step15：查看序列各属性;expect:成功(1 row)
select * from seqopengauss_alter_sequence_quotation_case0007_3;

--step16：将序列和表的col1列关联;expect:成功
alter large sequence seqopengauss_alter_sequence_quotation_case0007_3 owned by t_serial_opengauss_alter_sequence_quotation_case0007_3.col1;

--step17：取消序列和表的关联
alter large sequence seqopengauss_alter_sequence_quotation_case0007_3 owned by none;

--step18：删除关联表;expect:成功
drop table t_serial_opengauss_alter_sequence_quotation_case0007_3;

--step19：验证序列是否随之删除;expect:成功(1 row)
select * from seqopengauss_alter_sequence_quotation_case0007_3;

--清理环境;expect:成功
drop large sequence seqopengauss_alter_sequence_quotation_case0007_3;