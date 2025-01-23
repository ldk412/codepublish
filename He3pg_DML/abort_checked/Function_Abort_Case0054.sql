

-- @testpoint: 存储过程加入异常处理，异常场合(插入已存在数据,主键约束列)
-- @owner: fanfada

--step1:建表;expect:成功
DROP TABLE IF EXISTS T_ABORT_054;
CREATE TABLE T_ABORT_054(ID INT PRIMARY KEY);

--step2:存储过程加入异常处理，异常场合;expect:抛出异常信息
CREATE OR REPLACE PROCEDURE T_ABORT_054
AS
BEGIN
    INSERT INTO T_ABORT_054 VALUES(5);
    COMMIT;
    INSERT INTO T_ABORT_054 VALUES(6);
    ABORT;
EXCEPTION WHEN OTHERS THEN
     RAISE INFO 'error state:%',SQLSTATE;
    RAISE INFO 'error msg:%',SQLERRM;
END;
/
CALL T_ABORT_054();
SELECT * FROM T_ABORT_054;

--step3:环境清理;expect:成功
DROP PROCEDURE T_ABORT_054();
DROP TABLE T_ABORT_054;
