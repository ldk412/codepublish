-- @testpoint: Regress, Function, DQL_Select_into, 不合法的 SELECT ... INTO 用法
-- @owner: sunhuiying 
--step1：尝试在 DECLARE CURSOR 中使用 SELECT INTO；expect：失败
DECLARE foo CURSOR FOR SELECT 1 INTO b;
-- expect：报错
-- ERROR:  SELECT ... INTO is not allowed here

