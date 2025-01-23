-- @testpoint: 带有运行时配置变量的本地设置的存储过程不支持commit/rollback,部分测试点合理报错
-- @owner: fanfada

--step1:建表;expect:成功
DROP TABLE IF EXISTS T_ABORT_063;
CREATE TABLE T_ABORT_063 (ID INT);

--step2:自定义函数中调用包含commit/abort存储过程;expect:失败
-- 创建或替换存储过程 PROC_ABORT_063_01
CREATE OR REPLACE PROCEDURE PROC_ABORT_063_01()
    LANGUAGE plpgsql
AS
$$
BEGIN
    -- 设置 work_mem
    SET work_mem = '555MB';

    -- 执行插入操作
    INSERT INTO T_ABORT_063 VALUES (1000);

    -- 提交事务
    COMMIT;
END;
$$;

/
-- 创建或替换存储过程 PROC_ABORT_063_02
CREATE OR REPLACE PROCEDURE PROC_ABORT_063_02()
    LANGUAGE plpgsql
AS
$$
BEGIN
    -- 设置 work_mem
    SET work_mem = '555MB';

    -- 执行插入操作
    INSERT INTO T_ABORT_063 VALUES (1000);

    -- 回滚事务
    ROLLBACK;
END;
$$;
/
CALL PROC_ABORT_063_02();

--step3:环境清理;expect:成功
DROP PROCEDURE PROC_ABORT_063_01();
DROP PROCEDURE PROC_ABORT_063_02();
DROP TABLE T_ABORT_063;
