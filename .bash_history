docker --version
exit
docker --version
docker pull sequenceiq/hadoop-docker:2.7.0
docker run -it sequenceiq/hadoop-docker:2.7.0 /etc/bootstrap.sh -bash
docker pull bde2020/hadoop-base:2.0.0-hadoop2.7.4-java8
docker run -it bde2020/hadoop-base:2.0.0-hadoop2.7.4-java8 /bin/bash
docker --version
docker pull bde2020/hadoop-base:2.0.0-hadoop2.7.4-java8
docker pull sequenceiq/hadoop-docker:2.7.0
docker pull bde2020/hadoop-namenode:2.0.0-hadoop3.2.1-java8
docker pull bde2020/hadoop-datanode:2.0.0-hadoop3.2.1-java8
docker pull bde2020/hadoop-namenode:2.0.0-hadoop3.2.1-java8
docker run -it   -p 9870:9870 -p 9000:9000   bde2020/hadoop-namenode:2.0.0-hadoop3.2.1-java8 /bin/bash
docker run -it -p 9870:9870 -p 9000:9000 bde2020/hadoop-datanode:2.0.0-hadoop3.2.1-java8 /bin/bash
hdfs dfsadmin -report
docker run -it -p 9870:9870 -p 9000:9000 uhopper/hadoop-namenode:latest /bin/bash
docker run -d --name namenode -p 9870:9870 -p 9000:9000 -e CLUSTER_NAME=test bde2020/hadoop-namenode:2.0.0-hadoop3.2.1-java8
docker run -d --name datanode --link namenode:namenode bde2020/hadoop-datanode:2.0.0-hadoop3.2.1-java8
docker ps
docker exec -it namenode /bin/bash
docker stop funny_dhawan
docker rm funny_dhawan
docker rm -f namenode datanode
docker ps -a
docker exec -it funny_dhawan /bin/bash
exit
hdfs dfs -mkdir -p /user/latihan_mr/input
hdfs dfs -put input.txt /user/latihan_mr/input
# di terminal Ubuntu (host)
cat > input.txt <<'EOF'
Halo dunia halo
Belajar Big Data dengan Spark dan Hadoop
Halo dunia
EOF

# masuk ke container namenode
docker exec -it namenode /bin/bash
nano input.txt
docker ps
docker exec -it mongo mongosh
docker run --name cassandra -d -p 9042:9042 cassandra:latest
docker ps
docker exec -it cassandra cqlsh
docker logs cassandra | tail -n 20
docker exec -it cassandra cqlsh
docker run -d -p 27017:27017 --name mongo mongo:latest
docker ps
docker exec -it mongo mongosh
docker run -d --name namenode -p 9870:9870 -p 9000:9000 -e CLUSTER_NAME=test bde2020/hadoop-namenode:2.0.0-hadoop3.2.1-java8
docker run -d --name datanode --link namenode:namenode bde2020/hadoop-datanode:2.0.0-hadoop3.2.1-java8
docker ps
docker exec -it namenode /bin/bash
docker run -d --name datanode --link namenode:namenode bde2020/hadoop-datanode:2.0.0-hadoop3.2.1-java8
docker ps
docker exec -it namenode /bin/bash
cd /mnt/c/Users/lenovo/Downloads
ls
mkdir BigData
cd BigData
cd /mnt/c/Users/lenovo/Downloads/BigData
echo "halo halo bandung kota kembang bandung" > /tmp/input.txt
hdfs dfs -mkdir -p /user/latihan_mr/input
hdfs dfs -put -f /tmp/input.txt /user/latihan_mr/input/
hadoop jar "$HADOOP_STREAMING"  -files /tmp/mapper.py,/tmp/reducer.py  -input /user/latihan_mr/input  -output /user/latihan_mr/output_mr  -mapper /tmp/mapper.py  -reducer /tmp/reducer.py
hdfs dfs -cat /user/latihan_mr/output_mr/part-00000
docker exec -it namenode bash
docker ps
docker run -d --name namenode   -p 9870:9870 -p 9000:9000   bde2020/hadoop-namenode:2.0.0-hadoop3.2.1-java8
docker run -d --name datanode   --link namenode:namenode   bde2020/hadoop-datanode:2.0.0-hadoop3.2.1-java8
docker ps
docker exec -it namenode bash
docker ps -a
docker rm namenode datanode
docker run -d --name namenode   -p 9870:9870 -p 9000:9000   bde2020/hadoop-namenode:2.0.0-hadoop3.2.1-java8
docker run -d --name datanode   --link namenode:namenode   bde2020/hadoop-datanode:2.0.0-hadoop3.2.1-java8
docker ps
docker exec -it namenode bash
docker logs namenode
docker rm namenode
docker run -d --name namenode   -p 9870:9870 -p 9000:9000   -e CLUSTER_NAME=test   -v hadoop_namenode:/hadoop/dfs/name   bde2020/hadoop-namenode:2.0.0-hadoop3.2.1-java8
docker run -d --name datanode   --link namenode:namenode   -v hadoop_datanode:/hadoop/dfs/data   bde2020/hadoop-datanode:2.0.0-hadoop3.2.1-java8
docker ps
docker exec -it namenode bash
docker ps
docker run -d --name datanode   --link namenode:namenode   bde2020/hadoop-datanode:2.0.0-hadoop3.2.1-java8
docker ps
docker run -d --name datanode   --link namenode:namenode   bde2020/hadoop-datanode:2.0.0-hadoop3.2.1-java8
docker run -d --name datanode   --link namenode:namenode   bde2020/hadoop-datanode:2.0.0-hadoop3.2.1-java8
docker ps
docker run -d --name datanode   --link namenode:namenode   bde2020/hadoop-datanode:2.0.0-hadoop3.2.1-java8
docker ps
docker pull sequenceiq/hadoop-docker:2.7.0
docker run -it sequenceiq/hadoop-docker:2.7.0 /etc/bootstrap.sh -bash
cd /mnt/c/Users/lenovo/Downloads
mkdir BigData
cd BigData
git init
git remote add origin https://github.com/Dijli01/praktikum-bigdata.git
git branch -M main
git add .
git commit -m "Upload hasil praktikum Big Data 1-4"
git push -u origin main
git config --global user.name "Dizli Nurpadilah"
git config --global user.email "dijli@example.com"
