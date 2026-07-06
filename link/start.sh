set -e



# Confirm

read -p "This will partition and format /dev/vdb (data will be lost). Continue? (yes/NO): " confirm

if [[ "$confirm" != "yes" ]]; then

    echo "Aborted."

    exit 1

fi

# Create 2 partitions of 1G each

echo "Creating partitions on /dev/vdb..."

parted -s /dev/vdb mklabel gpt

parted -s /dev/vdb mkpart primary ext4 0% 500MiB

parted -s /dev/vdb mkpart primary xfs 1GiB 500MiB

sleep 2



# Format partitions

echo "Formatting /dev/vdb1 as ext4 and /dev/vdb2 as xfs..."

mkfs.ext4 -F /dev/vdb1

mkfs.xfs -f /dev/vdb2



# Create mount pointsimiting the Number of Login Sessions per User

mkdir -p /mnt/mount1 /mnt/mount2



# Mount them

echo "Mounting partitions..."

mount /dev/vdb1 /mnt/mount1

mount /dev/vdb2 /mnt/mount2



# Create test files

touch /mnt/mount1/file1.txt

touch /mnt/mount2/file2.txt



echo "✅ Setup Complete"

echo "/dev/vdb1 (ext4) mounted on /mnt/mount1"

echo "/dev/vdb2 (xfs)  mounted on /mnt/mount2"

################################################################


