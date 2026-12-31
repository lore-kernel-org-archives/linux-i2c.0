Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678460;
	b=oGJAVwqKCtykuXG4EAhYG/VSQS4O1X5dX4yaQ92zDAW5w4yXTYgas6bcv9tJXAznhnZU
	 Lu5nsff+O/zeMjWNJAdsPdvUXrx6lDJtAhHICXSMBS0GCOppHRGip8bGXY/93k5aZO93u
	 UlUlItY20ieB5zIIVpvcah4nZlNiXVTUr7ND0FEy5mS2FJ1qdv6U0IHKFZigd7vnooBGZ
	 FXejkLh+cEUoxq1G2Y4e2S1I8xAjJFlQiumYdwyR9aCQTnY28C8PfF2HVo3YqMKytASAp
	 K4dMt+SB/LCoXKlaDBx/V/0KStG+jjl4oLrWXXaBtKHAIa88pJaMVHV1BiW9nl3Sv9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678460;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=vey0JUrN7DIfr+K2HElCjaSb8YOL5ulOMyQCurqTqmQ=;
	b=qwYjiYEyNvqFIIw96ZthnBPh5SGrpS4Jry985TXGhwJqhppvhT7DS0AFVXOxGXe085SL
	 wvi0UwiARC0MZyT0HatlWlxRCe1GO5JMq0AcoMjiZiU+5SNtO6z7fC9NsSI97BBwVGxYJ
	 Dbac8C3OkBJ7+qIZQnq5lUgWNxz3gfGEKTQSZCsXhne2FLl3cmM+G+z5FGs/eKLiHFand
	 17eTLx1m+YmRiCVeo8rFIUqAGqbkDemAlsSee7lBFiFutigdDE7ToB2qc771I/wYKs50g
	 +ePQqor70zd8zDmVqQbV1Y1k3joN/VshkBLGkhn1Pb0+Z1YsTIRwIIZL0MTngsWQxDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=athL5wgv;
	arc=none smtp.remote-ip=209.85.167.179
