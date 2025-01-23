
-- @owner yuchen

-- @testpoint: 回收权限

--创建表
drop table if exists comm_test;
create table comm_test(id int);

drop user if exists manager;
CREATE ROLE manager PASSWORD 'Bigdata@123';
drop user if exists user1_0016;

--expect:成功
CREATE USER user1_0016 PASSWORD 'Bigdata@123';
GRANT ALL PRIVILEGES on comm_test TO user1_0016;
GRANT user1_0016 TO manager WITH ADMIN OPTION;
--expect:成功
REVOKE ADMIN OPTION FOR user1_0016 FROM manager;
--expect:成功
REVOKE ALL PRIVILEGES ON TABLE comm_test from user1_0016;
drop tablespace if exists comm_test;
drop user  user1_0016;
drop user  manager;
