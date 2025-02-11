-- @testpoint: Regress, Function, DDL_Create_Type
-- @owner: lidiankun

--测试用例19: 测试自定义类型的发送和接收函数。预期结果：失败
--Step1: 创建自定义类型
CREATE TYPE custom_type AS (value INT);

--Step2: 创建发送和接收函数
CREATE FUNCTION custom_type_send(custom_type) RETURNS bytea AS 'int4send' LANGUAGE internal STRICT IMMUTABLE;
CREATE FUNCTION custom_type_recv(internal) RETURNS custom_type AS 'int4recv' LANGUAGE internal STRICT IMMUTABLE;

--Step3: 设置发送和接收函数
ALTER TYPE custom_type SET (send = custom_type_send, recv = custom_type_recv);--预期失败



