# Distro Linux Mínima com Buildroot para BeagleBone Black

Este repositório contém os arquivos e configurações do projeto final de Projeto e Implementação de Sistemas Operacionais, voltado à geração de uma distribuição Linux mínima para a **BeagleBone Black** utilizando **Buildroot**.

## Propósito

O objetivo do projeto é montar e reproduzir um sistema Linux embarcado enxuto para a placa BeagleBone Black (arquitetura ARM), cobrindo o fluxo de boot, kernel e configurações personalizadas sem a sobrecarga de uma distribuição de propósito geral.

## Versões Utilizadas

- **Buildroot:** `[2026.08]`
- **U-Boot:** `[v2026.07-Beagle]`
- **Linux Kernel:** `[v6.12.34-ti-arm32-r12]`
- **Busybox:** `[1.38.0"]`

## Pré-requisitos e Ambiente

Para compilar o sistema do zero em um host Linux (ex.: Ubuntu/Debian), você precisará de:

1. **Pacotes básicos de build:** ferramentas de compilação, utilitários de compactação/download e bibliotecas necessárias para menus de configuração e compilação do kernel.
2. **Cross-compilador (toolchain):** o Buildroot pode baixar/construir o seu próprio toolchain ARM (`arm-linux-gnueabihf`), ou você pode usar um cross-compilador já instalado no ambiente de desenvolvimento, conforme configurado no seu `buildroot_defconfig`.
3. **Acesso à internet na primeira compilação:** necessário para baixar os fontes (caso não estejam cacheados localmente).

## Estrutura do Repositório

```text
piso-projeto-final/
├── images/
│   ├── am335x-bbb-michauxii.dtb
│   ├── MLO
│   ├── uboot.env
│   ├── u-boot.img
│   └── zImage
├── mcxi_configs/
│   ├── buildroot_defconfig
│   ├── linux_defconfig
│   └── uboot_defconfig
└── README.md
```

## Como Usar

Primeiro, clone o repositório:

```bash
git clone https://github.com/alessandrosir/piso-projeto-final.git
cd piso-projeto-final
```
A partir daqui, você pode escolher entre usar os binários já gerados ou compilar tudo do zero.

### Opção 1: Usar as imagens já compiladas
Se você só quer testar ou gravar os artefatos prontos na mídia de boot da BeagleBone Black, eles estão em ```images/```:

```Bash
cd images
```

Arquivos disponíveis:

| Arquivo | Descrição |
| ------------- |:-------------:|
| MLO | Primeiro estágio do bootloader |
| u-boot.img | Segundo estágio do bootloader |
| uboot.env | Variáveis de ambiente do U-Boot |
| zImage | Imagem compactada do kernel Linux |
| am335x-bbb-michauxii.dtb | Device Tree personalizado da placa |
| rootfs.tar | Sistema de arquivos compactado|

### Opção 2: Compilar usando os defconfig do repositório
Instale as dependências no sistema host:

```Bash
sudo apt update
sudo apt install -y build-essential libncurses-dev wget tar git cpio unzip rsync bc libelf-dev libssl-dev
```
Clone o Buildroot dentro do diretório do projeto para que mcxi_configs fique no diretório pai de buildroot:

```Bash
git clone https://gitlab.com/buildroot.org/buildroot.git
```
A estrutura esperada durante a compilação é:

```text
piso-projeto-final/
├── images/
├── buildroot/
├── mcxi_configs/
└── README.md
```

Agora aplique a configuração e compile:

```Bash
cd buildroot
make defconfig BR2_DEFCONFIG=../mcxi_configs/buildroot_defconfig
make
```
Ao final, os arquivos gerados estarão em:

```Bash
cd output/images/
```
## Alterando Configurações (menuconfig e savedefconfig)
Se precisar ajustar pacotes ou opções do Buildroot, U-Boot, Kernel ou Busybox:

> [!WARNING]
> Abra o menu de configuração (dentro de ```buildroot/```):

|| Acessar menuconfig | Salvar no dir externo|
| ------------- |-------------|-------------|
|Buildroot|```make menuconfig```|```make update-defconfig```|
|U-Boot|```make uboot-menuconfig```|```make uboot-update-defconfig```|
|Kernel|```make linux-menuconfig```|```make linux-update-defconfig```|
|Busybox|```make busybox-menuconfig```| |

Após salvar a configuração com update-defconfig, o arquivo de configuração estará salvo no diretório ```../mcxi_configs```, agora compile:

```Bash
make
```