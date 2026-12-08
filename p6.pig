# Local file setup (for pig -x local)
printf "hadoop pig hive\nhadoop spark pig\nhive hbase hadoop\n" > input.txt

# If using HDFS mode (plain `pig`), also upload it:
hdfs dfs -mkdir -p /prac6
hdfs dfs -put input.txt /prac6/
