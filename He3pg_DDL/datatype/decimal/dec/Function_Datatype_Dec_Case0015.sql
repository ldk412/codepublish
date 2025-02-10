-- @owner chenyingrui
-- @testpoint: 插入其他无效类型-日期，合理报错ERROR: column "id" is of type numeric but expression is of type date

drop table if exists dec_16;
CREATE  TABLE dec_16 (id DEC(4,2));
insert into dec_16 values (date'2020-02-02');
select * from dec_16;
drop table dec_16;