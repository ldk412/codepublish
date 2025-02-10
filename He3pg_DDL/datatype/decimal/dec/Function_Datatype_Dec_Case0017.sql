-- @owner chenyingrui
-- @testpoint: 插入其他无效类型-字符串，合理报错ERROR: column "id" is of type numeric but expression is of type bytea

drop table if exists dec_18;
CREATE  TABLE dec_18 (id DEC(4,2));
insert into dec_18 values (decode('DEADBEEF', 'hex'));
select * from dec_18;
drop table dec_18;