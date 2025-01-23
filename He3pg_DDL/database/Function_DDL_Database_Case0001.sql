-- @owner: huangwei
-- @testpoint: 创建数据库指定参数owner及template,合理报错

--step1:创建数据库指定参数owner及template;expect:成功
drop database if exists ts_test;
drop user if exists jim;
CREATE USER jim PASSWORD 'Bigdata@123';
CREATE DATABASE ts_test WITH OWNER = jim;

--step2:创建数据库指定template1;expect:成功
drop database if exists ts_test;
CREATE DATABASE ts_test WITH TEMPLATE=template1;

--step3:创建数据库指定template0;expect:成功
drop database if exists ts_test;
CREATE DATABASE ts_test WITH TEMPLATE=template0;

--step4:清理环境;expect:成功
drop database if exists ts_test;
drop user if exists jim;