-- @owner: lvweijie
-- @testpoint: 存储过程中建删表,成功

--step1: 创建存储过程 expect: 成功
CREATE OR REPLACE PROCEDURE p_alter_procedure_0045()
LANGUAGE plpgsql
AS $$
BEGIN
    DROP TABLE IF EXISTS t_alter_procedure_0045;
    CREATE TABLE t_alter_procedure_0045(c_int int);
END;
$$;

--step2: 调用存储过程 expect: 成功
DO $$
BEGIN
    CALL p_alter_procedure_0045();
    RAISE INFO '存储过程调用成功';
EXCEPTION
    WHEN OTHERS THEN
        RAISE INFO '存储过程调用失败: %', SQLERRM;
END $$;

--step3: 查询表数据判断表是否存在 expect: 表存在
DO $$
DECLARE
    table_exists BOOLEAN;
    r RECORD; -- 将循环变量声明为记录类型
BEGIN
    SELECT EXISTS (
        SELECT 1
        FROM information_schema.tables
        WHERE table_name = 't_alter_procedure_0045'
    ) INTO table_exists;
    IF table_exists THEN
        RAISE INFO '表 t_alter_procedure_0045 存在，表中的数据如下：';
        FOR r IN SELECT * FROM t_alter_procedure_0045 LOOP
            RAISE INFO 'c_int: %', r.c_int;
        END LOOP;
    ELSE
        RAISE INFO '表 t_alter_procedure_0045 不存在';
    END IF;
EXCEPTION
    WHEN OTHERS THEN
        RAISE INFO '查询表数据时出错: %', SQLERRM;
END $$;

--step4: 清理环境 expect: 成功
DROP PROCEDURE IF EXISTS p_alter_procedure_0045;
DROP TABLE IF EXISTS t_alter_procedure_0045;