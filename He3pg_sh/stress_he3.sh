#!/bin/sh
#卸载上一次的数据库
pg_ctl -D /home/postgres/cj/he3data/master -l /home/postgres/cj/he3data/master/logfile stop
pg_ctl -D /home/postgres/cj/he3data/ds -l /home/postgres/cj/he3data/ds/logfile stop

#重建
initdb -D /home/postgres/cj/he3data/ds
pg_ctl -D /home/postgres/cj/he3data/ds -l /home/postgres/cj/he3data/ds/logfile start

psql -p 5432
create extension pageinspect;
CREATE ROLE replication login replication encrypted password 'He3@2032';
grant pg_read_all_stats to replication;
exit

pg_ctl -D /home/postgres/cj/he3data/ds -l /home/postgres/cj/he3data/ds/logfile stop

#修改ds配置
cd /home/postgres/cj/he3data/ds
touch standby.signal

echo "listen_addresses = '*'" >> postgresql.conf
echo "logging_collector = on" >> postgresql.conf
echo "port = 5431" >> postgresql.conf
echo "max_connections = 500" >> postgresql.conf
echo "primary_conninfo = 'user=postgres host=127.0.0.1 port=9432 sslmode=disable application_name=pushstandby channel_binding=disable'" >> postgresql.conf

pg_ctl -D /home/postgres/cj/he3data/ds -l /home/postgres/cj/he3data/ds/logfile start

#拉master节点
pg_basebackup -D /home/postgres/cj/he3data/master  -P -v -p 5431 -O -h 127.0.0.1

cd /home/postgres/cj/he3data/master
rm -rf standby.signal
sed -i '/primary_conninfo/d' postgresql.conf
sed -i '/port = 5431/d' postgresql.conf

echo "port = 9432" >> postgresql.conf
echo "checkpoint_timeout = 10min" >> postgresql.conf
echo "log_min_messages = debug3" >> postgresql.conf
echo "autovacuum_naptime = 60min" >> postgresql.conf
echo "shared_preload_libraries = 'he3'" >> postgresql.conf
echo "he3.cleanup_interval = 10" >> postgresql.conf
echo "he3.meta_buffers = 32MB" >> postgresql.conf
echo "he3.max_filecache_size = 100GB" >> postgresql.conf
echo "he3.ds_listen_address = '127.0.0.1'" >> postgresql.conf
echo "he3.ds_port = 50051" >> postgresql.conf
echo "synchronous_standby_names = 'pushstandby'" >> postgresql.conf
echo "synchronous_commit = 'on'" >> postgresql.conf

#启动grpc服务
nohup servergrpc --dbport 5431 &

#启动主节点
pg_ctl start -D /home/postgres/cj/he3data/master

#插入数据
sysbench --db-driver=pgsql --pgsql-host=127.0.0.1 --pgsql-user=postgres --pgsql-password='HeSPW@2042' --pgsql-db=postgres --events=0 --report-interval=10 --db-ps-mode=disable --pgsql-port=9432 --threads=128 --table-size=4000000 --tables=50 --time=600 oltp_read_write prepare

psql -p 5432 -c "select * from pg_stat_replication;"
psql -p 5432 -c "\l+"

#执行压测，并模式切换
nohup  sysbench --db-driver=pgsql --pgsql-host=127.0.0.1 --pgsql-user=postgres --pgsql-password='HeSPW@2042' --pgsql-db=postgres --events=0 --report-interval=10 --db-ps-mode=disable --pgsql-port=9432 --threads=200 --table-size=2000000 --tables=20 --time=600 oltp_read_write run >> sysbench_20gWR.out 2>&1 &
sleep 30
psql -p 5432 -c "create extension he3;"
psql -p 5432 -c "alter system set he3.enable_filecache = on;"
psql -p 5432 -c "select pg_reload_conf();"

