FROM ghcr.io/marahhq/marah-os:minimal

RUN dnf5 -y install dnf5-plugins

#RUN rm -rf /lib/modules/*
#COPY --from="ghcr.io/swam-web/kinoite-gaming-next-generation:latest" /lib/modules /lib/modules

RUN dnf5 -y install git curl wget



RUN cd /tmp && git clone --depth 1 https://github.com/Swam-web/Kinoite-Gaming-Next-Generation


RUN sh /tmp/Kinoite-Gaming-Next-Generation/files/scripts/kernel-cachyos.sh

RUN sh /tmp/Kinoite-Gaming-Next-Generation/files/scripts/tuning.sh


RUN dnf5 -y remove systemd-oomd-defaults

RUN dnf5 -y copr enable bieszczaders/kernel-cachyos-addons
  RUN dnf5 -y install --allowerasing scx-scheds
  RUN dnf5 -y install --allowerasing scx-tools
  RUN dnf5 -y install --allowerasing ananicy-cpp
  RUN dnf5 -y install --allowerasing cachyos-settings
  RUN dnf5 -y install --allowerasing scx-manager
  RUN dnf5 -y install --allowerasing cachyos-ananicy-rules
  RUN dnf5 -y install --allowerasing fuse
  RUN dnf5 -y install --allowerasing fuse3
  RUN dnf5 -y install --allowerasing fuse-libs
  RUN dnf5 -y install --allowerasing gamemode
RUN dnf5 -y copr disable bieszczaders/kernel-cachyos-addons

RUN test -e /usr/bin/ld || ln -s /usr/bin/ld.bfd /usr/bin/ld


RUN cp -a /tmp/Kinoite-Gaming-Next-Generation/files/system/. /

RUN ln -s /usr/lib/systemd/system/swam-btrfs-compress.service /etc/systemd/system/multi-user.target.wants/swam-btrfs-compress.service

#RUN set -euo pipefail && mkdir -p /usr/lib/dracut/dracut.conf.d && \
#  printf 'systemdsystemconfdir=/etc/systemd/system\nsystemdsystemunitdir=/usr/lib/systemd/system\n' > /usr/lib/dracut/dracut.conf.d/30-bootcrew-fix-bootc-module.conf && \
#  printf 'hostonly=no\nadd_dracutmodules+=" ostree bootc "\n' > /usr/lib/dracut/dracut.conf.d/30-bootcrew-bootc-modules.conf && \
#  for d in /lib/modules/*; do [ -d "$d" ] && depmod -a "$(basename "$d")"; done && \
#  kver=$(find /lib/modules -mindepth 1 -maxdepth 1 -type d ! -name '*.img' -printf '%f\n' | sort -V | tail -n 1) && \
#  test -n "$kver" && dracut --force --no-hostonly --reproducible --zstd --verbose --kver "$kver" "/lib/modules/$kver/initramfs.img"
