Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753446;
	b=Rhq5Wi0kP5rc8+Qpk73jPDSqlAkAobmUA9BgrQQXYGtsGtX7CQNFfhT+PfFi0E/inH5a
	 wOVc3lsiunx0w14qkWSdsVYwvfqhzhe4pwjPq7A0Jfq/pnkaJT4pjjFnWthSh8T9QQjq5
	 BrINlPyujS7rDzES4vYGMGhgZquacIU2onDe2tPb5mXp2jsmkYFRF5QGkezz4g+1auE5+
	 uJtVjdSJgpCmqGyptd29Y1Lnz6YEtIYxb7NHtktp8Tmo7w4Qi0xcALpLYg3ihhLr/YeuG
	 +vd3UdGyo+BtFAgAsY3U15kRay76xg8tLk/oELhZFv8Ov8ZxsVX3wqgl5FyiYBi0qmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753446;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YU72xEIEczb8OUYUpdjYIYvGD+weQfFkqki1rllE+qY=;
	b=Ug4yonfzPd2ygR/v6ZGWHUNMSriqb/O2htKOfC56KZzeKgljlxjxWiqJy48hKAZLZg4H
	 akzxwF9owxF9bzcMmlksSlTANe3fB7lP+LIO9YPt6+MWO6NXVsbQMB418Ble9quTeMUmH
	 QpNdwuCfgb1V2crUpqY2zGxfNHSIgbkchrPVZq5nqmHqNY4fYSLAWJNU5oO/mpw7aub3B
	 e2uiDknoFM0mnnhS/YsZ611EH67gTCugzPJjdOJ3PyPnT9HhChVejB/1GbVHfI6z8pu6D
	 SFdBGbXF+pKrCw5Sq2aHUjv80Lbrtz7X2hkFv8jnkaK6l3r4yNEsUIGBwBbyVQpjMuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QdCe7j2/";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B543606A6A6
	for <linux-i2c@vger.kernel.org>; Tue,  8 Dec 2026 18:10:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B543606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QdCe7j2/
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso38565e9.2
        for <linux-i2c@vger.kernel.org>; Tue, 08 Dec 2026 10:10:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796753444; x=1797358244; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YU72xEIEczb8OUYUpdjYIYvGD+weQfFkqki1rllE+qY=;
        b=QdCe7j2/ml1l+bO1T3/ihYZNJH7nIMU0MG+CdS7du0MW8smZ40Dp9+th8UX2ftU9KE
         VOWzoUbEex2XZxhSfOMEd78e+z14sI7NYqIh2D8AwKuLKtzKkUamLB8PKPCFIC/vvrMW
         otCl/E/agQxxgAMqxT5iXdTs7T9w7e+XKEbqOTM7DZZznC8XdsmppBxyqWyXhRQlFbpv
         m/lEdzqLMJnlUWQ9Hobl54mPbY+Jle/KEhj5xj701KQbF1OGaKVmSFs+OZ5yTB2j84Ot
         q074ubQ+Jq0/2oc1U3va5Mbpix7J4hJ6GoccUsEfUUpx5FIWjuP44bqTWYNQ4gy6/KDe
         SUwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796753444; x=1797358244;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YU72xEIEczb8OUYUpdjYIYvGD+weQfFkqki1rllE+qY=;
        b=xqf64CxaerQfxFL6e7Z6x3XIMyWClGHFlxyU2wJ5whl/j8VJr4gpjdjkHfyQ3GWqmS
         FWOg9iraX5dPV9SIq7MSxZd9lBcwQrvjxzr5As8pSSvSYY6KEoehFwPSdvujgwRN97kj
         i5gZw/0r/TVKNm2mprhSKx9OSuQy6Hf0IcA7PyvPNXAMj6UczViorTMljKDEutx7Gl43
         kMt9eG1yD7QIkszVNsns7Db3WTEsWtyoGW3ROHKzuKL3X3ZTjHw9ftZ967HLkV9g0Um+
         CdLVH7/N+htI6pVZVs5TSGpBVPASYq69Ru2e/wRR7rhxCudCqtcg5V6CuRzXk1/2FlZw
         WP8w==
