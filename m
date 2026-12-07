Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664232;
	b=2Eu16aoXlgXsP0icPDW+zWd37wG9CcdCec5Wh3q1zM8iZA3hkxPpJpuPKyznT2ET+HH8
	 j07JxcLyN5ouolZAAhA+B168QD9VfcXG5oIaZH1J9n3B2FJot44DeEtxl3IzqpuJil36N
	 +lg+zzmPHuy14sUc+s/6jeeuhBlXXz6Glo0ueUkRcmcjIcZ+djedUunQlQXcNJ1GzKj/5
	 JXyh0Lja70kjb/BlrT3X9V8ysvYqdfIaW2bUsFgiJRtORWoXTjwIMM0jf3pVW99+MZ7KI
	 Z8OTzpN30lKrzwqO9BFTh0J19tzH2M73cXI3rgYmHLTt7m8O+F+4r0PMYZK6oO2MgCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xLpSxGAMB/1GpcHb7ZEEUoxiBlZaqFnFjzjTDYvtgWM=;
	b=Yl6oYxyhQSQ9Lt50kMhLkRx79hkTuJ7GclrovyDeyg4NVAkLnp25i1Q0eNC4NNb+8PnI
	 k+mNa1/l6ZIDMisemcSKZW4OG/JBo8+aNjHWGIcVJbeNL6aFq23CA64pIrYUcMNKZpmD5
	 9heENpQ73+oPlqlKMHrER8Z9BSNuKRQnnZ6x9XB+pCu7xvixD9mml0IkmNt008fv1QHqW
	 IVAuevdd8/+5w5WPCssU/sRa2KDTcOPDrg7vbeNmM2ms6Cu2QZMo/KZWQFanqTU58jD33
	 rBIyJTuG/8nSxwBn+od65n1MmfMJLY9CdzUEKPi6pSlWMiWyHRmJ+zyh0BRJQXuA7jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K0ivCNWV;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE421606A6A6
	for <linux-i2c@vger.kernel.org>; Mon,  7 Dec 2026 17:23:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE421606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K0ivCNWV
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so3028065f8f.0
        for <linux-i2c@vger.kernel.org>; Mon, 07 Dec 2026 09:23:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796664230; x=1797269030; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xLpSxGAMB/1GpcHb7ZEEUoxiBlZaqFnFjzjTDYvtgWM=;
        b=K0ivCNWVHQZ1hQYf3kjqp/zIY87JQRrMSybEQastDoLd8xtcAVmd4Xia8Faor3Jd5u
         ThT6/xSa4GJVwlhXxJM9wC6R8ibPbqvoW3YCk2qPSc3RFetKb3W9AMbG8wap73sKfuec
         cmpZbflTrm9FrwJ99M4JDzMSCUfqQu69KhW2HXIltqeH2CNCmGqsSNukHoDIWqihL1y9
         RI/84YlhMea4yGKrGOFOmhp2ZuCyzZhHMoZO3c+SV8HHtrVKBQB0uvj2X0U6z2Xe9DGG
         lvTGvApKifJnhYuU4kN/0pZhKHcNTsOrI14CTAb2CPlDCfyl2J8rbqbFhUSraaNMvuPq
         PmSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664230; x=1797269030;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xLpSxGAMB/1GpcHb7ZEEUoxiBlZaqFnFjzjTDYvtgWM=;
        b=ZhLY1SzSzekORYRU19mXUV5L5GZKrLW4ZINV6YGvmnErGdVDMGxdVXcFNHlA1epzSd
         mb78cyhrzBSVNJ+CNrJ3jpvf99Vcc09mJVZto7A3VyEehMFGei0Ri+SQuDxqtT9Mvj6U
         w3HwkpHptAohETgMvlh5N8b+DIGJbBtjKl/hfihgYz8bBt8Rsgs/FShnrM/+JK6LftQq
         6UfmvdpEoI8/L8paK0DCVlXYWNnpOReywvRdng7kIImWYdYBJeHE7f5bZM6YPTH4J/m0
         oc3tqft1z+HKW6nxDPliwAMysMCMs/08ci4icDLZrWyIHxj9SUYQmV5r5nJ27Uc91bYz
         Gpbw==
