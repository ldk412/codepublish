

-- @testpoint: 自定义函数中使用commit/abort，合理报错
-- @owner: fanfada

--step1:建表;expect:成功
DROP TABLE IF EXISTS T_ABORT_061;
CREATE TABLE T_ABORT_061(ID INT);
INSERT INTO T_ABORT_061 VALUES (500);

--step2:自定义函数中使用commit/abort;expect:失败
CREATE OR REPLACE FUNCTION FUN_ABORT_061_01()
    RETURNS INT
    LANGUAGE plpgsql
AS
$$
BEGIN
    -- 插入一条记录
    INSERT INTO T_ABORT_061 VALUES (1000);

    -- PostgreSQL 中不能使用 COMMIT，存储过程内的事务会自动处理
    -- 如果需要手动控制事务，必须在外部进行管理

    -- 返回值
    RETURN 1;
END;
$$;
/
CALL  FUN_ABORT_061_01();

-- 创建函数 FUN_ABORT_061_02
CREATE OR REPLACE FUNCTION FUN_ABORT_061_02()
    RETURNS INT
    LANGUAGE plpgsql
AS
$$
BEGIN
    -- 删除表 T_ABORT_061 中的所有数据
    DELETE FROM T_ABORT_061;

    -- 使用 RAISE EXCEPTION 来模拟事务回滚
    RAISE EXCEPTION 'Simulating a rollback after DELETE operation';

    -- 此语句永远不会被执行，因为异常会导致事务回滚
    RETURN 1;
END;
$$;
/
CALL FUN_ABORT_061_02();

--step3:环境清理;expect:成功
DROP FUNCTION FUN_ABORT_061_01();
DROP FUNCTION FUN_ABORT_061_02();
DROP TABLE T_ABORT_061;
