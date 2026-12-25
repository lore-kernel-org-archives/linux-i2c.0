Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798195298;
	b=rbQ0oumWOlh3rxwGxgyGbm2fWPFu8+miUNIG0omvGhJ3MrNl748UNMZcMMnUA5a8//o2
	 awJiZfcE1OYwOmxu2W79AFFt292+5+qkREOmxc24zF+JuzwXCKxNs7TZnM5JfOQqoZObY
	 TdXcVi2TVzI2/7/XOICQ6/jHCtnOVJTN18yM7TndmKOSeioQa+IKQdL/eeCe4R9tUHUgh
	 K2f4M3hiagfv56YKmxy9rlF9XlXiT2GE9bXkvCNZObP7aG5xoCCLLmHOgMo5U0x1SD7JH
	 QIJl8Fm1k0tHWWZFP6YwxdrjyruxOvknihUDMqiL9QG/0ynnz+ZBq0Uh4Rlw0fBU4/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798195298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8+93aNCcyuF/qa+LcNTXFEtOp3ok7J0bziZ87ZDW5XQ=;
	b=Svb2WXVrf4Dc+EpTZvgeCHhRSazDof6Pged27BuxwqZYZR9V5WTiNQ5uVzN7TO29OjmW
	 KVaPm086kfgyR94nn1YbwlbWbKSktcdsHCGdWFM4T3A/bOxXD6d4J89ZGqt7UtbWpMZcV
	 oMRnxwztSNUCXi7oIGYevDyozvHBgLhpFD+5KbgHbMn5mUMVwq7i1sHdGI4ZYQIoS/BGN
	 FD4qXQxXL4sXOtCTsj7vPp/MgtmuXZjJLpW0T/mm+u5Oy0gmrNrJ1U2EOzgZPGsFXjJTq
	 PGorQhj4WbXZy/Q2O4wa/C0ZEaWN6dLphoI5sVOxPV+0Ka2lUmr+kfrb4MSLgdsHNHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=shwb6I5i;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5668606A329
	for <linux-i2c@vger.kernel.org>; Fri, 25 Dec 2026 10:41:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5668606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=shwb6I5i
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso26475705e9.0
        for <linux-i2c@vger.kernel.org>; Fri, 25 Dec 2026 02:41:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798195296; x=1798800096; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8+93aNCcyuF/qa+LcNTXFEtOp3ok7J0bziZ87ZDW5XQ=;
        b=shwb6I5i/gTczzSZgMuFJLXi/Q0OPiqmb3puNhyWOiCSOkEHx6jZlOVhpwsFGPUvgs
         nKG+q8LVsLs8UBsUbAm2t1aHCYT/DReDmg4il/h6i4KT/jreEaZ8qXP2W7YX/YBmhmfM
         NzQnU1pDUYLEle8NDgBV1p9HKQTSZJ2WI2wYU5gBLw8YTS14BRRLzug/BRph6ZYmrNtc
         30PggTHQHSdpbNQMhhVXPerV5Heke8kwNVjJdwHcBq2npFj34oHG3P+0czhixwU7klFe
         gUFUJznnot8ADgie0LJ+IfUy+gf+Ty7ZEkZ7KsT33jzz85r2nlXodJzscanB+pA2G3LZ
         935w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798195296; x=1798800096;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8+93aNCcyuF/qa+LcNTXFEtOp3ok7J0bziZ87ZDW5XQ=;
        b=HWQ+g8s4pZppAQZPBeA8smOTYX/XyaxATwjO8VZifTv7yNC/PzyY1yZNAsKao4Szdn
         S79LEJSxS289kka6qrT/7SH+AOYzbCIYnz2Cl/wgEWi5CmOA00zpp8dIC9nDZqNtkrfV
         GrtoIDzz4KZK8G/sCepwSiBATbXYRG3PoOgZk2mjYeFYEd0F8l/eCm5w+UOIWEVwhJ0f
         hO1Tu75DE8CR4E8ccDRpkCF0Nm1Udgv3M8owm4kLXNncm9JeaeQipRefIBLnLnHwsUQ4
         HX8hbqSPwHdEpjUPtUCeBpUnH2Xahpsvik+QGSw+ydLnmg+JDuP7RYWlPEEU13SCYkKk
         wjWg==
