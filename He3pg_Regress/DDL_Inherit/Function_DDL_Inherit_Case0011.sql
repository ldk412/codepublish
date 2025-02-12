-- @testpoint: Regress, Function, DDL_Inherit
-- @owner: lijing3 
--11：验证继承表的列类型修改
insert into d values('test','one','two','three');
alter table a alter column aa type integer using bit_length(aa);
select * from d;