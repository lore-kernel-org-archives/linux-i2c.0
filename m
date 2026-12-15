Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797373233;
	b=qxV7joZsi6vqs5tYko3C4J3DvEDOGNkRPyyNj8vTU613iJkQBo+eOn0VlAiXDCQSt1Nl
	 bDYQ7Cwlqpd6nlfQH9FHSpwiNe+E1tLgayX6/HPpg0fAQzj+s9XNyZ6b4s3Z+xgqYFHyF
	 FwO0MkpAWR9yfooImoU3ZEst7g/Zxh18EcaL1b2hcFkyRMO3fI08fwePin7tZqV28RdCF
	 f4fG6rQWJI6UgydRaQYfi9D3q9fAuHziYkAsgn/rxvUJE6U8N4kcevkB45bV8dTx1yyPI
	 RSIRFsGuwTDxeQJ++iyEVcPhtFoibg1xI7oO7sNyA/V/M5mFOHg0xleHg7+B6B2MirA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797373233;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=NJ4xwN6v7zmQVFqW4AsGhbV9NdzbN372KnyPvnrNe1Y=;
	b=oqzQtdkHhbPTsUX2jie2eJvFV4NlNZ/6U4/cH+d3FL7HnnlTG5mX7OvmPE74qdbjBmQo
	 ckS+EHcEFDqACeYRKfWao6i/Ql4dY26nzaG0nr+oI7s6bFpbdZ5hawL78osHiQLoZWi9Z
	 vvJVdjXmWX19qcVE2kKBBd36mmm9yCqDxtwvEXcAuQFi0Pi+IYAJ1n+V2d3HJOWfdgP/M
	 zCcmG9C2I4q9tKf5YS07WFhlnFmtwj/Sr0i6ZGQqPJkHvoEmtNiHZHQND89WDjP9BhKdr
	 1+YB4llaE69AY0sYCZMF6QBgp+DQs7Ck6w3ew1Oa7rTeMLRvb/Szu/rlZN21AdO/AKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LXVZsxoS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55090606A322
	for <linux-i2c@vger.kernel.org>; Tue, 15 Dec 2026 22:20:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LXVZsxoS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 379301F01564;
	Tue, 15 Dec 2026 22:20:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797373232;
	bh=NJ4xwN6v7zmQVFqW4AsGhbV9NdzbN372KnyPvnrNe1Y=;
	h=Date:From:To:Cc:Subject;
	b=LXVZsxoSExmd0x2XqIpynT4Eitq0PtzNjRgfJvBqtnl3DEDABr7Nl7WP8W+cZYOv9
	 1YwWokOVzG/WyORvFyZ3Da0vfLxkScmLxQGa97EfFwh/3ZGfHfyiMAIB31lAVCln0/
	 JjkujGllGJVi8kzcgbzKwfa7PHy3CAAQXwQPSl+eHwaT3r4Kd84WwT9c10LS9s6bK+
	 ZNbNxjWtsV1bfsXmKlwgJfHh3JnKelnclKDe7sEA7Yufxjc92L0L3JyN0LbQrKVjYA
	 PByd0KhBrqYTqazwLTrObc/29pmYoEqkNoLzJvRUG5O4glT2jmwagCTOt+MGjGUi1X
	 PCjJumGh1Z5MQ==
Date: Tue, 15 Dec 2026 23:20:29 +0100
From: Wolfram Sang <wsa@kernel.org>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: linux-i2c@vger.kernel.org
Subject: [PULL REQUEST] i2c-andi-for-7.5-part2
Message-ID: <ayG9Lf2OA4Xw6fBz@shikoro>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="6HG/vMF9StPl1ppE"
Content-Disposition: inline

--6HG/vMF9StPl1ppE
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

The following changes since commit 177501be260dae21d8b095a4ec4c98714a4d9c68:

  i2c: diolan-u2c: Use __le32 when reading serial number (2026-11-30 11:58:=
32 +0100)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/wsa/linux.git tags/i2c-andi=
-for-7.5-part2

for you to fetch changes up to 9d76d69940287e57484472df14cbe18e5883a7ca:

  dt-bindings: i2c: use inclusive language in macro name (2026-12-15 22:49:=
25 +0100)

----------------------------------------------------------------
i2c-andi-for-7.5-part2

----------------------------------------------------------------
Andrew Gigena (1):
      dt-bindings: i2c: qcom-cci: Document SM8150 compatible

Bartosz Golaszewski (1):
      i2c: pxa-pci: use platform_device_set_fwnode()

Benjamin Cab=C3=A9 (1):
      i2c: tiny-usb: add Zephyr Project VID/PID pair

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

Marcus Hughes (1):
      i2c: tiny-usb: Add Better Internet SFPdebug

NanamiKite (1):
      i2c: i801: Add support for Intel Lunar Lake-M

Paul Menzel (1):
      i2c: acpi: Limit DLL0945 100 kHz quirk to Dell Precision 5560 and XPS=
 15 9510

Peng Fan (2):
      i2c: Convert to subsys_platform_driver()
      i2c: add subsys_i2c_driver() macro

Vladimir Zapolskiy (1):
      dt-bindings: i2c: qcom-cci: Document SM8350 compatible

Wolfram Sang (1):
      dt-bindings: i2c: use inclusive language in macro name

Yige Jiang (1):
      i2c: rcar: release DMA channels in probe cleanup


with much appreciated quality assurance from
----------------------------------------------------------------
Alain Volmat (1):
      (Rev.) i2c: stm32f7: remove redundant pm_runtime_dont_use_autosuspend=
() calls

Andy Shevchenko (1):
      (Rev.) i2c: Convert to subsys_platform_driver()

Bartosz Golaszewski (1):
      (Rev.) i2c: Convert to subsys_platform_driver()

