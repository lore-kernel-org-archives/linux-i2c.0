Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359399;
	b=irp0KCLGu9Tgw9Q00IpBexXTjGKl1vYMEgd3N+yLzG0hiKurEm4UlFaI7j/anxiAq8su
	 kpwclkGZ/XC+jPe5cXtD6z8bp3dsWLTfKMP3hHB8ZuyEfezVr+b6lKsNrebRVBCuG+p37
	 ocex1B2Yi1gPI8JWSE0JGGaaueMSUWXEuS11ptovBcBZtkVuPD5CFfX3CeLgCo5OdRwKX
	 jkcybuS4AGMIaJ+Du58jxp/wu6yMoBY/hKZ8J1GOFYgqK8TkBfa6Cl0H0lP4O8E3TscWz
	 WMSH7/4QwpVjw1Co0nF1wx6SmpvEpmLk7/mhVqj67iqpTmbF3QFoZNrck/tlV2rI4bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+5eJNkuxNNUlmXhs+jm1ZkIewPIhJ8V5sXISaHbAerA=;
	b=ip7S48i+mhaa7866uB+/D/0W6Us2/60W+JHJ8GyPi648k1TmoXXL4Pj4jGxOMGoPStSq
	 ykVl4jyTHfJ33eHtyahumxJYhkvBoNNdri+xOm0gAoEOWNFvM5sy7zXYyRdMPaZI+j8g7
	 xfUCcojBGD5YYB+ZdIWYer0nQzUvHQmKuqa28mKxyWmKBZM8YOoXwB1gRuC+IC+3Q9KP4
	 XRGfUEg8iswoJyJvVUULnWx7WTe/zA0cjgGWOaEDE2JYXdJ+4o/qUF1MmDH+8YuDpm+sV
	 Ya9YW8BKc/niYb4KO3LsrXCXqQAHgyTY/M9eFike8qIC+eckuW/azXmgvZhpar7BLdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=icEybxkr;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3224F606A683
	for <linux-i2c@vger.kernel.org>; Tue, 15 Dec 2026 18:29:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3224F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=icEybxkr
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd84544573so8139005e9.0
        for <linux-i2c@vger.kernel.org>; Tue, 15 Dec 2026 10:29:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797359396; x=1797964196; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+5eJNkuxNNUlmXhs+jm1ZkIewPIhJ8V5sXISaHbAerA=;
        b=icEybxkrjaoY8HMfgNyn/YWk5N4RqD2NcglnQOLW1GImr8mHnURXKDe+0d/4wzEtIZ
         sjwjEVIq/GX+kZ27c5X3YEnRtRYOIi/A5BuLWCpDIfAd8Bq//xQmTmbxKhZKCh9RDqdc
         BxI66OVV1Rmt8DvDr3ZXHu5/gMsKsJ02FnKaqcqtHsNxTQlfALo1Q/6lKusZ0wMLyoY2
         5r5UhJ8KurwJLZQ2viic/MLQA00LYd3nYaB79Lezh7Y+GLeB6YrV/mi0dfFp6W5q5Lo0
         yJhOR8nwz2o3hwk70TVVgVdgO9vxYDRcKcZOzNjhpA74UMPnKgymFBzNaZxqpcxf91u4
         B7GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359397; x=1797964197;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+5eJNkuxNNUlmXhs+jm1ZkIewPIhJ8V5sXISaHbAerA=;
        b=tKY1bOMBM93nE/4JAe64v8NfMPMezmqSnAwers0EUPOs/76eNIYM3eWQdD1DFBLaeC
         z/cmlJ5fv6IfRkAWjyYh6hR3R8rNuA4zVp1npWFVtEB2s1G0OYPIF0LZFhbkTch1V3bu
         cIKN9hVRT+JMqn8bm8s27OZTiLQmiMPr45H3KIYKpfnygNKtREPPH26u9zYkjhinjwE8
         bm8SUnw2H45O1N5JuhIIBmYDXbwfovd77IbyN1igirnZdSd2xxAR7D8C9TX4A3v/9fX2
         9wLmxsm1qakgv+w3dO8fC2GG7xdJnwepNk3hDAtd4LBMBhB5n6XmYnOip7DpG6bdVj2c
         lrcQ==
X-Forwarded-Encrypted: i=1; AL+hErH6kzPK3ITUNW7qBHlntyRkQqwLgdqSE4qvxUSUXvY/FaSvSMnGdGK0eMykYaEvCUin/ByWci2mL2A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYdoG4Yp1iw94xzttr/fuB98TXy9ohwlXmH+sB2mp3XxRxvyEr
	XuSskcsg0OnEEHSy4kZkyDKRo9W258qaTS7rIlkPoYuDxkULWcYzEgmR
