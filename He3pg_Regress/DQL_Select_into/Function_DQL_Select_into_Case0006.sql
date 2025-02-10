-- @testpoint: Regress, Function, DQL_Select_into, 不合法的 SELECT ... INTO 用法
-- @owner: sunhuiying 
--step1：尝试在 DECLARE CURSOR 中使用 SELECT INTO；expect：失败
DECLARE foo CURSOR FOR SELECT 1 INTO b;
-- expect：报错
-- ERROR:  SELECT ... INTO is not allowed here

--step2：尝试在 COPY 中使用 SELECT INTO；expect：失败
COPY (SELECT 1 INTO frak UNION SELECT 2) TO 'blob';
-- expect：报错
-- ERROR:  COPY (SELECT INTO) is not supported

--step3：尝试在 SELECT ... FROM 中使用 SELECT INTO；expect：失败
SELECT * FROM (SELECT 1 INTO f) bar;
-- expect：报错
-- ERROR:  SELECT ... INTO is not allowed here

--step4：尝试在 CREATE VIEW 中使用 SELECT INTO；expect：失败
CREATE VIEW foo AS SELECT 1 INTO b;
-- expect：报错
-- ERROR:  views must not contain SELECT INTO

--step5：尝试在 INSERT INTO 中使用 SELECT INTO；expect：失败
INSERT INTO b SELECT 1 INTO f;
-- expect：报错
-- ERROR:  SELECT ... INTO is not allowed here