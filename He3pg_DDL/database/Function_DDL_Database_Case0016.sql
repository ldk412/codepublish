-- @owner: huangwei
-- @testpoint: 在事务中创建修改删除数据库失败,合理报错

--step1:开启事务;expect:成功
START TRANSACTION;

--step2:在事务中创建数据库;expect:CREATE DATABASE cannot run inside a transaction block
create database test_db;

--step3:关闭事务;expect:成功
end;

--step4:不在事务中直接创建数据库;expect:成功
create database test_db;

--step5:再次开启事务修改数据库;expect:成功
START TRANSACTION;
ALTER DATABASE test_db with CONNECTION LIMIT 2;
end;

--step6:再次开启事务删除数据库;expect:DROP DATABASE cannot run inside a transaction block
START TRANSACTION;
drop database test_db;
end;

--step7:清理环境;expect:成功
drop database if exists test_db;