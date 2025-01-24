

-- @testpoint: 修改表，别名不符合标识符命名规范,合理报错
-- @owner: yuchen


--step1:建表;expect:成功
drop table if exists t_update_0028;
create table t_update_0028(id int,name varchar(10));

--step2:插入数据;expect:成功
insert into t_update_0028 values(1,'hello'),(2,'world'),(3,'hello1');

--step3:修改表数据,指定别名由数字开头;expect:合理报错
update t_update_0028 as 1_update01$ set id = 5 where name = 'world';

--step4:修改表数据,别名以()开头,省略as选项;expect:合理报错
update t_update_0028 as ()_update01$ set id = 5 where name = 'world';

--step5:修改表数据，别名以汉字开头，未报错，修改成功
update t_update_0028 as 修改_update01$ set id = 5 where name = 'world';

--step6:清理环境;expect:成功
drop table t_update_0028;
