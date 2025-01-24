-- @owner:ruanxiaodong

-- @testpoint:10.测试被存储过程引用的序列的修改

--step1：创建一个序列;expect:成功
drop  sequence if exists seqopengauss_alter_sequence_quotation_case0010_1;
create  sequence seqopengauss_alter_sequence_quotation_case0010_1;

--step2：创建一个存储过程，引用序列;expect:成功
-- 删除存储过程（如果存在）
DROP PROCEDURE IF EXISTS pro_serial_opengauss_alter_sequence_quotation_case0010_1;

-- 创建存储过程
CREATE OR REPLACE PROCEDURE pro_serial_opengauss_alter_sequence_quotation_case0010_1(INOUT var INT)
LANGUAGE plpgsql
AS $$
DECLARE 
    a INT := 0;
BEGIN 
    -- 获取序列的下一个值
    SELECT nextval('seqopengauss_alter_sequence_quotation_case0010_1') INTO a;
    -- 将结果赋值给 OUT 参数
    var := a;
END;
$$;
-- /

--step3：查看序列属性;expect:成功(1 row)
select * from seqopengauss_alter_sequence_quotation_case0010_1;

--step4:调用存储过程;expect:成功(1 rows)
call pro_serial_opengauss_alter_sequence_quotation_case0010_1(1);

--step5:调用存储过程;expect:成功(1 rows)
call pro_serial_opengauss_alter_sequence_quotation_case0010_1(1);

--step6:更改序列属性为，最小值为-10，步长为5，最大值为10，序列循环
alter  sequence seqopengauss_alter_sequence_quotation_case0010_1 minvalue -10 increment 5 maxvalue 10 cycle;

--step7:调用存储过程;expect:成功(1 rows)
call pro_serial_opengauss_alter_sequence_quotation_case0010_1(1);

--step8:调用存储过程;expect:成功(1 rows)
call pro_serial_opengauss_alter_sequence_quotation_case0010_1(1);

--step9:调用存储过程;expect:成功(1 rows)
call pro_serial_opengauss_alter_sequence_quotation_case0010_1(1);

--step10：清理环境;expect:成功
drop procedure pro_serial_opengauss_alter_sequence_quotation_case0010_1;
drop  sequence seqopengauss_alter_sequence_quotation_case0010_1;