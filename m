Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798302159;
	b=RVcqOfAhPZSfhKIolFc+Lxs5TOv8RmSRhUQgqbMfT8PHAW4pqMAdyiIOEJs6vIFJW9Nb
	 HoKtppJ/OQK9fxCfQ7PBG3y1jre1EMgUEoJ5AI8Aw7fT4ZtqUbBAgKNVF4Epxq+0+ixdo
	 V5WRvuk1vFR22Min5FNP3fOIwE1Z5MZevz2C1VdQ00uy43pI4xThj0PuHtm9pl/YkfslR
	 t3ADCgFo9u9PrL6hyrInD6XhQC4P/k2atFJR6j4o30QtE/BiZtXgrT+XNG/mxJcwziQoU
	 D3TtRq0AGedKMTP947Es6ZKb8mJQRlzeVzuOxhF3BnQAJjAj7l94xmc/hvjdf4ytp1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798302159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sqiy0Eq0tCBi2jOaOGlxYZnj9CklQesW1fy9rKBAwDI=;
	b=fxCAJz3OjU4KTJapitVZiNltI5CnYYCcRoZnWABOUBNnk7Z2+mjVUsPhvd91I3MpGDBr
	 cISU5Ix0SNJlfqQ8JKgMtRF6jIRK+ZEKSOtKdG8YIx6iDaZ3uxN1IPJj2a0iYmpqtaLMr
	 5inkq7UewzKp4Z7lU27tWXcY9EDLgKI4l9NzIINkxVZzvkKzs0t4AAKh4asAg0cg1GfXV
	 J74ub+84H+HibPj01eYQNE0lCHb/D2BeJmz2F0TIt/wHbRPcS44ZRvRcA9O87kqJHxicP
	 01+yr4r2u5QPN6pTYHEGDDISxjCQbyDoGILDxX/uAZAaEFjlh32NzhJD3Ohi/GiNVlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FAdn8DlF;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D49E0606A33B
	for <linux-i2c@vger.kernel.org>; Sat, 26 Dec 2026 16:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D49E0606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FAdn8DlF
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso29663915e9.3
        for <linux-i2c@vger.kernel.org>; Sat, 26 Dec 2026 08:22:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798302157; x=1798906957; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sqiy0Eq0tCBi2jOaOGlxYZnj9CklQesW1fy9rKBAwDI=;
        b=FAdn8DlFfwpFy8fGMLIvE/ZhmPxt5nocLiFvfexld2dADw+l3JeuUuLAkbW6P7d+hh
         r17Fv9pAuo3dY1EL0TBTMleoryzCB+Y5BpIaxcO0FzdiovHv6Kx58q9GE7NTUJ31g7No
         CCA/lWirPKtV7fxqazszSj89ehk4RP0EVau4WuFRavaOKDofhE1Wu/28kRl6k9C2GQfe
         0YOSnu9coJP+3W5ADXE82g/bOkYn63xuRQI8guxGxB5U8ZtHpQ672bKoTr8MdoE1HHMv
         hNJ7JW6bJlB4XrEXaHcZ73DtS+yUUz7aNRaGY0XG5Ff/PjbXiQ4EBhqxGzDx7YWd03uz
         O18A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798302157; x=1798906957;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sqiy0Eq0tCBi2jOaOGlxYZnj9CklQesW1fy9rKBAwDI=;
        b=IM3m0i1SF1DUVuSrBWzx0KzIjWWsVExlPN74RCs3qPsGjl5B8M+fEy+6mL8Z3vBbBT
         8Or3Vid2q+4zpIF9eadyh3elhn/9IUWEP4sMTtoRlKE+rnlRLqJwEntwVkKuQ+MjQs9f
         6lSdsEmyCoLQbvdokBRUJrxbFS1LmiayYd7HBnr8KPrLE2SsaYbohO7iCNhO/1Lkjetv
         DBXEOeULH5UF4x10HspmSy/Vj9OQv0XIGgq/O+T9z565zd56/tLkVugctn7Y3nn0x8HD
         qtPM2+0hj7nsnQHHhc+PgtWzcJM2AqDfojNELRKPtdeszaWqQJviWMyB7dwTU7sD2B7X
         V8Xg==
X-Forwarded-Encrypted: i=1; AL+hErEboy2ZpPUDHcnrhnWLqX8wU7Sg6B9CPN4JgASWTrqEYLk5uiJ/DrVSVlw96FnlqvlHJwwZvDfsKeo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWIpQU96waPs32FB9+ZW9i3mcpF3/0rmWqXmVueWk8MlKNdd48
	gqbV6AolNu3SFajarPj+oP3bdctY611vsjtZm8kvbL/sHBerGEN3llQ6
