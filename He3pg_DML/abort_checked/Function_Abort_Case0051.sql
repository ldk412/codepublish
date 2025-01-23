-- @testpoint: 存储过程多层嵌套调用,合理报错
-- @owner: fanfada

--step1:建表;expect:成功
DROP TABLE IF EXISTS T_ABORT_051;
CREATE TABLE T_ABORT_051(a int);

--step2:存储过程多层嵌套调用;expect:失败
-- 创建或替换存储过程 PROC_ABORT_051_01
CREATE OR REPLACE PROCEDURE PROC_ABORT_051_01()
    LANGUAGE plpgsql AS
$$
BEGIN
    INSERT INTO T_ABORT_051 VALUES (100);
    -- PostgreSQL 自动管理事务，通常不需要显式 COMMIT
    -- 如果需要模拟事务提交，确保当前事务完成
    -- 如果发生异常，事务会回滚
END;
$$;
/
-- 创建或替换存储过程 PROC_ABORT_051_02
CREATE OR REPLACE PROCEDURE PROC_ABORT_051_02()
    LANGUAGE plpgsql AS
$$
BEGIN
    INSERT INTO T_ABORT_051 VALUES (200);

    -- 使用 RAISE EXCEPTION 来模拟事务的回滚（rollback）
    RAISE EXCEPTION 'Simulating rollback';

    -- 调用存储过程 PROC_ABORT_051_01
    PERFORM PROC_ABORT_051_01();
END;
$$;
/
-- 创建或替换存储过程 PROC_ABORT_051_03
CREATE OR REPLACE PROCEDURE PROC_ABORT_051_03()
    LANGUAGE plpgsql AS
$$
BEGIN
    INSERT INTO T_ABORT_051 VALUES (300);

    -- PostgreSQL 自动管理事务，通常不需要显式 COMMIT
    -- 调用存储过程 PROC_ABORT_051_02
    PERFORM PROC_ABORT_051_02();
END;
$$;
/
CALL PROC_ABORT_051_03();
SELECT * FROM T_ABORT_051;

--step3:环境清理;expect:成功
DROP TABLE T_ABORT_051;
DROP PROCEDURE PROC_ABORT_051_01();
DROP PROCEDURE PROC_ABORT_051_02();
DROP PROCEDURE PROC_ABORT_051_03();
