-- @owner chenyingrui
-- @testpoint: 插入其他无效类型-字符串，合理报错ERROR: invalid input syntax for type numeric: "test"

drop table if exists dec_07;
CREATE  TABLE dec_07 (id DEC(4,2));
insert into dec_07 values ('test');
select * from dec_07;
drop table dec_07;