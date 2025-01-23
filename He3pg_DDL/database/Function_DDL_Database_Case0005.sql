-- @owner: huangwei
-- @testpoint: 创建数据库测试编码方式与区域匹配规则,合理报错

--step1:创建数据库测试编码方式与区域匹配规则;expect:成功
drop database if exists test;
 --expect:invalid locale name: " ayc_PE"
create database test with ENCODING='SQL_ASCII'  LC_COLLATE = 'ayc_PE' LC_CTYPE =' ayc_PE' TEMPLATE template0;
drop database if exists test;
 --expect:成功
create database test with ENCODING='UTF8'  LC_COLLATE = 'ayc_PE' LC_CTYPE = 'ayc_PE' TEMPLATE template0;
 --expect:database "test" already exists
create database test with ENCODING='ISO_8859_6'  LC_COLLATE = 'C' LC_CTYPE = 'C' TEMPLATE template0;
drop database if exists test;
create database test with ENCODING='LATIN9'  LC_COLLATE = 'POSIX' LC_CTYPE = 'POSIX' TEMPLATE template0;
drop database if exists test;
 --expect:invalid locale name: "UTF8"
create database test with ENCODING='ISO_8859_6'  LC_COLLATE = 'UTF8' LC_CTYPE = 'UTF8';

--step2:清理环境;expect:成功
drop database if exists test;
