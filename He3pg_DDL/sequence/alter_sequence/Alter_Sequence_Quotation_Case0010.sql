
-- @testpoint:10.测试被存储过程引用的序列的修改

--step1：创建一个序列;expect:成功
drop large sequence if exists seqopengauss_alter_sequence_quotation_case0010_1;
create large sequence seqopengauss_alter_sequence_quotation_case0010_1;

--step2：创建一个存储过程，引用序列;expect:成功
drop procedure if exists pro_serial_opengauss_alter_sequence_quotation_case0010_1;
create procedure pro_serial_opengauss_alter_sequence_quotation_case0010_1(var out int) as 
declare 
a int:=0;
begin 
select nextval('seqopengauss_alter_sequence_quotation_case0010_1') into a;
return a;
end;
/

--step3：查看序列属性;expect:成功(1 row)
select * from seqopengauss_alter_sequence_quotation_case0010_1;

--step4:调用存储过程;expect:成功(1 rows)
call pro_serial_opengauss_alter_sequence_quotation_case0010_1(1);

--step5:调用存储过程;expect:成功(1 rows)
call pro_serial_opengauss_alter_sequence_quotation_case0010_1(1);

--step6:更改序列属性为，最小值为-10，步长为5，最大值为10，序列循环
alter large sequence seqopengauss_alter_sequence_quotation_case0010_1 minvalue -10 increment 5 maxvalue 10 cycle;

--step7：查看序列属性;expect:成功(1 row)
select min_value,increment_by,max_value from seqopengauss_alter_sequence_quotation_case0010_1;

--step8:调用存储过程;expect:成功(1 rows)
call pro_serial_opengauss_alter_sequence_quotation_case0010_1(1);

--step9:调用存储过程;expect:成功(1 rows)
call pro_serial_opengauss_alter_sequence_quotation_case0010_1(1);

--step10:调用存储过程;expect:成功(1 rows)
call pro_serial_opengauss_alter_sequence_quotation_case0010_1(1);

--step11：清理环境;expect:成功
drop procedure pro_serial_opengauss_alter_sequence_quotation_case0010_1;
drop large sequence seqopengauss_alter_sequence_quotation_case0010_1;