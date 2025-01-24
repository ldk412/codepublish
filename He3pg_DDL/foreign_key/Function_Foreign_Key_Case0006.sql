-- @owner: linruichao
-- @testpoint: 测试外键表对列存表的支持情况，合理报错

drop table if exists student;
drop table if exists teacher_column;
create table teacher_column
(
    t_id int primary key,
    t_name varchar not null
);
create table student
(
    s_id int,
    s_name varchar not null,
    t_id int references teacher_column on update cascade on delete set null
);
drop table if exists student;
drop table if exists teacher_column;
