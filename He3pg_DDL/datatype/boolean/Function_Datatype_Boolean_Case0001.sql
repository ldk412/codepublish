-- @owner chenyingrui
-- @testpoint: 插入有效值--有效真值true

DROP TABLE IF EXISTS type_boolean01;
CREATE TABLE type_boolean01 (datev boolean);

--有效真值
insert into type_boolean01 values (true);
insert into type_boolean01 values ('true');
insert into type_boolean01 values (TRUE);
insert into type_boolean01 values ('TRUE');

select * from type_boolean01;
drop table type_boolean01;