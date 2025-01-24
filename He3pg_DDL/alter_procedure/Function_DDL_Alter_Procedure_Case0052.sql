-- @owner: lvweijie
-- @testpoint: 修改涉及对临时表相关操作的存储过程名称,成功

--step1: 建临时表 expect: 成功
DROP TABLE IF EXISTS t_alter_procedure_0052;
CREATE TEMPORARY TABLE t_alter_procedure_0052(c_int int);

--step2: 建存储过程 expect: 成功
CREATE OR REPLACE PROCEDURE p_alter_procedure_0052()
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO t_alter_procedure_0052 VALUES (10);
END;
$$;

--step3: 调用存储过程,查询表数据 expect: 成功
DO $$
DECLARE
    r RECORD; -- 将循环变量声明为记录类型
BEGIN
    CALL p_alter_procedure_0052();
    RAISE INFO '存储过程调用成功';
    FOR r IN SELECT * FROM t_alter_procedure_0052 LOOP
        RAISE INFO '表数据: c_int = %', r.c_int;
    END LOOP;
EXCEPTION
    WHEN OTHERS THEN
        RAISE INFO '操作出错: %', SQLERRM;
END $$;

--step4: 修改存储过程名称 expect: 成功
ALTER PROCEDURE p_alter_procedure_0052() RENAME TO p_alter_procedure_0052_01;

--step5: 清理环境 expect: 成功
DROP TABLE IF EXISTS t_alter_procedure_0052;
DROP PROCEDURE IF EXISTS p_alter_procedure_0052_01;