X-Forwarded-Encrypted: i=1; AL+hErFLlmBC09bSjfZaKPqJRqRZamXrG1+66hPSiuecDNGA0Bx3xfiBKM8HWDYW6vnLMOTCNxdR1KrHJLs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXaOupBkvQjMbaS7CLHYVLRPSNfj+sKuuUm5KtrxDRgnuUj/3B
	QNjlQ0DU5kYnHMclT/hS9n/ADQeis7jraPi8JYhchZJWX04b3h69vHSK
X-Gm-Gg: AZFdTZeWsepDlw2Gwnr+Tm6zw3eNE02jhdbgG6zB1VfqKkvL1h3rm4Lq6KIdpXd2xaA
	iSUHceT3BaikkpawNOJkXaZo6FTywNp30Qaby11G66nZktANO9YsNIlGfHBODMLttTxIY3QGMFS
	JWSMXwVH03H7cNBfWj+kD+/2qFuv/aRrEjXb7FtlUsyp4u9NZTZ7T7OU2c6Y0RipwJDPtYLcyJM
	RvM9hqH8aW3FSumFrhOj+4vLjJbNZIwbWivxeNO11kadKbUpN4Flj3R7R1DGOwWPJjgrvaweY0J
	o3aTH+NsqcCTPjT6MGfUD3kIOkL7DO23Wa9VRyMf4DHYSf9QwidsjrwEGCQTb+IQIVfzqe6niCj
	SivI+jjAaOLd8oIJso5rxnG25ojJ0WWa8f5jchtk/+OTxmdWEE2V8bfZFaXWR8MCJKQ9YmQScuc
	89xr9SBXKc/r62VmH7hSkruAOkA2hVRWIch0lZbFRSz869cbn07IO6kltUjs92MoPyJLv7JWkhl
	Sv/0/3ELH0oZa+a7vuO7azN+yCWkSKCjNu7TL+xVwbGtWt6pO81GEn1fRHlY1ZBORs1lEuvZm9l
	oxHTWzACMcwPyIKrWuA3m8ZCwy7qYlG+Rh8=
X-Received: by 2002:a05:6000:4518:b0:4ce:53bf:f78b with SMTP id ffacd0b85a97d-4d1e2a133cbmr14763058f8f.4.1796664230091;
        Mon, 07 Dec 2026 09:23:50 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e1a59a3sm25844985f8f.7.2026.12.07.09.23.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:23:49 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Yao Yuan <yao.yuan@freescale.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH v3 4/4] i2c: imx: return -ENXIO at once when a DMA write is not acknowledged
Date: Mon,  7 Dec 2026 18:23:44 +0100
Message-ID: <20261207172344.3616028-5-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207172344.3616028-1-mehmet.fide@gmail.com>
References: <20261207172344.3616028-1-mehmet.fide@gmail.com>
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

When a byte of a DMA write is not acknowledged the controller raises its
interrupt and no DMA request, so i2c_imx_dma_write() blocks for
DMA_TIMEOUT (1 s) and returns -ETIMEDOUT, where the interrupt driven
write returns -ENXIO.

Let the interrupt handler end the wait when it sees a missing
acknowledge during a DMA write, and return -ENXIO. The last byte the DMA
writes is still on the bus when its completion arrives: look at its
acknowledge once the byte is out, before the final byte is sent.

Fixes: ce1a78840ff7 ("i2c: imx: add DMA support for freescale i2c driver")
Cc: stable@vger.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index fbfabceb29ac..06b082c677a3 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -480,6 +480,9 @@ static int i2c_imx_dma_wait(struct imx_i2c_struct *i2c_imx)
 	if (!wait_for_completion_timeout(&dma->cmd_complete,
 					 msecs_to_jiffies(DMA_TIMEOUT)))
 		result = -ETIMEDOUT;
+	else if (dma->dma_transfer_dir == DMA_MEM_TO_DEV &&
+		 (i2c_imx->i2csr & I2SR_RXAK))
+		result = -ENXIO;
 
 	if (result)
 		dmaengine_terminate_sync(dma->chan_using);
@@ -1123,6 +1126,9 @@ static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned i
 	switch (i2c_imx->state) {
 	case IMX_I2C_STATE_DMA:
 		i2c_imx->i2csr = status;
+		if ((status & I2SR_RXAK) &&
+		    i2c_imx->dma->dma_transfer_dir == DMA_MEM_TO_DEV)
+			complete(&i2c_imx->dma->cmd_complete);
 		wake_up(&i2c_imx->queue);
 		break;
 
@@ -1248,6 +1254,9 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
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

