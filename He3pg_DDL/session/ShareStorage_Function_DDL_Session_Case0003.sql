-- @owner: linruichao
-- @testpoint: 设置所属的模式

drop schema if exists dm;
CREATE SCHEMA dm;
SET search_path TO dm;
SET search_path TO public;
drop schema dm;