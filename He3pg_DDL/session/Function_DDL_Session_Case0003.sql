-- @owner: linruichao
-- @testpoint: 设置当前会话的默认模式

drop schema if exists dm;
CREATE SCHEMA dm;
SET search_path TO dm;
SET search_path TO public;
drop schema dm;