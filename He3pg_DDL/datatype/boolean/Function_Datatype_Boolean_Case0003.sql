-- @owner chenyingrui
-- @testpoint: 插入有效值--有效真值--数字类

DROP TABLE IF EXISTS type_boolean03;
CREATE TABLE type_boolean03 (datev boolean);

--有效真值
insert into type_boolean03 values ('1');
insert into type_boolean03 values ((1)::BOOLEAN);
insert into type_boolean03 values ((-1)::BOOLEAN);


select * from type_boolean03;
drop table type_boolean03;
