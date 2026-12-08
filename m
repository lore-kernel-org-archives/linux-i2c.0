Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753443;
	b=fZxfNNPmB4jttS7BVdzGQjr2bqLPu3hnYGO2vGl+5SE3KsnwBgcaSxZlW7fq9FLopQ9w
	 5+WeH+KBosny5sQpdO3oVKN2Nk6mvOg4VCO2sE3DssxVphKcmiCWMHq+UP9249pAIJxGr
	 YIQ068yvsF4XIi94bbLVxXdrXF0TQb74twxtJb3Mw0PK7U5deTcp4tgV95JC1B8oY3n65
	 d3OlwMMmAhlUHUl1mNdpa8n5tmGwSYEINZXjXXP2ftHKlzWLhnCLx3YcLGwQF0lSfpAeb
	 F6FkQjS48DjzSkWH3b92ySC1zUKDBBe2wtiJtbJJdk8ueXezKq1TAoyJfvgABvMHlIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ett1gxjVRB8QU0/31St587xIw9zQ6invp8exTSJT8NM=;
	b=krv+u1+xabBVpRHf1dTphejPjOA1/juc0CFnb7EmteegshCYcHm/sRi4BgLoIvuVJcry
	 EuyVex5bDRRaOKT2SaCT4fxLCit7wcByxB+jPVcEfGV5FRmeWaLAmeH73WUQth8IOiPKW
	 /wArZKRbZ8Gln5sTP6YJqQwMapwEfVrU7SlfpmHNOyYer0PrJWuNEeUt6Uk28vMvgxZjb
	 6nIl7piyuZ6Wx4QG3d/NtnHRAEqTAS7TBb5R2r7gTl3mXScWk23dowzH1GZ8Do9Piwo+F
	 2RzbzA66D9lU7EOVUS1wLxONTeZ4u2MkzUg6qKQGCplw8vjUFdI4lcJTD+ZiyW7mGyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vpxdtaer;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B518606A688
	for <linux-i2c@vger.kernel.org>; Tue,  8 Dec 2026 18:10:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B518606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vpxdtaer
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4b467581b98so307795e9.0
        for <linux-i2c@vger.kernel.org>; Tue, 08 Dec 2026 10:10:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796753442; x=1797358242; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ett1gxjVRB8QU0/31St587xIw9zQ6invp8exTSJT8NM=;
        b=vpxdtaerUE8Tf2cInd5HN4Bj5HUnls+5nrnbzxVo405qNZzbEwiQ74pHRV2UnM7yGw
         uiW0YTUX+76+DM0Ke04KS45Hsc+KPyeFpQCcra1PvaYaKM9QjFvHvjBBA9Uy96tuZ8HY
         EIpjl77cxA+i92gZlczH2KnSDVfg1sippD32D/N8OmfpmwBCAq2kuLMaeZBt5DNxSnDt
         9M3K9bMoM0l7jRWhSxm+Wrukwh5En5mLtQGcET0roHX0js4wK1o+8bZxmurNkYCRneSi
         pFtl5tEDO4Q37l+q0aH/itq84Y8jO3VAK99joUhdSYx5KtH2VduOidA0NoVOtjEDJeM6
         XPtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796753442; x=1797358242;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ett1gxjVRB8QU0/31St587xIw9zQ6invp8exTSJT8NM=;
        b=DlDpdakKW/BYbyXO3/1tVbMHyE18v6UKEbTsnn5yhg4DQSoOl5e20JsszOtpZLN4K1
         3Sig3PnftgW5BX/Ui8tE/rpgCklni0Jc90ubNe00i4Tj5s8yK9z1xCQ5scq7WZXnOjyy
         pghqJ/UAX2xOTLMNiOM+OoIk6cRk384NAFexvBniCxMHDq5tCbfMXNlaMAinzNC9Pz/S
         q6QCZEuKprOq1kh4bnjHHvF0DKG98ZESAzllIE6vLiot0haNIa8ZU+kpYRR+Zq/Fnp2C
         tcKCJ9doZudkDkTtPvzqVL4hqFGd0bxXpqCwPx60B4+2EuIMlI06ZfpO9k9cDNkqvLoZ
         hU5w==
X-Forwarded-Encrypted: i=1; AL+hErFSEzrimG7r5Iw40DfhPOlTioK8myqfzPQPHE6XBFzeCjz6KuF6X3mdhHno/CGp736XiWDpthXVnvQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8zB3qafpHv3d1X5meP8+aI+CWVNjkpqb/izGXdumE2hI7AJ7Rh
	JqcAlPJ3Da95l5+I9NGqOq3zZhu9G+j+lf2kMFjY6DevT0gCVTWoOauf
