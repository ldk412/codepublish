-- @testpoint: Regress, Function, DQL_Select_into, 不合法的 SELECT ... INTO 用法
-- @owner: sunhuiying 


---step：尝试在 INSERT INTO 中使用 SELECT INTO；expect：失败
INSERT INTO b SELECT 1 INTO f;
-- expect：报错
-- ERROR:  SELECT ... INTO is not allowed here