X-Forwarded-Encrypted: i=1; AL+hErHGna/oU3eUS61aaC5HaMEd3Irq02wNPQwWd6x+eHJdDsQksLLTcBI9Yrap3vxTnFWzdcRIvxt7i8o=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfAy2QkhSU/jjmbFKPyyeil1e8B6cCQ9mYzLn/viJy2JQSVjMj
	qUluWzGKiuSSRfr9sueCcRUIwXC5Q0HUXEGQ5Z5oE+pWfogpEDSLx/X1
X-Gm-Gg: AZFdTZdpCznCC6nC3+WMWxcM+E3k9KJ9bz1Os6cNtF5k6wMc3urOwK+DtZCwqJDvxR4
	kNJb6AkXAmqiQm2p9TohMsWLzIWnc9WPUfdaa/+M96r1uQGZHVNP4ZdfvpmhTFlbRqLQKG03ubE
	tLrOyN8TlrvVksSf5DVHjnRg4j+/zBlEBgkxfV0lD4FqStKZm74OQ4aDbn4RCvPcOkAZ084U3VO
	w3BicHeBcCJ6zFW8Ef3x2DS2pw5Cr3P21grqy+HtwevVh+XS0LcFjSXFqnR2pG+6FkiV+TbDafu
	QLnqjJzhcBejP2BoxZxp0LYYjzaYXKNmhhef2M0hQDxzPTBhMiCxJKa8rIHjrY/9A22tyZgdUPC
	kTm+zYPnabi6d2zSnDkQCxUF562Fdc64e7D6TrCLTGgB5frhSaU3QXeKWE4+oGNktjYNIc+lMZJ
	ffYpT92cQIqcXLT+avKFh5G0WZ8RnzFBOfjBGAqEzjUR2kcAVHbU4w+08jvBD8bEOSetq/YCHmC
	iNpt0BWEUdqR+xHAH5NMCvzxPkhxeo/4qN5pgL8yHf5bG0xWqOrj9xaJjydnqnUh5j26UilA2bS
	Mj89vy2v573oqlCirdtajNjQBMLmrVBvILXaWcJRR5b/Rv2aEM3F3067
X-Received: by 2002:a05:600d:82e3:b0:4bd:d38b:41fa with SMTP id 5b1f17b1804b1-4bdd38b463dmr181174425e9.24.1798195296148;
        Fri, 25 Dec 2026 02:41:36 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2bab3baesm57155215e9.9.2026.12.25.02.41.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 02:41:35 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH v7 1/2] i2c: imx: end a transfer under the lock of the interrupt handler
Date: Fri, 25 Dec 2026 11:41:32 +0100
Message-ID: <20261225104133.1249134-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261225104133.1249134-1-mehmet.fide@gmail.com>
References: <20261225104133.1249134-1-mehmet.fide@gmail.com>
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

An interrupt handler that runs late, as a thread or on another CPU, can
set i2c_imx->i2csr after the next transfer has cleared it. That transfer
then finds IIF set and returns before its byte is sent.

End a transfer under the handler's lock, with the interrupt cleared and
the controller marked idle, so that a late handler does nothing.

Fixes: ddee1e5c8c39 ("i2c: imx: do not carry the interrupt status over to the next transfer")
Cc: stable@vger.kernel.org
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 55 ++++++++++++++++++++++++++----------
 1 file changed, 40 insertions(+), 15 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index fbfabceb29ac..d0e2b5d2edbf 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -225,6 +225,7 @@ struct imx_i2c_dma {
 };
 
 enum imx_i2c_state {
+	IMX_I2C_STATE_IDLE,
 	IMX_I2C_STATE_DONE,
 	IMX_I2C_STATE_FAILED,
 	IMX_I2C_STATE_WRITE,
@@ -262,7 +263,7 @@ struct imx_i2c_struct {
 
 	bool			multi_master;
 
-	/* For checking slave events. */
+	/* For slave events, the interrupt handler and the end of a transfer. */
 	spinlock_t     slave_lock;
 	struct hrtimer slave_timer;
 };
@@ -737,13 +738,14 @@ static int i2c_imx_start(struct imx_i2c_struct *i2c_imx, bool atomic)
 		temp &= ~I2CR_IIEN; /* Disable interrupt */
 
 	temp &= ~I2CR_DMAEN;
+	i2c_imx_clear_irq(i2c_imx, I2SR_IIF);
 	imx_i2c_write_reg(temp, i2c_imx, IMX_I2C_I2CR);
 	return result;
 }
 