X-Gm-Gg: AZFdTZfwTUI+yyUch2/Fqwrag5Zturt44Pmq/D+SSF88uDQMC4/vmSLVLeKDvtkjC43
	gEDJNE8Gx3rJAYj08Ltd6W2ewCKUDoq1hvkGVieTrPjA1ka4oL4tkbN0Aui+4Yu6+p2b0Xiloh/
	luTPb/v9TQVRfxg45QXygoHUeEA1YgWHiEmh7R0XEJ9rw5tPcUvCvVAJhZ1ZhllHK5FQ1LnMHQU
	v1w8sD2a6QZxR0U5kY2k9NACeQP9ZVa5GQ9ZTnCHpudFOIheLNLouNlqQsM7HIscQJqlzxMJ27v
	pZ7B3H/wETZIvCo9JTOcyUqXiT1ZARvCKcreLyuWLPz+XoajiWWLRUqB2FqEAGrnTLwwvph5OmR
	13bLnmE1fBY35GHwQj4AO1bYRb4N4g4teLWxhgZqYN9sbzLqHgwHjXsk6ufje1wXdnUpaTIroUy
	Y8BzaeskwlUuIfaZnkzDR+gtefjlrCZ3IdaBaq1QtXfO1RaMAeUQz9p7WidnjKJlNd7L5Wt55p3
	OWK1iPU63xu1X/vQMjGOk0YiDXLezmG1kiVySv1gnDFJfW1Hy5woPDqWHgXslr4fnU0X8eDvku1
	uYO0xXu0Tctdb1MmtDB4MBLHcckK3pmCm+DuTUrMp0KolF+VbCUG+MmB
X-Received: by 2002:a05:600c:3114:b0:4a1:d459:db4b with SMTP id 5b1f17b1804b1-4bc0ed2dfffmr3249465e9.24.1796753441633;
        Tue, 08 Dec 2026 10:10:41 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ecb97a8sm2446845e9.12.2026.12.08.10.10.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:10:41 -0800 (PST)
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
Subject: [PATCH v4 2/4] i2c: imx: wait for a DMA transfer in one helper
Date: Tue,  8 Dec 2026 19:10:34 +0100
Message-ID: <20261208181036.1795541-3-mehmet.fide@gmail.com>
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

The DMA read and the DMA write wait for the completion of their
transfer in the same way and terminate it on a timeout. Move this into
i2c_imx_dma_wait(). No functional change.

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 37 ++++++++++++++++++++----------------
 1 file changed, 21 insertions(+), 16 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index f20727ffb5ce..d8b4b1df2fa8 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -474,6 +474,21 @@ static void i2c_imx_dma_callback(void *arg)
 	complete(&dma->cmd_complete);
 }
 
+static int i2c_imx_dma_wait(struct imx_i2c_struct *i2c_imx)
+{
+	struct imx_i2c_dma *dma = i2c_imx->dma;
+	int result = 0;
+
+	if (!wait_for_completion_timeout(&dma->cmd_complete,
+					 msecs_to_jiffies(DMA_TIMEOUT)))
+		result = -ETIMEDOUT;
+
+	if (result)
+		dmaengine_terminate_sync(dma->chan_using);
+
+	return result;
+}
+
 static int i2c_imx_dma_xfer(struct imx_i2c_struct *i2c_imx,
 					struct i2c_msg *msgs)
 {
@@ -1192,7 +1207,6 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
 					struct i2c_msg *msgs)
 {
 	int result;
-	unsigned long time_left;
 	unsigned int temp = 0;
 	unsigned long orig_jiffies = jiffies;
 	struct imx_i2c_dma *dma = i2c_imx->dma;
@@ -1217,13 +1231,9 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
 	 * The first byte must be transmitted by the CPU.
 	 */
 	imx_i2c_write_reg(i2c_imx_addr_byte(msgs), i2c_imx, IMX_I2C_I2DR);
-	time_left = wait_for_completion_timeout(
-				&i2c_imx->dma->cmd_complete,
-				msecs_to_jiffies(DMA_TIMEOUT));
-	if (time_left == 0) {
-		dmaengine_terminate_sync(dma->chan_using);
-		return -ETIMEDOUT;
-	}
+	result = i2c_imx_dma_wait(i2c_imx);
+	if (result)
+		return result;
 
 	/* Waiting for transfer complete. */
 	while (1) {
@@ -1298,7 +1308,6 @@ static int i2c_imx_dma_read(struct imx_i2c_struct *i2c_imx,
 			struct i2c_msg *msgs, bool is_lastmsg)
 {
 	int result;
-	unsigned long time_left;
 	unsigned int temp;
 	unsigned long orig_jiffies = jiffies;
 	struct imx_i2c_dma *dma = i2c_imx->dma;
@@ -1321,13 +1330,9 @@ static int i2c_imx_dma_read(struct imx_i2c_struct *i2c_imx,
 	if (result)
 		return result;
 
-	time_left = wait_for_completion_timeout(
-				&i2c_imx->dma->cmd_complete,
-				msecs_to_jiffies(DMA_TIMEOUT));
-	if (time_left == 0) {
-		dmaengine_terminate_sync(dma->chan_using);
-		return -ETIMEDOUT;
-	}
+	result = i2c_imx_dma_wait(i2c_imx);
+	if (result)
+		return result;
 
 	/* waiting for transfer complete. */
 	while (1) {
-- 
2.56.0

