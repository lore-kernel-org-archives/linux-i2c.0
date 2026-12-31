Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.121.32.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798705386;
	b=iB3Lo58mpTQRxSJ3WSRg1SeEm/H3iKYHjVyjm3iM4mpSEX/AznwbTUfUFUbvDjIaU/+f
	 TMC4eDaAfnMD1UiVmAM95coSsCq7v73NFJ7tYcuOaHtopN+vycEBcbK7j0vOeNaswTr/T
	 LWg8C++31rFGc7bS5roIV0gJlvOWLkuARC99hEpJ44EjoiGmi2ffrnRX5ao8XXERvKPSa
	 CyN1bwvVhNsxcEP7IRYJwt5GUKO1yC75DvgQUwtKsKW2AiztdygSV2g4YfmBWm5n8NIpo
	 n6z0VxSTnDesvN2fCgbyIBDVczAG7YNsLy0Oa2qPrUujy9XsnhtrVqx5lSH2yBKBXmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798705386;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vId+EHvXvCIWZiXgBvwcowCZVEX4W4ILKuUO1FcSIvU=;
	b=syZq2C/fH59E//W4WU7K4LXeRItYGU/N/yYR3NAYTjZ44471kM/VyyqU7yRCZAWO9GVz
	 u3+GxpMbrGL2n5F9wd7jOJ88r1SlKKWaZArBcL+KgsRagrTlwabPh7EDOKpQl7ImAnuIu
	 UhZjUHMnTbGxpZAHZ8IKyeMZVYMdAyQUwpJaMdMaZod7eACTW91SXGUOoNETyW6VqEnYr
	 PPv3cGPnFqP/IvfousPw5hbEtVkjZaUB0SsIlI+VMWk/p5QnTHBgvohF0Ry+bxzz27cyt
	 o+n4HZuDlyJRuoH3Kr13/CuISRwrnV7Asw3AjaU+bJypqERlsN7ic1QYBgFPuz6Vwnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=KBhSbWVB;
	arc=none smtp.remote-ip=92.121.32.54
Received: from inva129.nxp.com (inva129.nxp.com [92.121.32.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B5E2606A69B;
	Thu, 31 Dec 2026 08:23:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B5E2606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=KBhSbWVB
Received: from localhost (localhost [127.0.0.1])
	by inva129.nxp.com (Postfix) with ESMTP id 0309F600008E;
	Thu, 31 Dec 2026 09:22:59 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva129.nxp.com ([127.0.0.1])
 by localhost (inva129.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kYjxWiakfmBs; Thu, 31 Dec 2026 09:22:58 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
	by inva129.nxp.com (Postfix) with ESMTP id 1E5A8600008C;
	Thu, 31 Dec 2026 09:22:58 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva129.nxp.com 1E5A8600008C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
	s=nselector2; t=1798705378;
	bh=vId+EHvXvCIWZiXgBvwcowCZVEX4W4ILKuUO1FcSIvU=;
	h=From:To:Cc:Subject:Date:From;
	b=KBhSbWVBRC4y5j1/G/QQtkXNC4SX1jlOObqNWBKUUA7UV8/+6fvukNlb7+0Auynhr
	 56kJ0Lw9X+oK+DPr1fgiOIjMn/w6UabeeGXsPhjlgM76+ugu9TftrK3vfPsr6D3jtn
	 koY7M7v0R4Tgb07zaWGBcnt0lh5hpRWUOjiE9bP32DnncGudMeKGXTXR1N5LhW2LjL
	 hTmdvmtPZ6bGx37CeLUTvSjGOUEt+TsLtH6zaAhshJaRAGVf8DUA+lxGhCVuzqy/KU
	 b3531hgeszNVb7Q1+vxPvuzDCPCtB24DT/qKPpKQknhyBu/KC+tY04HOHmsl/E9hvi
	 afisbfroSkXqQ==
Received: from lsv031125.swis.in-blr01.nxp.com (lsv031125.swis.in-blr01.nxp.com [10.12.177.172])
	by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 80DFF18000AD;
	Thu, 31 Dec 2026 16:22:55 +0800 (+08)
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
Subject: [PATCH v6 0/2] Add NXP PCA9641 I2C bus master arbiter support
Date: Thu, 31 Dec 2026 13:52:51 +0530
Message-Id: <20261231082253.1969712-1-shivprakash.gupta@nxp.com>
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

The binding describes the INT_IN downstream interrupt input, but this
driver does not implement INT_IN interrupt forwarding; INT_IN and all
non-grant interrupt sources stay masked.

Changes in v6:
- Driver: add a shutdown callback that stops recovery work, masks the
  grant source and releases the bus. Free the IRQ only if the driver
  requested it, so a polling fallback never disables an unowned IRQ.
- Driver: replace the hard IRQ handler and the irq_chip callback
  inspection with an exclusive threaded oneshot IRQ. The IRQ thread only
  wakes the selector; all I2C accesses stay in select_chan().
- Driver: wait on a condition so a grant signalled while CONTR is being
  read causes an immediate recheck instead of an extra poll sleep.
- Driver: retry a failed level IRQ cleanup once before releasing the IRQ
  thread, and fall back to polling on repeated idle level interrupts.
- Driver: request a level-low IRQ with IRQF_NO_AUTOEN, set
  IRQ_DISABLE_UNLAZY before enabling it, so the polling fallback masks
  an asserted level line immediately instead of lazily.
- Driver: enable the vdd supply and deassert the optional shared RESET
  line without pulsing it, then wait for the recovery time before the
  first register access.
- Binding: make interrupt-controller depend only on interrupts.
- Binding: add interrupt-controller and #interrupt-cells to the
  interrupt example.
- MAINTAINERS: add the binding entry in the binding patch and the
  driver path in the driver patch.

Known limitation: on IRQ providers that use handle_simple_irq() without
masking a level line themselves, an asserted level-low line is not
masked while the oneshot thread runs. Use falling edge or polling on
such providers. The IRQF_NO_AUTOEN/IRQ_DISABLE_UNLAZY change above only
affects the polling fallback and does not remove this limitation.

Validation on Linux be3ef4e8a41c: arm64 W=1 build, module build and
modpost, checkpatch --strict, dt_binding_check, positive and negative
DT fixtures, and a host register and IRQ model with ASan and UBSan.
Sparse and QEMU were not available in this environment. Hardware
testing of v6 is pending.

Tool use: AI coding assistants were used in this revision to review the
previous review comments, propose and implement the driver and binding
changes, update the changelog, and develop and run the host model and
DT fixture tests. All changes were reviewed by the author.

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

 .../devicetree/bindings/i2c/nxp,pca9641.yaml  | 120 ++++
 MAINTAINERS                                   |   7 +
 drivers/i2c/muxes/Kconfig                     |  15 +
 drivers/i2c/muxes/Makefile                    |   1 +
 drivers/i2c/muxes/i2c-mux-pca9641.c           | 584 ++++++++++++++++++
 5 files changed, 727 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/i2c/nxp,pca9641.yaml
 create mode 100644 drivers/i2c/muxes/i2c-mux-pca9641.c

-- 
2.34.1

