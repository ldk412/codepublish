-- @owner: cr13
-- @date: 2023-04-14
-- @testpoint: 创建ASTORE表时指定INIT_TD参数,合理报错

--step1:创建astore表时指定init_td参数 expect:合理报错
drop table if exists t_ddl_create_table_0332;
create table t_ddl_create_table_0332(id number(20) not null,varchar2_1 varchar2(40),varchar_2 varchar2(40),char_3 char(1),nchar_5 nchar(64),nvarchar2_6 nvarchar2(1280),number_7 number(10,5),int_8 integer,decimal_9 number(10,5),intervalday_10 interval day(2) to second(6),intervalyear_11 interval year(2) to month,smallint_12 number,real_14 float(53),clob_15 clob,blob_16 blob,BD_18 binary_double,date_P_19 date ,TS_20 timestamp(6),TSTZ_21 timestamp with time zone,rawfield_22 raw(20),primary key (id)) with(init_td=10,storage_type=ASTORE);