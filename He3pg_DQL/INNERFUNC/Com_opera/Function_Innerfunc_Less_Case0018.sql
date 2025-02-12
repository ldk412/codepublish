-- @owner: yuchen
-- @testpoint: 比较操作符<,比较类型:text
drop table if exists ts_zhparser;
CREATE TABLE ts_zhparser(mon text, mon1 text);
INSERT INTO ts_zhparser VALUES(encode('01010', 'hex')::text, encode('010101', 'hex')::text);
select * from ts_zhparser where mon < mon1;
drop table if exists ts_zhparser;
