-- @testpoint: Regress, Function, DQL_Select_into, 不合法的 SELECT ... INTO 用法
-- @owner: sunhuiying 


--step：尝试在 CREATE VIEW 中使用 SELECT INTO；expect：失败
CREATE VIEW foo AS SELECT 1 INTO b;
-- expect：报错
-- ERROR:  views must not contain SELECT INTO