
-- @owner yuchen

-- @testpoint:  将用户或者角色的权限授权给其他用户或角色。

--expect:成功
drop user if exists manager;
CREATE ROLE manager PASSWORD 'Bigdata@123';

--expect:成功
drop table if exists t1;
create table t1(id int ,name char(255),age int ,city varchar (255));

--expect:成功
CREATE USER user_0002 PASSWORD 'Bigdata@123';
GRANT ALL PRIVILEGES ON t1 TO user_002;
GRANT user_002 TO manager WITH ADMIN OPTION;

--expect:成功
drop user  manager;
drop user  user_0002;