-- @testpoint: 存储过程加入异常处理，异常场合加入rollback(异常处理后插入数据回滚)
-- @owner: fanfada

--step1:建表;expect:成功
DROP TABLE IF EXISTS T_ABORT_052;
CREATE TABLE T_ABORT_052(ID INT PRIMARY KEY);

-- 创建存储过程并加入异常处理，异常情况下回滚事务
CREATE OR REPLACE PROCEDURE PROC_ABORT_052()
    LANGUAGE plpgsql AS
$$
BEGIN
    -- 执行插入操作
    INSERT INTO T_ABORT_052 VALUES(5);

    -- PostgreSQL 自动管理事务，因此不需要显式 COMMIT
    -- 执行第二个插入操作
    INSERT INTO T_ABORT_052 VALUES(5);

    -- 模拟错误，强制抛出异常
    RAISE EXCEPTION 'Simulating error';  -- 此处抛出异常，会导致回滚
EXCEPTION WHEN OTHERS THEN
    -- 捕获异常并输出错误信息
    RAISE INFO 'Error state: %', SQLSTATE;
    RAISE INFO 'Error message: %', SQLERRM;

    -- 执行回滚
    ROLLBACK;

    -- 在发生异常时插入一个记录表示错误
    INSERT INTO T_ABORT_052 VALUES(6);
END;
$$;
/
CALL PROC_ABORT_052();
SELECT * FROM T_ABORT_052;

--step3:环境清理;expect:成功
DROP PROCEDURE PROC_ABORT_052();
DROP TABLE T_ABORT_052;