X-Forwarded-Encrypted: i=1; AL+hErHnNqcHYDSC7wNznhgmLYuyz4aJAN9iHEqGJjsVYOzaKgQ2DlhIVw3BbkwceUVfI0x9qT7MzcaNF6M=@vger.kernel.org
X-Gm-Message-State: APuU4Z/poSuqIb6aNa4FnrjsQQSuQcwiM9Zrebi56/IU63gYyEmPUiTn
	eoE5RkQ7BPUTIrmvaOKMOuGzXdIc3SUAfYPLe11VTTge3jJaHMDDBJHu
X-Gm-Gg: AZFdTZePMrXYxxUTYAcJnDrZFPJgprEGn8Ser+t9tYaRllk4Uf4HKMAoIonAy2vbvr1
	iZwnpEfSZp0ZW24z78tOe2uMKVXbu/uLja5AISJciA0IDLpzaI7BpVRA+NbOa9JUkY9tktngmcn
	KFSy1xCplkJppiXGAKw1WhTUbHk4pQVrnqw4pdZAND4zdAFoYGZfc5i+0MN8oexfN8BoRSiCRgh
	U7ENZAvASXFZTTbS4JhzX5ruCT65vR6VKT20uJvCxWQWFM0UHvI0m++gAFOgWBvSs+nwE9pS95/
	UDUB5lrQBoQHiFTTObi/Vy4qdwqmeqiBY/IZk97EU95bXsb+bifDzK8cfSot+NGqVMIU2ii0F3S
	dvAgkXUB/0t4xkgp+rpIVSIAZB17ysdJx3CzwBI0CotJ/CM1/A0BtwT2EBdbsbq3/Zjm2i6RmA6
	iBpb4obZfC2A9uU4iOaTHBNw1Rx4JFJ675pgb6FW5N1vpz9vtYfpiKEdLLKJiMTRINi9lNRG974
	wlR3PPRrOtCgpAKhgX1IPJORY3wmfi5mB5nSZLA6Dt+hIENeWwxjq6zh2H05YIempSnXI5OtyBy
	/kCh+durUfs9zMHGe+blQPkYyT5ZJriDsDZ+
X-Received: by 2002:a05:600c:630f:b0:4ba:6d8:dfad with SMTP id 5b1f17b1804b1-4bc0ed114femr3090635e9.14.1796753444349;
        Tue, 08 Dec 2026 10:10:44 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ecb97a8sm2446845e9.12.2026.12.08.10.10.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:10:43 -0800 (PST)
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
Subject: [PATCH v4 4/4] i2c: imx: return -ENXIO at once when a DMA write is not acknowledged
Date: Tue,  8 Dec 2026 19:10:36 +0100
Message-ID: <20261208181036.1795541-5-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261208181036.1795541-1-mehmet.fide@gmail.com>
References: <20261208181036.1795541-1-mehmet.fide@gmail.com>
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
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index fbfabceb29ac..59aa9240eee5 100644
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
@@ -1112,7 +1115,8 @@ static inline void i2c_imx_isr_read_block_data_len(struct imx_i2c_struct *i2c_im
 	i2c_imx->msg->buf[i2c_imx->msg_buf_idx++] = len;
 }
 
-static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned int status)
+static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx,
+				      unsigned int status, unsigned int ctl)
 {
 	/*
 	 * This state machine handles I2C reception and transmission in non-DMA
@@ -1123,6 +1127,9 @@ static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned i
 	switch (i2c_imx->state) {
 	case IMX_I2C_STATE_DMA:
 		i2c_imx->i2csr = status;
+		if ((status & I2SR_RXAK) && (ctl & I2CR_DMAEN) &&
+		    i2c_imx->dma->dma_transfer_dir == DMA_MEM_TO_DEV)
+			complete(&i2c_imx->dma->cmd_complete);
 		wake_up(&i2c_imx->queue);
 		break;
 
@@ -1190,7 +1197,7 @@ static irqreturn_t i2c_imx_isr(int irq, void *dev_id)
 		}
 	}
 
-	return i2c_imx_master_isr(i2c_imx, status);
+	return i2c_imx_master_isr(i2c_imx, status, ctl);
 }
 
 static u8 i2c_imx_addr_byte(struct i2c_msg *msg)
@@ -1248,6 +1255,9 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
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

