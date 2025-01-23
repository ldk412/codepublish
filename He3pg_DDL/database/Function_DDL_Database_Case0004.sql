-- @owner: huangwei
-- @testpoint: 创建数据库使用指定表空间，合理报错

--step1:清理环境;expect:成功
drop tablespace if exists test_tblspc;

--step2:创建数据库使用指定表空间;expect:he3pg is not support user define tablespace yet
create tablespace test_tblspc LOCATION 'test_tblspc';

--step3:使用表空间创建数据库;expect:tablespace "test_tblspc" does not exist
drop database if exists test_db;
create database test_db with TABLESPACE=test_tblspc;

-- step4:使用表空间创建数据库;expect:tablespace "test_tblspc_not_exist" does not exist
create database test_db1 with TABLESPACE=test_tblspc_not_exist;

--step4:清理环境;expect:成功
drop database if exists test_db;
drop tablespace if exists test_tblspc;
