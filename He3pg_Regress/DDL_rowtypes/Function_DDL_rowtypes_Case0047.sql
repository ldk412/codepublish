-- @testpoint: Regress, Function, DDL_rowtypes
-- @owner:jiamin
--创建表
drop table if exists  compositetable;
CREATE TABLE compositetable(a text, b text);
INSERT INTO compositetable(a, b) VALUES('fa', 'fb');

-- 测试复合类型字段的访问，成功
SELECT (d) FROM (SELECT compositetable AS d FROM compositetable) s;

--     清理资源
drop table if exists  compositetable;
