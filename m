Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383569;
	b=Oa272eWHo9GSVNEi03Mi+Rf4VZfo+B92ybOh4OJ+5clXg2HSI5bDCuVLEQPOzEoY/GMN
	 rLpYEDAKTBIdv4aUHaRiSZyWjwaZfhOGFAHVer5rJOvuyB3zoT+QcwW80flblEp+oHRDE
	 y239xxY1PknF7LQkJ1Xz2S7YTwV3KGp4O4A+VlxRkEGCvcr/gMwozqexi2ayIS1CZugv4
	 4B4eQZchoXSnOIOZU38e+Qy+h+0AwMkBbGddagct41ROJ9qtRjilWSkqHwW2tvG0LXe+g
	 ijHZGWRcyTr++0gM+aI+tC/sDXKD8r584RTb94DKbPfpOblni/a7MlqLBMl4OECUGyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=znX/3F/CWcz+xsZNb/LzMvHM+FbNNS4Fh6s/m1pecDY=;
	b=EhfTk8dTI+DoHG21uLpwibKR2Ef7BsAzx8WgUz2e/dHr048pKASahzVnwfyn3NdAFICO
	 8ukDcFilN39HnnEFOe2vosMizqZsHA8rmSLRbhJsrv5z2x2sA+wMjvFbxYcwjCq9PTYC7
	 cmaqJC2IHtUaOfSA0OZ1jU61FOIZvgHlhQ0cAshORRXO90OkRGduCXLEipqAvo+wSu4iH
	 VcBcKZi87QxX2Qn4wLyNpTQp2eBHfy/4h35qebTdYRNRpVdiP1uhah2QUn5nhLsjNk7zI
	 GV19G6BC6MllW0L5fJtWPweZ353b4E9GMIEEg+sRaIOivrTEe5+WilKDdtCvbMPfUmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RIQtuW+n;
	arc=none smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E21BD606A693
	for <linux-i2c@vger.kernel.org>; Wed, 16 Dec 2026 01:12:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E21BD606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RIQtuW+n
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-451a49abd8aso881581fac.3
        for <linux-i2c@vger.kernel.org>; Tue, 15 Dec 2026 17:12:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383568; x=1797988368; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=znX/3F/CWcz+xsZNb/LzMvHM+FbNNS4Fh6s/m1pecDY=;
        b=RIQtuW+n8c8qRDyEHUjAhVCc8TGQJloGYBnIKRh9Wk5isTtzXCTMmRaCIIQX/NJcz9
         t9uKZpmWS99ornUZrquzrqhb+lhS5BfZue7oRqZYHGtJqiLcfDzcLgaTUT+bApULHKUc
         9AaJ13MQp22F9t5AVCHhDXkfxcCyjFwu8+h8fHsc3j/fdGKzlYbo3K66tEf1DDyHJjsR
         GYnGCaiRogsTzUF2YzZQ4q3nBHWvrZ3whEfcb+k9dcy9tnSZ8D1/yK5xRH+66R8ndmoe
         rEv+FtpP9x4b6Cu4fjIKyZAqTWUwPIYu8avLwJY0h4HXyKp3mPhxCHM/6pN1+/h2f5Wb
         2TKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383568; x=1797988368;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=znX/3F/CWcz+xsZNb/LzMvHM+FbNNS4Fh6s/m1pecDY=;
        b=ncxOrpeNJ53aZ4urZ62lTgmOxhD/PhxmGAy0iFzLpchYHssTEWsPJ7N4lOS3zLR5V+
         OVBtA0UeHL++F9O/E6T/Tp+wlxgonHCnPbPKQSKT/COxtJJxlDXFT9GQv7tuVxAPFErz
         bWh4lFxlhmAC2y5WuBAlSFNkAabmqpSGPft8XLivKJXnR6e/KseNRrtNxfFxNWg0KLQ+
         /iOdYNniaafucXeDxcZrYcTeOg7NktqtkohiSqrIPQYV3UeVH+XibokHnJKuFC8l7Wj+
         RiDaY8xuH/FaWtdtRjxhO/YUPdFYotrAWBnhMm41S7jMNHYWIVwa45ins0gn6vl7mWen
         NxGQ==
