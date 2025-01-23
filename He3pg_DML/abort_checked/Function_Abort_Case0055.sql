-- @testpoint: 存储过程使用case...when
-- @owner: fanfada

--step1:建表;expect:成功
DROP TABLE IF EXISTS T_ABORT_055;
CREATE TABLE T_ABORT_055(ID INT);

-- 创建存储过程并使用 IF ... ELSE 语句控制逻辑
CREATE OR REPLACE PROCEDURE PROC_ABORT_055(p3 INT)
    LANGUAGE plpgsql AS
$$
BEGIN
    IF p3 % 2 = 1 THEN
        -- 当 p3 为奇数时插入数据并提交
        INSERT INTO T_ABORT_055 VALUES(p3);
        COMMIT;  -- 提交事务
    ELSE
        -- 当 p3 为偶数时插入数据并回滚
        INSERT INTO T_ABORT_055 VALUES(p3);
        ROLLBACK;  -- 回滚事务
    END IF;
END;
$$;
/
CALL PROC_ABORT_055(10);
SELECT * FROM  T_ABORT_055;

--step3:环境清理;expect:成功
DROP PROCEDURE PROC_ABORT_055(INT);
DROP TABLE T_ABORT_055;
