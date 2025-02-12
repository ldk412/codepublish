-- @owner: yuchen
-- @testpoint: 比较操作符<,比较类型:bytea
drop table if exists ts_zhparser;
CREATE TABLE ts_zhparser(mon bytea, mon1 bytea);
INSERT INTO ts_zhparser VALUES('DEADBEE', 'DEADBEEF');
select * from ts_zhparser where mon < mon1;
drop table if exists ts_zhparser;