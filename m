Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.121.32.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798323054;
	b=CCuXnS4b65Bz8VGs/qAro67w+1TKszCYqtjLB7XoF5QUpgLbNiGsxGtAQqEa1zXB0WY6
	 /CZey3Fdr3l7tJOKZhyO0br3152W6JJjHPWX3+GyBoZ9d3yjlq4kZqNcomoxVS5iHk/42
	 KZ3jmn29TeIyB25o+tTg8RHppZ8EBpoug1VrE8hN2b4U75+5wH5W4a3xj2Xgu1exBzxaB
	 +RgRja27V5QQz0ZatKC1bsBSFKnDJfl4GJRKRMYvS+rKGxBoy+XgvwSNJUShUgOXmCOgW
	 9/+wG02sJ7auQGP4h12hL5icBUF4lWXNb5vD8SxIjI+WcFhc6TzXkUXbxiRSr77zQAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798323054;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HwSPQRSyK8ZcIlmzgjZjccbSw4eTsH2umI/IWbrOEsM=;
	b=LcgrIV3QgYav04qAppMgweZrFd+oN0fsysFHPks3tBzMXWlyJn8t7zRxcfcHutuWCpaa
	 hItQJbuTIAgUUWGk9aUtrCIm0BJ9Y0QpPTMHAvNoZ3J6kEef4F53SKrOTwqFc0RkbuLPF
	 XQLagYlB/mhYbhYLts6s9Js8q+OgSoegEG67oeksIoxID4g1LSLMCcx3jmOha3lhQlFhn
	 f5GE9cPwaK1P8FHq1je2Kog9OT1gYjE7Z3hUrQQay3iuoyCHFYn8o426RWqm1J4LQH9nv
	 Pc5Lxy6/WxA5diSQiayiCtNL88ap6WY/sErq+UtUOJlQfKfG3PUuBw0yMMfEdU8Snzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=dT3TojFf;
	arc=none smtp.remote-ip=92.121.32.54
Received: from inva129.nxp.com (inva129.nxp.com [92.121.32.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12DF9606A31A;
	Sat, 26 Dec 2026 22:10:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12DF9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=dT3TojFf
Received: from localhost (localhost [127.0.0.1])
	by inva129.nxp.com (Postfix) with ESMTP id C1D6B6000096;
	Sat, 26 Dec 2026 23:10:45 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva129.nxp.com ([127.0.0.1])
 by localhost (inva129.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WBTrlqcH295M; Sat, 26 Dec 2026 23:10:45 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
	by inva129.nxp.com (Postfix) with ESMTP id 0FC3B6000092;
	Sat, 26 Dec 2026 23:10:45 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva129.nxp.com 0FC3B6000092
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
	s=nselector2; t=1798323045;
	bh=HwSPQRSyK8ZcIlmzgjZjccbSw4eTsH2umI/IWbrOEsM=;
	h=From:To:Cc:Subject:Date:From;
	b=dT3TojFfYs2KTaR96y/svLP+1hMC1c2eE1QHZw+tuZFn46K66msMvyacBa28erYnq
	 wylEryE/HSTsmGqBZ0zuYKQTj88rpmkvtzYbjiM55WIKz1Zdsy24AFSMv1YowXAXgj
	 0SCvCL4rSEwssNt1fiFr6+TmPTbKttpRCOJZgw4pHNF/sCYLPXljOR5XzVpoIDfULi
	 U2xSh8fVX5Zdeo+m/CfK9HUDrSDhu/HMmvDVfeMSYykfaecoc7jQlzG36ERhTVoadu
	 4JfLwzij6hxCjCnSfk4BUewt3wNuDaaRqtNEND8z/RvQm7k8A77MKJeZta0uq7jjR8
	 4PnZo+7f/JsMw==
Received: from lsv031125.swis.in-blr01.nxp.com (lsv031125.swis.in-blr01.nxp.com [10.12.177.172])
	by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 7DB9C18000AD;
	Sun, 27 Dec 2026 06:10:42 +0800 (+08)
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
Subject: [PATCH v5 0/2] Add NXP PCA9641 I2C bus master arbiter support
Date: Sun, 27 Dec 2026 03:40:36 +0530
Message-Id: <20261226221038.4069835-1-shivprakash.gupta@nxp.com>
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

Changes in v5:
- Binding: describe the hardware rather than the driver: INT0/INT1 is an
  active-low output; add optional reset-gpios, vdd-supply,
  interrupt-controller and #interrupt-cells for the INT_IN input.
- Binding: use IRQ_TYPE_LEVEL_LOW in the interrupt example.
- Binding: drop the Acked-by from Conor Dooley because the binding
  changed; a fresh review is requested.
- Driver: set IRQ_DISABLE_UNLAZY so a level-low interrupt is masked in
  the hard handler. The handler disables only a level-triggered line;
  an edge line stays enabled so a stale replayed edge cannot hide the
  next genuine grant.
- Driver: mask and acknowledge the device interrupt before disabling the
  Linux IRQ, and clear any stale arbitration status before unmasking.
- Driver: request ownership first and arm the interrupt only when the
  bus is not granted immediately; mask repair is done only when a
  previous cleanup failed.
- Driver: back off failed release/cleanup retries from 100 ms up to
  30 s instead of retrying every 100 ms.
- Driver: use irq_get_chip() on the leaf chip instead of walking
  parent_data, after the IRQ is requested disabled. Free the IRQ and
  poll if the chip has bus-lock callbacks or no mask/disable callback.
- Driver: the INT_IN interrupt controller, RESET and VDD are described
  in the binding but not handled by the driver in this series.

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

 .../devicetree/bindings/i2c/nxp,pca9641.yaml  | 119 ++++
 MAINTAINERS                                   |   7 +
 drivers/i2c/muxes/Kconfig                     |  15 +
 drivers/i2c/muxes/Makefile                    |   1 +
 drivers/i2c/muxes/i2c-mux-pca9641.c           | 515 ++++++++++++++++++
 5 files changed, 657 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/i2c/nxp,pca9641.yaml
 create mode 100644 drivers/i2c/muxes/i2c-mux-pca9641.c

-- 
2.34.1