Received: from mail-oi1-f179.google.com (mail-oi1-f179.google.com [209.85.167.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DC7860A2605
	for <linux-i2c@vger.kernel.org>; Thu, 31 Dec 2026 00:54:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DC7860A2605
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=athL5wgv
Received: by mail-oi1-f179.google.com with SMTP id 5614622812f47-5876ee16bb9so3986945b6e.3
        for <linux-i2c@vger.kernel.org>; Wed, 30 Dec 2026 16:54:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678458; x=1799283258; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vey0JUrN7DIfr+K2HElCjaSb8YOL5ulOMyQCurqTqmQ=;
        b=athL5wgvBhlFZcKSpHn+Rf51K4gS1nkgRAwP82U7EWQMrOpVkqBu9fj6lej0D0gG9Y
         Q/4nbnf+a7uRQMAJFtKBhrjXtFbkjWrzRl3QSi/xzpWqn1VbD2Ej6LDwCYVQmDfjZeK3
         zxlINW6GbHEHUrsRegaokPqMgMr4+3JyWG4ysgGGcxbu8g264cXLQaumqOH3hNVOi6nA
         NZva/3W1sFgnkwEom8vJSzNu0+OaNbwwMN7/Bp0GqzJUHBHHEMR7S+TdAgIJkMyz7fL6
         xiKmBwINRYe8MltLd/T7sB6l8gIFDBizBnhe87pc7/lcpcgRVcjy6KdqFetLA/cFZiWP
         cMmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678458; x=1799283258;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vey0JUrN7DIfr+K2HElCjaSb8YOL5ulOMyQCurqTqmQ=;
        b=lTDiBT86x5b4BeF7+DKAUXrVaZz9+KcN12mfqxHV1R4KrYN4KHjBetrFdQ0XCRf4vZ
         84IBqTohbnYZ45N6MI2wLWxWlNltUWBpwG6EEf1fLL0AW8eGXZ3s90YxQew916YhWR60
         ntqFImflIf7u/+pSKzFNk3o6OysRPIhScssNTpJWi/n7QUXj0zbP1GSfMLIFVIKIu3oa
         ntr9KVoD4Cg9BpZ6tZ7qnZZlx83A8lNQm7/kQhdBm5sCm3w1/lLZO67cG/165+4Otobw
         UNCrVQr8Z2ljry/tMa2DXiAzZUZjeWAKhocyUwctwcICYFZd5HJE9lvCGfq/TLgnHAs7
         gkcg==
X-Forwarded-Encrypted: i=1; AL+hErFFhC3YOZbEI/NHBD65XHdncfkIp+VjHLBiGGGWMQngHlhkwSO3sZbh0e3L3SEwrJfFMPsrg20wQ0Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxU23zgukeamrY5S5BHHl38xeTXjtbcXMsJZQ/lqNbOwcjvtTy
	OxPxg3pkDJ2B7naHRDnD7+g15avgLHEHSzY+2HIZAjTq+wPnTVPDuqJP
X-Gm-Gg: AZFdTZd75ozhMXyq2C9hYuN4NCwyDKc/YM1kUJMzuDRoeycV3YRFSxZqdDz87qx2dJ7
	rvk0NmTC6lPUmNmX4hPEPHTue83Tr2+oONo4SJYE/ti0/dxOPuukRfXtNkdIza/ZfDFJFHWxCeU
	ZRu3JeB+fEI0zk38hIwXi5VVdL9TTwEzx5XkJzaAOcBMxDuejVGkHocNI+ATQRriGU8GXHWD9yN
	xY2UE2gxd9xsNCmhN171VRmn91X0c5zUXwGTCuRRNKp0FaERU6/oQhvGH3HWmpyY0yR2W09SrQu
	qHaK/ao6wy9aZ0wDMiXXYZVAh8US1XD+kEsLZyRZtnRtrsxnb57hoglVcMayxkBMvjdgbtT1d3Q
	zi9yoPUO6Q2Rl1DgGTZUW25sviq4fS9Nv9VyhSWafbnLiGkKh74DZLhzBfK3xpLkwfiHzoKyP4U
	l1T9FIGBfqoLJu5xB5zBxbYSrXadza65ki6dYP04YraLLkk3G9B8FKQpI/NOqz/i/Q3TSPwHJSB
	tMAgCkyaNTqvU/aCRY/q6ActkX9n9XkINDtDfgeFM3gUZARq6y1cOrB2TJxAfoillydWNsqMloS
	l6tQo5mhMJ3aBO7eR8QXXUNk56/6LxE9lpXNIkOibbpz6XgQt22OsOX82EyXj3l3zYCMgsdpPed
	+OiGeEmNhJtY2slodo/Oc0N/D4gxj+K5mDSV/JLjsIpT9ZxuoTRHwyMpSAuV0zeCvnkDo/BLH8t
	+naTuF6obYdHf6kSylEjuAdGiXehbyBOKNoqFK0Gxs1FBCVeJT+SBTap7zMiqpMZ6rzm7q2UGFb
	4n3sNFakHqzfZA4bk26Ha7B
X-Received: by 2002:a05:6808:f05:b0:574:9463:54f7 with SMTP id 5614622812f47-589a4d6f98cmr21246668b6e.49.1798678458100;
        Wed, 30 Dec 2026 16:54:18 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:17 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:40 -0700
Subject: [PATCH v7 13/25] i2c: cadence: Restore dividers only for a
 prepared clock increase
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-13-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Michal Simek <michal.simek@amd.com>, Andi Shyti <andi.shyti@kernel.org>, 
 Wolfram Sang <wsa@kernel.org>, 
 Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>, 
 linux-arm-kernel@lists.infradead.org, linux-i2c@vger.kernel.org
X-Mailer: b4 0.17-dev

If the controller rejects a faster input clock or an earlier notifier
vetoes the change, the abort handler can still rewrite the control
register. Writing the cached value can clear HOLD during a repeated
start or replace the live slave configuration with master settings.

Veto PRE if a master transfer is already active. Restore the old
dividers only on an ABORT matching a prepared increase. Update just
the live control register's divider fields and serialize slave-mode
writes so clock changes preserve the active mode and transfer bits.
If the controller is suspended, cache the dividers for runtime resume.

The active-transfer veto can reject shared clock changes, including
Zynq CPU frequency changes. A later patch replaces it with a bounded
message drain once the clock core guarantees completion for every PRE.

Serialize every controller reset with divider updates as well.
Shutdown otherwise can clear HOLD between a notifier's read and
write, only for the notifier to restore the stale HOLD value.

Reserve a master transfer before resuming the controller, so a rejected
atomic transfer cannot overwrite its owner's registers. Count enables
held by runtime PM and atomic transfers, restoring the controller only
on the first enable. A failed enable must leave the count unchanged.

Admission and completion add two IRQ-saving critical sections per
transfer attempt. They exclude clock callbacks from live master
register updates; neither the FIFO data path nor its interrupt path
takes this lock. Atomic transfers also serialize controller restore,
but release their clock reference in the completion critical section.
This needs three controller-lock sections rather than four. Drop the
physical clock enable after releasing the raw lock, preserving the
clock framework lock order on PREEMPT_RT.

Accept this fixed lock and IRQ-masking cost on every transfer attempt,
including short transfers with a stable input clock. An unlocked
admission would race PRE's divider update, and an unlocked completion
would race a standalone POST's deferred register update. Keeping those
races closed is worth the per-attempt cost; do not extend the critical
sections to per-byte or FIFO interrupt processing.

Reject atomic transfers while the controller is in slave mode: switching
to master requires a sleeping delay. Threaded transfers retain their
idle-slave mode switch and restore the slave role after the transfer.

A standalone POST can arrive without PRE excluding master transfers.
Cache its dividers while a transfer owns the control register and
install them under clk_lock when that transfer finishes. This avoids
racing a master read-modify-write of the same register. Clock changes
reported without PRE cannot be vetoed by this driver.

Check for nested changes even while the clock is gated. Validate
and cache the proposed dividers in PRE so a resume during the clock
change restores values safe for the proposed rate. POST then applies
the actual rate if the provider delivered a different one, without
repeating the register write when PRE installed the right dividers.

If the input clock speeds up after probe samples its rate, probe can
overwrite the notifier's new dividers and run SCL faster than requested.
Hold the input rate stable until the initial dividers are cached. Fail
probe on notifier registration errors when CCF is enabled; otherwise
the registration stub always returns -ENOTSUPP.

Fixes: df8eb5691c48 ("i2c: Add driver for Cadence I2C controller")
Fixes: 8b51a8e64443 ("i2c: cadence: Implement save restore")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Michal Simek <michal.simek@amd.com>
Cc: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa@kernel.org>
Cc: Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-i2c@vger.kernel.org
---
 drivers/i2c/busses/i2c-cadence.c | 251 +++++++++++++++++++++++++++++----------
 1 file changed, 187 insertions(+), 64 deletions(-)

diff --git a/drivers/i2c/busses/i2c-cadence.c b/drivers/i2c/busses/i2c-cadence.c
index eb690aa16d17..6b5f809b2f40 100644
--- a/drivers/i2c/busses/i2c-cadence.c
+++ b/drivers/i2c/busses/i2c-cadence.c
@@ -17,6 +17,7 @@
 #include <linux/pm_runtime.h>
 #include <linux/pinctrl/consumer.h>
 #include <linux/reset.h>
+#include <linux/spinlock.h>
 
 /* Register offsets for the I2C device. */
 #define CDNS_I2C_CR_OFFSET		0x00 /* Control Register, RW */
@@ -175,11 +176,16 @@ enum cdns_i2c_slave_state {
  * @send_count:		Number of bytes still expected to send
  * @recv_count:		Number of bytes still expected to receive
  * @curr_recv_count:	Number of bytes to be received in current transfer
- * @input_clk:		Input clock to I2C controller
+ * @input_clk:		Input rate used for the cached dividers
  * @i2c_clk:		Maximum I2C clock speed
  * @bus_hold_flag:	Flag used in repeated start for clearing HOLD bit
  * @clk:		Pointer to struct clk
  * @clk_rate_change_nb:	Notifier block for clock rate changes
+ * @clk_guard:		Clock change that reserved the controller
+ * @clk_lock:		Serializes divider updates with clock gating and restore
+ * @clk_users:		Clock enables held by runtime PM and atomic transfers
+ * @clk_update_pending:	Cached dividers to install after the master transfer
+ * @xfer_active:		Master transfer in progress
  * @reset:		Reset control for the device
  * @quirks:		flag for broken hold bit usage in r1p10
  * @ctrl_reg:		Cached value of the control register.
@@ -210,6 +216,11 @@ struct cdns_i2c {
 	unsigned int bus_hold_flag;
 	struct clk *clk;
 	struct notifier_block clk_rate_change_nb;
+	struct clk_notifier_guard clk_guard;
+	raw_spinlock_t clk_lock;
+	unsigned int clk_users;
+	bool clk_update_pending;
+	bool xfer_active;
 	struct reset_control *reset;
 	u32 quirks;
 	u32 ctrl_reg;
@@ -237,12 +248,19 @@ struct cdns_platform_data {
  * cdns_i2c_init -  Controller initialisation
  * @id:		Device private data structure
  *
- * Initialise the i2c controller.
+ * Restore the controller on the first clock enable. Atomic transfers can
+ * enable the clock on top of the runtime PM reference without resetting it.
  *
  */
 static void cdns_i2c_init(struct cdns_i2c *id)
 {
+	guard(raw_spinlock_irqsave)(&id->clk_lock);
+
+	if (id->clk_users++)
+		return;
+
 	cdns_i2c_writereg(id->ctrl_reg, CDNS_I2C_CR_OFFSET);
+	id->clk_update_pending = false;
 	/*
 	 * Cadence I2C controller has a bug wherein it generates
 	 * invalid read transaction after HW timeout in master receiver mode.
@@ -265,6 +283,13 @@ static int cdns_i2c_runtime_suspend(struct device *dev)
 {
 	struct cdns_i2c *xi2c = dev_get_drvdata(dev);
 
+	/* Stop notifier writes before dropping the last clock enable. */
+	scoped_guard(raw_spinlock_irqsave, &xi2c->clk_lock) {
+		if (!xi2c->clk_users)
+			return 0;
+		xi2c->clk_users--;
+	}
+
 	clk_disable(xi2c->clk);
 
 	return 0;
@@ -293,6 +318,56 @@ static int cdns_i2c_runtime_resume(struct device *dev)
 	return 0;
 }
 
+static int cdns_i2c_begin_xfer(struct cdns_i2c *id, bool atomic)
+{
+	guard(raw_spinlock_irqsave)(&id->clk_lock);
+
+#if IS_ENABLED(CONFIG_I2C_SLAVE)
+	/* Switching from slave to master requires a sleepable settling delay. */
+	if (atomic && id->dev_mode == CDNS_I2C_MODE_SLAVE)
+		return -EAGAIN;
+#endif
+
+	if (id->xfer_active)
+		return -EAGAIN;
+
+	id->xfer_active = true;
+	return 0;
+}
+
+/* clk_lock protects cached dividers and every idle-time divider write. */
+static void cdns_i2c_update_dividers(struct cdns_i2c *id)
+{
+	u32 live_reg;
+
+	lockdep_assert_held(&id->clk_lock);
+
+	if (id->clk_users) {
+		/* Preserve the live role and transfer bits. */
+		live_reg = cdns_i2c_readreg(CDNS_I2C_CR_OFFSET);
+		live_reg &= ~(CDNS_I2C_CR_DIVA_MASK |
+			      CDNS_I2C_CR_DIVB_MASK | CDNS_I2C_CR_CLR_FIFO);
+		live_reg |= id->ctrl_reg & (CDNS_I2C_CR_DIVA_MASK |
+					   CDNS_I2C_CR_DIVB_MASK);
+		cdns_i2c_writereg(live_reg, CDNS_I2C_CR_OFFSET);
+	}
+	id->clk_update_pending = false;
+}
+
+static void cdns_i2c_end_xfer(struct cdns_i2c *id, bool atomic)
+{
+	scoped_guard(raw_spinlock_irqsave, &id->clk_lock) {
+		id->xfer_active = false;
+		if (id->clk_update_pending)
+			cdns_i2c_update_dividers(id);
+		if (atomic)
+			id->clk_users--;
+	}
+	/* Clock enable_lock cannot nest under the raw controller lock on RT. */
+	if (atomic)
+		clk_disable(id->clk);
+}
+
 /**
  * cdns_i2c_clear_bus_hold - Clear bus hold bit
  * @id:	Pointer to driver data struct
@@ -315,22 +390,41 @@ static inline bool cdns_is_holdquirk(struct cdns_i2c *id, bool hold_wrkaround)
 #if IS_ENABLED(CONFIG_I2C_SLAVE)
 static void cdns_i2c_set_mode(enum cdns_i2c_mode mode, struct cdns_i2c *id)
 {
-	/* Disable all interrupts */
-	cdns_i2c_writereg(CDNS_I2C_IXR_ALL_INTR_MASK, CDNS_I2C_IDR_OFFSET);
+	scoped_guard(raw_spinlock_irqsave, &id->clk_lock) {
+		/* Disable all interrupts */
+		cdns_i2c_writereg(CDNS_I2C_IXR_ALL_INTR_MASK,
+				  CDNS_I2C_IDR_OFFSET);
 
-	/* Clear FIFO and transfer size */
-	cdns_i2c_writereg(CDNS_I2C_CR_CLR_FIFO, CDNS_I2C_CR_OFFSET);
+		/* Clear FIFO and transfer size */
+		cdns_i2c_writereg(CDNS_I2C_CR_CLR_FIFO,
+				  CDNS_I2C_CR_OFFSET);
 
-	/* Update device mode and state */
-	id->dev_mode = mode;
-	id->slave_state = CDNS_I2C_SLAVE_STATE_IDLE;
+		/* Update device mode and state */
+		id->dev_mode = mode;
+		id->slave_state = CDNS_I2C_SLAVE_STATE_IDLE;
 
-	switch (mode) {
-	case CDNS_I2C_MODE_MASTER:
-		/* Enable i2c master */
-		cdns_i2c_writereg(id->ctrl_reg_diva_divb |
-				  CDNS_I2C_CR_MASTER_EN_MASK,
-				  CDNS_I2C_CR_OFFSET);
+		if (mode == CDNS_I2C_MODE_MASTER) {
+			/* Enable i2c master */
+			cdns_i2c_writereg(id->ctrl_reg_diva_divb |
+					  CDNS_I2C_CR_MASTER_EN_MASK,
+					  CDNS_I2C_CR_OFFSET);
+		} else {
+			/* Enable i2c slave */
+			cdns_i2c_writereg(id->ctrl_reg_diva_divb &
+					  CDNS_I2C_CR_SLAVE_EN_MASK,
+					  CDNS_I2C_CR_OFFSET);
+
+			/* Setting slave address */
+			cdns_i2c_writereg(id->slave->addr & CDNS_I2C_ADDR_MASK,
+					  CDNS_I2C_ADDR_OFFSET);
+
+			/* Enable slave send/receive interrupts */
+			cdns_i2c_writereg(CDNS_I2C_IXR_SLAVE_INTR_MASK,
+					  CDNS_I2C_IER_OFFSET);
+		}
+	}
+
+	if (mode == CDNS_I2C_MODE_MASTER) {
 		/*
 		 * This delay is needed to give the IP some time to switch to
 		 * the master mode. With lower values(like 110 us) i2cdetect
@@ -338,21 +432,6 @@ static void cdns_i2c_set_mode(enum cdns_i2c_mode mode, struct cdns_i2c *id)
 		 * trigger a timeout interrupt.
 		 */
 		usleep_range(115, 125);
-		break;
-	case CDNS_I2C_MODE_SLAVE:
-		/* Enable i2c slave */
-		cdns_i2c_writereg(id->ctrl_reg_diva_divb &
-				  CDNS_I2C_CR_SLAVE_EN_MASK,
-				  CDNS_I2C_CR_OFFSET);
-
-		/* Setting slave address */
-		cdns_i2c_writereg(id->slave->addr & CDNS_I2C_ADDR_MASK,
-				  CDNS_I2C_ADDR_OFFSET);
-
-		/* Enable slave send/receive interrupts */
-		cdns_i2c_writereg(CDNS_I2C_IXR_SLAVE_INTR_MASK,
-				  CDNS_I2C_IER_OFFSET);
-		break;
 	}
 }
 
@@ -444,7 +523,9 @@ static irqreturn_t cdns_i2c_slave_isr(void *ptr)
 			  CDNS_I2C_IXR_RX_UNF | CDNS_I2C_IXR_TX_OVF)) {
 		id->slave_state = CDNS_I2C_SLAVE_STATE_IDLE;
 		i2c_slave_event(id->slave, I2C_SLAVE_STOP, NULL);
-		cdns_i2c_writereg(CDNS_I2C_CR_CLR_FIFO, CDNS_I2C_CR_OFFSET);
+		scoped_guard(raw_spinlock_irqsave, &id->clk_lock)
+			cdns_i2c_writereg(CDNS_I2C_CR_CLR_FIFO,
+					  CDNS_I2C_CR_OFFSET);
 	}
 
 	return IRQ_HANDLED;
@@ -911,6 +992,8 @@ static void cdns_i2c_master_reset(struct i2c_adapter *adap)
 	struct cdns_i2c *id = adap->algo_data;
 	u32 regval;
 
+	guard(raw_spinlock_irqsave)(&id->clk_lock);
+
 	/* Disable the interrupts */
 	cdns_i2c_writereg(CDNS_I2C_IXR_ALL_INTR_MASK, CDNS_I2C_IDR_OFFSET);
 	/* Clear the hold bit and fifos */
@@ -1098,9 +1181,15 @@ static int cdns_i2c_master_xfer(struct i2c_adapter *adap, struct i2c_msg *msgs,
 	bool change_role = false;
 #endif
 
+	ret = cdns_i2c_begin_xfer(id, false);
+	if (ret)
+		return ret;
+
 	ret = pm_runtime_resume_and_get(id->dev);
-	if (ret < 0)
+	if (ret < 0) {
+		cdns_i2c_end_xfer(id, false);
 		return ret;
+	}
 
 #if IS_ENABLED(CONFIG_I2C_SLAVE)
 	/* Check i2c operating mode and switch if possible */
@@ -1128,6 +1217,7 @@ static int cdns_i2c_master_xfer(struct i2c_adapter *adap, struct i2c_msg *msgs,
 		cdns_i2c_set_mode(CDNS_I2C_MODE_SLAVE, id);
 #endif
 
+	cdns_i2c_end_xfer(id, false);
 	pm_runtime_put_autosuspend(id->dev);
 	return ret;
 }
@@ -1152,18 +1242,23 @@ static int cdns_i2c_master_xfer_atomic(struct i2c_adapter *adap, struct i2c_msg
 		return 0;
 	}
 
-	ret = cdns_i2c_runtime_resume(id->dev);
+	ret = cdns_i2c_begin_xfer(id, true);
 	if (ret)
 		return ret;
 
+	ret = cdns_i2c_runtime_resume(id->dev);
+	if (ret) {
+		cdns_i2c_end_xfer(id, false);
+		return ret;
+	}
+
 	id->atomic = true;
 	ret = cdns_i2c_master_common_xfer(adap, msgs, num);
 	if (!ret)
 		ret = num;
 
 	id->atomic = false;
-	cdns_i2c_runtime_suspend(id->dev);
-
+	cdns_i2c_end_xfer(id, true);
 	return ret;
 }
 
@@ -1312,7 +1407,7 @@ static int cdns_i2c_calc_divs(unsigned long *f, unsigned long input_clk,
 static int cdns_i2c_setclk(unsigned long clk_in, struct cdns_i2c *id)
 {
 	unsigned int div_a, div_b;
-	unsigned int ctrl_reg;
+	u32 ctrl_reg;
 	int ret = 0;
 	unsigned long fscl = id->i2c_clk;
 
@@ -1320,12 +1415,23 @@ static int cdns_i2c_setclk(unsigned long clk_in, struct cdns_i2c *id)
 	if (ret)
 		return ret;
 
+	guard(raw_spinlock_irqsave)(&id->clk_lock);
+
+	/* POST normally confirms the dividers already installed by PRE. */
+	if (id->input_clk == clk_in)
+		return 0;
+
+	id->input_clk = clk_in;
 	ctrl_reg = id->ctrl_reg;
 	ctrl_reg &= ~(CDNS_I2C_CR_DIVA_MASK | CDNS_I2C_CR_DIVB_MASK);
 	ctrl_reg |= ((div_a << CDNS_I2C_CR_DIVA_SHIFT) |
 			(div_b << CDNS_I2C_CR_DIVB_SHIFT));
 	id->ctrl_reg = ctrl_reg;
-	cdns_i2c_writereg(ctrl_reg, CDNS_I2C_CR_OFFSET);
+	/* A standalone POST may arrive without PRE having excluded transfers. */
+	if (id->xfer_active)
+		id->clk_update_pending = true;
+	else
+		cdns_i2c_update_dividers(id);
 #if IS_ENABLED(CONFIG_I2C_SLAVE)
 	id->ctrl_reg_diva_divb = ctrl_reg & (CDNS_I2C_CR_DIVA_MASK |
 				 CDNS_I2C_CR_DIVB_MASK);
@@ -1355,9 +1461,6 @@ static int cdns_i2c_clk_notifier_cb(struct notifier_block *nb, unsigned long
 	struct clk_notifier_data *ndata = data;
 	struct cdns_i2c *id = to_cdns_i2c(nb);
 
-	if (pm_runtime_suspended(id->dev))
-		return NOTIFY_OK;
-
 	switch (event) {
 	case PRE_RATE_CHANGE:
 	{
@@ -1366,28 +1469,36 @@ static int cdns_i2c_clk_notifier_cb(struct notifier_block *nb, unsigned long
 		unsigned int div_a, div_b;
 		int ret;
 
-		ret = cdns_i2c_calc_divs(&fscl, input_clk, &div_a, &div_b);
+		if (clk_notifier_is_prepared(&id->clk_guard, ndata))
+			return NOTIFY_STOP;
+		/* Do not change dividers while a transfer owns the controller. */
+		scoped_guard(raw_spinlock_irqsave, &id->clk_lock) {
+			if (id->xfer_active ||
+			    !clk_notifier_prepare(&id->clk_guard, ndata))
+				return NOTIFY_STOP;
+		}
+
+		if (input_clk > ndata->old_rate)
+			ret = cdns_i2c_setclk(input_clk, id);
+		else
+			ret = cdns_i2c_calc_divs(&fscl, input_clk, &div_a, &div_b);
 		if (ret) {
+			clk_notifier_complete(&id->clk_guard, ndata);
 			dev_warn(id->adap.dev.parent,
 					"clock rate change rejected\n");
 			return NOTIFY_STOP;
 		}
 
-		/* scale up */
-		if (ndata->new_rate > ndata->old_rate)
-			cdns_i2c_setclk(ndata->new_rate, id);
-
 		return NOTIFY_OK;
 	}
 	case POST_RATE_CHANGE:
-		id->input_clk = ndata->new_rate;
-		/* scale down */
-		if (ndata->new_rate < ndata->old_rate)
+		if (clk_notifier_complete(&id->clk_guard, ndata) ||
+		    !clk_notifier_is_prepared(&id->clk_guard, ndata))
 			cdns_i2c_setclk(ndata->new_rate, id);
 		return NOTIFY_OK;
 	case ABORT_RATE_CHANGE:
-		/* scale up */
-		if (ndata->new_rate > ndata->old_rate)
+		if (clk_notifier_complete(&id->clk_guard, ndata) &&
+		    ndata->new_rate > ndata->old_rate)
 			cdns_i2c_setclk(ndata->old_rate, id);
 		return NOTIFY_OK;
 	default:
@@ -1550,16 +1661,6 @@ static int cdns_i2c_probe(struct platform_device *pdev)
 		return dev_err_probe(&pdev->dev, ret,
 				     "Failed to de-assert reset.\n");
 
-	pm_runtime_set_autosuspend_delay(id->dev, CNDS_I2C_PM_TIMEOUT);
-	pm_runtime_use_autosuspend(id->dev);
-	pm_runtime_set_active(id->dev);
-	pm_runtime_enable(id->dev);
-
-	id->clk_rate_change_nb.notifier_call = cdns_i2c_clk_notifier_cb;
-	if (clk_notifier_register(id->clk, &id->clk_rate_change_nb))
-		dev_warn(&pdev->dev, "Unable to register clock notifier.\n");
-	id->input_clk = clk_get_rate(id->clk);
-
 	ret = of_property_read_u32(pdev->dev.of_node, "clock-frequency",
 			&id->i2c_clk);
 	if (ret || (id->i2c_clk > I2C_MAX_FAST_MODE_FREQ))
@@ -1577,7 +1678,22 @@ static int cdns_i2c_probe(struct platform_device *pdev)
 
 	cdns_i2c_detect_transfer_size(id);
 
-	ret = cdns_i2c_setclk(id->input_clk, id);
+	raw_spin_lock_init(&id->clk_lock);
+	id->clk_rate_change_nb.notifier_call = cdns_i2c_clk_notifier_cb;
+	ret = clk_notifier_register(id->clk, &id->clk_rate_change_nb);
+	if (ret && IS_ENABLED(CONFIG_COMMON_CLK)) {
+		dev_err_probe(&pdev->dev, ret,
+			      "Failed to register clock notifier\n");
+		goto err_assert_reset;
+	}
+
+	/* Keep probe from overwriting newer dividers set by the notifier. */
+	ret = clk_rate_exclusive_get(id->clk);
+	if (ret)
+		goto err_clk_notifier_unregister;
+
+	ret = cdns_i2c_setclk(clk_get_rate(id->clk), id);
+	clk_rate_exclusive_put(id->clk);
 	if (ret) {
 		dev_err(&pdev->dev, "invalid SCL clock: %u Hz\n", id->i2c_clk);
 		ret = -EINVAL;
@@ -1592,19 +1708,26 @@ static int cdns_i2c_probe(struct platform_device *pdev)
 	}
 	cdns_i2c_init(id);
 
+	pm_runtime_set_autosuspend_delay(id->dev, CNDS_I2C_PM_TIMEOUT);
+	pm_runtime_use_autosuspend(id->dev);
+	pm_runtime_set_active(id->dev);
+	pm_runtime_enable(id->dev);
+
 	ret = i2c_add_adapter(&id->adap);
 	if (ret < 0)
-		goto err_clk_notifier_unregister;
+		goto err_disable_pm;
 
 	dev_info(&pdev->dev, "%u kHz mmio %08lx irq %d\n",
 		 id->i2c_clk / 1000, (unsigned long)r_mem->start, irq);
 
 	return 0;
 
-err_clk_notifier_unregister:
-	clk_notifier_unregister(id->clk, &id->clk_rate_change_nb);
+err_disable_pm:
 	pm_runtime_disable(&pdev->dev);
 	pm_runtime_set_suspended(&pdev->dev);
+err_clk_notifier_unregister:
+	clk_notifier_unregister(id->clk, &id->clk_rate_change_nb);
+err_assert_reset:
 	reset_control_assert(id->reset);
 	return ret;
 }

-- 
2.53.0

