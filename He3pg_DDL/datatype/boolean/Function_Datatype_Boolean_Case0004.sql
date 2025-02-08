-- @owner chenyingrui
-- @testpoint: 插入有效值--有效假值false

DROP TABLE IF EXISTS type_boolean04;
CREATE TABLE type_boolean04 (datev boolean);

--有效假值
insert into type_boolean04 values (false);
insert into type_boolean04 values ('false');
insert into type_boolean04 values (FALSE);
insert into type_boolean04 values ('FALSE');

select * from type_boolean04;
drop table type_boolean04;
