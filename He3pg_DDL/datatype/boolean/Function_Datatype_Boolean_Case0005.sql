-- @owner chenyingrui
-- @testpoint: 插入有效值--非false的有效假值--字符类

DROP TABLE IF EXISTS type_boolean05;
CREATE TABLE type_boolean05 (datev boolean);

--有效假值
insert into type_boolean05 values ('f');
insert into type_boolean05 values ('n');
insert into type_boolean05 values ('no');

select * from type_boolean05;
drop table type_boolean05;
