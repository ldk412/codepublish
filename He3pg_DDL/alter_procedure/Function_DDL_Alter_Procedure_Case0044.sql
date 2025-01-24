-- @owner: lvweijie
-- @testpoint: 存储过程中调用随机函数，成功

--step1: 创建存储过程 expect: 成功
CREATE OR REPLACE PROCEDURE p_alter_procedure_0044(OUT var1 timestamp)
LANGUAGE plpgsql
AS $$
BEGIN
    var1 := current_timestamp;
END;
$$;

--step3: 调用存储过程 expect: 成功
DO $$
DECLARE
    result_timestamp timestamp;
BEGIN
    CALL p_alter_procedure_0044(result_timestamp);
    RAISE INFO 'The current timestamp is: %', result_timestamp;
END $$;

--step4: 清理环境 expect: 成功
DROP PROCEDURE IF EXISTS p_alter_procedure_0044;