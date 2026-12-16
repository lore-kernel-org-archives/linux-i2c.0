Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.228.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418842;
	b=UxcKzkgeEEUbMWYYLtEFOBF9BHVcWzFUJvt1xoqmOLyUOuH6V0UwrywC1LSQYTeSUc1e
	 QPBb1Cgv4r4KEIK9wg8bXIIKdlpPsLol/B91uWuquzWQaOisURjzAPSHzUQcUjvlj9OEe
	 +yQPAQWZYPTuQN7LReZXSKGuTIxXKy+nqIpGJnqNfE+8ZYOQeDHuZNt0w0juU8IxJSUat
	 yU1wuI4Ja3c4cexw8ApFYns6Jie3FgbCBvqwryTvRhMVzG+9qA15JGWSPWaAYVy5uGPBR
	 R6svkhD4de7pDbwA0S5pEMZoY54m0UUde0JcfJhO4irFKfwjTyS02l2rFGuxEBTbccg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Hk5xPHp5Z2SCerOUGU3hNhPUlMFd1QCeqgOt9DmPlTg=;
	b=3Ym5PsgtvOLobpTn9luHD9KkCPPL53lpmAY0Jwmidgaml0QCytary4rFNRRLQchQJ8j+
	 byji0OzUkUVdcGBYvqTccHkl8DTXUaw0CUSQWEzj6Vw0KGoO5De0moXy89JqmdtYaxuMY
	 SyaGOF8dJJ8fZFU8SX5zoD+CzGP5R3X+8yjo8dicIblK1K88avE62OnRMIsCyI0CsaCAe
	 xRJnX88/EtjUvPDK4DIxUZiAcuauRJHKiVxFsag1hGUFEWNOy6seBr5HikaoSQjAgB6gO
	 mApS6nZBR6oJ637uIslV9xnFCirECAxAfCuxO+R2ELPvCRA5e121ZKHgqgiaPFLOXgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZnjBIQdp;
	arc=none smtp.remote-ip=74.125.228.74
Received: from mail-ed2-f10.google.com (mail-ed2-f10.google.com [74.125.228.74])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D36A0606A32D
	for <linux-i2c@vger.kernel.org>; Wed, 16 Dec 2026 11:00:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D36A0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZnjBIQdp
Received: by mail-ed2-f10.google.com with SMTP id 4fb4d7f45d1cf-6b85f086202so1032229a12.1
        for <linux-i2c@vger.kernel.org>; Wed, 16 Dec 2026 03:00:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797418840; x=1798023640; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hk5xPHp5Z2SCerOUGU3hNhPUlMFd1QCeqgOt9DmPlTg=;
        b=ZnjBIQdpMy8ys13bhk+PKEkezk8d1x/xJ5GVvB36k+ziuzXQRoFxfbdwdOTX5NeqTS
         4W8CJsUV3gAIpUec2z6tcX1Oz8XgYAzmOBJ/z4CxdTxwQCoVxB44HCvP2rFnffAryDLI
         HUFB/EBlLus5FVtrq6ihWpqwDloHjuoO80dJ5zWo6XqW+xrhmuJjWTOp7lO5H45Gqa8I
         GbGc5xUQlmIvkSjT8lA4NG2T3mHl60MM98Gzg+oV3JWeP/hLMSGM0UESvJT4SQtuYm2q
         hIZte3hxNCougq6uVMjzrws2z3givHziK2LMgv9X8k29yfnF2gFyYUAqWSTlQOxE9vMl
         6FDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418840; x=1798023640;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hk5xPHp5Z2SCerOUGU3hNhPUlMFd1QCeqgOt9DmPlTg=;
        b=yECX7jYAm5gb5dxnoMPkYF4XCUBnFUJgeYXVuQq5hQ/E8sTPStv82Rvkob89vWqpDj
         NCQMaUnbcSSwtW+9nQVcZHnKjC7AvA0gkJfnsFXPNmeSs7P8TGA/7Uo0kQtjwKIXKQnw
         jX6ZaCegc/BPp3s7b38y0dUqZPoqpB7acUQgR8XDKNjGvJRoy37YxZ/p4PTjRWeuP5Ol
         IK8KlnRxZLq3ajD0f1kstM0hTcDW1rCiUg3lELvmbnGXn4GvW/7/9i9H8M/xd7Cbp74X
         H7yV39gc43LPJBHC2L8Qyg0l23yirvk68AL5rS650sFiRa/oGOYJ9wqpU4WFQE49gL1Y
         /5YQ==
