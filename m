Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506111;
	b=V5z4UqyjCM+zXRuD7IBrD9IteCaoqw/CbJQeGvO5qLqGUj+W0e5gCP8ABmVdnefvWqbc
	 kCkZKsrhfFSYYXC71XIy+TdZLfhyKENBxpInBQAsdmhMzHmedZO3+erVNeMQefyBROCL3
	 kDow3cQxeJHJbA/u84VU4OQNoFTMm5Ucs7xHXznaq1BYvwbCF782pm3faAF/KClP5vY2k
	 bHf6WmNQxHqNfpO7iE1sF5qxPdE1DKXmdZze9+4aIeRnvTL9WPdqZERmxNpe50HK0+ZBi
	 tbc9uhLkmfZmzs+Rmu0sLeEoQ9OSCsNiXt8SRliKazTCnvXyfyl1kmyElGPzR8zOePQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=onPgA/ZHbylHdskywfIW2u2o5Tug0f21+j4ynIq1wak=;
	b=I590zAJzVCMOGzvi+8ocTZQcRY1JOGlepJCn/y6/DiC8B+ba2abQ9H0IuyGcga753Aie
	 WWmluD48xgUx0XI262mHcUdr6efvZgDtRM+Zk6rkWxdmxDbYKyPI/81OGSxXSAuyBBlNK
	 AgYVeqxyXX63v/TxxawueuS3S06lc6napYW2ZKg1+DXDTQFNF8kY0QE9cASFERCDdIId+
	 +wau+IfCdM7qYaVpZOUt/fckzB/YwfWHPxlVfCUBG49k7JkuD52SZbWrICT1AwXZYDwgR
	 5r26u6JZS9d1WVkiDZsxhG6at8hYkggegHwPK3eHIbyO+avn1dE1KjYuOErpYdMlhBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dYbYCTgQ;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 074EB60A2629
	for <linux-i2c@vger.kernel.org>; Tue, 29 Dec 2026 01:01:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 074EB60A2629
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dYbYCTgQ
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-6b1afdf5196so2168128eaf.2
        for <linux-i2c@vger.kernel.org>; Mon, 28 Dec 2026 17:01:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506110; x=1799110910; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=onPgA/ZHbylHdskywfIW2u2o5Tug0f21+j4ynIq1wak=;
        b=dYbYCTgQwcklANcxNkpysIT+5l8X/rUJUaeKkasTsk/7hEgLBJ/g+VBsTzKK+4SsbY
         4+f2nseOZOF/LrpoeMfhjaY/Y9dnpfDeEEOFV2/0+2VHCkzUkr8g4oBJfLBiAvknr8uI
         8P7OxMncF38/t383XLcqN2X49nR/dBJUjlFRLNAg337OAPHBTO3saw1bF19y75NA1N6O
         5jk0iqfzQOhUcO2JPYZ85yhcZl9wqGOBwq3vZE7CIfV/cbTOE2tVkWz2/JjqcwnqTgw7
         WoQLYY6wpdJFcLUgT7f7LAOf8QphTMEMkw0owCJzibl74nSrCUT/23+YJGJ2rsJ9F326
         zJNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506110; x=1799110910;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=onPgA/ZHbylHdskywfIW2u2o5Tug0f21+j4ynIq1wak=;
        b=lbC1wvMzfqJpR3q/zwz12msD9sCOieQsn9gK76JCFtVhVGYir4HK+6HsB8IzhzTZ3w
         RJhSCASAOkLnfVdJmgM7yY8otmdFFteefptriuOyyNI/upKNzA5w7aE5uMepLkQfjPHm
         E/LlvS4q+wueVrJemkOqbDQ0fr0JFjU5JuPO3F/emyzqOQfUCm/diHGUf1xjHQ164GB0
         /eGghfUVZ+AmQlbD5WT1YutjJWFmv1TZu/rEL/4B1T/qW/OburAms/gHwbxwiDIshzgS
         WAY8Ip19uy6NUKMwnJrsXuh+s7HV1Gxikl/+RSggB2NH9VdlNPc4kW6ya8VBMVp9WxsH
         Y6hQ==
