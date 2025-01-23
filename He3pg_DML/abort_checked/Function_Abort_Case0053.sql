-- @testpoint: 存储过程加入异常处理，异常场合(插入已存在数据,主键约束列)
-- @owner: fanfada

--step1:建表;expect:成功
DROP TABLE IF EXISTS T_ABORT_053;
CREATE TABLE T_ABORT_053(ID INT PRIMARY KEY);

--step2:存储过程加入异常处理，异常场合;expect:抛出异常信息
CREATE OR REPLACE PROCEDURE PROC_ABORT_053()
    LANGUAGE plpgsql AS
$$
BEGIN
    -- 执行插入操作
    INSERT INTO T_ABORT_053 VALUES(5);

    -- PostgreSQL 自动管理事务，通常不需要显式 COMMIT
    -- 如果发生异常，事务会回滚

    -- 执行第二个插入操作
    INSERT INTO T_ABORT_053 VALUES(5);

    -- 在 PostgreSQL 中，没有 rollback 语句，因此如果需要回滚事务，可以使用 RAISE EXCEPTION 或 ROLLBACK
    -- 下面这行语句可以用来模拟回滚
    RAISE EXCEPTION 'Simulating an rollback';  -- 强制触发回滚，模拟 rollback
EXCEPTION WHEN OTHERS THEN
    -- 捕获异常信息并输出
    RAISE INFO 'Error state: %', SQLSTATE;
    RAISE INFO 'Error message: %', SQLERRM;

    -- 在发生异常时，还可以执行其他操作，如记录错误
    INSERT INTO T_ABORT_053 VALUES(6);
END;
$$;
/
CALL PROC_ABORT_053();
SELECT * FROM T_ABORT_053;

--step3:环境清理;expect:成功
DROP PROCEDURE PROC_ABORT_053();
DROP TABLE T_ABORT_053;
