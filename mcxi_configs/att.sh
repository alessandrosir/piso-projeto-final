#!/bin/bash

set -e

NETFS_DIR="/home/alessandro/Desktop/Coisas_de_Alessandro/tpse2/lab/p4/nfsroot/rootfs"
IMG_DIR="/home/alessandro/Desktop/Coisas_de_Alessandro/tpse2/lab/p5/buildroot/output/images"
SD_DIR="/media/alessandro/BOOT"


if [ ! -d "$NETFS_DIR" ] || [ ! -d "$IMG_DIR" ]; then
    echo "Erro: Diretórios do NFS ou do Buildroot não existem." >&2
    exit 1
fi

if ! mountpoint -q "$SD_DIR"; then
    echo "Erro: O cartão SD não está montado em $SD_DIR!" >&2
    exit 1
fi


sudo rm -rf "$NETFS_DIR"/*
sudo tar -xf "$IMG_DIR"/rootfs.tar -C "$NETFS_DIR"/
sync
sudo exportfs -r

echo "rootfs atualizado."

rm -f "$SD_DIR"/{am335x-boneblack-revd.dtb,MLO,u-boot.img,zImage}

cp "$IMG_DIR"/MLO "$SD_DIR"/
sync
cp "$IMG_DIR"/{am335x-boneblack-revd.dtb,u-boot.img,zImage} "$SD_DIR"/
sync

echo "cartao sd atualizado."
