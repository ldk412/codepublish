-- @testpoint: 事务保存点交互，回滚到savepoint，合理报错
-- @owner: fanfada

--step1:建表;expect:成功
DROP TABLE IF EXISTS T_ABORT_065 CASCADE;
CREATE TABLE T_ABORT_065(a int);

--step2: 开始事务；expect:成功
START TRANSACTION;

--step3:插入数据；expect:成功
INSERT INTO T_ABORT_065 VALUES (1);

--step4:建立保存点；expect:成功
SAVEPOINT savepoint_065;

--step5:插入数据；expect:成功
INSERT INTO T_ABORT_065 VALUES (2);

--step6:回滚保存点；expect:失败
rollback TO SAVEPOINT savepoint_065;
END;

--step7:删除表；expect:成功
DROP TABLE T_ABORT_065;
