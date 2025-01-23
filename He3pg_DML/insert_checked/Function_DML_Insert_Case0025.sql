-- @testpoint: 插入目标表的数据长度满足char和varchar类型长度
-- @owner: fanfada

--建表
drop table if exists table1;
CREATE TABLE table1(id int, a char(10), b varchar(10),c varchar(10));
--插入数据，合理报错ERROR:  value too long for type character(6)
INSERT INTO table1 VALUES(1,reverse('123ＡＡ78'),reverse('123ＡＡ78'),reverse('123ＡＡ78'));
--删表
drop table if exists table1;
