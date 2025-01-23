-- @testpoint: 更新数据后回滚
-- @owner: fanfada

--step1：创建表；expect：成功
DROP TABLE if exists T_ABORT_022 CASCADE;
CREATE TABLE T_ABORT_022
(
   stuno     int,
   classno   int
);
--step2：插入数据；expect: 成功
INSERT INTO T_ABORT_022 VALUES(1,1);
INSERT INTO T_ABORT_022 VALUES(2,2);
INSERT INTO T_ABORT_022 VALUES(3,3);
SELECT * FROM T_ABORT_022;
--step3：开始事务；expect：成功
START TRANSACTION;
--step4：直接更新记录的值; expect:成功
UPDATE T_ABORT_022 SET classno = classno*2;
SELECT * FROM T_ABORT_022;
--step5：回滚事务；expect：成功
rollback;
SELECT * FROM T_ABORT_022;
--step6：清理环境；expect：成功
DROP TABLE T_ABORT_022 CASCADE;