X-Forwarded-Encrypted: i=1; AL+hErEzyG8VWye8J5NdPp4pMTWO97+Dq22lHCvW3L9s6/zD1BQhRqFtV7juQOqhOtPjwVgafPmt8te4SEg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGDsmoF48D0Eyk9v7KFEhx3p71pjWrs1BT94qlveiFwCbrExeI
	dg9mVqoEuRBf6sJMXxFnijOyNUQ1So423Ph11T7aAoqO2rwuZqo4XmY2
X-Gm-Gg: AZFdTZdOInY6rs1tVPNUbtnCb9k87Y26PM3NgPKTog40fluINOv7msH0mVHrlQh68Rw
	2XlC4Oa7x90o2Mh7BTfEenChGPoL2tG5FMQ478sNpG/gHUA4UKe/D+nr/0TL/RM/FM7aTH8Ylij
	Ee+mQ7RfEhQ0plUiAReLppKmkZjF+AHepaNAtVGJ97l1sKfoRE5McNIyZ0Pg0+x24fN0Pf8rAG6
	p56iDEo4dYi7La+MrPgfC+q7v1D8gYH9h3Mc6aR6f29Uaonosoz/MuB7zgnuVvMIhUKkpdOkmnR
	mRNfz2iMKcOhl13MXN31UjFSdxL6oZSGg/9cBUT9LOepOxAQIrd26XMJacxcopKkMKjEpvCfC/m
	CYFumxg9a7HaycguRNcgLIzOh9stoSD2KnxqL8Vt8KfE+cKSpSpX/JVZOkBAlkM+lOBiyWTo7jO
	044QJoVY44YQWloq0RJ1cPhmRturhFMEw4l1R734aIOim7MKlg4KJ0UPxpzectTm96d91/ZXD4k
	jVK32O9sUiWOlVeeYm6Zv4I0ja8HCiroEhXXZSsKJiR0hxwhtjLZ4P2pIhfuAiUqIOAvWc93LKx
	3GxO1Fsi/pWq29SA2ard2dusaP58F+zZoUbjz+uG/aISrUPUO5H+kLla2ObLdiGC/aQVE97Rbd4
	8Q1GAwR1KZWGTdqjnKMsaxZVMD87ru6pIWY+vy1Pcwr6NRLLfI06X2Z+dpP95Opt9lPrpp1W8wc
	+B/TUFg/ahvTuZQGwPXYx9EVBMJ6DgvXuLVqeMw+cKWrjwucq1lmzL71XSEY+kDHbktE9YTdjDa
	Mps
X-Received: by 2002:a05:6820:1391:b0:738:e578:a721 with SMTP id 006d021491bc7-73ac82668aamr16252698eaf.81.1798506109988;
        Mon, 28 Dec 2026 17:01:49 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:01:49 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:20 -0700
Subject: [PATCH v6 13/25] i2c: cadence: Restore dividers only for a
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
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-13-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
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

Reserve a master transfer before resuming the controller, so a rejected
atomic transfer cannot overwrite its owner's registers. Count enables
held by runtime PM and atomic transfers, restoring the controller only
on the first enable. A failed enable must leave the count unchanged.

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
 drivers/i2c/busses/i2c-cadence.c | 243 +++++++++++++++++++++++++++++----------
 1 file changed, 180 insertions(+), 63 deletions(-)

