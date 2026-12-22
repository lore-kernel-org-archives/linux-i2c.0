Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797936486;
	b=OjjFV0ujeu5jdymG6VhVU6q5k8uE19bo/NYLiiJYe0I+9HABjZsDTaA9qLj/BuIRCw13
	 /6DDbTT6VcT/jaRNbFgUaWaXquV0eHU6/PtWJ601lFJjL7wNV4oA+k0VgHxi08roBspP2
	 pRepbvnIRf/uhC8MHoR3zMpqtfKI8YKrY4s3Y970DQVeHZXJY2MG50z/YNiEcT3lI/0LE
	 H0CFymINqXMN7/ksgRUgVZ0Z9wPjjxVZz3adrqwUNGWv4bzj/cgNOnr24J23/d2PSipbo
	 7VD8+hcUQF6DI4SukjTOMT/ppX9UDELthbG9+UAwrqI/sGkP9izbCCH8IUs5DDt2LUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797936486;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=OVPco3aYQcvQD3b47h/1jJO61Wg23eCQAtmiVnqzbT0=;
	b=py8WWPSLOfx49gY/6qd6pZZHl+Aoo1c+bKbVwIhmWkeD9I3taJ1UCu+VdMqiJhJMWRo+
	 UZfNEGjkt+z3rBTlRnPidWTBak0SXhTC6elIWmPsi7E+cwKUE0crcOb+YwGE7ejFIbigl
	 sx+32v5f8uDv06K3WOyTv2g1hcbc9wnUdZXv2yPg05uwqCy9DauXvqkN+GnDAJFyMgYBE
	 er7IV46IerWEpRM9pk4eX5qtmW5C6cElbiO4Md5UE8AI+zpHoCJM3ftDs7fmuuSkYnX+/
	 chNk7xH5B/uqatpKddbtqsUZfVruvNvXX0xhJ27Udl6sC3+8F2VdHtvj8vjFO60rV3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OtlMhSBj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DE0E606A31A;
	Tue, 22 Dec 2026 10:48:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OtlMhSBj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDF081F000D9;
	Tue, 22 Dec 2026 10:48:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797936485;
	bh=OVPco3aYQcvQD3b47h/1jJO61Wg23eCQAtmiVnqzbT0=;
	h=Date:From:To:Cc:Subject;
	b=OtlMhSBjxmaruR2d5NNEpKq/nyg9DlvaT47l9+uAxwZtrYwDMbfGvL1aNHqQev86r
	 ZIsq+P3g5FLVOVBU9abKVKhor6fHt9TJXsWi4+fGOtEHi3ylLOwdijJ8k/++ulCMZw
	 J+rKEzOjzdHExuNjzzUwCZT6gbR/Rbua8o37M4KK/8nJJF0QnpiNttfkeAfdhsjWtn
	 tRfWrGiJx5kzhJutDOqOaPpqxwAILLzKXtOWlbq/hSIrjDDxaqrItEGHgqyhAJMyGE
	 0vzuQYBgjf4PR8ArLPqYt0clj5/qbXL5aaqLKlmoE0BG9RATSP/zAOW05YA/T3zzJ3
	 Mla0Kf5rfOLUw==
Date: Tue, 22 Dec 2026 11:48:01 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: lkml <linux-kernel@vger.kernel.org>, 
	linux-i2c <linux-i2c@vger.kernel.org>, Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Andi Shyti <andi.shyti@kernel.org>
Subject: [GIT PULL] i2c for v7.5, part 1
Message-ID: <aypT13gs1_xrGG-s@zenone.zhora.eu>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi Linus,

here's the first part of the I2C pull request for v7.5.

We have a new Cortina Systems driver, support for two Airoha
SoCs and a few new DT compatibles. Most of the work went into
Nomadik, Designware and i2c-dev, with smaller changes scattered
across several other drivers.

Wolfram has been helping me out this cycle and collected a good
half of the patches in this pull request.

A second part will follow around the middle of the merge window.
It has been sitting in my tree for several weeks, waiting for
dependencies and further testing.

Thanks and happy holidays!
Andi

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/andi.shyti/linux.git tags/i2c-7.5-part1

for you to fetch changes up to 95793dd6f77dffe55ebc81c06df5880a5af88126:

  dt-bindings: i2c: mv64xxx: add Allwinner B288 (2026-12-12 01:08:24 +0100)

----------------------------------------------------------------
i2c for v7.5, part 1

We have a new Cortina Systems driver, support for two Airoha
SoCs and a few new DT compatibles. Most of the work went into
Nomadik, DesignWare and i2c-dev, with smaller changes scattered
across several other drivers.

Core and helpers:

- dev: allow adapter removal while userspace holds a device open
- dev: simplify device registration and sysfs handling
- acpi: run Dell touchpads and ELAN2514 touchscreens at 100 kHz

Drivers:

