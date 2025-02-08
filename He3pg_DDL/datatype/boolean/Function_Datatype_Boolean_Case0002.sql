-- @owner chenyingrui
-- @testpoint: 插入有效值--非true的有效真值--字符类

DROP TABLE IF EXISTS type_boolean02;
CREATE TABLE type_boolean02 (datev boolean);

--有效真值
insert into type_boolean02 values ('t');
insert into type_boolean02 values ('y');
insert into type_boolean02 values ('yes');

select * from type_boolean02;
drop table type_boolean02;
