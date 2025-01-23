-- @testpoint: 存储过程加入异常处理，异常场合(插入已存在数据,主键约束列)
-- @owner: fanfada

--step1:建表;expect:成功
DROP TABLE IF EXISTS T_ABORT_054;
CREATE TABLE T_ABORT_054(ID INT PRIMARY KEY);

-- 创建存储过程并加入异常处理，异常场合下抛出异常信息
CREATE OR REPLACE PROCEDURE T_ABORT_054()
    LANGUAGE plpgsql AS
$$
BEGIN
    -- 插入数据
    INSERT INTO T_ABORT_054 VALUES(5);

    -- 第二个插入操作
    INSERT INTO T_ABORT_054 VALUES(6);

    -- 模拟错误，强制抛出异常
    RAISE EXCEPTION 'Simulating error'; -- 这里人为抛出异常

EXCEPTION WHEN OTHERS THEN
    -- 捕获异常，输出错误信息
    RAISE NOTICE 'Error state: %', SQLSTATE;
    RAISE NOTICE 'Error message: %', SQLERRM;

    -- 回滚事务
    ROLLBACK;

END;
$$;
/
CALL T_ABORT_054();
SELECT * FROM T_ABORT_054;

--step3:环境清理;expect:成功
DROP PROCEDURE T_ABORT_054();
DROP TABLE T_ABORT_054;
