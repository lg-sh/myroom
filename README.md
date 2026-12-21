# dotconf

**Minhas customizações minimalistas para ambientes Linux.**                                     <br>

Current setup:
> **Arch Linux x86_64**                                                                         <br>
>> **pacman.conf**                                                                              <br>
>> **bash**                                                                                     <br>
>> **i3wm**                                                                                     <br>
>> **i3status**                                                                                 <br>
>> **ly**                                                                                       <br>
>> **kitty**                                                                                    <br>
>> **fastfetch**                                                                                <br>
>> **rofi**                                                                                     <br>
>> **neovim (lazyvim)**                                                                         <br>

Uso de 400-600MB de ram em idle.

**Particionamento que geralmente utilizo:**

- **600 MB fat32** — `/boot`
- **XXX GB ext4** — `/` (LVM on LUKS)

## Instalação ArchLinux

https://archlinux.org/download/                                                                 <br>
**archinstall: instalação minima**                                                              <br>

Pacotes iniciais:                                                                               <br>
`sudo pacman -S nano ufw xorg htop pavucontrol fastfetch curl i3-wm i3status ly kitty rofi vim git firefox 7zip ttf-iosevka-nerd maim feh` 

Ativando o firewall:                                                                            <br>
`sudo ufw default deny incoming`                                                                <br>
`sudo ufw default allow outgoing`                                                               <br>
`sudo ufw enable`                                                                               <br>
Confirme se as alterações foram aplicadas:                                                      <br>
`sudo ufw status verbose`                                                                       <br>

Ativando o ly (login manager):                                                                  <br>
`sudo systemctl enable ly@tty1`                                                                 <br>
`sudo systemctl start ly@tty1`                                                                  <br>

## Instalação das customizações

Após entrar na sessão pela 1* vez, aplique as customizações:                                    <br>
`git clone https://github.com/lg-sh/dotconf.git`                                                <br>

Execute o instalador `./install.sh` para aplicar ao i3, i3status, kitty, rofi e fastfetch.
Caso já exista alguma pasta, o instalador moverá para uma pasta de backup.

Arquivo de config do bash: https://github.com/lg-sh/shellconf (Não esquecer de instalar ohmybash)<br>

*por questões de segurança, mova manualmente o pacman.conf 
e .bashrc manualmente para suas respectivas pastas.                                             <br>
*também mova o config.ini do ly para /etc/ly/config.ini                                         <br>

## Pós instalação

**Wallpaper:**                                                                                  <br>
Nas configurações do i3, defina o caminho do seu wallpaper na linha:                            <br>
`exec_always --no-startup-id feh --bg-fill #/home/usuario/Images/wallpaper/wallpaper.png`       <br>
**Print**                                                                                       <br>
Nas configurações do i3, defina o caminho onde quer salvar os prints na linha:                  <br>
`bindsym Print exec maim -s #/home/usuario/Images/screenshoots/$(date +%F_%T).png`              <br>
**i3status e ProtonVPN**                                                                        <br>
Pode-ser normal alguns monitores do i3status (memória, disco) ou ProtonVPN apresentarem erro,   <br>
verifique as configurações e defina o caminho correto de acordo com seu sistema de arquivos.

*Reinicie o i3 para que todas as alterações sejam aplicadas                                     <br>
*Após isso aproveite e faça suas instalações                                                    <br>
*Poderei adicionar ou modificar ferramentas com o tempo

## Links relacionados

**Onde consigo wallpapers legais?**                                                              <br>
https://wallhaven.cc/                                                                            <br>
**Deixe seu browser mais otimizado com o betterfox:**                                            <br>
https://github.com/yokoffing/Betterfox                                                           <br>
**Rode aplicações de forma isolada:**                                                            <br>
https://github.com/netblue30/firejail

