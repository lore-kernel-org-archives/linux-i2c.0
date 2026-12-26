Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798316005;
	b=VO1LOIX/EQtE0U7mey75qiOwHISJTuVV4JqYKFlT92L1iRaQSNS8+dLO2imCzEo2NHAl
	 xvVpSkeDi57/60x1AKy7aUXhsHfu2/kAeEjkaB9BedoZpGWzsTJMZFE3q6ft3YTIdq88Q
	 sYuA3p6GwtfMZnnF5sKtVmap+h13cMSYwSDQCQYE9BE7RuGXu3L+82TR5gZN70V3hqSLL
	 ABjEG4fTH8LHvU78LmtqG/ErwIVwL9a87XeUpIlK5sDt1aGFz1tpAKW6A/9vsn5UXuR1L
	 8SbRjY7CoIsW5AoKYcJUXhpVwm7GT1V05ZuooqyWittCDTNZmp/nhWaBE3ZFPM0fp5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798316005;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=P1Q7j/b8CKZlSo1AK6cyqhlmDHrAuDGbXfqModQMvFM=;
	b=tOC5csjVOPamsBbErx3X1ao5WI0Q3ARmxToKR4O9a68/GkH8pzjfycnVczAJRyfGckb8
	 y6zbrhhqVvi7SnQhqVLgdK6m9pda/rgJdYgesF5FFwJhaPlMrTpqeOKkDle38EcvxTiWJ
	 YvDL2ESaA2lvShnvGWjQaeBPA/711lTuj2CgMcPwcXrKIk2avsc/+W5f9Vbb5re13ZGEJ
	 DeMAx1Quxk2SDrlxc94/9dMaeMiCEuxdR/IMOaneh++8Vfm8hRPd0EltKf4QOwCU9YnV1
	 m/w4CCEtMkqB57vLrQmwtrJ24VkDvSwwIDU5CK2h8MRY++CqU4SefZHlE4PWlNtNIPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EuSxngYd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BAE8606A31A;
	Sat, 26 Dec 2026 20:13:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EuSxngYd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AAAE1F000D9;
	Sat, 26 Dec 2026 20:13:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798316005;
	bh=P1Q7j/b8CKZlSo1AK6cyqhlmDHrAuDGbXfqModQMvFM=;
	h=Date:From:To:Cc:Subject;
	b=EuSxngYdspdtp+ktmf4gpSwEj6uAxDGwnfQsjWSSFUrw92Xz3p2RGpEF/ImNTWgnx
	 WNaIzRgk7jLKHpcqhQXOX6+mx1GpTDhrr8F32a7Q3pFJUQDK1MdczB1GmHO+MNi6YE
	 lnT7usevXTC9ARiCGNS2+TNMf27m0q1rYMON9/2tLG7Pol19klEmNQPX9hxldQ/gdz
	 W3US+Ptx8mMu53OSz1fb9qOJxTIs7T1RdLRQ2BUoYtjIefEDgFwhQbjOn/EF62tm4p
	 cg+to4Je43gLT/uhrZup7j16Jufz6IpVlwMfpZaN33Z/VIXwJ2vts9J88WiwvsnPma
	 XQNAjuAftMTOw==
Date: Sat, 26 Dec 2026 21:13:21 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: lkml <linux-kernel@vger.kernel.org>, 
	linux-i2c <linux-i2c@vger.kernel.org>, Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Igor Korotin <igor.korotin@linux.dev>, Andi Shyti <andi.shyti@kernel.org>
Subject: [GIT PULL] i2c for v7.5, part 2
Message-ID: <azAcK1Wjt9JKc1Je@zenone.zhora.eu>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-15
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

Hi Linus,

as anticipated, here's the second part of the I2C pull request
for v7.5.

I took advantage of a quiet period both on my side and on the
mailing list to catch up on some fixes that had slipped through
the cracks. That's why there are quite a few this time.

Besides the fixes, there are some cleanups, additional hardware
support and DT binding updates. There are also a couple of Rust
patches.

The patches other than fixes had already been sitting in my
branches for many weeks before the merge window opened, waiting
for their dependencies to be sorted out.

Wolfram helped me collect some of the patches for this round
as well.

The branch is based on your merge commit for part 1[*].

That should be all from I2C for this merge window.

Thanks and happy new year!
Andi

[*] 10810086dca8 ("Merge tag 'i2c-7.5-part1' of ...")

