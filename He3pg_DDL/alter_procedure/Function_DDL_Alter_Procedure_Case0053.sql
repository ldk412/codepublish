-- @owner: lvweijie
-- @testpoint: 创建含参数存储过程,均成功

--step1: 创建存储过程1 expect: 成功
CREATE OR REPLACE PROCEDURE p_alter_procedure_0053_01(var int)
LANGUAGE plpgsql
AS $$
BEGIN
    DROP TABLE IF EXISTS t_alter_procedure_0053;
    CREATE TABLE t_alter_procedure_0053(c_int int);
    INSERT INTO t_alter_procedure_0053 VALUES (var), (2);
END;
$$;

--step2: 创建存储过程2 expect: 成功
CREATE OR REPLACE PROCEDURE p_alter_procedure_0053_02(var text)
LANGUAGE plpgsql
AS $$
BEGIN
    DROP TABLE IF EXISTS t_alter_procedure_0053;
    CREATE TABLE t_alter_procedure_0053(c_text text);
    INSERT INTO t_alter_procedure_0053 VALUES (var), ('test');
END;
$$;
/
--step3: 调用存储过程1 expect: 成功
CALL p_alter_procedure_0053_01(null);

--step4: 查询表数据 expect: 返回执行结果含2和null
SELECT * FROM t_alter_procedure_0053;

--step5: 调用存储过程2 expect: 成功
CALL p_alter_procedure_0053_02(null);

--step6: 查询表数据 expect: 返回执行结果含test和null
SELECT * FROM t_alter_procedure_0053;

--step7: 清理环境 expect: 成功
DROP TABLE IF EXISTS t_alter_procedure_0053;
DROP PROCEDURE IF EXISTS p_alter_procedure_0053_01;
DROP PROCEDURE IF EXISTS p_alter_procedure_0053_02;