diff --git a/drivers/i2c/busses/i2c-cadence.c b/drivers/i2c/busses/i2c-cadence.c
index eb690aa16d17..a7d6b7d81959 100644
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
@@ -293,6 +318,51 @@ static int cdns_i2c_runtime_resume(struct device *dev)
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
+static void cdns_i2c_end_xfer(struct cdns_i2c *id)
+{
+	guard(raw_spinlock_irqsave)(&id->clk_lock);
+
+	id->xfer_active = false;
+	if (id->clk_update_pending)
+		cdns_i2c_update_dividers(id);
+}
+
 /**
  * cdns_i2c_clear_bus_hold - Clear bus hold bit
  * @id:	Pointer to driver data struct
@@ -315,22 +385,41 @@ static inline bool cdns_is_holdquirk(struct cdns_i2c *id, bool hold_wrkaround)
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
@@ -338,21 +427,6 @@ static void cdns_i2c_set_mode(enum cdns_i2c_mode mode, struct cdns_i2c *id)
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
 
@@ -444,7 +518,9 @@ static irqreturn_t cdns_i2c_slave_isr(void *ptr)
 			  CDNS_I2C_IXR_RX_UNF | CDNS_I2C_IXR_TX_OVF)) {
 		id->slave_state = CDNS_I2C_SLAVE_STATE_IDLE;
 		i2c_slave_event(id->slave, I2C_SLAVE_STOP, NULL);
-		cdns_i2c_writereg(CDNS_I2C_CR_CLR_FIFO, CDNS_I2C_CR_OFFSET);
+		scoped_guard(raw_spinlock_irqsave, &id->clk_lock)
+			cdns_i2c_writereg(CDNS_I2C_CR_CLR_FIFO,
+					  CDNS_I2C_CR_OFFSET);
 	}
 
 	return IRQ_HANDLED;
@@ -1098,9 +1174,15 @@ static int cdns_i2c_master_xfer(struct i2c_adapter *adap, struct i2c_msg *msgs,
 	bool change_role = false;
 #endif
 
+	ret = cdns_i2c_begin_xfer(id, false);
+	if (ret)
+		return ret;
+
 	ret = pm_runtime_resume_and_get(id->dev);
-	if (ret < 0)
+	if (ret < 0) {
+		cdns_i2c_end_xfer(id);
 		return ret;
+	}
 
 #if IS_ENABLED(CONFIG_I2C_SLAVE)
 	/* Check i2c operating mode and switch if possible */
@@ -1128,6 +1210,7 @@ static int cdns_i2c_master_xfer(struct i2c_adapter *adap, struct i2c_msg *msgs,
 		cdns_i2c_set_mode(CDNS_I2C_MODE_SLAVE, id);
 #endif
 
+	cdns_i2c_end_xfer(id);
 	pm_runtime_put_autosuspend(id->dev);
 	return ret;
 }
@@ -1152,18 +1235,24 @@ static int cdns_i2c_master_xfer_atomic(struct i2c_adapter *adap, struct i2c_msg
 		return 0;
 	}
 
-	ret = cdns_i2c_runtime_resume(id->dev);
+	ret = cdns_i2c_begin_xfer(id, true);
 	if (ret)
 		return ret;
 
+	ret = cdns_i2c_runtime_resume(id->dev);
+	if (ret) {
+		cdns_i2c_end_xfer(id);
+		return ret;
+	}
+
 	id->atomic = true;
 	ret = cdns_i2c_master_common_xfer(adap, msgs, num);
 	if (!ret)
 		ret = num;
 
 	id->atomic = false;
+	cdns_i2c_end_xfer(id);
 	cdns_i2c_runtime_suspend(id->dev);
-
 	return ret;
 }
 
@@ -1312,7 +1401,7 @@ static int cdns_i2c_calc_divs(unsigned long *f, unsigned long input_clk,
 static int cdns_i2c_setclk(unsigned long clk_in, struct cdns_i2c *id)
 {
 	unsigned int div_a, div_b;
-	unsigned int ctrl_reg;
+	u32 ctrl_reg;
 	int ret = 0;
 	unsigned long fscl = id->i2c_clk;
 
@@ -1320,12 +1409,23 @@ static int cdns_i2c_setclk(unsigned long clk_in, struct cdns_i2c *id)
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
@@ -1355,9 +1455,6 @@ static int cdns_i2c_clk_notifier_cb(struct notifier_block *nb, unsigned long
 	struct clk_notifier_data *ndata = data;
 	struct cdns_i2c *id = to_cdns_i2c(nb);
 
-	if (pm_runtime_suspended(id->dev))
-		return NOTIFY_OK;
-
 	switch (event) {
 	case PRE_RATE_CHANGE:
 	{
@@ -1366,28 +1463,36 @@ static int cdns_i2c_clk_notifier_cb(struct notifier_block *nb, unsigned long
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
@@ -1550,16 +1655,6 @@ static int cdns_i2c_probe(struct platform_device *pdev)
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
@@ -1577,7 +1672,22 @@ static int cdns_i2c_probe(struct platform_device *pdev)
 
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
@@ -1592,19 +1702,26 @@ static int cdns_i2c_probe(struct platform_device *pdev)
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