X-Forwarded-Encrypted: i=1; AL+hErG6poc4J9t4ESxov6Pbw/OM8JTgyW0bWuCANMG7C8PQja4nVh7zk/0c4k/sUUt3Mi8Jqg/12rxQVGE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGo39hMqRXYGoz6jbX6eg8/VVhyjy5bzp8MASEILS9VnAZ1VAL2
	2PIrSLDsQMC5Jnv/vGN4FVDhzoNUO88pK9TNMUg6LDeSXaWazAbGvIdh
X-Gm-Gg: AZFdTZebZ/5Xn8Rm0DbK+v4aPs13BKQDkmkYGNZT1jBrNBaW9bK53yI2ONUxpG4p40P
	WCALBw1AGPSJ55ZDu11crLNPl+5J0J+hflDqqWPpfnl5CUcdXYAeIO4E55i8y16r6IlHXfnwGzF
	PUACTN9wM5KOA82lswtzPakI5U1aat3nLnXIFYRzAvDzlxw6VgY6VAyQ8czTRj3mihERV7yyO21
	GWv1pzjfpyIDCNYhPnZMi8vlJz2Jc5MjWXRZ4uIBOV/Fmzic80d7CB3BmT6Fruf0bj/7ykmrk2G
	da7DH1hFOfcR1HD052C4knNzWnuzlTBDjIQPzPoEpmKho5+QymDHwYEuUsnacxGJrXyvD/z+sKt
	AX5D8zMrSkRN8dXx39rQSbjVLrD3WaaiptghYKHbvJvNfAVP3HHuTvj1Vtnf3K9cTCI+MANV9fy
	4ZMh3w2xTxhaYjv5qBHiv98Y/3AtLyN46VVK4fOlVO7voM0D2YbU/w/AsmaOkhxvhMzZfDKebkQ
	qxPa1kn+m0qFz2nSRUbkNPcj42G6L5lpH4AEx7pWTcO9K8UWaDmueDOQxp2Q7m2gbjwRSaMNtUs
	z0o8qKJr/PlyBZAEvA/b3XnGEZ4D5NgD80clSSjIzSTYPaSTJdEt6R216bLR1MKq5zqrZOucjkS
	ZWLHCkp2I1xPlfXodjPQaikz0VXDKyHN2gCWc92AfxbSjy1n9Cnp/DFD4dJoaeM10ZebKn88U7D
	6ZlWXzC4ysz7xjO1e/GQTrbQBumIfMsoowfFsMcv3kwzDDCA+s75yW7frVKIjiCxuRQo8R2R2Ok
	l0=
X-Received: by 2002:a05:6870:3d8c:b0:48f:e0e5:a1f8 with SMTP id 586e51a60fabf-509284e4e95mr888108fac.44.1797383567761;
        Tue, 15 Dec 2026 17:12:47 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm3074160fac.2.2026.12.15.17.12.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:12:46 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 18:12:22 -0700
Subject: [PATCH v4 11/20] i2c: cadence: Restore dividers only for a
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
Message-Id: <20261215-submit-clk-parent-abort-v1-v4-11-fbef37de800e@gmail.com>
References: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
In-Reply-To: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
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

Reserve the change before installing the faster clock's dividers and
release the reservation if the calculation fails. Restore the old
dividers only on the matching abort. If the controller has suspended
in the meantime, restore the cached dividers for runtime resume.

A runtime PM status check cannot tell whether the controller clock
is enabled during suspend or resume. Serialize the cached dividers
and their register write with the restore after clk_enable() and
stop writing before the last clk_disable(). Atomic transfers use
the same callbacks and can take an extra enable, so count those
references and check for unsupported transfers before enabling.

Check for nested changes even while the clock is gated. Remember
the input rate used to calculate the cached dividers. POST can then
apply the actual rate if PRE skipped a gated controller or the
provider delivered a different rate, without repeating the register
write when PRE already installed the right dividers.

