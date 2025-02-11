-- @testpoint: Regress, Function, Json
-- @owner: zhangtao 
--用例描述：空键 JSON 对象构造
--正确：空键是允许的
SELECT json_object('{a,b,"","d e f"}','{1,2,3,"a b c"}');