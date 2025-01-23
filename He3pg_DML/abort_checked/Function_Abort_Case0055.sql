

-- @testpoint: 存储过程使用case...when，合理报错
-- @owner: fanfada

--step1:建表;expect:成功
DROP TABLE IF EXISTS T_ABORT_055;
CREATE TABLE T_ABORT_055(ID INT);

--step2:存储过程使用case...when;expect:失败
CREATE OR REPLACE PROCEDURE PROC_ABORT_055(p3 IN INT)
AS
BEGIN
    CASE
    WHEN  p3 % 2 = 1  THEN INSERT INTO T_ABORT_055 VALUES(p3);
        COMMIT;
    ELSE  INSERT INTO T_ABORT_055 VALUES(p3);
        ABORT;
    END CASE;
END;
/
CALL PROC_ABORT_055(10);
SELECT * FROM  T_ABORT_055;

--step3:环境清理;expect:成功
DROP PROCEDURE PROC_ABORT_055(INT);
DROP TABLE T_ABORT_055;