The following changes since commit 10810086dca85c9193a4dd5465615f7c30eff784:

  Merge tag 'i2c-7.5-part1' of git://git.kernel.org/pub/scm/linux/kernel/git/andi.shyti/linux (2026-12-22 10:53:54 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/andi.shyti/linux.git tags/i2c-7.5-part2

for you to fetch changes up to 111c5758f04db99006081b2d7401fc5278d7e0a1:

  i2c: cadence: Fix unbalanced clock disable on removal (2026-12-25 00:19:28 +0100)

----------------------------------------------------------------
i2c for v7.5, part 2

Mostly driver fixes and cleanups, including several fixes for
SMBus block reads and a round of runtime PM cleanups. The rest
covers additional hardware support, DT binding updates and the
Rust I2C pull request from Igor Korotin.

Fixes:

- acpi: narrow down the Dell touchpad quirk
- cadence: fix clock handling on removal
- designware: fix SMBus block length handling
- designware: release SCL when disabling the target
- imx: prevent late IRQs from overwriting read errors
- imx: ACK the count byte in atomic block reads
- imx: skip DMA for variable-length reads
- imx-lpi2c: fix PEC and NACK handling in SMBus block reads
- mlxbf: propagate target registration errors
- ocores: keep the controller running during client removal
- piix4: fix SPD detection
- qcom-cci: keep clocks enabled during controller removal
- qcom-cci: fix IRQ and clock ordering on probe failure
- xiic: check the RX FIFO before reporting a read error

Core and generic cleanups:

- core: add subsys_i2c_driver() for early driver registration
- simplify init/exit functions across several drivers
- remove redundant autosuspend cleanup across six drivers
- minor cleanups in pca954x and pxa-pci
- imx, rcar, sh_mobile: use dmaengine_get_dma_device()
- rcar: free DMA channels on probe failure

Rust:

- replace i2c_match_id() with i2c_get_match_data()
- fix adapter reference counting during unregistration

New support and DT bindings:

- continue the move towards inclusive language
- i801: add support for Intel Lunar Lake-M
- omap: add DMA support and enable it on AM33xx
- qcom-cci: add compatibles for Hawi, SM8150 and SM8350
- tiny-usb: add USB IDs for Zephyr and Better Internet SFPdebug

----------------------------------------------------------------
Andi Shyti (1):
      Merge tag 'rust-i2c-for-7.5' of https://github.com/ikrtn/linux into i2c/i2c

Andrew Davis (1):
      rust: i2c: Remove use of bindings::i2c_match_id

Andrew Gigena (1):
      dt-bindings: i2c: qcom-cci: Document SM8150 compatible

Antoni Pokusinski (3):
      dt-bindings: i2c: ti,omap4-i2c: Add DMA properties
      ARM: dts: am33xx-l4: Add missing DMAs for I2C controllers
      i2c: omap: add DMA support

Atif Ashhar (1):
      i2c: designware: Release slave SCL hold in __i2c_dw_disable()

Baek Kyu, Kim (1):
      i2c: designware: preserve invalid SMBus block count

Bartosz Golaszewski (1):
      i2c: pxa-pci: use platform_device_set_fwnode()

Benjamin Cabé (1):
      i2c: tiny-usb: add Zephyr Project VID/PID pair

Cong Nguyen (1):
      i2c: cadence: Fix unbalanced clock disable on removal

Frank Li (1):
      i2c: use dmaengine_get_dma_device() instead of chan->device->dev

Hangxiang Ma (1):
      dt-bindings: i2c: qcom,i2c-cci: Add Hawi compatible

Joshua Crofts (6):
      i2c: cadence: remove redundant pm_runtime_dont_use_autosuspend() call
      i2c: img-scb: remove redundant pm_runtime_dont_use_autosuspend() call
      i2c: imx: remove redundant pm_runtime_dont_use_autosuspend() calls
      i2c: riic: remove redundant pm_runtime_dont_use_autosuspend() calls
      i2c: stm32f7: remove redundant pm_runtime_dont_use_autosuspend() calls
      i2c: xiic: remove redundant pm_runtime_dont_use_autosuspend() calls

Loic Poulain (2):
      i2c: qcom-cci: Hold a runtime PM reference while halting in remove()
      i2c: qcom-cci: Free the interrupt before disabling the clocks on probe error

Marcus Hughes (1):
      i2c: tiny-usb: Add Better Internet SFPdebug

Matthias Goergens (1):
      i2c: ocores: delete adapter before disabling controller

Mehmet Fide (3):
      i2c: imx: keep the error of a failed read
      i2c: imx: acknowledge the count byte of an atomic block read
      i2c: imx: test the block read flag of the message that is read