Fabio Baltieri (1):
      (Rev.) i2c: tiny-usb: add Zephyr Project VID/PID pair

Frank Li (1):
      (Rev.) i2c: imx: remove redundant pm_runtime_dont_use_autosuspend() c=
alls

Geert Uytterhoeven (1):
      (Rev.) i2c: riic: remove redundant pm_runtime_dont_use_autosuspend() =
calls

Heikki Krogerus (1):
      (Rev.) i2c: i801: Add support for Intel Lunar Lake-M

Krzysztof Kozlowski (3):
      (Rev.) dt-bindings: i2c: qcom,i2c-cci: Add Hawi compatible
      (Rev.) dt-bindings: i2c: qcom-cci: Document SM8150 compatible
      (Rev.) i2c: Convert to subsys_platform_driver()

Loic Poulain (2):
      (Rev.) dt-bindings: i2c: qcom,i2c-cci: Add Hawi compatible
      (Rev.) dt-bindings: i2c: qcom-cci: Document SM8350 compatible

Peter Korsgaard (1):
      (Rev.) i2c: tiny-usb: add Zephyr Project VID/PID pair

Vladimir Zapolskiy (2):
      (Rev.) dt-bindings: i2c: qcom-cci: Document SM8150 compatible
      (Rev.) i2c: Convert to subsys_platform_driver()

Wolfram Sang (4):
      (Rev.) i2c: rcar: release DMA channels in probe cleanup
      (Rev.) dt-bindings: i2c: qcom,i2c-cci: Add Hawi compatible
      (Rev.) i2c: pxa-pci: use platform_device_set_fwnode()
      (Rev.) i2c: Convert to subsys_platform_driver()

 .../devicetree/bindings/i2c/qcom,i2c-cci.yaml      |  6 ++++
 Documentation/i2c/busses/i2c-i801.rst              |  1 +
 drivers/i2c/busses/Kconfig                         |  1 +
 drivers/i2c/busses/i2c-at91-core.c                 | 14 +--------
 drivers/i2c/busses/i2c-cadence.c                   |  1 -
 drivers/i2c/busses/i2c-davinci.c                   | 13 +-------
 drivers/i2c/busses/i2c-designware-platdrv.c        | 13 +-------
 drivers/i2c/busses/i2c-i801.c                      |  3 ++
 drivers/i2c/busses/i2c-img-scb.c                   |  1 -
 drivers/i2c/busses/i2c-imx.c                       | 21 +++----------
 drivers/i2c/busses/i2c-mxs.c                       | 13 +-------
 drivers/i2c/busses/i2c-omap.c                      | 14 +--------
 drivers/i2c/busses/i2c-pnx.c                       | 16 ++--------
 drivers/i2c/busses/i2c-pxa-pci.c                   |  2 +-
 drivers/i2c/busses/i2c-pxa.c                       | 14 +--------
 drivers/i2c/busses/i2c-rcar.c                      |  9 ++++--
 drivers/i2c/busses/i2c-riic.c                      |  2 --
 drivers/i2c/busses/i2c-s3c2410.c                   | 13 +-------
 drivers/i2c/busses/i2c-sh_mobile.c                 | 21 ++++---------
 drivers/i2c/busses/i2c-stm32f7.c                   |  2 --
 drivers/i2c/busses/i2c-tiny-usb.c                  |  7 ++++-
 drivers/i2c/busses/i2c-versatile.c                 | 14 +--------
 drivers/i2c/busses/i2c-xiic.c                      |  2 --
 drivers/i2c/i2c-core-acpi.c                        | 36 ++++++++++++++++++=
++--
 include/dt-bindings/i2c/i2c.h                      |  4 ++-
 include/linux/i2c.h                                | 13 ++++++++
 26 files changed, 94 insertions(+), 162 deletions(-)

--6HG/vMF9StPl1ppE
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmshvS0ACgkQFA3kzBSg
KbZK3BAAnoXVqcowpPpgjDpnycMUwlhsGTrLK59pLU0ZpSSY0uAh1T/ouoY08J4A
qtuxq/OuVEMpZ1A33xUKvfXAMsuMcHn2ssZaEk9W4XQ0hf4Hfy1bbPu8nW9fA2/o
+yoTFk4ogZGFgc77uaGDkVJVDcQhY7i1SDdtsaQytuzxuz2Q4QPlefrEMSuuJprW
Xt/rTVQE9ja1PFzxqkcf5imRuMx1FUuv5fdMcL9ct9Wkit/GxhxG889OBkyz18OB
hdIiXrIBXT6xN8crhBaNA/Q1vJEsgD7jHTw1etdgDXofCo10/FoJhyQvpx1VhfHx
t63cyvX9rTVvHpEms7vM4S15JdOCc2R1BSCkf0Xg7renuplqXVw2kK7RLAq/Eiwg
I3MT6UU/hfpOIgBm1li1mRgayupRD3iMAmZDMSqCtx8XKRfb+UTQ0i1AdIxpECN5
m5lf2u/s59/vEStI9tDUcxmtXMtv+jxy9HYXqJ9VULnc8W/xwwPdr4dg+4WpgVfP
vBkSCat4JODVMzs2FzSuuk0o/WtTuLXzHgeKyFoNDeLuv1r35YSZHC23/DdiNeLe
Stb6YsxTZmvaR5Y9FY2rPBKgnlZLzKkGfs4fabU4jpTIBI2uaHYlhUgqBdARCF+7
ueM0uIyd8CIO1tYVPO0WBlGIoik3N07EE8yA7VR+twlAIG9v0+0=
=eJKJ
-----END PGP SIGNATURE-----

--6HG/vMF9StPl1ppE--
