Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797036285;
	b=fyVZyJxXvn3GNKXlUZWAShQZ0ZNYiU7pmHkwFBGC2r4P7utar2YN32SeLiYurlqYZ6MB
	 m1Lop4X+E9SZ4humsDlBqKz/4EFGVmhsysANjuq22SrRR03xpeHrRLEyePE5RLOm+nYar
	 fdUW6nw/LZw+Gn/Qa8FNoRVf2Yzl58F3m65U1kL1i6REa0T/3uSP4/1ZbEZMjum9YiLdf
	 ExJf6GzrUvboc/J7n+r4Dk/9RquaOCS6smFSHN6AcJWTfwbhJ4ocY+TS4U7xqAsecHteE
	 e0NVjuuTu1Q815loFLuqcpL4MAdWndlqw5evZrXSObhTMtU9wRTE6lQk3mZdXv5QZOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797036285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qFxtXmJP3re2jszJ7vsvkeVsQI+/r44n9TnTSqWsmPs=;
	b=GdYnCJ/l+LyWlMjlEtP2y3l8o5vlum31ISiZOZgXVjTwYDEnrX9tZZsuwvkwpLXjntAe
	 DUzMv+QGRk9JDkaZZXiuUcHryL4xXF0AZbTNueml5Gu19ID5F6e58o7GpkWIZqKfogNmr
	 ziQFR5toLbLz3dzjswilhn40uAnRErWcvE9MB/q4EI9zbHoVZ4pS5rqWZJFjWuqGWnZ7X
	 r7KCY2m3ZyLKW6p6Lwm9r/6VUt4tGea2IykqiXKnbdK1GKqI1gMxgj0u3QUW2gCY/bbyA
	 7T4489EF5xDE+CyEm4l2bQqz4o1o7TzBvCZFr78LlB8KyPU8xz4sgxuyA6KGxtJWUSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iHIyinbU;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF0CD606A32D
	for <linux-i2c@vger.kernel.org>; Sat, 12 Dec 2026 00:44:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF0CD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iHIyinbU
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48e3b22e971so618936f8f.0
        for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 16:44:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797036283; x=1797641083; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qFxtXmJP3re2jszJ7vsvkeVsQI+/r44n9TnTSqWsmPs=;
        b=iHIyinbUii0S0AjF9BK6J/1R5xDhkfeSai+VTNust9zd3YnqAmiGJv6hkFPbjN4gI1
         ok9ZupccwWL8RHrUjnzuDNxuJo9dp45LvJLI3LsnzlG+TNB6gVVTsoEtjQVsm7xErmcx
         zMjVan4VW0UXKM7GRF7KIYQ2j7vlHsS/xLJ3fRWT0lhcyuZZ2jexIBHf0CLUkCi8Y/un
         74msv1FN1pM9u+mJ0L/i3fKocBAnwu/lFXWFwTA9B699quWhZNF7mtSDraZksh+RREsH
         o4IFDYRdEvmY/tLY/x/BaoCto4g4R1vX0/vN8qekLxHdz+U5hwEFaOHJYoP+u7b8hYs3
         Xy2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797036283; x=1797641083;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qFxtXmJP3re2jszJ7vsvkeVsQI+/r44n9TnTSqWsmPs=;
        b=giNO3kiBEzd11ZP0yUyJltiSryZEI7h+SQzm+jWPbHJDws6W9eF6HIQaO5nznRtpLI
         EVP9Ra37fOX0XgC8u53IYmG8VZwv4zlpRLF5a3Ak2HnDUxZbz5wUEkXwOO++XDDbJZ7X
         D039nVNV8Satp5LqrO8mGbVWnhUnooPEVGM3Ta6HaAsYWI/JZ2ZRkJa/qotlMHcREeZl
         K5iHzOZInRCwifj7qo6r4GlBM3p2MQSk9Wdx64GlhIqRfNxQD3nYlwULEcqvCbNOkMpM
         Vo8QwcbZDgvgGDMSMDLEc3+tTnDaj9MWAoUv5eXyu5j1okbouS+1Uw9sLCZLYNIVbRi+
         CFJw==
