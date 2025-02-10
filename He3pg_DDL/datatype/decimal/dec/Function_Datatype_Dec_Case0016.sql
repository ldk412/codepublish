-- @owner chenyingrui
-- @testpoint: 插入其他无效类型-boolean，合理报错ERROR: column "id" is of type numeric but expression is of type boolean

drop table if exists dec_17;
CREATE  TABLE dec_17 (id DEC(4,2));
insert into dec_17 values (TRUE);
select * from dec_17;
drop table dec_17;