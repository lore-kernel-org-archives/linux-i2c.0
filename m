Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.228.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418840;
	b=IFIMdwGcdMVIsW1DVEG2Ukrd5156iaCgDxtNUvKNzueFTorNbtw//CwIJboNCDaEkqsB
	 imG9bd5PDG1yas5sJo2MGOO/PV+/xG6Rv0khs5IgxltBFJAmByHNa+H6g/CBYTmWHLlmh
	 MONon7iZwRoPxLD/QEJIwt+1a/iIHUQzqpraRhiAKrvyiEqC/+xaU4Y3NvqcdTGLT2AGE
	 F8KMXGBBKossBw3HnemmH+VQRAttHpUwfKw4EW3uVacbG338YRu6NEYdrnQBQWbTLgi1Y
	 F+Td2lTwGXWannzd1RXEITX09JBAUqbONYPO5afV3Ac31BUOERncqbSPgspB2j+uuKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/sewwnVx9bayrQWuORGchRsICpDsJ14wu2H0AzKRaBw=;
	b=SZyOEpMj+MQNv3h/1XzhN/5RbS887W1R5+WktGjykQ7SzykAzocMlK+7p7dfzkdTN8pO
	 jhQpRushWp9jJesQAQuc5FNrwztZbCIljCM4jimCTySZwREG5JcC2IRPRR/1woa5uKl+R
	 oeo8tYasoh8C3BmjmtjLXV999EuRA620muD/naRUJfjmS4JqQ8KBIozC40R4G0uMBNEWp
	 twFLqna9Y8PQUqcbUj0WPrxRnAyMBXPN2kIHQrTY+GGvUQvDGpicAZXleuM8zEvKTzmVa
	 DPdtHmI/fyT3HPNN4dvZVLZLzkbYx279wYdz46MCrgTye4c/5TOSEXfp+3S5e/KqJpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OT7Xjtww;
	arc=none smtp.remote-ip=74.125.228.138
