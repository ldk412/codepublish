-- @owner: fanfada
-- @testpoint:''的测试，合理报错
select coalesce('',1,null,2);
