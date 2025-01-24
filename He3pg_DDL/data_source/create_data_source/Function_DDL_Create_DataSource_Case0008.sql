-- @owner: lvweijie
-- @testpoint: 创建一个类似 Data Source 的对象,含 TYPE, VERSION, OPTIONS

-- 创建外部数据包装器
DROP FOREIGN DATA WRAPPER IF EXISTS my_fdw CASCADE;
CREATE FOREIGN DATA WRAPPER my_fdw;

-- 创建外部服务器，模拟设置相关选项
DROP SERVER IF EXISTS ds_test8 CASCADE;
CREATE SERVER ds_test8
FOREIGN DATA WRAPPER my_fdw
OPTIONS (type 'unknown', version '11.2.3', dsn 'openGauss', username 'dp', password 'Xiaxia@123', encoding '');
-- 删除外部服务器和外部数据包装器
DROP SERVER ds_test8 CASCADE;
DROP FOREIGN DATA WRAPPER my_fdw;