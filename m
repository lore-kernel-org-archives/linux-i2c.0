Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612917;
	b=OrfWJZO0S30Udq4zPBZCw9YovMCXGSkWWABS6yA5Ju2lrSthXY8+s0uUMoq7wR8LOLGo
	 3Vg7zBxisBaR2/eTDji0FmlQz2F9Q2igEBu+SPhGKIeGkLU3G8vPPFYoX15n83KlWhoCP
	 HlBgycjQE8U5tW8ipItDdZPIQP1nfrhEDQompEPVPQnFwjN/5KyFRuE1JhfFSgW0QQVkt
	 kzJiDbPy7YBxFdoIfhVjH94WNxLpkJd9U46FVKB2Mp0wNCjMip9SF/4JiVF93Eey9N/rw
	 k57fLj5nFzRd6IBeEddOVoUT4HqdHbWwcW8HErIkmegDvB6mG0nxpKhtGU9YzQnJXaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612917;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=hhsdvhjo7lrTMlz4joV+53OF0T22jL+/rt5V6tlQ9nM=;
	b=T/LYLkbsr4jkinjPUIj5rmz8Z5lze84E37REBa3jSPAAp+QO345Ju65pQgd5x7Ab4S9c
	 M/ZYkPNKUbZRUrCr1CkS3HBoWJAAJr3c/w1046LuBq+6Z5mNdCW25H/adGXoOAhoLmiOa
	 QXxvpG1ws4Ein8YfOfewVFEPsb4tqVNWcmJ72XZm9gOtn2R5Wza1i4dXWSk1zDxbyeKsM
	 GMuA5lFiTdKubDWCnEkcdcvlX9qDMSZI93fe6BEkqk41RM9HxzyenNLeHi0icIHq/0Y8Z
	 akZNWnzHVCH0jpm+b4Z6QNYvCzOajiXdlGBcNGUgrnvx61dARh0baJ7dp48Tl/AEbsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=VUp14J5U;
	arc=none smtp.remote-ip=162.62.57.210
Received: from out162-62-57-210.mail.qq.com (out162-62-57-210.mail.qq.com [162.62.57.210])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98877606A334
	for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 16:55:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98877606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=VUp14J5U
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797612910;
	bh=hhsdvhjo7lrTMlz4joV+53OF0T22jL+/rt5V6tlQ9nM=;
	h=From:To:Cc:Subject:Date;
	b=VUp14J5U7TGrZDIQBv/2slGw75YIMVarwb7mGiXhh54zxM1da2+w3Fs/3nN6KunX3
	 IFgwE35nD+DHNm9Wi21WQn8W7LY8f1Hx2JYXj4ih15mbDIRaPdNL7A3J5JYkUkBWnX
	 XXCBg6HjRr6vGu1ssn8L1rG4i65UIlBn+6BRjXzI=
