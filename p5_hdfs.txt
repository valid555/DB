# 0. Check Hadoop daemons are running
jps

# 1. Create a sample file on local Linux machine
echo "Hello Hadoop HDFS Practical 5" > sample.txt

# 2. Create directory in HDFS
hdfs dfs -mkdir -p /prac5

# 3. Upload local file to HDFS (-put or -copyFromLocal)
hdfs dfs -put sample.txt /prac5/

# 4. List files in HDFS directory
hdfs dfs -ls /prac5

# 5. View file contents in HDFS
hdfs dfs -cat /prac5/sample.txt

# 6. Copy file within HDFS
hdfs dfs -cp /prac5/sample.txt /prac5/sample_copy.txt

# 7. Rename / move file within HDFS
hdfs dfs -mv /prac5/sample_copy.txt /prac5/sample_renamed.txt

# 8. Download file from HDFS to local machine (-get or -copyToLocal)
hdfs dfs -get /prac5/sample_renamed.txt ./downloaded.txt

# 9. Check disk usage in HDFS
hdfs dfs -du -h /prac5

# 10. Remove file and remove directory
hdfs dfs -rm /prac5/sample_renamed.txt
hdfs dfs -rm -r /prac5
