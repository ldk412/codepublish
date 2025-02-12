-- @testpoint: Regress, Function, Procedure_Fast_Default
-- @owner: huangwei
-- UPDATE 语句测试，预期成功
UPDATE T SET c_text = '"' || c_text || '"'  WHERE pk < 10;
SELECT * FROM T WHERE c_text LIKE '"%"' ORDER BY PK;
SELECT comp();