Received: from LAPTOP-TKBJAGN4.localdomain ([121.235.10.95])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id DC0BB4C9; Sat, 19 Dec 2026 00:55:00 +0800
X-QQ-mid: xmsmtpt1797612900tex5dqh8l
Message-ID: <tencent_F0EFC5F395D25F28650064F4175F534BD608@qq.com>
X-QQ-XMAILINFO: MlWHLI1Iugf/Wnahm6+gCK/smGEFb/FJXhi+4x6lLcl6O/QdTVM3M1/6ZpjxPW
	 /p3PPV79uNldpNhQCulf1NxgJy0vRJd3Z/VbE3RHZiUcg13qGVMgztkg2R0Ym6SKKeGRibz0zdRr
	 iTb7KutFHwZuLzmQ813Il8l8AyVLjaz3ROKGWOQS29psbpGi5TMApIlXDbsBwyGmspOdrlliyaAI
	 PCWwQegDxNQh5u4tLhBMIHPU9swLFv1oNlCKiInjKkBpjg5HhyImrSwJHVmWyeBG6Kg6FJ0s7E0B
	 Mz81Ah2tanYt+feOPDrlRpGQ7GJybuIu0mOCrOLzAqbEYOlJbexOb4HAtfpetxp7ON5ARn9Ul1xf
	 /yOaIn+NxTxFsUVO+DDQWYSRq1docSINvWsVHXil4w7nubi1mp0FjuNQ+XanZxi3w6+aN7ZrS5Wq
	 GRjhtwt9cQUgP/3yYY7Xz+kjgYKBGaYFqhAXbj049jSKtLGNPFXuHPDfvpGVbsrHMbBB/JGKiVh5
	 9wPRPikvdyrQm0hVsX3i5Zeju9sMBedRvvV/FAPYJfg9/6/eZ0UTp6bGVyto/UIV/ogtEa7mIXJ6
	 T9uyHIuR0kbzvLOa0h6jewMr1TyOHCrrpEIMSso8ODSUlke1A4H14XvWdL9868n9h4VLJwSDNVhZ
	 fPs5gdsNb8QGz1SpBwHLCG6ooAplhjyD5hzGqI3pc/36GX0t0090yQpryDvea6L7i71wkvS1hHWn
	 wsP7lIYZdT8mU1b73D/jICpNh0M2ev4SuFYKFEo84NwQy2vSxhw69bQtxEmDfT6e1OOe1E43yrOd
	 XE046+mVTtk+cXnfZbbVUOFN37NC0l4uqpYzhvcBuGKDLa/aKZap/rSxRKwzxok8EZpMeygZyovt
	 WEYZeEl/vhpSFEgs6PzlnPvblvwQpQW5U1evTuKIvJjc8SB+JKKfK0UYapwOMYLartUOjNur6lpO
	 3TPkBKjdLavKYvytZ0ifj6x6tZwUK/S6sUuzW+0B2WPUINc+nrb9zYqjhjZKtul6uNvO4NYQIzvx
	 l9kghAWLvsRDyj4v+t352sqlKVHO9DLXKxB7ix72nIOIXYCHnI/050gLQDJxex1wGJ5wCMVlRDh9
	 MNdrF6
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Haobin Jiang <lemonoutput@foxmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	linux-i2c@vger.kernel.org
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Carlos Song <carlos.song@oss.nxp.com>,
	Vincent Jardin <vjardin@free.fr>,
	dillon.minfei@gmail.com,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Haobin Jiang <lemonoutput@foxmail.com>
Subject: [PATCH v7] i2c: imx: honour I2C_M_IGNORE_NAK
Date: Sat, 19 Dec 2026 00:54:58 +0800
X-OQ-MSGID: <20261218165458.115412-1-lemonoutput@foxmail.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

The driver rejects I2C_M_IGNORE_NAK with -EOPNOTSUPP. This prevents
sending wake-tokens that need to continue after an address NACK.
Honour the flag in both interrupt-driven and polled PIO transfers.
Keep these messages off DMA to avoid DMA stalls.

Allowing the I2C_M_STOP flag preserves existing behavior and
backward compatibility [1]. Reject flagged zero-length reads before
START with -EOPNOTSUPP to avoid an existing receive-path overrun [2].
Unflagged zero-length reads are unchanged. Tested on an ALIENTEK
i.MX6ULL mini board [3].

AI assistance: GLM 5.3 assisted with driver code; GPT-6.1Sol/Codex
assisted with test plan and submission text.

Link: https://lore.kernel.org/linux-i2c/392c76a6-1ba5-4bc1-bfba-524025359042@oss.nxp.com/ # [1]
Link: https://lore.kernel.org/imx/sashiko-outbox-187010@kernel.org/ # [2]
Link: https://github.com/JHB11Hinson/i2c-imx-ignore-nak-test # [3]

Signed-off-by: Haobin Jiang <lemonoutput@foxmail.com>
---
Changes in v7:
- Rebase onto 95793dd6f77d and rework the commit message following
  Carlos Song's review; no functional change from v6.
- Link to v6: https://lore.kernel.org/linux-i2c/tencent_D0E2628A4AA62FB8B265B2A28BBFA9566B07@qq.com/

Changes in v6:
- Clarify the I2C_M_STOP comment; no functional change from v5.
- Rebase onto f7813d226107; the base driver is unchanged from
  123cffeca4a3.
