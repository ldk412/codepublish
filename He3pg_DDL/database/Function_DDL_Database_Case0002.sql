-- @owner: huangwei
-- @testpoint: 创建数据库指定其字符编码

--step1:创建数据库指定其字符编码;expect:成功
drop database if exists music;
CREATE DATABASE music ENCODING 'UTF-8' template = template0;
drop database if exists test_utf8;
CREATE DATABASE test_utf8 ENCODING 'UTF8' template = template0;
drop database if exists test_ascii;
CREATE DATABASE test_ascii ENCODING 'SQL_ASCII' template = template0;

--step2:清理环境;expect:成功
drop database if exists music;
drop database if exists test_utf8;
drop database if exists test_ascii;