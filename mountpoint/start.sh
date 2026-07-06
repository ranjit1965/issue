#!/bin/bash

DISK="/dev/sdb"
PARTITION="/dev/sdb1"
MOUNT_POINT="/mydata"

echo "===== Creating RHCSA fstab issue ====="

# Verify disk exists
if [ ! -b "$DISK" ]; then
    echo "Disk $DISK not found"
    exit 1
fi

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

echo "UUID=$REAL_UUID $MOUNT_POINT xfs defaults 0 0" >> /etc/fstab

echo "Testing fstab..."
mount -a

