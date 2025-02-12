-- @testpoint: Regress, Function, DQL_Select_into, 不合法的 SELECT ... INTO 用法
-- @owner: sunhuiying 


--step：尝试在 COPY 中使用 SELECT INTO；expect：失败
COPY (SELECT 1 INTO frak UNION SELECT 2) TO 'blob';
-- expect：报错
-- ERROR:  COPY (SELECT INTO) is not supported

