-- @owner: huangwei
-- @testpoint: 删除数据库,合理报错

--step1:删除数据库test0010;expect:成功
create database test0010;
drop database test0010;

--step2:再次删除数据库test0010;expect:database "test0010" does not exist
drop database test0010;

--step3:使用if exist再次删除数据库test0010;expect:成功
drop database if exists test0010;

--step4:删除数据库postgres;expect:database "postgres" is being accessed by other users
drop database postgres;

--step5:删除模板数据库TEMPLATE0;expect:cannot drop a template database
drop database TEMPLATE0;

--step5:删除模板数据库TEMPLATE1;expect:cannot drop a template database
drop database TEMPLATE1;

--step6:创建数据库;expect:成功
create database test0010;

--step:7开启transaction删除数据库;expect:DROP DATABASE cannot run inside a transaction block
start transaction;
drop database if exists test0010;
end;

--step8:清理环境;expect:成功
drop database if exists test0010;

