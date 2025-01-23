-- @testpoint: 自定义函数中调用包含commit/rollback存储过程，合理报错
-- @owner: fanfada

--step1:建表;expect:成功
DROP TABLE IF EXISTS T_ABORT_062;
CREATE TABLE T_ABORT_062 (ID INT);
INSERT INTO T_ABORT_062 SELECT * FROM generate_series(1, 10);

--step2:自定义函数中调用包含commit/rollback存储过程;expect:失败
CREATE OR REPLACE PROCEDURE PROC_ABORT_062()
    LANGUAGE plpgsql
AS
$$
BEGIN
    -- 第一次插入并提交
    INSERT INTO T_ABORT_062 (ID) VALUES (1000);
    COMMIT;

    -- 第二次插入并回滚，期望操作失败
    INSERT INTO T_ABORT_062 (ID) VALUES (1000);
    ROLLBACK;

    -- 删除插入的数据，并提交
    DELETE FROM T_ABORT_062 WHERE ID = 1000;
    COMMIT;
END;
$$;
/

-- 创建函数 FUN_ABORT_062，调用存储过程并返回整数值
CREATE OR REPLACE FUNCTION FUN_ABORT_062()
    RETURNS INT
    LANGUAGE plpgsql
AS
$$
BEGIN
    -- 调用存储过程
    PERFORM PROC_ABORT_062();

    -- 返回 1
    RETURN 1;
END;
$$;
/

CALL PROC_ABORT_062();

--step3:环境清理;expect:成功
DROP FUNCTION FUN_ABORT_062();
DROP PROCEDURE PROC_ABORT_062();
DROP TABLE T_ABORT_062;
