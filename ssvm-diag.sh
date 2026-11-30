J=/usr/local/cloud/systemvm/cloud-core-4.22.1.1.jar
md5sum $J
unzip -p $J com/cloud/storage/template/RawImageProcessor.class | grep -c "registered as RAW"
systemctl is-active cloud; java -version 2>&1 | head -1
ls /usr/local/cloud/systemvm/*.jar | wc -l
grep -E "ERROR|Exception|Connected|connect" /var/log/cloud.log | tail -12 | cut -c1-220
