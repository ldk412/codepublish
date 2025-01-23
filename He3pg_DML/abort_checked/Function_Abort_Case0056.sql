-- @testpoint: 存储过程使用case...when
-- @owner: fanfada

--step1:建表;expect:成功
DROP TABLE IF EXISTS T_ABORT_056;
CREATE TABLE T_ABORT_056(C_ID INTEGER);

-- 创建存储过程，使用 EXECUTE 动态 SQL
CREATE OR REPLACE PROCEDURE PROC_ABORT_056()
    LANGUAGE plpgsql AS
$$
DECLARE
    SQLSTAT VARCHAR(500);
    V1 INTEGER := 10;
    V2 INTEGER := 20;
    V3 INTEGER := 30;
BEGIN
    SQLSTAT := 'INSERT INTO T_ABORT_056(c_id) VALUES(\$1)';  -- 使用参数化查询

    -- 执行插入操作，使用 V1
    EXECUTE SQLSTAT USING V1;
    COMMIT;  -- 提交事务

    -- 执行插入操作，使用 V2
    EXECUTE SQLSTAT USING V2;
    ROLLBACK;  -- 回滚事务

    -- 执行插入操作，使用 V3
    EXECUTE SQLSTAT USING V3;
    COMMIT;  -- 提交事务
END;
$$;
/
CALL PROC_ABORT_056();
SELECT * FROM T_ABORT_056;

--step3:环境清理;expect:成功
DROP PROCEDURE PROC_ABORT_056();
DROP TABLE T_ABORT_056;