- Rework the commit message and review history following Carlos Song's
  feedback, and document AI assistance.
- Retest on an ALIENTEK i.MX6ULL mini board on the new base.
- Link to v5: https://lore.kernel.org/linux-i2c/tencent_E6D69775D91AD9FE45C994B3755CB1452506@qq.com/

Changes in v5:
- Reject zero-length reads carrying I2C_M_IGNORE_NAK before START,
  following Sashiko's review of v4.
- Link to v4: https://lore.kernel.org/linux-i2c/tencent_877C99956190215D644EB959DF1663542A0A@qq.com/

Changes in v4:
- Rebase onto i2c/i2c after Vincent Jardin's series was merged as
  c2867bb0fa1d ("i2c: imx: add I2C_M_REV_DIR_ADDR and I2C_M_NOSTART").
- No functional change from v3.
- Link to v3: https://lore.kernel.org/linux-i2c/tencent_342A87BFCECA70C9982E68A79AAD878B6909@qq.com/

Changes in v3:
- Rebase onto Vincent Jardin's I2C_M_REV_DIR_ADDR and I2C_M_NOSTART
  series; move flag checks to i2c_imx_check_msgs().
- Keep ignore_nak=false in the DMA write ACK check and leave
  I2C_M_STOP unhandled for compatibility, as agreed during review.
- Fix spacing, disclose AI assistance and record v6.6.44 backport tests.
- Link to v2: https://lore.kernel.org/linux-i2c/tencent_E6A52FBBB25132C90B8E296FEB96E2C8CA07@qq.com/

Changes in v2:
- Honour I2C_M_IGNORE_NAK on reads and force flagged messages to PIO.
- Reject I2C_M_NO_RD_ACK; leave I2C_M_STOP unhandled for ov2659/SCCB.
- Link to v1: https://lore.kernel.org/linux-i2c/tencent_0D2E46A782AC418BC52A1BBF04CA1AC98E09@qq.com/

 drivers/i2c/busses/i2c-imx.c | 37 +++++++++++++++++++++++++++---------
 1 file changed, 28 insertions(+), 9 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index 38d15a8253c7..e91c0fb2573f 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -611,9 +611,12 @@ static int i2c_imx_trx_complete(struct imx_i2c_struct *i2c_imx, bool atomic)
 	return 0;
 }
 
-static int i2c_imx_acked(struct imx_i2c_struct *i2c_imx)
+static int i2c_imx_acked(struct imx_i2c_struct *i2c_imx, bool ignore_nak)
 {
 	if (imx_i2c_read_reg(i2c_imx, IMX_I2C_I2SR) & I2SR_RXAK) {
+		if (ignore_nak)
+			return 0;
+
 		dev_dbg(&i2c_imx->adapter.dev, "<%s> No ACK\n", __func__);
 		return -ENXIO;  /* No ACK */
 	}
@@ -970,11 +973,15 @@ static int i2c_imx_unreg_slave(struct i2c_client *client)
 	return ret;
 }
 