Fixes: 8b51a8e64443 ("i2c: cadence: Implement save restore")
Cc: Michal Simek <michal.simek@amd.com>
Cc: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa@kernel.org>
Cc: Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-i2c@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/i2c/busses/i2c-cadence.c | 101 ++++++++++++++++++++++++++-------------
 1 file changed, 67 insertions(+), 34 deletions(-)

diff --git a/drivers/i2c/busses/i2c-cadence.c b/drivers/i2c/busses/i2c-cadence.c
index 0c6887da47d1..91fa3f45e2e1 100644
--- a/drivers/i2c/busses/i2c-cadence.c
+++ b/drivers/i2c/busses/i2c-cadence.c
@@ -17,6 +17,7 @@
 #include <linux/pm_runtime.h>
 #include <linux/pinctrl/consumer.h>
 #include <linux/reset.h>
+#include <linux/spinlock.h>
 
 /* Register offsets for the I2C device. */
 #define CDNS_I2C_CR_OFFSET		0x00 /* Control Register, RW */
@@ -175,11 +176,14 @@ enum cdns_i2c_slave_state {
  * @send_count:		Number of bytes still expected to send
  * @recv_count:		Number of bytes still expected to receive
  * @curr_recv_count:	Number of bytes to be received in current transfer
- * @input_clk:		Input clock to I2C controller
+ * @input_clk:		Input rate used for the cached dividers
  * @i2c_clk:		Maximum I2C clock speed
  * @bus_hold_flag:	Flag used in repeated start for clearing HOLD bit
  * @clk:		Pointer to struct clk
  * @clk_rate_change_nb:	Notifier block for clock rate changes
+ * @clk_guard:		Clock change that installed temporary dividers
+ * @clk_lock:		Serializes divider updates with clock gating and restore
+ * @clk_users:		Clock enables held by runtime PM and atomic transfers
  * @reset:		Reset control for the device
  * @quirks:		flag for broken hold bit usage in r1p10
  * @ctrl_reg:		Cached value of the control register.
@@ -210,6 +214,9 @@ struct cdns_i2c {
 	unsigned int bus_hold_flag;
 	struct clk *clk;
 	struct notifier_block clk_rate_change_nb;
+	struct clk_notifier_guard clk_guard;
+	raw_spinlock_t clk_lock;
+	unsigned int clk_users;
 	struct reset_control *reset;
 	u32 quirks;
 	u32 ctrl_reg;
@@ -237,11 +244,15 @@ struct cdns_platform_data {
  * cdns_i2c_init -  Controller initialisation
  * @id:		Device private data structure
  *
- * Initialise the i2c controller.
+ * Restore the controller once per successful clock enable. Atomic transfers
+ * can enable the clock on top of the runtime PM reference.
  *
  */
 static void cdns_i2c_init(struct cdns_i2c *id)
 {
+	guard(raw_spinlock_irqsave)(&id->clk_lock);
+
+	id->clk_users++;
 	cdns_i2c_writereg(id->ctrl_reg, CDNS_I2C_CR_OFFSET);
 	/*
 	 * Cadence I2C controller has a bug wherein it generates
@@ -265,6 +276,10 @@ static int cdns_i2c_runtime_suspend(struct device *dev)
 {
 	struct cdns_i2c *xi2c = dev_get_drvdata(dev);
 
+	/* Stop notifier writes before dropping the last clock enable. */
+	scoped_guard(raw_spinlock_irqsave, &xi2c->clk_lock)
+		xi2c->clk_users--;
+
 	clk_disable(xi2c->clk);
 
 	return 0;
@@ -1146,16 +1161,16 @@ static int cdns_i2c_master_xfer_atomic(struct i2c_adapter *adap, struct i2c_msg
 	int ret;
 	struct cdns_i2c *id = adap->algo_data;
 
-	ret = cdns_i2c_runtime_resume(id->dev);
-	if (ret)
-		return ret;
-
 	if (id->quirks & CDNS_I2C_BROKEN_HOLD_BIT) {
 		dev_warn(id->adap.dev.parent,
 			 "Atomic xfer not supported for version 1.0\n");
 		return 0;
 	}
 
+	ret = cdns_i2c_runtime_resume(id->dev);
+	if (ret)
+		return ret;
+
 	id->atomic = true;
 	ret = cdns_i2c_master_common_xfer(adap, msgs, num);
 	if (!ret)
@@ -1325,12 +1340,21 @@ static int cdns_i2c_setclk(unsigned long clk_in, struct cdns_i2c *id)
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
+	/* Resume restores the cached dividers if the clock is gated. */
+	if (id->clk_users)
+		cdns_i2c_writereg(ctrl_reg, CDNS_I2C_CR_OFFSET);
 #if IS_ENABLED(CONFIG_I2C_SLAVE)
 	id->ctrl_reg_diva_divb = ctrl_reg & (CDNS_I2C_CR_DIVA_MASK |
 				 CDNS_I2C_CR_DIVB_MASK);
@@ -1360,9 +1384,6 @@ static int cdns_i2c_clk_notifier_cb(struct notifier_block *nb, unsigned long
 	struct clk_notifier_data *ndata = data;
 	struct cdns_i2c *id = to_cdns_i2c(nb);
 
-	if (pm_runtime_suspended(id->dev))
-		return NOTIFY_OK;
-
 	switch (event) {
 	case PRE_RATE_CHANGE:
 	{
@@ -1371,28 +1392,39 @@ static int cdns_i2c_clk_notifier_cb(struct notifier_block *nb, unsigned long
 		unsigned int div_a, div_b;
 		int ret;
 
-		ret = cdns_i2c_calc_divs(&fscl, input_clk, &div_a, &div_b);
+		if (clk_notifier_is_prepared(&id->clk_guard, ndata))
+			return NOTIFY_STOP;
+
+		scoped_guard(raw_spinlock_irqsave, &id->clk_lock) {
+			if (!id->clk_users)
+				return NOTIFY_OK;
+		}
+
+		if (input_clk > ndata->old_rate) {
+			if (!clk_notifier_prepare(&id->clk_guard, ndata))
+				return NOTIFY_STOP;
+
+			ret = cdns_i2c_setclk(input_clk, id);
+			if (ret)
+				clk_notifier_complete(&id->clk_guard, ndata);
+		} else {
+			ret = cdns_i2c_calc_divs(&fscl, input_clk, &div_a, &div_b);
+		}
 		if (ret) {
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
+		clk_notifier_complete(&id->clk_guard, ndata);
+		if (!clk_notifier_is_prepared(&id->clk_guard, ndata))
 			cdns_i2c_setclk(ndata->new_rate, id);
 		return NOTIFY_OK;
 	case ABORT_RATE_CHANGE:
-		/* scale up */
-		if (ndata->new_rate > ndata->old_rate)
+		if (clk_notifier_complete(&id->clk_guard, ndata))
 			cdns_i2c_setclk(ndata->old_rate, id);
 		return NOTIFY_OK;
 	default:
@@ -1555,16 +1587,6 @@ static int cdns_i2c_probe(struct platform_device *pdev)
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
@@ -1582,7 +1604,12 @@ static int cdns_i2c_probe(struct platform_device *pdev)
 
 	cdns_i2c_detect_transfer_size(id);
 
-	ret = cdns_i2c_setclk(id->input_clk, id);
+	raw_spin_lock_init(&id->clk_lock);
+	id->clk_rate_change_nb.notifier_call = cdns_i2c_clk_notifier_cb;
+	if (clk_notifier_register(id->clk, &id->clk_rate_change_nb))
+		dev_warn(&pdev->dev, "Unable to register clock notifier.\n");
+
+	ret = cdns_i2c_setclk(clk_get_rate(id->clk), id);
 	if (ret) {
 		dev_err(&pdev->dev, "invalid SCL clock: %u Hz\n", id->i2c_clk);
 		ret = -EINVAL;
@@ -1597,19 +1624,25 @@ static int cdns_i2c_probe(struct platform_device *pdev)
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
 	reset_control_assert(id->reset);
 	return ret;
 }

-- 
2.53.0