- riic: make clock-frequency optional in DTS
- qcom-geni: avoid reusing stale TX/RX pointers in GPI mode
- ls2x: set bus speed using clock data from DT or ACPI
- omap: fix hardware version parsing
- hix5hd2, mv64xxx: handle clock enable errors on runtime resume
- mt7621: rework controller reset handling
- nvidia-gpu: reduce log noise
- qcom-geni: prefer asynchronous probing

nomadik:

- clean up logging and data structures
- avoid redundant retries on transfer errors
- align transfer error codes with the I2C documentation
- enforce maximum message length and reject zero-length reads
- add message length constraints
- handle runtime PM failures before accessing the controller
- fix IRQ race on transfer timeout
- reduce FIFO flush timeout to minimise IRQ latency

designware:

- enable target mode on controllers with multiple addresses
- simplify target address selection and model identification
- fix power domain cleanup on AMD ISP probe failure
- align transfer error codes with the I2C documentation

Generic cleanups:

- use DMA engine helper to initialise transfer callbacks
- diolan-u2c: fix sparse warning
- use HZ_PER_MHZ and KHZ_PER_MHZ across drivers

New support:

- mt7621: add AN7581/AN7589 and limit SCL stretching to MediaTek
- cs7542: Cortina Systems CS75xx (new driver)
- rk3x: Rockchip RK3572
- qcom-cci: Qualcomm SC8180X CCI
- sa8255p-geni: Qualcomm Seca SA8787P
- mv64xxx: Allwinner B288

----------------------------------------------------------------
Andi Shyti (1):
      Merge tag 'i2c-andi-for-7.5-part1' into i2c/i2c

Andreas Kemnade (1):
      i2c: omap: fix hw version parsing

Andy Shevchenko (1):
      i2c: drivers: Use HZ_PER_MHZ and KHZ_PER_MHZ in the drivers

Aniket Randive (1):
      i2c: qcom-geni: Clear stale TX/RX buffer pointers after GPI cleanup

Christian Marangi (2):
      dt-bindings: i2c: mt7621: Document an7581 compatible
      i2c: mt7621: limit SCL_STRETCH only to Mediatek SoC

Cunhao Lu (1):
      dt-bindings: i2c: rk3x: Add RK3572

Dmitry Guzman (9):
      i2c: nomadik: optimize struct layout, change unsigned char into u8
      i2c: nomadik: do not try to retransmit I2C message series on errors
      i2c: nomadik: return proper fault codes
      i2c: nomadik: change print level for fault messages to debug
      i2c: nomadik: add quirks max_len=2047 and no_zero_len_read
      i2c: nomadik: handle pm_runtime errors
      i2c: nomadik: fix race condition with interrupt handler
      i2c: nomadik: reduce FIFO flush timeout to avoid long interrupt handling
      i2c: designware: return proper fault codes

Felix Huang (1):
      i2c: diolan-u2c: Use __le32 when reading serial number

Fil Dunsky (3):
      dt-bindings: i2c: Add Cortina Systems CS7542 I2C controller
      i2c: Add Cortina Systems CS75xx I2C controller driver
      i2c: cs75xx: reject unsupported transfer flags before starting

Frank Li (1):
      i2c: use dmaengine_desc_set_callback()

Guangshuo Li (1):
      i2c: designware: amdisp: balance genpd on probe failure

Hex Lindqvist (1):
      i2c: nvidia-gpu: Log transfer timeouts at debug level

Hongliang Wang (2):
      dt-bindings: i2c: ls2x-i2c: Add clocks and clock-frequency properties
      i2c: ls2x: Add clocks property parsing and adjust bus speed

Jean Delvare (2):
      i2c: designware: Use msgs[0] to validate the slave address
      i2c: designware: Turn models back to enumerated values

Johan Hovold (3):
      i2c: dev: fix blocked adapter deregistration
      i2c: dev: drop unnecessary sysfs device lookup
      i2c: dev: clean up registration

John Crispin (3):
      i2c: mt7621: assert and deassert the reset line
      dt-bindings: i2c: mt7621: add Airoha AN7589
      i2c: mt7621: add support for Airoha AN7589

Logan Larsen (1):
      i2c: acpi: Force ELAN2514 touchscreens to 100 kHz

Mika Westerberg (1):
      i2c: acpi: Force Dell XPS 17 9720 touchpad to 100 kHz

Pablo Mazzini (1):
      dt-bindings: i2c: mv64xxx: add Allwinner B288

Robert Ijtsma (2):
      dt-bindings: i2c: qcom-cci: document qcom,sc8180x-cci
      arm64: dts: qcom: sc8180x: add CCI nodes

Tang Bin (2):
      i2c: hix5hd2: check clk_prepare_enable in runtime resume
      i2c: mv64xxx: Check clk_prepare_enable() return value in runtime resume

Tommaso Merciai (1):
      dt-bindings: i2c: renesas,riic: Drop clock-frequency from required

Umesh Kumar (1):
      i2c: designware: Enable SAR in slave mode for Multiple SAR controllers

Wenwen Fu (1):
      i2c: qcom-geni: Prefer asynchronous probing

Wolfram Sang (1):
      MAINTAINERS: add i2c-algo-bit to i2c-gpio driver