X-Forwarded-Encrypted: i=1; AL+hErEq9Mdq3d8ow3C9KHwg5RFIPoQVWCbpwaacBAzrwqoWAbXpoOqk0oHvXvcqPIMCMVxLwqpum/o/HV0=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1ycNZiM8om5IsEH1ZwhFDs5oNaJ7leL3H6dFI2Ik5osDWYq/6
	Vi4USJRb3vzsqu76Tt75SB99PvQ7blISO7wHzkY7NCQLz2MspDKlzyEa
X-Gm-Gg: AZFdTZcs3I8y8mkh6ohp9WV8D6BSLFybiLYnzAE25rX7/r0cOHDUKrgK/85SPMlGaTX
	/TZ2ziNeXgOK/ZfQv55FGXSMmZmE+kzSS71pztVjfZLgCrOXWF8Sczwa8po6S/YkzqPgqM5OudV
	PO4L9YSdm7lo5/6mxxRDcMaGYrz0CEQSKSupatZFqpr9R0ro/2u0Pw6cAPzl2H/r+ul//40eYzx
	1qEFkfAhw3+HugMIWWmgbytYFtXktLxREmdjy01BSsTUeTdVgRidTwn2BCZIjhGS86RZ5exgFKc
	pKbwRB6Wf6tWnaiJmKAWadD9x4j8morx4VH9+AnLIkN94olgNbk932xG6+uegOlaZYzmJYe5UI7
	77DUOEO7yDWJI86pSyM7Jn/WNP8tifh4YWhLd0fF/ePf0M0fO1fBVgpNFeSCgdKf/D3umYX9MGx
	SVwHLsvwiPXjiFrQdVd7r9rm5P+/41u8fIjrTZeLE1UCmg2xwSNcvAH1K46AwVMmT4RyNgrigdq
	homiivrdcEp7aAPHz11YjV50XwiU5Qlp2MQqYYhz2BJAhCh+qIQa1WDNISFY/QyhQssOWUZkuRa
	7Gz7vK6C1854o/0w0++fVvPwxZvR6tYpkLj0kcriX7CdglZNILlXOFD5+ufQC0UU2ybMdGsfNqD
	RVd6Q6JgGmQMCGxSgdUt8X2GDupGTtCMsJlhTSIdPA7PCUY6qjKxpIH0hUbzZN2BkVY9AKYS5QU
	ovIINHInrYk4oa7VQDsd+J4g==
X-Received: by 2002:a17:907:661c:b0:c52:7015:5e88 with SMTP id a640c23a62f3a-c5675167f50mr128720166b.33.1797418839945;
        Wed, 16 Dec 2026 03:00:39 -0800 (PST)
Received: from thi-server.fritz.box (dslb-092-076-092-047.092.076.pools.vodafone-ip.de. [92.76.92.47])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef5ec3sm69020966b.73.2026.12.16.03.00.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:00:39 -0800 (PST)
From: Thilo Zirnstein <thi.zirnstein@gmail.com>
To: michal.simek@amd.com,
	andi.shyti@kernel.org
Cc: linux-arm-kernel@lists.infradead.org,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Thilo Zirnstein <thi.zirnstein@gmail.com>,
	Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
Subject: [PATCH v5 2/2] i2c: i2c-xiic: fix waiting/clearing while atomic
Date: Wed, 16 Dec 2026 12:00:32 +0100
Message-ID: <20261216110032.351321-3-thi.zirnstein@gmail.com>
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

