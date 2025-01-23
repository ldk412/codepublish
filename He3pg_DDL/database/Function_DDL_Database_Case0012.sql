-- @owner: huangwei
-- @testpoint: 创建重名数据库，合理报错

--step1:创建数据库test;expect:成功
drop database if exists test;
create database test with ENCODING 'UTF8' LC_COLLATE='zh_CN.UTF-8' LC_CTYPE = 'zh_CN.UTF-8' CONNECTION LIMIT=2;

--step2:创建重名数据库test;expect:合理报错
create database test with ENCODING 'UTF8' LC_COLLATE='zh_CN.UTF-8' LC_CTYPE = 'zh_CN.UTF-8' CONNECTION LIMIT=2;

--step3:清理环境;expect:成功
drop database if exists test;
