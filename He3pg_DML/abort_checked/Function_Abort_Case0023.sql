-- @testpoint: 删除表数据后回滚
-- @owner: fanfada

--step1：创建表；expect：成功
DROP TABLE if exists T_ABORT_023 CASCADE;
CREATE TABLE T_ABORT_023
(
   stuno     int,
   classno   int
);
--step2：插入数据；expect: 成功
INSERT INTO T_ABORT_023 VALUES(1,1);
INSERT INTO T_ABORT_023 VALUES(2,2);
INSERT INTO T_ABORT_023 VALUES(3,3);
SELECT * FROM T_ABORT_023;
--step3：开始事务；expect：成功
START TRANSACTION;
--step4：删除表数据; expect:成功
DELETE FROM  T_ABORT_023 WHERE CLASSNO = 3;
SELECT * FROM T_ABORT_023;
DELETE FROM T_ABORT_023 ;
SELECT * FROM T_ABORT_023;
--step5：回滚事务；expect：成功
rollback;
SELECT * FROM T_ABORT_023;
--step6：清理环境；expect：成功
DROP TABLE T_ABORT_023 CASCADE;
