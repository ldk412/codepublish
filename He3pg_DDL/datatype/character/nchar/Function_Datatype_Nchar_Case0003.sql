-- @owner: fanfada
-- @testpoint: 字节长度设定为负数，合理报错

drop table if exists test_nchar_03;
create table test_nchar_03 (name nchar(-1));
