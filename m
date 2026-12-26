Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798302158;
	b=U0bX0fOkgiburw5uUy1PuyuOcuOwUTU2cEVOvI4zdTQrIeI+uB7Fdzu3m14yMbNIBumq
	 nLZ7RXYuDe28K+aLAlmZEVhmzn6ViDAo6mnSFuoWqCDhYdD1j1jcEL7rBrbdY74FbIUkr
	 RW6G12q4An1bzDme1OiDpOvJ1MXbKDeUJW2sqWEr99jTzLB4xFkD+MxtuQnWXAz+r0dKs
	 wiYvg1l3HnUSnmwWct0agIYUOQUCFRismmblh2AFWFQo9IbGgxR4sWEqXFsID7AKyxu4B
	 M02+ppzHWKeZGYyfQ8GjNuqiLOv3rTazzJvbtqSczbjZMJpN4JNmOF3MLSCWq9fwEvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798302158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uboekqwtuk1AcWh76UFxR1+Edu79NP/BdIRD0uCxwTs=;
	b=xYptflc6Y8Z9+crPGTU5782W85wO1TLiufF9FDSQ+coCKQUrxoT9gAynpxwnTI6t3C2D
	 e0fokOPJf1u+AihBY20HZ/xJhbBur2Ps/r1Bv1SXghcxkaj6LbIs9koC26/cfzz/izpwW
	 ah3JQkVDkN2q8/LV/KcfG/nP4uRLpGV5qAhHJoqrciR/+AHBjB2wOmlctxPpmnhWE7i3F
	 Dgl72hAEedvZ0UM14nJUvL36ja1KgYznaEBzuEoNHBQcB58+qauOwspmB80PMPVV2SCgG
	 H/TWVDbLZI3+YTHfaN962Vy+3BwXqkqQeL0mTaq/jujUuS9IhpCB1p//Q5wI1pn5mjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MzpTuoMz;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E129E606A31F
	for <linux-i2c@vger.kernel.org>; Sat, 26 Dec 2026 16:22:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E129E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MzpTuoMz
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so27682665e9.3
        for <linux-i2c@vger.kernel.org>; Sat, 26 Dec 2026 08:22:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798302156; x=1798906956; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uboekqwtuk1AcWh76UFxR1+Edu79NP/BdIRD0uCxwTs=;
        b=MzpTuoMzveSllXQVZXIHKTRhLzj1nD3OGjAjQauWGCLe/RH3Wovgg30y2k+yvjhieN
         I4UWEtWZd0LUfep/zY3EbgFMBNch2ZW5Wy9Pd6e4yRMBIerQIuisVtdBfRjEmSbTTirp
         1cio8iJzJLnKege4pt3J4gCA3/QpwjB8hK6rKugqTJF7inbUGKOTR0YIMB241tnf6OZE
         +LxAYoqm+diHKxMfpwi65/cnYMTuOces2yU3uKgpTcbyaalOgyBG/9SUPpOjboGFJn+J
         mphTA/idhKSLrAkTeU6hUMhoY/c/tSLDk4Ri6mwYSLOx/FPvPQ6HGHshShDZZwlZd0VE
         pdCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798302156; x=1798906956;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uboekqwtuk1AcWh76UFxR1+Edu79NP/BdIRD0uCxwTs=;
        b=02GBQSMFFhK5gJDfHkXASaUYvf+1W6YLDJz69SE7zYp7fn01PIf6ugBuuJEL6hWEt0
         zfWSAZt+0OYVtTcOupaDV9AQqdJuiCFpUrIKcYCfqyvmF/VkqlQrP1BNZolM2jjwaZWm
         nnsZJe8Tv5xO3HXiXol0+BHavJmiKKtZxe5oRhUBub7ITF2JRiT1i3+Qg7YQmRT6CZZF
         8DHYc3j+/4IO1/fpGUqhPrb6/Czd4jd351kzL45dpI/MrdE6/feKaJM9RlmEwcWr5jO3
         xfAipf7WnetjL7o2F1hJL9keg5MFnfPw3P36xk5TplHp8lm6wEzFS/djxAgdfCZDePgO
         AlGw==
X-Forwarded-Encrypted: i=1; AL+hErHTOxLfrEApsYPsPy048OjhipxMHJbNn/4QfewwrzSG1dFyWkyfA/9Q7Wy3ATg72N6YkGm74n/XsD0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjhN2HfxKdduxEU+SqCz4VRr6bhsIfTr2vzuu7oAYBUAFgnQUE
	7ycedDZ7TDkx9hmtlxyMe1lH6d2Y1VgJYE3onxtp88Ccx9zPYexcpfnV
