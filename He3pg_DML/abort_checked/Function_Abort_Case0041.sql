-- @testpoint: 创建数据库后回滚,合理报错
-- @owner: fanfada

--step1：初始化环境；expect：成功
DROP DATABASE IF EXISTS DB_ABORT_041;
--step2：开始事务；expect：成功
START TRANSACTION;
--step3：创建数据库；expect：失败
CREATE DATABASE DB_ABORT_041 OWNER U_ABORT_041 TEMPLATE template0;
--step4：回滚事务；expect：成功
rollback;
--step5：清理环境；expect：成功
DROP DATABASE IF EXISTS DB_ABORT_041;
