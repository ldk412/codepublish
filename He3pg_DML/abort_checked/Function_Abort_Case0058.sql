

-- @testpoint: 存储过程for循环，合理报错
-- @owner: fanfada

--step1:建表;expect:成功
DROP TABLE IF EXISTS T_ABORT_058;
CREATE TABLE T_ABORT_058(A INT);

--step2:存储过程中for循环;expect:失败
CREATE OR REPLACE PROCEDURE PROC_ABORT_058()
IS
BEGIN
    FOR i IN 0..9 loop
        INSERT INTO T_ABORT_058 (a) VALUES (i);
        IF i % 2 = 0 THEN
            COMMIT;
        ELSE
            ABORT;
        END IF;
    END loop;
END;
/
CALL PROC_ABORT_058();
SELECT * FROM T_ABORT_058;


--step3:环境清理;expect:成功
DROP PROCEDURE PROC_ABORT_058();
DROP TABLE IF EXISTS T_ABORT_058;
