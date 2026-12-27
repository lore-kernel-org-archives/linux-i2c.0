Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798394504;
	b=WNsbToACNa4cP3D9QUgIgY5TEUDVevDJTV7SNygwiHpmqn2IADPPpvABiCzHQksgt/b8
	 PPnNEpL3ib9X2WivomsJgg+OkdpUsPIfOcqxtxadppJVq5rTVfNdYSSMqw5qA7cb82hjt
	 wMFMhOhSjnEqRo1ymeymcDg5luPm93cOVx7DBxEN+ZzXA6o0eEiGK/upeKlud6bq+1q0j
	 zJfC7Ll13AujYNgGf9R70uh0WsB3dX9muuKojP9kiZQvlC7fEPjAFsyoCdRzoLqUshDL0
	 H2DDxF6rUHOIQFTSPUJsnlPtLr1JlhD8jjCFa0tukArJPcpsinUf9dfD59ImkRnSvpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798394504;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uboekqwtuk1AcWh76UFxR1+Edu79NP/BdIRD0uCxwTs=;
	b=vu4O4znvGLJp6US9m2Fbk6pyBPtjF+4/YFCRD5yYwoeUXMp3cqpICTgrvQy4uJFADt8N
	 UAya9Glfgs3ESoMcHXNizR65TPc+9JD9vP35l0M0Qv0YZfj/62B1EozQWDxt/VPaqBNi+
	 X1aXIc8myc4yNI1G55GcG4Z4IlVuWHAlySl0N5KFVuBpk0gpthh9YUpr4r4Bgw4TIW/LU
	 mjndyqDgWS+LjBuy6PA3MJ0NsKqbAtmprtg9Sqij612Khfm1bD1dpgXDdp5sCaio//fTm
	 wXYTUOSMSuRlg1+V4g+4fk00Pe9bb2FINOQ9wknuY/MEW2MrfY5XiraMbopK/xdCW0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fi2VS/FC";
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC1F5606A329
	for <linux-i2c@vger.kernel.org>; Sun, 27 Dec 2026 18:01:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC1F5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fi2VS/FC
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f13ac1b76bso2064512f8f.1
        for <linux-i2c@vger.kernel.org>; Sun, 27 Dec 2026 10:01:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798394502; x=1798999302; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uboekqwtuk1AcWh76UFxR1+Edu79NP/BdIRD0uCxwTs=;
        b=fi2VS/FCMFP1bKAsi35fYbfpDtMc/W0j7IRK1opH4XWfyb3TBbWlAEzadwLtwNVyM8
         3IrRvm0fIfPO9Q9Phc+v9mrIZYOfxiW5ikYx/onvfgW366xHSnMd25k+XDbWuT475qJk
         VfKr00WEJlAbTzVuapT29t1b7bEIrpRNvIe1aIvCHiRjzpUFjhALqtf7ZwEbMwwypyGp
         XZ9jGERQ4TwZVo8ag0YgEeFhw8hHS2SmxLviOO/R3/KgiBQJmu8MtOwP8+oMluDlM7vU
         kq+znmehxU1P4qc2M8bNkG8B+M217AZtguogGoNyDI6SG02sfr6Ps8h8tpOb80FIvcmQ
         TZ9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798394502; x=1798999302;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uboekqwtuk1AcWh76UFxR1+Edu79NP/BdIRD0uCxwTs=;
        b=fZ96tFRoWvcPQ1cqZF3I8i7CTvQApnNtMc0uiyfkWAT69YQZaYmkbB73aOOOztLBga
         0IjwOSnVqv1byQ6yqi6XdXqDomoofovUA64HnfkU5t3MxlOGzL2Gsq7CLM3pSQnjRfNe
         TxEItt00NvBmBrZ3l/Fy3u10gOO7wwj3BeobX28c1IkAYLsQLyrZDqL0pzG/WJWaYrkh
         aXNUJO+3p7JfW3lmvJxjvWMF+EuLPGeEB5YKXLan9dBOraZNznyNeepvGqw83mwHZlIo
         tzQJ/A50f2a0fjuMmK4ttdca+KU1+SUmkHE/vNIOsDtDxVLbdyPoZSTDoPvAOHZXINdU
         JGTQ==
X-Forwarded-Encrypted: i=1; AL+hErGsF5dxiikX8O60yEXkRbdAbFza6ZUM7+wlo19n/Vwi5Thc+eg7KKIhBYIZQls2U9gUYMoBLTITRf0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxBmgBrYcDS1ZR9vkl16Egt5cHJmB2BmzVrVAmonEjtmbnmQeG
	PpZyDW6gzOHtDhS6YGMaI02mUn4Tyqog3gkFsNAw5gAAjUuH/LL3xNq0
X-Gm-Gg: AZFdTZf5iPzNXLCyjhODiLb4e7vuKHQYz5PedMT5SXOazhzSHK6DWABCubGHMktait0
	7uvpsIs6BlYwLnb+GbTDKxNMyRtsxYlpE7TDfD1kYXrCEC3HzXSOAysMEmHJpDM16IDb7gS5G0I
	Ay+ttTgeciTBxiKfJTKhpxIbgTTrnht/311SkAC+l9waAMqReyZnbe7knK0gSGMeCfFOCO5JErs
	sVriiPejtHb2GQdpnwyC332XHt0KlKhzz+U4TaxhH8LuMGLW+t43BJkOXCtPbyc9jMpGRIxVn8k
	2ZpAXYOYbhWxUI9zSpob8Xeg2uLTzW0Fmachm6Ve4deBq5zcLkpbboEHB8vaOhgHB2GKFFAT0XL
	mC0B+OzJ4MfQuAmpo5M0Amd8/U/+lpEUS5BHL5fd1shuPV61ZjoLSdltvkKgScYvGPnc467M5at
	5pt9q4gb7thuv2NjRJk19nPkeLk8y9If7dbcd6nnnEX8YwTh0kfGFTNgSMMyjvY+CT2Q1frDoJP
	ZZUIpI0pm4Y+cf3PPgQdyJpUnGzCQrvQ70TISXguveitBUAwFiY66xLPqQFUzLd/xawPGtYIxzs
	cOyJ6g9CbvtZTYjycszF8ajGc3uDI3ZHVHI1yZtCwLXySI597DWqS20Vw9/1p5LSGNAMvzqh4vs
	G7A==
X-Received: by 2002:a05:6000:1845:b0:4f1:4df7:5270 with SMTP id ffacd0b85a97d-4f14df752f4mr18695909f8f.32.1798394502087;
        Sun, 27 Dec 2026 10:01:42 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm36512791f8f.13.2026.12.27.10.01.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:01:41 -0800 (PST)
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
Subject: [PATCH v9 1/2] i2c: imx: end a transfer under the lock of the interrupt handler
Date: Sun, 27 Dec 2026 19:01:38 +0100
Message-ID: <20261227180139.1786983-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261227180139.1786983-1-mehmet.fide@gmail.com>
References: <20261227180139.1786983-1-mehmet.fide@gmail.com>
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

