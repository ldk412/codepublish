

-- @testpoint: 存储过程使用游标，合理报错
-- @owner: fanfada

--step1:建表;expect:成功
DROP TABLE IF EXISTS T_ABORT_057;
CREATE TABLE  T_ABORT_057(id int,num numeric ,ctime date);

--step2:存储过程中使用游标;expect:失败
CREATE OR REPLACE PROCEDURE PROC_ABORT_057(str boolean) IS
cursor1 sys_refcursor;
BEGIN
    FOR i IN 1..5
    loop
        INSERT INTO T_ABORT_057 VALUES(i,12.5+i,add_months(to_date('2018-10-12 14:59:59'), i));
        if i % 2 = 0 THEN
            COMMIT;
        ELSE
            ABORT;
        END if;
    END loop;
    OPEN cursor1 FOR SELECT * FROM T_ABORT_057 ORDER BY id ,num;
END;
/
CALL PROC_ABORT_057(true);
SELECT * FROM T_ABORT_057;

--step3:环境清理;expect:成功
DROP PROCEDURE PROC_ABORT_057(boolean);
DROP TABLE T_ABORT_057;
