-- @testpoint: 建临时表char类型，默认值长度设置1024左右
drop table if exists tbl_06;
create temporary table tbl_06(
c_varchar char(1025) not null default lpad('asdf',1023,'yes')) with (segment=on) ;
drop table if exists tbl_06;
