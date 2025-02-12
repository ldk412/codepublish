-- @testpoint: Regress, Function, DDL_rowtypes
-- @owner:jiamin
--创建表
DROP TABLE if exists compositetable;
CREATE TABLE compositetable(a text, b text);
INSERT INTO compositetable(a, b) VALUES('fa', 'fb');
-- 测试复合类型字段的访问，成功
SELECT (NULL::compositetable).a;
-- 删除测试表
DROP TABLE compositetable;