X-Gm-Gg: AZFdTZcg8Exgtbv7zAT9vskk3Waj2bvCJp3Btn2OKrnOucb8U2zodbvdBriJafm8NTm
	qrVwezeZTqOWOdTJTu077beoCD6QlYik/LEOhgEpQnjaMjLoy8jRPwswgCiO2Ju9Ahshw1CSPYk
	+Lh2HB8+1vyYITaob52WCTw5CeZW+Ep2WTfbb9OJhCrpo23J6N7XQ34lBDoQJXXlTbIbsXvQI7Y
	Pj3gyKXBSWf0m+RkeX07+BGY+KFel8If+3avfM3aU24rRiCjGNvye8p4tSkjtDLPD1M0djCwxra
	elargyUeVNFz6z+yw/tVWCVUoX0lBdHTPuzkCpo5sO3Mk2doWRNpCG0zscuZcPvEynJWnpnkkgx
	4ltQ26pQPERVMiKelxV1JcAWh2l8WxIKLTwQmYRSDAToFCqS2xncywZvwPmoXxFo/9CmdTxR8O+
	V25ovqpJdkatpWaR7tf+wMXygrRIY2ow5vHMZYqmirkDqb4ji79LnVPpGqDbg3LDvd9qYIkIRPZ
	TQ/RCJ/1HhZ22K7iPFE3EjuamBcGexIxQFM30mf2y1M/7ZChYTMDGegg9FnFbUrlnOgZbRLT4Rp
	xji8yuyHbe7p2ulVzeBR91u4T/uXim1sZWA=
X-Received: by 2002:a05:600c:4e12:b0:4bb:7987:fbc4 with SMTP id 5b1f17b1804b1-4bd92d2f8c9mr1047475e9.19.1797359396456;
        Tue, 15 Dec 2026 10:29:56 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5bf52882sm119337f8f.32.2026.12.15.10.29.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:29:56 -0800 (PST)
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
Subject: [PATCH v5 2/2] i2c: imx: return -ENXIO at once when a DMA write is not acknowledged
Date: Tue, 15 Dec 2026 19:29:52 +0100
Message-ID: <20261215182952.2883404-3-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261215182952.2883404-1-mehmet.fide@gmail.com>
References: <20261215182952.2883404-1-mehmet.fide@gmail.com>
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
driven write fails with -ENXIO. Let the interrupt end the wait on a NACK
while the DMA runs, and check the acknowledge of the last DMA byte
before the final byte is sent.

Fixes: ce1a78840ff7 ("i2c: imx: add DMA support for freescale i2c driver")
Cc: stable@vger.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index ae2ff8689435..aed079f776f3 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -481,6 +481,9 @@ static int i2c_imx_dma_wait(struct imx_i2c_struct *i2c_imx)
 	if (!wait_for_completion_timeout(&dma->cmd_complete,
 					 msecs_to_jiffies(DMA_TIMEOUT)))
 		result = -ETIMEDOUT;
+	else if (dma->dma_transfer_dir == DMA_MEM_TO_DEV &&
+		 (i2c_imx->i2csr & I2SR_RXAK))
+		result = -ENXIO;
 
 	if (result)
 		dmaengine_terminate_sync(dma->chan_using);
@@ -1116,7 +1119,8 @@ static inline void i2c_imx_isr_read_block_data_len(struct imx_i2c_struct *i2c_im
 	i2c_imx->msg->buf[i2c_imx->msg_buf_idx++] = len;
 }
 
-static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned int status)
+static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx,
+				      unsigned int status, unsigned int ctl)
 {
 	/*
 	 * This state machine handles I2C reception and transmission in non-DMA
@@ -1127,6 +1131,9 @@ static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned i
 	switch (i2c_imx->state) {
 	case IMX_I2C_STATE_DMA:
 		i2c_imx->i2csr = status;
+		if ((status & I2SR_RXAK) && (ctl & I2CR_DMAEN) &&
+		    i2c_imx->dma->dma_transfer_dir == DMA_MEM_TO_DEV)
+			complete(&i2c_imx->dma->cmd_complete);
 		wake_up(&i2c_imx->queue);
 		break;
 
@@ -1194,7 +1201,7 @@ static irqreturn_t i2c_imx_isr(int irq, void *dev_id)
 		}
 	}
 
-	return i2c_imx_master_isr(i2c_imx, status);
+	return i2c_imx_master_isr(i2c_imx, status, ctl);
 }
 
 static u8 i2c_imx_addr_byte(struct i2c_msg *msg)
@@ -1252,6 +1259,9 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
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