Use non jiffies based waiting functions,
if in atomic context.

Reviewed-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
Acked-by: Michal Simek <michal.simek@amd.com>
Suggested-by: Andi Shyti <andi.shyti@kernel.org>
Signed-off-by: Thilo Zirnstein <thi.zirnstein@gmail.com>
---
 drivers/i2c/busses/i2c-xiic.c | 30 +++++++++++++++++++++++++-----
 1 file changed, 25 insertions(+), 5 deletions(-)

diff --git a/drivers/i2c/busses/i2c-xiic.c b/drivers/i2c/busses/i2c-xiic.c
index 6f4128e3d1ae..58c4ce8900c9 100644
--- a/drivers/i2c/busses/i2c-xiic.c
+++ b/drivers/i2c/busses/i2c-xiic.c
@@ -237,6 +237,8 @@ static const struct timing_regs timing_reg_values[] = {
 #define XIIC_BB_TIMEOUT_US	4
 /* timeout waiting for the controller to respond */
 #define XIIC_I2C_TIMEOUT	(msecs_to_jiffies(1000))
+/* timeout waiting for the controller to respond in micro seconds */
+#define XIIC_I2C_TIMEOUT_US	1000000
 /* timeout waiting for the controller finish transfers */
 #define XIIC_XFER_TIMEOUT	(msecs_to_jiffies(10000))
 /* timeout waiting for the controller finish transfers in micro seconds */
@@ -359,16 +361,28 @@ static inline void xiic_irq_clr_en(struct xiic_i2c *i2c, u32 mask)
 	xiic_irq_en(i2c, mask);
 }
 
+static int xiic_poll_rx_empty(struct xiic_i2c *i2c)
+{
+	if (xiic_getreg8(i2c, XIIC_SR_REG_OFFSET) &
+	    XIIC_SR_RX_FIFO_EMPTY_MASK)
+		return 1;
+
+	xiic_getreg8(i2c, XIIC_DRR_REG_OFFSET);
+	return 0;
+}
+
 static int xiic_clear_rx_fifo(struct xiic_i2c *i2c)
 {
-	u8 sr;
+	int rx_empty;
 	unsigned long timeout;
 
+	if (i2c->atomic)
+		return read_poll_timeout_atomic(xiic_poll_rx_empty,
+				rx_empty, rx_empty, 10, XIIC_I2C_TIMEOUT_US,
+				0, i2c);
+
 	timeout = jiffies + XIIC_I2C_TIMEOUT;
-	for (sr = xiic_getreg8(i2c, XIIC_SR_REG_OFFSET);
-		!(sr & XIIC_SR_RX_FIFO_EMPTY_MASK);
-		sr = xiic_getreg8(i2c, XIIC_SR_REG_OFFSET)) {
-		xiic_getreg8(i2c, XIIC_DRR_REG_OFFSET);
+	while (!xiic_poll_rx_empty(i2c)) {
 		if (time_after(jiffies, timeout)) {
 			dev_err(i2c->dev, "Failed to clear rx fifo\n");
 			return -ETIMEDOUT;
@@ -383,6 +397,12 @@ static int xiic_wait_tx_empty(struct xiic_i2c *i2c)
 	u8 isr;
 	unsigned long timeout;
 
+	if (i2c->atomic)
+		return read_poll_timeout_atomic(xiic_getreg32, isr,
+				isr & XIIC_INTR_TX_EMPTY_MASK, 10,
+				XIIC_I2C_TIMEOUT_US, 0, i2c,
+				XIIC_IISR_OFFSET);
+
 	timeout = jiffies + XIIC_I2C_TIMEOUT;
 	for (isr = xiic_getreg32(i2c, XIIC_IISR_OFFSET);
 		!(isr & XIIC_INTR_TX_EMPTY_MASK);
-- 
2.43.0

