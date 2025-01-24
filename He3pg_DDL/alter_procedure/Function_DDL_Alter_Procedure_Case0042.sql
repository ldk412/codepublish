-- @owner: lvweijie
-- @testpoint: 修改存储稳定性为stable后存储过程中建删表,成功

--step1:创建存储过程 expect:成功
CREATE OR REPLACE PROCEDURE p_alter_procedure_0042()
LANGUAGE plpgsql
AS $$
BEGIN
    DROP TABLE IF EXISTS t_alter_procedure_0042;
    CREATE TABLE t_alter_procedure_0042(c_int int);
END;
$$;
/

--step3:调用存储过程 expect:成功
call p_alter_procedure_0042();

--step4:清理环境 expect:成功
drop procedure p_alter_procedure_0042;