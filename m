Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798394505;
	b=flmHgZadEJmaDqhXi7O39bLuktvsuKy9xoCqxeat+s2ID3h2zlY49hghNE8nTqW8Udt3
	 GI3jN1TSvpu8juv6NGIjRK4BFkryL6MVlIQdyYVEe+ruG5YSPTiSCnNoQUpNLixGkSKoO
	 kBuJN+mHTKuUwMDQeTIgWEtnYk8vInWj0GXMwRoKzM9WlEvl1TLV7Etcv2Nlf55F1NgcX
	 59k9+wrx8CMNgNtWWW4b97q5+s0TgaOLhVkD9/KUBqoZgkQElq2XjD8AQyYlSL2sUNFHq
	 X5ri1r9tqA5ypmTvQqSh1sFJ0w3e87XN3ACXcyk4oGPMVbI4/WPQ+jp3LopzeApzsmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798394505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r0qkQvQlALq0/GUCK7Tr964fs0Y4NMkhW80N2p2y+b4=;
	b=eLyMO8DAUFgfufXwNOrltgIklzPUy1prGGJU96N6x5QD2Fxj+czI6PnsS+TLtNqD4pUQ
	 pZAk+FcVzFEIfQpsvVuRH1+nTh9UwDh+bitSfKML/ySdWCRPD3JB1oe45IEmGY+Umroc9
	 /yek4DAIGsuAYFCbz+EhMNSPSNZUnePhLkhnwnGLEF/dSzuGcDWXhNSbXOJq175q13S2b
	 NNv53Btw7o+tr2JGuLAqtHgwyCuzXryQeXVUa5gUrqZG0UCd5rEXouoLWMLe+TN/ec9LX
	 1xqbI65TfjEHENHT1EgazcK4WAQYuCgHgpCbBhzOIcLbfCCXH7nl1tWlzBENi/TwtJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hwEqGIOD;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED8BF606A331
	for <linux-i2c@vger.kernel.org>; Sun, 27 Dec 2026 18:01:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED8BF606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hwEqGIOD
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bf379eea15so151255e9.2
        for <linux-i2c@vger.kernel.org>; Sun, 27 Dec 2026 10:01:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798394503; x=1798999303; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r0qkQvQlALq0/GUCK7Tr964fs0Y4NMkhW80N2p2y+b4=;
        b=hwEqGIODqGRYqW+zdmoqEzxn5iVw5hobfQctINHIdhZIMLXJYKHM6sXrJ2FIK6EKl/
         aQMo0tDzeYtLHJCzWdCfj0tY2dYsiTTOfyhyL8TC+lk3tVPhkcn4Lu2XwZ63G0Uqp64t
         LjCxHn5dOnADYEOnXePi9KGhEHJEhwoCG4LdTTyZQEG5WwYNicEivLGwxFt/k1Twb496
         uqfhAKZPwMj30IfNTcRytQmrq5jlntJfJpJbmA4VBBF4Txso8XBdC0J3FSaoWcROKpju
         T2OFvRhpMrwbqJCu1gKdXIQ+d3p1N339v2ji2Uee0YjtjynMC8iogXTMXGEu48HIglGF
         eeZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798394503; x=1798999303;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r0qkQvQlALq0/GUCK7Tr964fs0Y4NMkhW80N2p2y+b4=;
        b=JsuLSDo5PR/kq72ruxfJ8z6TICUXLy0kx+l2ScaiNp7V49QsczcPjjWla6HIP57WLZ
         mmenU94FCxrOKN0v5RYDM+vGBh3AodKchK9UwKrtHuJ54t0xqU1EgjCR4fQcz7IbXSE4
         dRzVlbf0mTGgFj76d6qhJ9miHxR7/mpM/tihVBJRRqVYNDxplo8vO2G6II5c8UFrF3eh
         daYM1S3xZ6wi1bkdhunoCqCc/e3RISbVUcaIKWjuBOkq/s4ITuopz594kKT/t8VYIqeM
         3EwpMPBHH/HhAkpJljmvgN3zg3UsIkPDBtafk4Te5VD5GL5HrHDuwdtD+Cf9lyAzcUtu
         XsOg==
X-Forwarded-Encrypted: i=1; AL+hErFxvLl8SRJU8Dgw9Tr2PnGtMBfGFabYLLE0P4WKIX72RFVLLp7VxOLMSeanL+VBnpZem/YdiMVU7Ig=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9C2lIY25sZukiKay9uTM/BJIf4IyLeSwxw3kU6GZoGldBmBJS
	Ak/SMqqYmX8ZLgDaDG+lyTDG+6uk6yY6hsplk0UGn5YbT/buwzG8fjAv
X-Gm-Gg: AZFdTZerpsGAJuJiNvW1773hWfkyeUirZElW5paqDPMTyxqzn3c2FqVP8cFVhKA6a8w
	GmRA9MLRtAKAxY5LtDCSjOWXeHZ5CJ4fSm4IV+3V0+XOhHxTo+4PshJyC2rxhogG5k1KLOgtwGC
	Ta4yqOUFxZ+ZQfdDsEhPpDIhN0yRhnJ5FGQD4a+sDiiEkT4wXD5LLS+KTv67nSOeCIit4Tt7sDh
	eMiGg+4EKn7X5ZyY3n1bnbU7S6YEulpbVknNSTo9fhBdljLbUHTXqzAeq6kulqcHj18W8XspnML
	HpJg/9cs1JuiFsMCB2BPFVYQ70Bg16ZAbh8Vs2Fh39yURiTR5gQFxoOuLt2D5EAFr65xQltctZU
	0H/DC6lr0d2vfVAnbKMmFaIADLEgES6kCu/5TGGheq8xWPklNQwVnbe9K5N2ZyTRQ9kY+6QnLfZ
	AaQqXtrUbWHiwUGYALPfn69eM16mY0cIGWQqyJp+po0CWQynwdVoVAkWJKr1P4FtFJW924b3D6W
	1hImVFlFWV1sfjnO6SW/OcqpKSlPyGRMFY3njLoxpWo75ZEeYr3a6KpFZQSKM78dbKDJvGxyWD1
	OkHieXtevSgyV0P9IcqCiWaMxv/DGr0RsPQ4pvBOdDr/sRcTelaPz5aO11rbO7LHevXLWP4PpKH
	z3A==
X-Received: by 2002:a05:600c:4e86:b0:4bb:741d:ea0 with SMTP id 5b1f17b1804b1-4bdcf8aa528mr302877785e9.17.1798394502987;
        Sun, 27 Dec 2026 10:01:42 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm36512791f8f.13.2026.12.27.10.01.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:01:42 -0800 (PST)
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
Subject: [PATCH v9 2/2] i2c: imx: return -ENXIO at once when a DMA write is not acknowledged
Date: Sun, 27 Dec 2026 19:01:39 +0100
Message-ID: <20261227180139.1786983-3-mehmet.fide@gmail.com>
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
index d541c4e4f7cb..5475ccf7670d 100644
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
+		    (ctl & I2CR_MTX)) {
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

