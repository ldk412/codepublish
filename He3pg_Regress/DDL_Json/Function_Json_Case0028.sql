-- @testpoint: Regress, Function, Json
-- @owner: zhangtao 

--构造空对象，成功
SELECT json_object('{}');

--构造空对象，成功
SELECT json_object('{}', '{}');