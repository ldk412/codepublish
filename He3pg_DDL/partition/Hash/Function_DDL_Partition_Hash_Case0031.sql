-- @testpoint: hash分区表上以update方式创建触发器
-- @owner: fanfada

--step1：创建hash分区表、触发表 expect：成功
drop table if exists partition_hash_tab;
create table partition_hash_tab(p_id int,p_name varchar)
partition by hash(p_id);
create table p1 partition of partition_hash_tab for values WITH (MODULUS 4, REMAINDER 0);
create table p2 partition of partition_hash_tab for values WITH (MODULUS 4, REMAINDER 1);
create table p3 partition of partition_hash_tab for values WITH (MODULUS 4, REMAINDER 2);
create table p4 partition of partition_hash_tab for values WITH (MODULUS 4, REMAINDER 3);

drop table if exists partition_hash_des_tab;
create table partition_hash_des_tab(p_id int);

--step2：插入数据 expect：成功
do $$
    begin
      for i in 1..20 loop
        insert into partition_hash_tab values(i);
      end loop;
    end;
$$;
/

--step3：创建触发器函数 expect：成功
create or replace function update_func() returns trigger as
$$
declare
begin
    insert into partition_hash_des_tab values (1);
    return null;
end
$$ language plpgsql;
/

--step4：创建update触发器 expect：成功
create trigger update_trigger
           after update on partition_hash_tab
           execute procedure update_func();
/

--step5：update数据 expect：成功
update partition_hash_tab set p_name = 'zhangsan' where p_id=1;

--step6：查看触发器是否生效 expect：成功
select * from partition_hash_des_tab;

--step7：清理环境 expect：成功
drop trigger update_trigger on partition_hash_tab;
drop table if exists partition_hash_tab cascade;
drop table if exists partition_hash_des_tab cascade;
drop function if exists update_func();
