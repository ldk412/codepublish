-- @testpoint: Regress, Function, DDL_rowtypes
-- @owner:jiamin
--创建表
drop table if exists  compositetable;
CREATE TABLE compositetable(a text, b text);
INSERT INTO compositetable(a, b) VALUES('fa', 'fb');
--     清理资源
drop table if exists  compositetable;