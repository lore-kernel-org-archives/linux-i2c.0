Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798195299;
	b=LxfbHqfHZ8JGN8CZ1cdhW6mBaoxxn+zr+AmGHsI8K1XwLP2wOi5s/sv/ozmfgxUm9MKL
	 CpCTsQc2Ejd0XhmI6LmVoCqvhyyqm7KRpr4neS/4TsLqHDHzjIVpbhMO1ISTuw7MtKmY8
	 EKvA4x6Dte/GCgqyixYD+zV1txT8jLRVMhJ8/mxcZ1SQXSLgfu8uzu280DK0/S2Qnw/aH
	 zueglyLonbg4HddzzxeKrHMnEqJSnflxFLM8aLSdZ5e9nX3LpmrhDRku5t6TUWJQuNTsO
	 oY7n20NfXddL09YiDAvqGGUqmyr9dEJDeinm3pgqkcUoZoZTmcei6nBv6jyENbXQEaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798195299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2L9y+0Z71+ifoADp+kP/dt5hToQAqRjRHky5Ov5gteg=;
	b=ya8IrYpTC0zc+UPTFIIG1Z5VhgLpnMz8QIT5fst9Z9ZvVtdNQ6AYWSK5JwOXuMqWTp76
	 x0SgaFIQRmsLeKgKAqeRM8/iCzRFo2iMF7Y6e4wUzefF2waLT2qV+K+ozEEZaDoVDKGrv
	 4HOKpWUrkdLFYKr9Ftqa/z/tiVpOxzS/WtSNW5eWsyUj25oy67s72mN47SdTpJHhqAXO8
	 KkluTuX2yIYCF5LPm5T5bM1Y7eftm85lCh6WjnCmvCD7lzYWkHIFgPj4INmMFhPhLxkrH
	 VzBPtkq75L7EdHCgr4kGFwXqwdBiaMxmI0Jqq33KgEbscOAu5+B4yblDwCjloJXcw7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hWO0iASH;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C058B606A683
	for <linux-i2c@vger.kernel.org>; Fri, 25 Dec 2026 10:41:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C058B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hWO0iASH
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so32487455e9.2
        for <linux-i2c@vger.kernel.org>; Fri, 25 Dec 2026 02:41:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798195297; x=1798800097; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2L9y+0Z71+ifoADp+kP/dt5hToQAqRjRHky5Ov5gteg=;
        b=hWO0iASHbtAXKUZhyRfO5YBDagP/Wl6hOObs/GMpnVklSIEs9zTXlUSgeBas+JRrG5
         Wz6JEZnWnhsxk4xEvoMeqow8oJwCFVJan0+oAr7i8GLaYX33s0urN7GNsnWScR+7Ok67
         eKvu8R5OGqeED4RHYiRrdLdjdR77c+3FZVi3mskWE4kGHmXZAF7/wvAJHpi+8aq5Rvvo
         O5fXnDHpzhj+8yIwAvsJo8Rq3Tdt1smIkE70rM0WIimo+aChjBevTdoE3Olq906vPOwx
         R5aybc5kvTd+s6kPsL6Dvm9gAMJrHbsVHBvBrE3S/yPrivbtQeWAggSTrdkqusJSwm8a
         i9SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798195297; x=1798800097;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2L9y+0Z71+ifoADp+kP/dt5hToQAqRjRHky5Ov5gteg=;
        b=AbgMxm8RPF0VfzH+6kbTUdKVcdYTqp79Tgjr2YMAGrzg4BCoDlajfGuI1PpuuIhQKI
         Bvgz6T9kn+AzPKDT/LvTLj5T27+YKV8Y8br82GYu3ZbaFPoqS6vsfo+29s4/e2FM3vHg
         T8MP0S7fsBp0DxjUavMtbT/UcbHa33px/17Oh+XhicNjLGroBK58NZDlDmppU/nU7+W5
         Je2iosoiLEa6aIrU+p5haAVQWoGvU4M0+c2sTXsTfDyvAd8dt7ACmA/m8sUCtqMgzIJU
         uZAip/n9zJC9cVtjvNbF9sEGdPWS5AKc8K8J1CuKO1yTWN17AfviZMK92Pbijnb1JZCP
         OSOA==
