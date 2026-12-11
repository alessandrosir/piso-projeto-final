## Distro Linux Mínima com Buildroot para BeagleBone Black

### Estrutura do Repositório

```text
piso-projeto-final/
├── README.md
├── mcxi_configs/
│   ├── buildroot_defconfig
│   ├── linux_defconfig
│   └── uboot_defconfig
└── images/
    ├── am335x-bbb-michauxii.dtb
    ├── MLO
    ├── rootfs.tar
    ├── uboot.env
    ├── u-boot.img
    └── zImage
```

### 

#### Clonar repositório
```
git clone https://github.com/alessandrosir/piso-projeto-final.git
cd  piso-projeto-final
```

#### Acessar arquivos já compilados:
```
cd images
```

#### Compilar usando as configurações personalizadas:
```
sudo apt update
sudo apt install -y build-essential libncurses-dev wget tar git cpio unzip rsync bc libelf-dev libssl-dev

git clone https://gitlab.com/buildroot.org/buildroot.git

cd buildroot
make defconfig BR2_DEFCONFIG=../mcxi_configs/buildroot_defconfig
make
cd output/images/
```

_Obs.: É necessário ter um cross-compilador no ambiente de trabalho_

_Obs.: O diretório ```mcxi_configs``` precisa estar no diretório pai de ```buildroot```_
```text
piso-projeto-final/
├── README.md
├── mcxi_configs/
└── buildroot/
```