-static inline int i2c_imx_isr_acked(struct imx_i2c_struct *i2c_imx)
+static inline int i2c_imx_isr_acked(struct imx_i2c_struct *i2c_imx,
+				    bool ignore_nak)
 {
 	i2c_imx->isr_result = 0;
 
 	if (imx_i2c_read_reg(i2c_imx, IMX_I2C_I2SR) & I2SR_RXAK) {
+		if (ignore_nak)
+			return 0;
+
 		i2c_imx->state = IMX_I2C_STATE_FAILED;
 		i2c_imx->isr_result = -ENXIO;
 		wake_up(&i2c_imx->queue);
@@ -987,7 +994,7 @@ static inline int i2c_imx_isr_write(struct imx_i2c_struct *i2c_imx)
 {
 	int result;
 
-	result = i2c_imx_isr_acked(i2c_imx);
+	result = i2c_imx_isr_acked(i2c_imx, i2c_imx->msg->flags & I2C_M_IGNORE_NAK);
 	if (result)
 		return result;
 
@@ -1016,7 +1023,7 @@ static inline int i2c_imx_isr_read(struct imx_i2c_struct *i2c_imx)
 {
 	int result;
 
-	result = i2c_imx_isr_acked(i2c_imx);
+	result = i2c_imx_isr_acked(i2c_imx, i2c_imx->msg->flags & I2C_M_IGNORE_NAK);
 	if (result)
 		return result;
 
@@ -1248,7 +1255,8 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
 	if (result)
 		return result;
 
-	return i2c_imx_acked(i2c_imx);
+	/* I2C_M_IGNORE_NAK messages never take the DMA path. */
+	return i2c_imx_acked(i2c_imx, false);
 }
 
 static int i2c_imx_prepare_read(struct imx_i2c_struct *i2c_imx,
@@ -1267,7 +1275,7 @@ static int i2c_imx_prepare_read(struct imx_i2c_struct *i2c_imx,
 		result = i2c_imx_trx_complete(i2c_imx, !use_dma);
 		if (result)
 			return result;
-		result = i2c_imx_acked(i2c_imx);
+		result = i2c_imx_acked(i2c_imx, msgs->flags & I2C_M_IGNORE_NAK);
 		if (result)
 			return result;
 	}
@@ -1400,7 +1408,7 @@ static int i2c_imx_atomic_write(struct imx_i2c_struct *i2c_imx,
 		result = i2c_imx_trx_complete(i2c_imx, true);
 		if (result)
 			return result;
-		result = i2c_imx_acked(i2c_imx);
+		result = i2c_imx_acked(i2c_imx, msgs->flags & I2C_M_IGNORE_NAK);
 		if (result)
 			return result;
 	}
@@ -1415,7 +1423,7 @@ static int i2c_imx_atomic_write(struct imx_i2c_struct *i2c_imx,
 		result = i2c_imx_trx_complete(i2c_imx, true);
 		if (result)
 			return result;
-		result = i2c_imx_acked(i2c_imx);
+		result = i2c_imx_acked(i2c_imx, msgs->flags & I2C_M_IGNORE_NAK);
 		if (result)
 			return result;
 	}
@@ -1612,8 +1620,9 @@ static int i2c_imx_read(struct imx_i2c_struct *i2c_imx, struct i2c_msg *msgs,
 	return ret;
 }
 
+/* I2C_M_STOP is not implemented between messages; leave it unhandled. */
 #define I2C_IMX_UNSUPPORTED_PROTOCOL_MANGLING_FLAGS \
-	(I2C_M_IGNORE_NAK | I2C_M_NO_RD_ACK | I2C_M_STOP)
+	I2C_M_NO_RD_ACK
 
 static int i2c_imx_check_msgs(struct i2c_msg *msgs, int num)
 {
@@ -1624,6 +1633,12 @@ static int i2c_imx_check_msgs(struct i2c_msg *msgs, int num)
 		if (msgs[i].flags & I2C_IMX_UNSUPPORTED_PROTOCOL_MANGLING_FLAGS)
 			return -EOPNOTSUPP;
 
+		/* The receive path cannot handle zero-length reads. */
+		if ((msgs[i].flags & I2C_M_RD) &&
+		    (msgs[i].flags & I2C_M_IGNORE_NAK) &&
+		    msgs[i].len == 0)
+			return -EOPNOTSUPP;
+
 		if (msgs[i].flags & I2C_M_NOSTART) {
 			/*
 			 * NOSTART continues an already open frame. The first
@@ -1711,6 +1726,10 @@ static int i2c_imx_xfer_common(struct i2c_adapter *adapter,
 		use_dma = i2c_imx->dma && msgs[i].len >= DMA_THRESHOLD &&
 			msgs[i].flags & I2C_M_DMA_SAFE &&
 			!(msgs[i].flags & I2C_M_NOSTART);
+
+		/* A NAK'd byte may not generate a further DMA request. */
+		if (msgs[i].flags & I2C_M_IGNORE_NAK)
+			use_dma = false;
 		if (msgs[i].flags & I2C_M_RD) {
 			int block_data = msgs->flags & I2C_M_RECV_LEN;
 

base-commit: 95793dd6f77dffe55ebc81c06df5880a5af88126
-- 
2.34.1

