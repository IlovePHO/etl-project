from pyspark.sql import SparkSession

spark = SparkSession.builder.appName("TransformJob").getOrCreate()

df = spark.read.format("jdbc").options(
    url="jdbc:mysql://mysql:3306/etl",
    driver="com.mysql.cj.jdbc.Driver",
    dbtable="raw_table",
    user="root",
    password="root"
).load()

df_clean = df.dropna().dropDuplicates()
df_clean.show()
df_clean.write.format("jdbc").options(
    url="jdbc:mysql://mysql:3306/etl",
    driver="com.mysql.cj.jdbc.Driver",
    dbtable="analytics_table",
    user="root",
    password="root"
).mode("overwrite").save()

spark.stop()
