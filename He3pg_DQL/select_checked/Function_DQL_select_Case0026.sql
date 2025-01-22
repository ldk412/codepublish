-- @owner: qumin20145
-- @date: 2020-06-15
-- @testpoint: DQL语法，结合SELECT... group by排序

drop table if exists sc;
create table sc(sno varchar(10),cno varchar(10),score numeric(4,2),constraint pk_sc primary key (sno,cno));

insert into sc values ('s001','c001',78.9);
insert into sc values ('s002','c001',80.9);
insert into sc values ('s003','c001',81.9);
insert into sc values ('s004','c001',60.9);
insert into sc values ('s001','c002',82.9);
insert into sc values ('s002','c002',72.9);
insert into sc values ('s003','c002',81.9);
insert into sc values ('s001','c003',59);

select cno,max(score),min(score) from sc group by cno order by 1;

drop table sc;