Received: from mail-ej2-f10.google.com (mail-ej2-f10.google.com [74.125.228.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75BDB606A32C
	for <linux-i2c@vger.kernel.org>; Wed, 16 Dec 2026 11:00:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75BDB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OT7Xjtww
Received: by mail-ej2-f10.google.com with SMTP id a640c23a62f3a-c5655389e78so86464766b.1
        for <linux-i2c@vger.kernel.org>; Wed, 16 Dec 2026 03:00:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797418839; x=1798023639; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/sewwnVx9bayrQWuORGchRsICpDsJ14wu2H0AzKRaBw=;
        b=OT7XjtwwY/Aa2TSWud1Z5DgQmUBg+0FONwmXztNro65/2OiFBfAODjnt2r0Cim5xy8
         yEB34+5UC7ew4FBuAdYfK/v6Ix+z/kRXxEtyNx2L19cHDpTZynMxflxO0IFcr29XLbao
         56nbD9TERAMszrW0ngrOvT7sJSoB71mJw8GmMtNxJe3np++nJPduJtI5vrUdyJIH9yIV
         AwjWdX/eLljyQxn0n43pHrqJHKQQv2KQckyWvqEgdalYLX0T9sw7JRV0K1+hERUgEXQq
         6BZPf7z50J5W3puDAcOxgJzYKAeRxqzWJ6pPcPQBcAXNgLORB7qP+G6Y7LP8dBlhyRwG
         02cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418839; x=1798023639;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/sewwnVx9bayrQWuORGchRsICpDsJ14wu2H0AzKRaBw=;
        b=B+G5+aLM4yWfsYyac0gUpb0Sa6aQiHXy8rxlr7SOaZpdYdhJ5K6ZTHetQ2VnncZZ0U
         eMNSKhRXIkMzRdzfOONxW6Jjer5rdOt9S5Drdr+rIv2AM5tJmY7NBXdU/9WPFbC6nDp4
         LNHX6yt/Su6pIdeHPGc0EkulsIGo8wjaoiFC0qx5dL64GBgTnupJzGSJQghYznDZugPv
         CJLUVqRxbSJnTNOXwnSqKnUvvs96GBtLO2hh4Eivv+wpm1BIqcF05SskTD3F2dtQNiCt
         klbtbBgc8ztpcc/nTdvV4vAx3g2A55+nQjeOVmMCAnbhEVAx71xbQ8//euMGiR2Owyvk
         mXww==
X-Forwarded-Encrypted: i=1; AL+hErFqlRKuVF+wtvbNRn97a2kw3nm1tmJxx29O2LU1eQR+SA7XguybaQ14E3sfMc50FqC56+3BC3Pc9Ec=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWiIwyvuJcboixzz2h47G7/TDP9kxCv9xObgUC01uhI5hjDNCW
	fVTEvyvtweDExSNa4N5b5BLspOxjKFmH6L/jhRGoQmXxBv7tgJIHkYn4
X-Gm-Gg: AZFdTZfDcGwI5UqHkyyzQOPjG4ArC4PA7VNJOrJfGrQE+Rjmx2vQq5CbMACfh9Mdtvm
	Sq6ND81trvC/2qncS9qtKxLdKI9CHtEN9l4PttHmKwfFNpMeA8r9EAWYzn3HZZHUBxdYQMut+1z
	eEZFSuXMaAEqhRIshtWCHGTP9tWxY8Z2fe59erCpy3reHmuTXZVo6fmX/HgLwVPRTdSN5Y16zgL
	3HsAzq+zmAffxMcpvTwM4JpoFexl25nGsdwIyB+2RtLKGWu5rTgqOPmMTLuKuOsb+/WKZ62XPCY
	IV/YUGrK8wVdktub7SFkdcdQD6P27lYlEI+L7YGu1t+CUPnZ1dudD1xtM35vJ8/CRUxRUSJu9JY
	Uv54AgsrWb0dL3WY73pIi6nwotwGY1b5xL7232S2s/U1W+Xabwyibhes1Y3JQWrotaMVH9U4uOu
	OvnIs/vKXq+S3AzdwmZcg1M65f6Aeco6ebvoG1g0etnv3CHjyiwlusuh7iyAtvdHsxCsam+V/yF
	6UuDg1IeT8XhmysUKdGf83R2o9Kv+yoXai8eC3xZRklZEm3fhTIAdINSOBwi/UriyCbrVMWy497
	RkMDFwK94T81P8bp1vvyoFDlKUK/dC02FzxsD4LKvpZzcNKBMQMvE1n03x3AX4lWTCsmARa/moK
	PJkDeytyen34j1BChqEIZgsXHnU1b2pNEMAk4FWRu9zKG54z5jBptqKZSG2PEipKS6+wRJpD3U7
	Ag
X-Received: by 2002:a17:907:843:b0:c55:5de2:9e3f with SMTP id a640c23a62f3a-c566e443f92mr226460266b.17.1797418838449;
        Wed, 16 Dec 2026 03:00:38 -0800 (PST)
Received: from thi-server.fritz.box (dslb-092-076-092-047.092.076.pools.vodafone-ip.de. [92.76.92.47])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef5ec3sm69020966b.73.2026.12.16.03.00.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:00:37 -0800 (PST)
From: Thilo Zirnstein <thi.zirnstein@gmail.com>
To: michal.simek@amd.com,
	andi.shyti@kernel.org
Cc: linux-arm-kernel@lists.infradead.org,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Thilo Zirnstein <thi.zirnstein@gmail.com>,
	Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
Subject: [PATCH v5 1/2] i2c: i2c-xiic: fix clearing of bnb irq
Date: Wed, 16 Dec 2026 12:00:31 +0100
Message-ID: <20261216110032.351321-2-thi.zirnstein@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216110032.351321-1-thi.zirnstein@gmail.com>
References: <20261216110032.351321-1-thi.zirnstein@gmail.com>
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

Add a function to clear the bnb bit. It waits until all preconditions
are met before clearing the bit, or times out. The maximum timeout
is set to the minimum I2C start-condition hold time in standard mode,
which is the upper bound for when the bnb bit should become set.

Reviewed-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
Signed-off-by: Thilo Zirnstein <thi.zirnstein@gmail.com>
---
 drivers/i2c/busses/i2c-xiic.c | 40 ++++++++++++++++++++++++++++-------
 1 file changed, 32 insertions(+), 8 deletions(-)

diff --git a/drivers/i2c/busses/i2c-xiic.c b/drivers/i2c/busses/i2c-xiic.c
index ab7916745ad3..6f4128e3d1ae 100644
--- a/drivers/i2c/busses/i2c-xiic.c
+++ b/drivers/i2c/busses/i2c-xiic.c
@@ -233,6 +233,8 @@ static const struct timing_regs timing_reg_values[] = {
 #define XIIC_RESET_MASK             0xAUL
 
 #define XIIC_PM_TIMEOUT		1000	/* ms */
+/* timeout waiting for bus busy */
+#define XIIC_BB_TIMEOUT_US	4
 /* timeout waiting for the controller to respond */
 #define XIIC_I2C_TIMEOUT	(msecs_to_jiffies(1000))
 /* timeout waiting for the controller finish transfers */
@@ -394,6 +396,30 @@ static int xiic_wait_tx_empty(struct xiic_i2c *i2c)
 	return 0;
 }
 
+static void xiic_clear_en_bnb(struct xiic_i2c *i2c)
+{
+	u8 sr = 0, isr = 0;
+	int ret;
+
+	isr = xiic_getreg8(i2c, XIIC_IISR_OFFSET);
+	if (!(isr & XIIC_INTR_BNB_MASK)) {
+		xiic_irq_en(i2c, XIIC_INTR_BNB_MASK);
+		return;
+	}
+
+	ret = read_poll_timeout_atomic(xiic_getreg8, sr,
+			sr & XIIC_SR_BUS_BUSY_MASK, 1, XIIC_BB_TIMEOUT_US, 0,
+			i2c, XIIC_SR_REG_OFFSET);
+
+	if (ret) {
+		dev_err(i2c->dev, "Failed to clear bnb\n");
+		return;
+	}
+
+	xiic_setreg8(i2c, XIIC_IISR_OFFSET, XIIC_INTR_BNB_MASK);
+	xiic_irq_en(i2c, XIIC_INTR_BNB_MASK);
+}
+
 /**
  * xiic_setclk - Sets the configured clock rate
  * @i2c: Pointer to the xiic device structure
@@ -883,9 +909,6 @@ static irqreturn_t xiic_process(int irq, void *dev_id)
 	}
 
 	if (pend & XIIC_INTR_BNB_MASK) {
-		/* IIC bus has transitioned to not busy */
-		clr |= XIIC_INTR_BNB_MASK;
-
 		/* The bus is not busy, disable BusNotBusy interrupt */
 		xiic_irq_dis(i2c, XIIC_INTR_BNB_MASK);
 
@@ -1030,7 +1053,7 @@ static void xiic_start_recv(struct xiic_i2c *i2c)
 
 		xiic_setreg16(i2c, XIIC_DTR_REG_OFFSET, val);
 
-		xiic_irq_clr_en(i2c, XIIC_INTR_BNB_MASK);
+		xiic_clear_en_bnb(i2c);
 	} else {
 		/*
 		 * If previous message is Tx, make sure that Tx FIFO is empty
@@ -1097,7 +1120,7 @@ static void xiic_start_recv(struct xiic_i2c *i2c)
 
 	if (i2c->nmsgs == 1)
 		/* very last, enable bus not busy as well */
-		xiic_irq_clr_en(i2c, XIIC_INTR_BNB_MASK);
+		xiic_clear_en_bnb(i2c);
 
 	/* the message is tx:ed */
 	i2c->tx_pos = msg->len;
@@ -1181,11 +1204,11 @@ static void xiic_start_send(struct xiic_i2c *i2c)
 		/* Clear any pending Tx empty, Tx Error and then enable them */
 		xiic_irq_clr_en(i2c, XIIC_INTR_TX_EMPTY_MASK |
 				XIIC_INTR_TX_ERROR_MASK |
-				XIIC_INTR_BNB_MASK |
 				((i2c->nmsgs > 1 || xiic_tx_space(i2c)) ?
 				XIIC_INTR_TX_HALF_MASK : 0));
 
 		xiic_fill_tx_fifo(i2c);
+		xiic_clear_en_bnb(i2c);
 	} else {
 		/*
 		 * If previous message is Tx, make sure that Tx FIFO is empty
@@ -1227,8 +1250,9 @@ static void xiic_start_send(struct xiic_i2c *i2c)
 
 		/* Clear any pending Tx empty, Tx Error and then enable them */
 		xiic_irq_clr_en(i2c, XIIC_INTR_TX_EMPTY_MASK |
-				XIIC_INTR_TX_ERROR_MASK |
-				XIIC_INTR_BNB_MASK);
+				XIIC_INTR_TX_ERROR_MASK);
+
+		xiic_clear_en_bnb(i2c);
 	}
 
 	i2c->prev_msg_tx = true;
-- 
2.43.0

