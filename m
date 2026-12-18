Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.65.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601807;
	b=WWK/xYLNJ9FTHyNK6WlPUJBFiUH4GaenZJc+rV8A/+oOrKhDZDQPxXO1WYhsWyUa3oJS
	 7BwjDXuHpGRSgMX45OflGshp/IDzyKIpLSdz0rC1fRiIQK0uRfyZZTKoqLrM3q/EELv9o
	 nJ0PaDZhXliJYHgDYtHEE3kd86y+s4vNKe+4TN2XjyNJZ8PpM8Zwhor0Q2rb5LWG2MV++
	 yFWJl7Goo5VsoTe/f+LbIuth+bRZq5/6cPIWMYAHM4qYOhJBvwfBCe3r1OaLuRY/vFCu1
	 FvhudscruYw05ilYSVKELpr6ADSmQnGQ/pPkew71/JCSspC9FjdOT3PdgDmU0vzu/VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601807;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Flowmailer-Platform:Feedback-ID;
	bh=m0phUQ0lqmoUsxYhGjxMRe+WhXc1ETyBq8mEh987WK4=;
	b=1vATdsbW+K6fOmvIkktXeHv/6bMWCcgS8+DZ0Ug/xnX5KhOLhkza4xQkNWHgPE7KE90p
	 COf63Y0e6p4TzbTg0k+6i2dvgwtsaWeBoKxtj7zSVYffICwxDcOIWEqgU62p5vKHT3hR9
	 bokdhu0PfpBqMXIG4oFhRfaoOPCaF9ILbx/IiwCi7gFgqom/uA8MTyGDtINydcza8pSsZ
	 mI+4eK+6P3I2XlZk5A0F1mGEMAvfHtjs08SHWqcFFuKR9U7TwPfqRZb/nB//tqe5qfIgI
	 3o5JTatAEn5pKgULmXBHNlI1VmadOhQznE7hQz6cIpjBClgLv0INnZICya06bUZLwZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=fPikcXnl;
	arc=none smtp.remote-ip=185.136.65.227
Received: from mta-65-227.siemens.flowmailer.net (mta-65-227.siemens.flowmailer.net [185.136.65.227])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8920606A32F
	for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 13:50:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8920606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=fPikcXnl
Received: by mta-65-227.siemens.flowmailer.net with ESMTPSA id 202612181349583396c609ac0002076d
        for <linux-i2c@vger.kernel.org>;
        Fri, 18 Dec 2026 14:49:58 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=alexander.sverdlin@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=m0phUQ0lqmoUsxYhGjxMRe+WhXc1ETyBq8mEh987WK4=;
 b=fPikcXnlwaiPGs2P+H4SknLpbZq35kA8ZpXbnRxx3Zfi/dgVqMJ3lkue1gdysZZIc7pHlQ
 isk/fryKAm6y9iP6LA54Hr1lvYo8zSln0Uheh7Zo1U07c4kGs1ssKe763wGcEh1Pdj3GqzU8
 WpgN/Ru5nH3TsinII8D5kXdcht9XAqvlqoBiQBVEn4Ig7bpPA18db4a6f/6NamKuHaaitb+D
 dYmkIPjtYTS6gbmHZQ2A+FU3usrr6kNJhklz12zw5oCjEXLn3HbdAauBPSZHxi6tUrVEzoCA
 91mOVUR9nOKYuUmat1SVVcOUUsjSrkXdl1lobhJvO5Vfk+lKEUaU9kIQ==;
