-- @testpoint: Regress, Function, Json
-- @owner: zhangtao 


--构造单层对象，成功
SELECT json_object('{a,1,b,2,3,NULL,"d e f","a b c"}');