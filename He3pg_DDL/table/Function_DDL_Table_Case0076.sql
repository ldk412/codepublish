
-- @testpoint: 创建表设置(列级)外键，外键不支持，合理报错
-- @owner: jikang

DROP TABLE IF EXISTS tab_11;
drop table if exists tb1;
create table tb1(id int primary key );
CREATE TABLE tab_11
(id                     int ,
 use_filename              VARCHAR(20) ,
 filename                  VARCHAR(255),
 text                       VARCHAR(2000),
    foreign key (id) references tb1(id)
 );

drop table if exists tab_11;
