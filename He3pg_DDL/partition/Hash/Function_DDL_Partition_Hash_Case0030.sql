-- @testpoint: Hash分区表上以insert方式创建触发器
-- @owner: fanfada

--step1：创建hash分区表、触发表 expect：成功
drop table if exists partition_hash_tab;
create table partition_hash_tab
(
    p_id int
) partition by hash (p_id);
create table p1 partition of partition_hash_tab for values with (modulus 4, remainder 0);
create table p2 partition of partition_hash_tab for values with (modulus 4, remainder 1);
create table p3 partition of partition_hash_tab for values with (modulus 4, remainder 2);
create table p4 partition of partition_hash_tab for values with (modulus 4, remainder 3);

drop table if exists partition_hash_des_tab;
create table partition_hash_des_tab
(
    p_id int
);

--step2：创建触发器函数 expect：成功
create or replace function insert_func() returns TRIGGER as
$$
declare
begin
    insert into partition_hash_des_tab values (1);
    return null;
end
$$ language PLPGSQL;
/

--step3：创建INSERT触发器 expect：成功
create trigger insert_trigger
    before insert
    on partition_hash_tab
    for each row
execute procedure insert_func();
/

--step4：插入数据 expect：成功
insert into partition_hash_tab
values (100);

--step5：查看触发器是否生效 expect：成功
select *
from partition_hash_des_tab;

--step6：清理环境 expect：成功
drop trigger insert_trigger on partition_hash_tab;
drop table if exists partition_hash_tab cascade;
drop table if exists partition_hash_des_tab cascade;
drop function if exists insert_func();
