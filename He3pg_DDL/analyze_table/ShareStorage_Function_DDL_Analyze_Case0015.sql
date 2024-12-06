-- @testpoint: analyze临时表

drop table if exists analyze_007;
create  temporary table analyze_007(id int,name clob,num int) with (segment=on) ;
drop table if exists analyze_007;
