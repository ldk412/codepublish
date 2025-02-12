-- @testpoint: Regress, Function, DDL_rowtypes
-- @owner:jiamin
--创建表
DROP TABLE if exists compositetable;
CREATE TABLE compositetable(a text, b text);
INSERT INTO compositetable(a, b) VALUES('fa', 'fb');
-- 测试复合类型字段的访问，预期失败
SELECT d.a FROM (SELECT compositetable AS d FROM compositetable) s;
-- ERROR: missing FROM-clause entry for table "d"

-- 删除测试表
DROP TABLE compositetable;