Yadu M G (1):
      dt-bindings: i2c: qcom,sa8255p-geni-i2c: Add compatible for Seca SA8787P

 Documentation/devicetree/bindings/i2c/cortina,cs7542-i2c.yaml    |  56 ++++++++++
 Documentation/devicetree/bindings/i2c/i2c-rk3x.yaml              |   1 +
 Documentation/devicetree/bindings/i2c/loongson,ls2x-i2c.yaml     |   3 +
 Documentation/devicetree/bindings/i2c/marvell,mv64xxx-i2c.yaml   |   1 +
 Documentation/devicetree/bindings/i2c/mediatek,mt7621-i2c.yaml   |  12 +-
 Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml          |   2 +
 Documentation/devicetree/bindings/i2c/qcom,sa8255p-geni-i2c.yaml |   4 +-
 Documentation/devicetree/bindings/i2c/renesas,riic.yaml          |   1 -
 MAINTAINERS                                                      |   2 +
 arch/arm64/boot/dts/qcom/sc8180x.dtsi                            | 140 ++++++++++++++++++++++++
 drivers/i2c/busses/Kconfig                                       |  11 ++
 drivers/i2c/busses/Makefile                                      |   1 +
 drivers/i2c/busses/i2c-altera.c                                  |   4 +-
 drivers/i2c/busses/i2c-at91-master.c                             |  11 +-
 drivers/i2c/busses/i2c-axxia.c                                   |   4 +-
 drivers/i2c/busses/i2c-cadence.c                                 |   5 +-
 drivers/i2c/busses/i2c-cgbc.c                                    |  21 ++--
 drivers/i2c/busses/i2c-cpm.c                                     |   4 +-
 drivers/i2c/busses/i2c-cs75xx.c                                  | 401 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
 drivers/i2c/busses/i2c-davinci.c                                 |  12 +-
 drivers/i2c/busses/i2c-designware-amdisp.c                       |  11 +-
 drivers/i2c/busses/i2c-designware-common.c                       |  18 ++-
 drivers/i2c/busses/i2c-designware-core.h                         |   7 +-
 drivers/i2c/busses/i2c-designware-master.c                       |   8 +-
 drivers/i2c/busses/i2c-designware-pcidrv.c                       |   8 +-
 drivers/i2c/busses/i2c-diolan-u2c.c                              |   2 +-
 drivers/i2c/busses/i2c-eg20t.c                                   |   6 +-
 drivers/i2c/busses/i2c-hix5hd2.c                                 |   6 +-
 drivers/i2c/busses/i2c-img-scb.c                                 |  14 +--
 drivers/i2c/busses/i2c-imx-lpi2c.c                               |   3 +-
 drivers/i2c/busses/i2c-imx.c                                     |   3 +-
 drivers/i2c/busses/i2c-jz4780.c                                  |   4 +-
 drivers/i2c/busses/i2c-ls2x.c                                    |  44 +++++++-
 drivers/i2c/busses/i2c-mt7621.c                                  |  88 +++++++++++++--
 drivers/i2c/busses/i2c-mv64xxx.c                                 |  13 ++-
 drivers/i2c/busses/i2c-mxs.c                                     |  26 ++---
 drivers/i2c/busses/i2c-nomadik.c                                 | 108 ++++++++++--------
 drivers/i2c/busses/i2c-npcm7xx.c                                 |   6 +-
 drivers/i2c/busses/i2c-nvidia-gpu.c                              |   2 +-
 drivers/i2c/busses/i2c-ocores.c                                  |  14 +--
 drivers/i2c/busses/i2c-omap.c                                    |   5 +-
 drivers/i2c/busses/i2c-qcom-geni.c                               |  11 +-
 drivers/i2c/busses/i2c-qup.c                                     |   6 +-
 drivers/i2c/busses/i2c-rcar.c                                    |   3 +-
 drivers/i2c/busses/i2c-rk3x.c                                    |  18 ++-
 drivers/i2c/busses/i2c-s3c2410.c                                 |   6 +-
 drivers/i2c/busses/i2c-sh7760.c                                  |   5 +-
 drivers/i2c/busses/i2c-sh_mobile.c                               |   9 +-
 drivers/i2c/busses/i2c-stm32.c                                   |   3 +-
 drivers/i2c/busses/i2c-stm32f4.c                                 |   6 +-
 drivers/i2c/busses/i2c-synquacer.c                               |  13 +--
 drivers/i2c/busses/i2c-tegra.c                                   |   3 +-
 drivers/i2c/busses/i2c-xiic.c                                    |   4 +-
 drivers/i2c/i2c-core-acpi.c                                      |   7 ++
 drivers/i2c/i2c-dev.c                                            | 166 ++++++++++++++++++----------
 include/linux/designware_i2c.h                                   |   1 +
 56 files changed, 1088 insertions(+), 265 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/i2c/cortina,cs7542-i2c.yaml
 create mode 100644 drivers/i2c/busses/i2c-cs75xx.
