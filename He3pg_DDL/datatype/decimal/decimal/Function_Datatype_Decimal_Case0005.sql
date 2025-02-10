-- @owner chenyingrui
-- @testpoint: 插入字符串类型,合理报错

drop table if exists decimal_05;
create table decimal_05 (name decimal);
insert into decimal_05 values ('abc');
insert into decimal_05 values ('1235ss4563');
insert into decimal_05 values ('abc456');
drop table decimal_05;