X-Gm-Gg: AZFdTZfVpC8URx1dK3MAulUTSxoqUCvvvFN8vYE15YBqMPJaatBqZK+D8bQpfQblmPN
	sn2fYd0GHy4lNmnBe/BwqNvEaCCFviTe5rBodcA+QE/qe9MPWfKtggOfRZAgt63ZfKdvxz91t3G
	u+2VN8P92QXUxFryDbvt1vZ8pGIPsAzTSjcgMjeXz8pm/nGV6zch1HbXqYc4RVZunRxJJKJPTsY
	fHeIh0B6T26elpjzkKhwWL2+2Zi53Ag3XTTgCHzcfLs7vic5j8vdmW5KrUarYp3d7+BySY8vIeq
	SAWKtpwXKZZboHZrfqYBnliKpVGymjRhzsu4TMlk5K6HH3vRg74PLLn5v1SepMMR+4OakRTqPdN
	vqVetAyEqsJtOPKoSSD4bKrAAvF+jqA4qZo85pMCiS84LSi3Ns5cw3577kIMPV0XAgJUcDEYUoH
	cKVaWpZnLHwcFuMaqIddTxJVd0lYPz66WXD1PHddWa4kKtWmHoxgNae3zVsaDEhmtrcMz3YXP+Y
	b2STbonog4x2o2Kn6yPlE2UbXhVvy2MeCJVMMbTP0AKXWK3XtXzReC4W6rPv6v0VAzlYr3N28mh
	ybVzy7ZBnssfHRhgtUf6Zzp6tJxIenkVAFKJxEeQplin5Tvbvhl8Lber3A==
X-Received: by 2002:a05:600c:3e19:b0:4bd:b783:56d8 with SMTP id 5b1f17b1804b1-4bdcf8b913bmr234067085e9.26.1798302156199;
        Sat, 26 Dec 2026 08:22:36 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm604486795e9.13.2026.12.26.08.22.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:22:34 -0800 (PST)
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
Subject: [PATCH v8 1/2] i2c: imx: end a transfer under the lock of the interrupt handler
Date: Sat, 26 Dec 2026 17:22:30 +0100
Message-ID: <20261226162231.1483233-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261226162231.1483233-1-mehmet.fide@gmail.com>
References: <20261226162231.1483233-1-mehmet.fide@gmail.com>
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

End a transfer under the handler's lock, with the interrupt disabled and
cleared and the controller marked idle, so that a late handler does
nothing.

Fixes: aa11e38ce6fe ("i2c: iMX/MXC support")
Cc: stable@vger.kernel.org # v6.13+
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 60 ++++++++++++++++++++++++++----------
 1 file changed, 43 insertions(+), 17 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index fbfabceb29ac..d541c4e4f7cb 100644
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
@@ -737,23 +738,46 @@ static int i2c_imx_start(struct imx_i2c_struct *i2c_imx, bool atomic)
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
 
+	temp = imx_i2c_read_reg(i2c_imx, IMX_I2C_I2CR);
 	if (!i2c_imx->stopped) {
 		/* Stop I2C transaction */
-		temp = imx_i2c_read_reg(i2c_imx, IMX_I2C_I2CR);
 		if (!(temp & I2CR_MSTA))
 			i2c_imx->stopped = 1;
 		temp &= ~(I2CR_MSTA | I2CR_MTX);
 		if (i2c_imx->dma)
 			temp &= ~I2CR_DMAEN;
-		imx_i2c_write_reg(temp, i2c_imx, IMX_I2C_I2CR);
+	}
+	temp &= ~I2CR_IIEN;
+	imx_i2c_write_reg(temp, i2c_imx, IMX_I2C_I2CR);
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
+		 * finds the interrupt of this transfer disabled and cleared
+		 * and an idle controller. i2c_imx_slave_init() enables the
+		 * interrupt again for a registered slave. An atomic transfer
+		 * has its interrupt disabled and needs no lock.
+		 */
+		scoped_guard(spinlock_irqsave, &i2c_imx->slave_lock)
+			i2c_imx_end_xfer(i2c_imx);
 	}
 	if (is_imx1_i2c(i2c_imx)) {
 		/*
@@ -1121,6 +1145,9 @@ static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned i
 	 * the ISR, SMBus devices may timeout, leading to a bus error.
 	 */
 	switch (i2c_imx->state) {
+	case IMX_I2C_STATE_IDLE:
+		break;
+
 	case IMX_I2C_STATE_DMA:
 		i2c_imx->i2csr = status;
 		wake_up(&i2c_imx->queue);
@@ -1172,22 +1199,21 @@ static irqreturn_t i2c_imx_isr(int irq, void *dev_id)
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

