-- @owner:ruanxiaodong

-- @testpoint:9.测试被函数引用的序列的修改

--step1：创建一个序列;expect:成功
drop  sequence if exists seqopengauss_alter_sequence_quotation_case0009_1;
create  sequence seqopengauss_alter_sequence_quotation_case0009_1;

--step2：创建一个函数，引用序列;expect:成功
-- step2：创建一个函数，引用序列；expect:成功
DROP FUNCTION IF EXISTS f_serial_opengauss_alter_sequence_quotation_case0009_1;

CREATE OR REPLACE FUNCTION f_serial_opengauss_alter_sequence_quotation_case0009_1(var1 INT)
RETURNS INT AS $$
DECLARE 
    a INT := 0;
BEGIN 
    SELECT nextval('seqopengauss_alter_sequence_quotation_case0009_1') INTO a;
    RETURN a;
END;
$$ LANGUAGE plpgsql;
-- /

--step3：查看序列属性;expect:成功(1 row)
select * from seqopengauss_alter_sequence_quotation_case0009_1;

--step4:调用函数;expect:成功(1 rows)
select f_serial_opengauss_alter_sequence_quotation_case0009_1(1);

--step5:调用函数;expect:成功(1 rows)
select f_serial_opengauss_alter_sequence_quotation_case0009_1(1);

--step6:更改序列属性为，最小值为-10，步长为5，最大值为10，序列循环
alter  sequence seqopengauss_alter_sequence_quotation_case0009_1 minvalue -10 increment 5 maxvalue 10 cycle;

--step8:调用函数;expect:成功(1 rows)
select f_serial_opengauss_alter_sequence_quotation_case0009_1(1);

--step9:调用函数;expect:成功(1 rows)
select f_serial_opengauss_alter_sequence_quotation_case0009_1(1);

--step10:调用函数;expect:成功(1 rows)
select f_serial_opengauss_alter_sequence_quotation_case0009_1(1);

--step11：清理环境;expect:成功
drop function f_serial_opengauss_alter_sequence_quotation_case0009_1;
drop  sequence seqopengauss_alter_sequence_quotation_case0009_1;