fallocate -l 100M /tmp/bigfile

for i in {1..50000}
do
    touch /tmp/file$i
done