X-Forwarded-Encrypted: i=1; AL+hErGFA7jvU2QlR1NcJlQ/NtobHWbiFW+qKaRGBZGZ4/mgxXqxifyGWqcjEjitX5NrlJZPbsmfkH/oWXA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/1VV7QeBkMjkJIc0WVfMVRkvBWjMXa6tWed7/Jw7ypd17RLOc/
	08oPqO2HURPZrpyr5EQSR2Y9Q2SoH/2kdpaGU6qeyzaTy6yoUm+/nVg=
X-Gm-Gg: AZFdTZenOjWLvBwU54KTG2G7o2fGnTYs/yGY4QXOuCvicTwA7+GMQxxADgW3dxh9QnI
	Ib4jfJ0Z0zjwfNkMfrCtz61qnbc5V3yhYyqPD3z+RvadLvBhZ1L/ULgk0BIrMpxW7lFUndfmDvn
	RxGK7pAKru6MGRTi1jD1Jsi1hrTfitWN5G8cQqgd6LMLJhaXjJDgWcnmlpKQcd88UwuoBju4mvx
	/SqUJJ8F5lFJkBWy8Xucn9bojtEmD/xVvXXDWlG4WsLJciZU9NBYli81aJXjpZRZkKT1djbuGng
	Z6c4Crtzs9i2TV0PPI9Oh9trVtDCXoW2iMpayyhkJJBY/Kb+gZ5f9yZu1jlmk+xnjEau1Eh2gNU
	hqhwv4wurRNpZe4KP0XpQQ3yNb+EivB6VeyIHVaq4Jai4j4Ohc8OITsHu7qpeY7F5UKUuCl0CyG
	Jrk3eb0hutAbPC3U/DYJLvPMTsJP/7IDr/9Ax7BKJZgILsgHMoum7LkauS36eZIbogjTrMz1mUC
	YTIKq8OfWgFWGkjL5Sq9nXkVPr93k+I5Bt2V0J2UN8SOhpTm4CiKNN2ZhCQRgbfvdfTHc0ryH47
	6kIkqpA/bF8mbAo9XuP97NnrmEnyH7U3GstJ2iSF5xzEPcWA9JvgTJczsVdR8pW0xUkhqzquqQ0
	6IjetIKmCLB3g/imq
X-Received: by 2002:a05:600c:468a:b0:4bc:2553:87af with SMTP id 5b1f17b1804b1-4bc34d7e6cbmr401885e9.33.1797036283493;
        Fri, 11 Dec 2026 16:44:43 -0800 (PST)