Michael Walle (2):
      i2c: imx-lpi2c: fix SMBus block read with PEC
      i2c: imx-lpi2c: don't treat a NACK in SMBus block read as an error

NanamiKite (1):
      i2c: i801: Add support for Intel Lunar Lake-M

Paul Menzel (1):
      i2c: acpi: Limit DLL0945 100 kHz quirk to Dell Precision 5560 and XPS 15 9510

Peng Fan (2):
      i2c: Convert to subsys_platform_driver()
      i2c: add subsys_i2c_driver() macro

Priya Bala Govindasamy (1):
      rust: i2c: fix adapter refcounting during unregistration

Rosen Penev (1):
      i2c: piix4: don't register SPDs on the AUX adapter

Sanman Pradhan (2):
      i2c: muxes: pca954x: use sysfs_emit() in idle_state_show()
      i2c: muxes: pca954x: constify pca954x_irq_chip

Siddarth Chilukuri (1):
      i2c: xiic: don't fail a read whose data is already in the RX FIFO

Vladimir Zapolskiy (1):
      dt-bindings: i2c: qcom-cci: Document SM8350 compatible

Wolfram Sang (1):
      dt-bindings: i2c: use inclusive language in macro name

Yige Jiang (1):
      i2c: rcar: release DMA channels in probe cleanup

Ziheng Wei (1):
      i2c: mlxbf: return error code from mlxbf_i2c_reg_slave()

 Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml |   6 ++
 Documentation/devicetree/bindings/i2c/ti,omap4-i2c.yaml |  12 +++
 Documentation/i2c/busses/i2c-i801.rst                   |   1 +
 arch/arm/boot/dts/ti/omap/am33xx-l4.dtsi                |   4 +
 drivers/i2c/busses/Kconfig                              |   1 +
 drivers/i2c/busses/i2c-at91-core.c                      |  14 +--
 drivers/i2c/busses/i2c-cadence.c                        |  11 ++-
 drivers/i2c/busses/i2c-davinci.c                        |  13 +--
 drivers/i2c/busses/i2c-designware-common.c              |  46 +++++++++
 drivers/i2c/busses/i2c-designware-master.c              |   9 +-
 drivers/i2c/busses/i2c-designware-platdrv.c             |  13 +--
 drivers/i2c/busses/i2c-designware-slave.c               |   2 +-
 drivers/i2c/busses/i2c-i801.c                           |   3 +
 drivers/i2c/busses/i2c-img-scb.c                        |   1 -
 drivers/i2c/busses/i2c-imx-lpi2c.c                      |  21 +++--
 drivers/i2c/busses/i2c-imx.c                            |  29 ++----
 drivers/i2c/busses/i2c-mlxbf.c                          |   2 +-
 drivers/i2c/busses/i2c-mxs.c                            |  13 +--
 drivers/i2c/busses/i2c-ocores.c                         |   9 +-
 drivers/i2c/busses/i2c-omap.c                           | 391 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++-------
 drivers/i2c/busses/i2c-piix4.c                          |   4 +-
 drivers/i2c/busses/i2c-pnx.c                            |  16 +---
 drivers/i2c/busses/i2c-pxa-pci.c                        |   2 +-
 drivers/i2c/busses/i2c-pxa.c                            |  14 +--
 drivers/i2c/busses/i2c-qcom-cci.c                       |  17 +++-
 drivers/i2c/busses/i2c-rcar.c                           |   9 +-
 drivers/i2c/busses/i2c-riic.c                           |   2 -
 drivers/i2c/busses/i2c-s3c2410.c                        |  13 +--
 drivers/i2c/busses/i2c-sh_mobile.c                      |  21 ++---
 drivers/i2c/busses/i2c-stm32f7.c                        |   2 -
 drivers/i2c/busses/i2c-tiny-usb.c                       |   7 +-
 drivers/i2c/busses/i2c-versatile.c                      |  14 +--
 drivers/i2c/busses/i2c-xiic.c                           |  28 +++++-
 drivers/i2c/i2c-core-acpi.c                             |  36 ++++++-
 drivers/i2c/muxes/i2c-mux-pca954x.c                     |   4 +-
 include/dt-bindings/i2c/i2c.h                           |   4 +-
 include/linux/designware_i2c.h                          |   1 +
 include/linux/i2c.h                                     |  13 +++
 rust/kernel/i2c.rs                                      |  57 +++++------
 39 files changed, 617 insertions(+), 248 deletions(-)