From: "A. Sverdlin" <alexander.sverdlin@siemens.com>
To: linux-i2c@vger.kernel.org
Cc: Alexander Sverdlin <alexander.sverdlin@siemens.com>,
	Vignesh R <vigneshr@ti.com>,
	Aaro Koskinen <aaro.koskinen@iki.fi>,
	Janusz Krzysztofik <jmkrzyszt@gmail.com>,
	Tony Lindgren <tony@atomide.com>,
	Andreas Kemnade <andreas@kemnade.info>,
	Kevin Hilman <khilman@baylibre.com>,
	Roger Quadros <rogerq@kernel.org>,
	Andi Shyti <andi.shyti@kernel.org>,
	Shubhrajyoti D <shubhrajyoti@ti.com>,
	Felipe Balbi <balbi@ti.com>,
	Wolfram Sang <wsa@kernel.org>,
	Alexander Kochetkov <al.kochet@gmail.com>,
	linux-omap@vger.kernel.org,
	Lukas Stockmann <lukas.stockmann@siemens.com>,
	Antoni Pokusinski <apokusinski01@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 1/5] i2c: omap: Don't reset the controller under the IRQ handler
Date: Fri, 18 Dec 2026 14:49:49 +0100
Message-ID: <20261218134956.2170858-2-alexander.sverdlin@siemens.com>
In-Reply-To: <20261218134956.2170858-1-alexander.sverdlin@siemens.com>
References: <20261218134956.2170858-1-alexander.sverdlin@siemens.com>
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
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-456497:519-21489:flowmailer

From: Alexander Sverdlin <alexander.sverdlin@siemens.com>

omap_i2c_xfer_msg() resets and reinitializes the controller after a timeout
and after an overrun or underflow without synchronizing with the IRQ
handler. After a timeout, the (threaded) handler may still be running on
another CPU or be preempted on the same one. It then accesses the
controller during the soft reset, and may still move data between the FIFO
and msg->buf after the message has been returned to the caller.

Disable the interrupt around the reset in interrupt mode.

This was found by Sashiko when reviewing changes which make the handler
disable the controller interrupts [1].

Fixes: f38e66e00776 ("omap: i2c: Add i2c support on omap4 platform")
Fixes: 3b2f8f82dad7 ("i2c: omap: switch to threaded IRQ support")
Cc: stable@vger.kernel.org
Link: https://sashiko.dev/#/patchset/20261203080245.572992-1-alexander.sverdlin%40siemens.com [1]
Signed-off-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
---
Changelog:
v3:
- no changes
v2:
- patch introduced

 drivers/i2c/busses/i2c-omap.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/i2c/busses/i2c-omap.c b/drivers/i2c/busses/i2c-omap.c
index 2f2ca97944c09..8eae59f2a4373 100644
--- a/drivers/i2c/busses/i2c-omap.c
+++ b/drivers/i2c/busses/i2c-omap.c
@@ -853,6 +853,18 @@ static void omap_i2c_disable_pio_irqs(struct omap_i2c_dev *omap, u16 mask)
 				   mask);
 }
 
+static void omap_i2c_reinit(struct omap_i2c_dev *omap, bool polling)
+{
+	if (!polling)
+		disable_irq(omap->irq);
+
+	omap_i2c_reset(omap);
+	__omap_i2c_init(omap);
+
+	if (!polling)
+		enable_irq(omap->irq);
+}
+
 /*
  * Low level master read/write transaction.
  */
@@ -1007,8 +1019,7 @@ static int omap_i2c_xfer_msg(struct i2c_adapter *adap,
 	}
 
 	if (!time_left) {
-		omap_i2c_reset(omap);
-		__omap_i2c_init(omap);
+		omap_i2c_reinit(omap, polling);
 		return -ETIMEDOUT;
 	}
 
@@ -1017,8 +1028,7 @@ static int omap_i2c_xfer_msg(struct i2c_adapter *adap,
 
 	/* We have an error */
 	if (omap->cmd_err & (OMAP_I2C_STAT_ROVR | OMAP_I2C_STAT_XUDF)) {
-		omap_i2c_reset(omap);
-		__omap_i2c_init(omap);
+		omap_i2c_reinit(omap, polling);
 		return -EIO;
 	}
 
-- 
2.56.1