X-Gm-Gg: AZFdTZfU08M2D4apR//DeARXI+yAAQbUM9Vrgt4joFnSWVTYO9qYG7zTPkr8hlia9Xu
	XeJyOX5/On8xa7CQBVHKtQylwOzRwMo+6gPb1DBa7fWZwD/lgCr0gMuj9v49juxhKmTwapE2f39
	ydatto+KXEodG1ueEok/eFqi/3o6IkGKw9y62RaqKC/7x5Zerwv7fazrXmi+6P1SrhFZ4eBWKu4
	aaWNeWyL7fzr1/vJimMVzoBKXwf0Ss4OzBXegieovPPA9SL+qjO73eP8j7rh8gZPHOw/NQXwKnf
	K7v47/pUK7BcWzv9djsar7tmAoNNr4V8qdt3cPhpHpZESIhTtxenytBpga+0mBcSllW7tzJWqdv
	69dPQC5xGtlOLH7CoeAVU0D0DG8bED5mdvKwloDvcM1rX1K9geHXuvKXLnoKSb6lvIuL+RKb48N
	oJvt+yYnYQdk5hBryjN9MkkhBZAkVVhWE7v3b0F/vnryTv6LS7nFw2irA/43PplrpeR16lZHwoE
	hSgW/i/HHQLuJFlKYh0vj1o2RZO8W83fYOhrQR+ry95h0Uib4HynJg6ZM03WhnzD9fcEAK5aOV1
	ZFYU3q6z29jFKtsa/mDrqhrG7ZaX9+2aOqn+0+4+ttC+8dOw7JJgGGtz
X-Received: by 2002:a05:600d:82e4:b0:4bd:a1a5:ec5e with SMTP id 5b1f17b1804b1-4bdcf8de21cmr241368705e9.29.1798302157108;
        Sat, 26 Dec 2026 08:22:37 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm604486795e9.13.2026.12.26.08.22.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:22:36 -0800 (PST)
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
Subject: [PATCH v8 2/2] i2c: imx: return -ENXIO at once when a DMA write is not acknowledged
Date: Sat, 26 Dec 2026 17:22:31 +0100
Message-ID: <20261226162231.1483233-3-mehmet.fide@gmail.com>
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

A DMA write whose byte is not acknowledged gets no DMA request, so it
waits DMA_TIMEOUT (1 s) and fails with -ETIMEDOUT, where the interrupt
driven write fails with -ENXIO.

End the wait from the interrupt on a NACK while the DMA runs and check
the acknowledge of the last DMA byte before the final byte is sent, so
that the write returns -ENXIO at once.

Fixes: ce1a78840ff7 ("i2c: imx: add DMA support for freescale i2c driver")
Cc: stable@vger.kernel.org
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index d541c4e4f7cb..f20f88ab102a 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -479,8 +479,13 @@ static int i2c_imx_dma_wait(struct imx_i2c_struct *i2c_imx)
 	int result = 0;
 
 	if (!wait_for_completion_timeout(&dma->cmd_complete,
-					 msecs_to_jiffies(DMA_TIMEOUT)))
+					 msecs_to_jiffies(DMA_TIMEOUT))) {
 		result = -ETIMEDOUT;
+	} else if (dma->dma_transfer_dir == DMA_MEM_TO_DEV) {
+		guard(spinlock_irqsave)(&i2c_imx->slave_lock);
+		if (i2c_imx->state == IMX_I2C_STATE_FAILED)
+			result = -ENXIO;
+	}
 
 	if (result)
 		dmaengine_terminate_sync(dma->chan_using);
@@ -1136,7 +1141,8 @@ static inline void i2c_imx_isr_read_block_data_len(struct imx_i2c_struct *i2c_im
 	i2c_imx->msg->buf[i2c_imx->msg_buf_idx++] = len;
 }
 
-static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned int status)
+static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx,
+				      unsigned int status, unsigned int ctl)
 {
 	/*
 	 * This state machine handles I2C reception and transmission in non-DMA
@@ -1150,6 +1156,11 @@ static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned i
 
 	case IMX_I2C_STATE_DMA:
 		i2c_imx->i2csr = status;
+		if ((status & I2SR_RXAK) && (ctl & I2CR_DMAEN) &&
+		    i2c_imx->dma->dma_transfer_dir == DMA_MEM_TO_DEV) {
+			i2c_imx->state = IMX_I2C_STATE_FAILED;
+			complete(&i2c_imx->dma->cmd_complete);
+		}
 		wake_up(&i2c_imx->queue);
 		break;
 
@@ -1216,7 +1227,7 @@ static irqreturn_t i2c_imx_isr(int irq, void *dev_id)
 		i2c_imx_slave_finish_op(i2c_imx);
 	}
 
-	return i2c_imx_master_isr(i2c_imx, status);
+	return i2c_imx_master_isr(i2c_imx, status, ctl);
 }
 
 static u8 i2c_imx_addr_byte(struct i2c_msg *msg)
@@ -1274,6 +1285,9 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
 		schedule();
 	}
 
+	if (temp & I2SR_RXAK)
+		return -ENXIO;
+
 	temp = imx_i2c_read_reg(i2c_imx, IMX_I2C_I2CR);
 	temp &= ~I2CR_DMAEN;
 	imx_i2c_write_reg(temp, i2c_imx, IMX_I2C_I2CR);
-- 
2.56.0

