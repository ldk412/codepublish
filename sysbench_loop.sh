#!/bin/bash    

he3port=$1 
iterations=$2
  
# 数据库连接参数，根据你的环境修改  
he3host="100.74.94.2"   
he3user="postgres"  
he3pa="HeSPW@2042"  
database="sysbench" 
tablesize=4000000
tables=4
threads=100
time=300
  
# 清理数据的函数  
cleanup_data() {  
    echo "Dropping tables..."  
    sysbench --db-driver=pgsql --pgsql-host=$he3host --pgsql-user=$he3user --pgsql-password=$he3pa --pgsql-db=$database \
	--events=0 --report-interval=10 --db-ps-mode=disable --pgsql-port=$he3port --threads=$threads --table-size=$tablesize \
	--tables=$tables --time=$time  oltp_read_write cleanup  
}  

# 执行sysbench的导入函数 
execute_sysbench_prepare() {  
    echo "Executing sysbench prepare..."  
    sysbench --db-driver=pgsql --pgsql-host=$he3host --pgsql-user=$he3user --pgsql-password=$he3pa --pgsql-db=$database \
	--events=0 --report-interval=10 --db-ps-mode=disable --pgsql-port=$he3port --threads=$threads --table-size=$tablesize \
	--tables=$tables --time=$time  oltp_read_write prepare 
}  

# 执行sysbench的导入函数 
execute_sysbench_run() {  
    echo "Executing sysbench oltp_read_write run..."  
    sysbench --db-driver=pgsql --pgsql-host=$he3host --pgsql-user=$he3user --pgsql-password=$he3pa --pgsql-db=$database \
	--events=0 --report-interval=10 --db-ps-mode=disable --pgsql-port=$he3port --threads=$threads --table-size=$tablesize \
	--tables=$tables --time=$time  oltp_write_only run 
}

# 主循环  
for ((i=1; i<=$iterations; i++)); do  
    cleanup_data  
    execute_sysbench_prepare 
	execute_sysbench_run
    echo "Iteration $i completed."  
done  
  
echo "All iterations completed."
