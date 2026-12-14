Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.121.32.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244811;
	b=Zj8Lt7PFh5YPc2ll22cT19t4sBZSI20Y3E5LlyjvXmDnYWBf0e+PXdvdSSyA+hiuUL6P
	 w2BaB6tNC1/ZM96cSlYYA43EG2RGYUTvI9+vFHbSO5XYoXyi1e6j7HhXolXmILdGY0l5h
	 fG4tOMe0Nfnm3UEPvRXYPYw84IfdqNRrbSJg4RDGcVHYRFG+lyVRJY6CYqQiIqujidqQH
	 zCAbRkPArzjsjLVC+EgrmBG7Z1CTwp9ast9eKutEydJp55yWo7YZcP6Ovc4VPG+kFyHBj
	 XTbzjr4uNRB+UKAA/5ui8wXErUFdaWW6bnD0SxTXCuu0iU8tcXg3F4qe3r7t7pYPK2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244811;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bSvRLbJaPc4Y/98o5CSRB6918ks+jdx4SS/PtDDulFk=;
	b=jsxeUicMZmLwEC330F89qAgEassfNexhg7Mqt/9URgyq6oNyZbhDHvq5A6CqIPdGPTzu
	 UGrB5+iBWQjMXqN4eXhemhELZtPETxc7OY7m/7qmOL+wXl9pH0iUWAAY6DdReDj0rDqy8
	 LlUDjvWMoJuK0qw+5tIcqdcHK/Njyc/8icuWEuggnPETNoKOml5PmYYJiZkY6AqScv/dd
	 cPkQOEX1K9chtSvZdmRql9tqtSM2ag2DOh0Z0Zvdj16hGB5zif1j0nnKLJ6FUfy2JwZ2i
	 2jw+kNK2HWM2ljmxOTbDWuim7gKdsPfEHbNMh6vqAp31mUBhqy952H0fd5n8RlIS3cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=sgWku4vB;
	arc=none smtp.remote-ip=92.121.32.55
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AFDD606A32D;
	Mon, 14 Dec 2026 10:40:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AFDD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=sgWku4vB
Received: from localhost (localhost [127.0.0.1])
	by inva130.nxp.com (Postfix) with ESMTP id B0F5060000A2;
	Mon, 14 Dec 2026 11:40:02 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nYpw5Q0stwb7; Mon, 14 Dec 2026 11:40:02 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
	by inva130.nxp.com (Postfix) with ESMTP id EC3DC600009F;
	Mon, 14 Dec 2026 11:40:01 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com EC3DC600009F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
	s=nselector2; t=1797244802;
	bh=bSvRLbJaPc4Y/98o5CSRB6918ks+jdx4SS/PtDDulFk=;
	h=From:To:Cc:Subject:Date:From;
	b=sgWku4vBCt9piG1V0bJLYC4SRf45htrKEKCpzpBGngKfW/CPeoEIXfo80FHpQ4PCm
	 ZdPzsr5BB4/PIg/ZvySd9cVXPOJHhslrAjbXTWGtl8oTkQv+byOFWNxPhW93ggGQQd
	 /azxDD8FevkmSOFnkLcceOk3tZ/W9cDG1lFpvbFuAnDPISn8jUT2hE5UBPd/RPTcWZ
	 9Uk9UfeAyMqtTej3+pFFwNrnJLIKJ8VxFJmBUAbYr1lhzdAuqbwejd4/jrDnUs952t
	 jbBlhy8Yj3B+JZoBgvp4QKaBiW6mhsZz6wf6M6Lvfw83oLwO9B3+/Wk+Jl9unn3Jy0
	 a8asxFggXCqWA==
Received: from lsv031125.swis.in-blr01.nxp.com (lsv031125.swis.in-blr01.nxp.com [10.12.177.172])
	by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 53D8B18000AC;
	Mon, 14 Dec 2026 18:39:59 +0800 (+08)
