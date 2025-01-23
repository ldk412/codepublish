-- @testpoint: 存储过程带入参出参
-- @owner: fanfada

--step1:建表;expect:成功
DROP TABLE IF EXISTS T_ABORT_060;
CREATE TABLE T_ABORT_060(ID INT, NAME VARCHAR(20));
INSERT INTO T_ABORT_060 VALUES(1,'aaa');
INSERT INTO T_ABORT_060 VALUES(2,'bbb');
INSERT INTO T_ABORT_060 VALUES(3,'ccc');

--step2:存储过程带入参出参;expect:失败
CREATE OR REPLACE PROCEDURE PROC_ABORT_060(P1 INT, OUT P2 VARCHAR)
    LANGUAGE plpgsql
AS
$$
BEGIN
    -- 获取 NAME 并存入输出参数 P2
    SELECT NAME INTO P2 FROM T_ABORT_060 WHERE ID = P1;

    -- 删除与 P2 对应的 NAME 数据
    DELETE FROM T_ABORT_060 WHERE NAME = P2;

    -- 模拟事务回滚行为：抛出异常来模拟回滚
    RAISE EXCEPTION 'Simulating rollback after delete with NAME = %', P2;

    -- 删除 ID 为 2 的记录
    DELETE FROM T_ABORT_060 WHERE ID = 2;

    -- 如果需要显式抛出异常以终止事务并回滚：
    RAISE EXCEPTION 'Ending procedure and rolling back changes';
END;
$$;
/
SELECT * FROM T_ABORT_060;

--step3:环境清理;expect:成功
DROP PROCEDURE PROC_ABORT_060(int);
DROP TABLE T_ABORT_060;
