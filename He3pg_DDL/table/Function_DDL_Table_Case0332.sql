-- @testpoint: 创建ASTORE表时指定INIT_TD参数,合理报错
-- @owner: jikang

--step1:创建astore表时指定init_td参数 expect:合理报错
drop table if exists t_ddl_create_table_0332;
create table t_ddl_create_table_0332(id numeric(20) not null,varchar2_1 varchar(40),varchar_2 varchar(40),char_3 char(1),nchar_5 nchar(64),nvarchar2_6 varchar(1280),
                                     number_7 numeric(10,5),int_8 integer,decimal_9 numeric(10,5),
                                     smallint_12 numeric,real_14 float(53),
                                     BD_18 float,date_P_19 date ,TS_20 timestamp(6),TSTZ_21 timestamp with time zone,
                                     primary key (id)) with(init_td=10);