X-Forwarded-Encrypted: i=1; AL+hErE6uX/YJpn0Kky9vUvPM+BAZkeIJ2CiTj8V6ju6wWBmQyeWLQ6kyaX29lSorbsRlOzh17Eb6SkKuOk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVlyGOWpQ7qNNqEQTcEqIlihw+Wz8DaQrMlEz3GVjUDipvE7kE
	kiFwE0J1sUBFp3EfS8v2ne0ddSQuDd94u6QRXPDK771AJ0OWfPskxvBj
X-Gm-Gg: AZFdTZcnYt8tT+pfQLWHrti/NU4nMdtjxGjqlAJZKRuZ9ybpbKaxzEnxCqSDC/sUR4c
	+oOh4IoI9I+kyK3PytgsJzsWqFxwZw28i/cZg9bHJR0mzPVjUBImoxdvtC6+mn5ZfMfy8NcN1zc
	ejrNknIGkm1Gg7H5hsGORPpHdHSuPZnLVgEt+zIs5IPkZfQ+y00agkdZGM65BblvkAlvnFyQewr
	ZGXBhVWbBuVoWG4vVd/ESCiptut/OfJjVc+RitiReq6wCFTTsaHWWXBt3K/l+Efz6LwL0rulUOA
	yLGRF7pTFZ5pXD1faF1fkUK+lEuP3D4y/lgqnxpHdPAW9aW85DsOYL/f4QzQarMej1/0RC5D7Mx
	oE5EpBujL62UaPHd11q1Zcm1HzgqC7YbCeo0ZB8Z33RSLddDPKKx5bGIw9OraH3YSqG5QPL95jS
	fmt1V5UoR5xjgBxDSPU16VfDqbYMb/LlwssJzxE64UGIYoVBa708bl1BPeIIlT7Tp2mk5+e13Jf
	/2rMI307KR7ieTWxfxGOOhFUvHTFa25rrq+tgH0soGh7uLaYo0bJ68Ir98eWT44aSmZsyfdAFtB
	UUrvX9vceMmaaF1nmnwgyB1c0D78jI7i+VZsmMpBhKIONvLdg/4Jh6C+
X-Received: by 2002:a05:600c:3e87:b0:4bd:945e:e134 with SMTP id 5b1f17b1804b1-4bdcf8cfb56mr184125995e9.25.1798195297136;
        Fri, 25 Dec 2026 02:41:37 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2bab3baesm57155215e9.9.2026.12.25.02.41.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 02:41:36 -0800 (PST)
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
Subject: [PATCH v7 2/2] i2c: imx: return -ENXIO at once when a DMA write is not acknowledged
Date: Fri, 25 Dec 2026 11:41:33 +0100
Message-ID: <20261225104133.1249134-3-mehmet.fide@gmail.com>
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
index d0e2b5d2edbf..7c0359a8a087 100644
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
@@ -1135,7 +1140,8 @@ static inline void i2c_imx_isr_read_block_data_len(struct imx_i2c_struct *i2c_im
 	i2c_imx->msg->buf[i2c_imx->msg_buf_idx++] = len;
 }
 
-static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned int status)
+static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx,
+				      unsigned int status, unsigned int ctl)
 {
 	/*
 	 * This state machine handles I2C reception and transmission in non-DMA
@@ -1149,6 +1155,11 @@ static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned i
 
 	case IMX_I2C_STATE_DMA:
 		i2c_imx->i2csr = status;
+		if ((status & I2SR_RXAK) && (ctl & I2CR_DMAEN) &&
+		    i2c_imx->dma->dma_transfer_dir == DMA_MEM_TO_DEV) {
+			i2c_imx->state = IMX_I2C_STATE_FAILED;
+			complete(&i2c_imx->dma->cmd_complete);
+		}
 		wake_up(&i2c_imx->queue);
 		break;
 
@@ -1215,7 +1226,7 @@ static irqreturn_t i2c_imx_isr(int irq, void *dev_id)
 		i2c_imx_slave_finish_op(i2c_imx);
 	}
 
-	return i2c_imx_master_isr(i2c_imx, status);
+	return i2c_imx_master_isr(i2c_imx, status, ctl);
 }
 
 static u8 i2c_imx_addr_byte(struct i2c_msg *msg)
@@ -1273,6 +1284,9 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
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