Received: from gm-5411 ([193.207.133.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7ab52sm9159988f8f.28.2026.12.11.16.44.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:44:43 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Qii Wang <qii.wang@mediatek.com>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Eddie Huang <eddie.huang@mediatek.com>,
	Wolfram Sang <wsa@kernel.org>,
	Liguo Zhang <liguo.zhang@mediatek.com>,
	Xudong Chen <xudong.chen@mediatek.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Jun Gao <jun.gao@mediatek.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH 3/4] i2c: mediatek: reset hardware before unmapping and freeing DMA buffers
Date: Sat, 12 Dec 2026 01:44:15 +0100
Message-ID: <20261212004418.25588-4-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261212004418.25588-1-gianfranco.mariotti94@gmail.com>
References: <20261212004418.25588-1-gianfranco.mariotti94@gmail.com>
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

In mtk_i2c_do_transfer(), dma_unmap_single() and
i2c_put_dma_safe_msg_buf() are called before checking for transfer
timeouts or ACK errors and before mtk_i2c_init_hw() resets the I2C and
APDMA engines. On a stalled or NACKed transfer, the live APDMA engine
remains pointed at an unmapped and kfree()'d bounce buffer until
mtk_i2c_init_hw() runs; in addition, passing xferred = true
unconditionally overwrites caller read buffers on failed transfers.

Check for timeout and ACK errors and reset the hardware via
mtk_i2c_init_hw() before unmapping DMA and releasing the bounce buffers,
and pass !ret for the xferred argument of i2c_put_dma_safe_msg_buf().

Fixes: ce38815d39ea ("I2C: mediatek: Add driver for MediaTek I2C controller")
Fixes: fc66b39fe36a ("i2c: mediatek: Use DMA safe buffers for i2c transactions")
Cc: stable@vger.kernel.org
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/i2c/busses/i2c-mt65xx.c | 41 +++++++++++++++++----------------
 1 file changed, 21 insertions(+), 20 deletions(-)

diff --git a/drivers/i2c/busses/i2c-mt65xx.c b/drivers/i2c/busses/i2c-mt65xx.c
index 45d0d7156d6e9..c276a862c12cb 100644
--- a/drivers/i2c/busses/i2c-mt65xx.c
+++ b/drivers/i2c/busses/i2c-mt65xx.c
@@ -1007,6 +1007,7 @@ static int mtk_i2c_do_transfer(struct mtk_i2c *i2c, struct i2c_msg *msgs,
 	u8 *dma_wr_buf = NULL;
 	dma_addr_t rpaddr = 0;
 	dma_addr_t wpaddr = 0;
+	unsigned long time_left;
 	int ret;
 
 	i2c->irq_stat = 0;
@@ -1194,47 +1195,47 @@ static int mtk_i2c_do_transfer(struct mtk_i2c *i2c, struct i2c_msg *msgs,
 	}
 	mtk_i2c_writew(i2c, start_reg, OFFSET_START);
 
-	ret = wait_for_completion_timeout(&i2c->msg_complete,
-					  i2c->adap.timeout);
+	time_left = wait_for_completion_timeout(&i2c->msg_complete,
+						i2c->adap.timeout);
 
 	/* Clear interrupt mask */
 	mtk_i2c_writew(i2c, ~(restart_flag | I2C_HS_NACKERR | I2C_ACKERR |
 			    I2C_ARB_LOST | I2C_TRANSAC_COMP), OFFSET_INTR_MASK);
 
+	if (time_left == 0) {
+		dev_dbg(i2c->dev, "addr: %x, transfer timeout\n", msgs->addr);
+		i2c_dump_register(i2c);
+		mtk_i2c_init_hw(i2c);
+		ret = -ETIMEDOUT;
+	} else if (i2c->irq_stat & (I2C_HS_NACKERR | I2C_ACKERR)) {
+		dev_dbg(i2c->dev, "addr: %x, transfer ACK error\n", msgs->addr);
+		mtk_i2c_init_hw(i2c);
+		ret = -ENXIO;
+	} else {
+		ret = 0;
+	}
+
 	if (i2c->op == I2C_MASTER_WR) {
 		dma_unmap_single(i2c->dev, wpaddr,
 				 msgs->len, DMA_TO_DEVICE);
 
-		i2c_put_dma_safe_msg_buf(dma_wr_buf, msgs, true);
+		i2c_put_dma_safe_msg_buf(dma_wr_buf, msgs, !ret);
 	} else if (i2c->op == I2C_MASTER_RD) {
 		dma_unmap_single(i2c->dev, rpaddr,
 				 msgs->len, DMA_FROM_DEVICE);
 
-		i2c_put_dma_safe_msg_buf(dma_rd_buf, msgs, true);
+		i2c_put_dma_safe_msg_buf(dma_rd_buf, msgs, !ret);
 	} else {
 		dma_unmap_single(i2c->dev, wpaddr, msgs->len,
 				 DMA_TO_DEVICE);
 		dma_unmap_single(i2c->dev, rpaddr, (msgs + 1)->len,
 				 DMA_FROM_DEVICE);
 
-		i2c_put_dma_safe_msg_buf(dma_wr_buf, msgs, true);
-		i2c_put_dma_safe_msg_buf(dma_rd_buf, (msgs + 1), true);
+		i2c_put_dma_safe_msg_buf(dma_wr_buf, msgs, !ret);
+		i2c_put_dma_safe_msg_buf(dma_rd_buf, (msgs + 1), !ret);
 	}
 
-	if (ret == 0) {
-		dev_dbg(i2c->dev, "addr: %x, transfer timeout\n", msgs->addr);
-		i2c_dump_register(i2c);
-		mtk_i2c_init_hw(i2c);
-		return -ETIMEDOUT;
-	}
-
-	if (i2c->irq_stat & (I2C_HS_NACKERR | I2C_ACKERR)) {
-		dev_dbg(i2c->dev, "addr: %x, transfer ACK error\n", msgs->addr);
-		mtk_i2c_init_hw(i2c);
-		return -ENXIO;
-	}
-
-	return 0;
+	return ret;
 }
 
 static int mtk_i2c_transfer(struct i2c_adapter *adap,
-- 
2.25.1

