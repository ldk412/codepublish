-- @owner: lvweijie
-- @testpoint: 存储过程中修改表数据,成功

--step1: 建表并插入数据 expect: 成功
DROP TABLE IF EXISTS t_alter_procedure_0046;
CREATE TABLE t_alter_procedure_0046(c_int int, c_text text);
INSERT INTO t_alter_procedure_0046 VALUES (10, 'test1'), (15, 'test2'), (20, 'test3');

--step2: 创建存储过程 expect: 成功
CREATE OR REPLACE PROCEDURE p_alter_procedure_0046()
LANGUAGE plpgsql
AS $$
BEGIN
    UPDATE t_alter_procedure_0046
    SET c_text = 'update_test3'
    WHERE c_int = 20;
END;
$$;
/
--step4: 调用存储过程 expect: 成功
DO $$
BEGIN
    CALL p_alter_procedure_0046();
    RAISE INFO '存储过程调用成功';
EXCEPTION
    WHEN OTHERS THEN
        RAISE INFO '存储过程调用失败: %', SQLERRM;
END $$;

--step5: 查询表数据 expect: 成功
DO $$
DECLARE
    result_text text;
BEGIN
    SELECT c_text INTO result_text
    FROM t_alter_procedure_0046
    WHERE c_int = 20;
    RAISE INFO '查询结果: %', result_text;
EXCEPTION
    WHEN OTHERS THEN
        RAISE INFO '查询表数据时出错: %', SQLERRM;
END $$;

--step6: 清理环境 expect: 成功
DROP PROCEDURE IF EXISTS p_alter_procedure_0046;
DROP TABLE IF EXISTS t_alter_procedure_0046;