-static void i2c_imx_stop(struct imx_i2c_struct *i2c_imx, bool atomic)
+static void i2c_imx_end_xfer(struct imx_i2c_struct *i2c_imx)
 {
-	unsigned int temp = 0;
+	unsigned int temp;
 
 	if (!i2c_imx->stopped) {
 		/* Stop I2C transaction */
@@ -755,6 +757,27 @@ static void i2c_imx_stop(struct imx_i2c_struct *i2c_imx, bool atomic)
 			temp &= ~I2CR_DMAEN;
 		imx_i2c_write_reg(temp, i2c_imx, IMX_I2C_I2CR);
 	}
+	i2c_imx_clear_irq(i2c_imx, I2SR_IIF);
+	i2c_imx->state = IMX_I2C_STATE_IDLE;
+}
+
+static void i2c_imx_stop(struct imx_i2c_struct *i2c_imx, bool atomic)
+{
+	unsigned int temp = 0;
+
+	if (atomic) {
+		i2c_imx_end_xfer(i2c_imx);
+	} else {
+		/*
+		 * The interrupt handler runs under this lock: from here on it
+		 * finds the pending interrupt of this transfer gone and an
+		 * idle controller. The interrupt stays enabled: a registered
+		 * slave can be addressed as soon as the bus is free. An atomic
+		 * transfer has its interrupt disabled and needs no lock.
+		 */
+		scoped_guard(spinlock_irqsave, &i2c_imx->slave_lock)
+			i2c_imx_end_xfer(i2c_imx);
+	}
 	if (is_imx1_i2c(i2c_imx)) {
 		/*
 		 * This delay caused by an i.MXL hardware bug.
@@ -1121,6 +1144,9 @@ static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned i
 	 * the ISR, SMBus devices may timeout, leading to a bus error.
 	 */
 	switch (i2c_imx->state) {
+	case IMX_I2C_STATE_IDLE:
+		break;
+
 	case IMX_I2C_STATE_DMA:
 		i2c_imx->i2csr = status;
 		wake_up(&i2c_imx->queue);
@@ -1172,22 +1198,21 @@ static irqreturn_t i2c_imx_isr(int irq, void *dev_id)
 	struct imx_i2c_struct *i2c_imx = dev_id;
 	unsigned int ctl, status;
 
-	scoped_guard(spinlock_irqsave, &i2c_imx->slave_lock) {
-		status = imx_i2c_read_reg(i2c_imx, IMX_I2C_I2SR);
-		ctl = imx_i2c_read_reg(i2c_imx, IMX_I2C_I2CR);
+	guard(spinlock_irqsave)(&i2c_imx->slave_lock);
 
-		if (!(status & I2SR_IIF))
-			return IRQ_NONE;
+	status = imx_i2c_read_reg(i2c_imx, IMX_I2C_I2SR);
+	ctl = imx_i2c_read_reg(i2c_imx, IMX_I2C_I2CR);
 
-		i2c_imx_clear_irq(i2c_imx, I2SR_IIF);
+	if (!(status & I2SR_IIF))
+		return IRQ_NONE;
 
-		if (i2c_imx->slave) {
-			if (!(ctl & I2CR_MSTA))
-				return i2c_imx_slave_handle(i2c_imx,
-							    status, ctl);
+	i2c_imx_clear_irq(i2c_imx, I2SR_IIF);
 
-			i2c_imx_slave_finish_op(i2c_imx);
-		}
+	if (i2c_imx->slave) {
+		if (!(ctl & I2CR_MSTA))
+			return i2c_imx_slave_handle(i2c_imx, status, ctl);
+
+		i2c_imx_slave_finish_op(i2c_imx);
 	}
 
 	return i2c_imx_master_isr(i2c_imx, status);
-- 
2.56.0

