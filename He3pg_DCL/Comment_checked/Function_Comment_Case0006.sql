
-- @owner yuchen

-- @testpoint: 在表空间上添加注释，合理报错

--创建表空间，失败
drop tablespace if exists tablespace_comment;
create tablespace tablespace_comment location 'tablespace/path_1';

--给表空间添加注释信息，失败
comment on tablespace tablespace_comment is '测试表空间注释添加失败';

--在相关系统表中查看注释是否添加成功，成功
select description from pg_shdescription where objoid=(select oid from pg_tablespace where spcname='tablespace_comment');

--清理环境，失败
drop tablespace tablespace_comment;