From: Shiv Prakash Gupta <shivprakash.gupta@nxp.com>
To: andi.shyti@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	peda@lysator.liu.se,
	linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: vikash.bansal@nxp.com,
	priyanka.jain@nxp.com,
	Shiv Prakash Gupta <shivprakash.gupta@nxp.com>
Subject: [PATCH v4 0/2] Add NXP PCA9641 I2C bus master arbiter support
Date: Mon, 14 Dec 2026 16:09:52 +0530
Message-Id: <20261214103954.6091-1-shivprakash.gupta@nxp.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This series adds a device tree binding and an I2C mux driver for the NXP
PCA9641 2-to-1 I2C bus master arbiter. The PCA9641 lets two upstream I2C
masters share a single downstream slave bus using a lock/grant protocol:
a master sets LOCK_REQ, waits for LOCK_GRANT, sets BUS_CONNECT to close
the switch, performs its transactions and then clears LOCK_REQ to release
the bus. The driver plugs into the i2c-mux core as an I2C_MUX_ARBITRATOR.
Ownership is awaited by polling or, when an interrupt is described and
its provider is suitable, with the INT0/INT1 output.

Changes in v4:
- Address review comments from Andi Shyti <andi.shyti@kernel.org>:
- Driver: use GENMASK() for PCA9641_MSK_ALL.
- Driver: drop the stop_irq label in pca9641_select_chan() and request
  ownership only when the preceding setup succeeded.
- Driver: drop the -EPROBE_DEFER check on client->irq in probe; the I2C
  core already defers probing in that case.

Changes in v3:
- Binding: unchanged, the Acked-by from Conor Dooley is retained.
- Driver: the interrupt is now an exclusive hard IRQ that is disabled
  while idle and armed only during select. The handler does not access
  the bus; it disables the line and wakes the waiter, which masks and
  acknowledges the sticky status under the parent adapter lock.
- Driver: unmask only LOCK_GRANT and always verify LOCK_GRANT in CONTR,
  so a spurious or missing interrupt only causes bounded polling.
- Driver: use polling when the interrupt provider needs bus locking, when
  the trigger is neither level low nor falling edge, or when the request
  fails.
- Driver: return -EOPNOTSUPP from select and deselect in atomic context;
  atomic transfers are not supported.
- Driver: cancel pending lock requests on failed acquisition and retry
  failed bus releases and interrupt cleanup from delayed work while the
  device remains bound.
- Driver: set the Reserve Time register to 0.
- Kconfig: describe only the implemented functionality.
- MAINTAINERS: move the entry to its alphabetical position.

Changes in v2:
- Binding: add Acked-by from Conor Dooley; no functional changes.
- Driver: drop IRQF_SHARED from the IRQ request.
- Driver: clear the latched LOCK_REQ on every timeout path in
  pca9641_select_chan() so a master that gives up does not block the
  peer master.
- Driver: reorder probe interrupt setup: mask all sources and clear
  stale INT_STATUS before requesting the IRQ.
- Driver: re-mask interrupts if i2c_mux_add_adapter() fails.
- Driver: unregister the child adapter before masking interrupts in
  pca9641_remove().
- Driver: use a named initializer for the i2c_device_id table.

Shiv Prakash Gupta (2):
  dt-bindings: i2c: Add NXP PCA9641 I2C bus master arbiter
  i2c: mux: Add NXP PCA9641 I2C bus master arbiter driver

 .../devicetree/bindings/i2c/nxp,pca9641.yaml  | 109 ++++
 MAINTAINERS                                   |   7 +
 drivers/i2c/muxes/Kconfig                     |  15 +
 drivers/i2c/muxes/Makefile                    |   1 +
 drivers/i2c/muxes/i2c-mux-pca9641.c           | 464 ++++++++++++++++++
 5 files changed, 596 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/i2c/nxp,pca9641.yaml
 create mode 100644 drivers/i2c/muxes/i2c-mux-pca9641.c

-- 
2.34.1

