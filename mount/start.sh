#!/bin/bash

DISK="/dev/vdb"
PARTITION="/dev/vdb1"
MOUNT_POINT="/mydata"

echo "===== Creating RHCSA fstab ====="

	

# Backup fstab
cp /etc/fstab /root/fstab.backup

echo "Creating partition..."

parted -s $DISK mklabel gpt
parted -s $DISK mkpart primary xfs 1MiB 500MiB

sleep 3

echo "Creating XFS filesystem..."

mkfs.xfs -f $PARTITION

echo "Creating mount point..."

mkdir -p $MOUNT_POINT

echo "Getting UUID..."

REAL_UUID=$(blkid -s UUID -o value $PARTITION)

echo "Mounting partition..."

mount $PARTITION $MOUNT_POINT

echo "Adding valid fstab entry..."

echo "UUID=       xfs defaults 0 0" >> /etc/fstab

echo "Testing fstab..."
mount -a

