Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753442;
	b=oRAPEE9rA57XnPrCcJRP4LJn17Ijc9lBE7C5TeBH9x1dTHugSAjH9PgJ1qFPHGFUAm9Y
	 3VRdHKXKad0+GX+mzCdBdAhYg1kdktzO38cvKDhywiYumjetPZwomoZg0xJQZk3Vq7sv8
	 4QDZK8NCwr2Zco4kWS2dDoOw4i9W7FPb3V70+2SkEVIUg53gxnB5qI5Wtr/7YMQLO4goU
	 XlZHIF4YX/tpKPxgPaelV0rHozBedKWWXUgwEfSDqMC04zk2CaWVeS/tysQEST/OA8f0c
	 sATfB7eo4NGmft49PLxBdLWTQFl7c+vVCJfgK6aDTomCD1XuevrAvwOPjNwrE57iM9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PqpmE3SlAO2bE0PwlVcZTuVB7jyIT4j/vHqCuf7TB98=;
	b=dt9zCHM6E1w//Gxqgy578oN/+6K3CXqodtkFMITC9LRwRUPtsc7zG1pGCgcgjSOlqehd
	 uoHIVKLBLeyCY5HiVZ++QflFZkeFhos3JdUzW/6SoBnRiBl01BqpAzFoySNtoUv8ZuiMR
	 Bjbwg1jVVdALPkCibIQ1/KRhxBE153IuYj84m2xIlBUQ8ss7dbj9dS3F/GAiscflmGnXj
	 nS1UOn4Ll16YjzYTWf/LB4YVHflPh9OqcwhScOF2woLZDIHWCZytqdMqQUE2d/GfecYMs
	 3lfYe4xZif2K//atTSUBVTj5Fj43vsUwRaFSk6tlTCs3l/TbMrH6P9FtCJ6yUgssq4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mQ1h8dr7;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 624BE606A33B
	for <linux-i2c@vger.kernel.org>; Tue,  8 Dec 2026 18:10:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 624BE606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mQ1h8dr7
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so190835e9.1
        for <linux-i2c@vger.kernel.org>; Tue, 08 Dec 2026 10:10:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796753441; x=1797358241; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PqpmE3SlAO2bE0PwlVcZTuVB7jyIT4j/vHqCuf7TB98=;
        b=mQ1h8dr7uenLy1gWtdlqwzWUAjQOJGVRNa4G3EEkzOtWENNNk14D7+PdPnCDREvM66
         tAyDkydVfKkaIMMowLTW5C5G07ky7LfjvAl+JSitsl5gDN5L3NyjBXn3xbHbPF8Bx882
         QGBf4uwNyldZzBRz3dGbCv+bfc/hz2O6jS00mXbUC+EvHQioJpDx7KmSCh9VUJaHXl7V
         GxpMu3DOSBo0GJ32rAO805BpAXmgGZzR0xZBy9UhBbtSAGPJPxKGplqPExZRYIFVST7P
         RlNiZWPXrYic+0WcoZoLGI8yEaENdRxDLRGpzVNx6a37OlVvTk08/ZV9fnb2+IsqvcPW
         pBHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796753441; x=1797358241;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PqpmE3SlAO2bE0PwlVcZTuVB7jyIT4j/vHqCuf7TB98=;
        b=AhUczhKMh/+SblNkj4k4DJv4MoWnoy3UxZWR2F88Fxv8+jKy0oEG7hS7lL1Wpq1u9p
         R/t7EhpcNJ9xUJoqw/N4Om6rf2k/iFN8Bhslbdjna9OWsrxMZXnkEZf7EnG7S/p7TRjP
         YOJowyGSbFO/sCl8kuMuKZ5H+6spVCXyVEZyqLo7SXxI2VAF7XYtpw8I7IkzYYaDPPan
         j1x7K6aW7SA4Bes3FlLFOk0vSd3yKSNUeHu+y5do6J3thQjQkEO1Rwg/LlqfM/cPzXWI
         MEfz8f5W2ff0ps9qEtMvlvozA7IY1KkaJ+qO5P4wSYSl84kiubwoTqs2Ft76zXzI7gqi
         rR3g==
X-Forwarded-Encrypted: i=1; AL+hErEgorNHroxVbc/ENMrtbJp9JrRuwlVCgA4cq3BarwDrs7uJfeBdlv/Es/k3r0FBXEaMh6O0KSBJpCc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/R1Lqk+mp+n+qFOjy2hQOpIrwlQVCUefXZtb6E/0Od/6/qvECX
	8p1P0W+d9RDWGAgVFbU7iGa0u8x/FEtOJtiIeyd7Hdw9dHSEaOjOoe9N
X-Gm-Gg: AZFdTZdpbxfLnYfqOmcwoxX4y3EqkXyd/sEzL/ZR14G1p+l0J4Ec1QRI1lVuF1K0hFL
	dQlrXUA9CP8+SdA57sPej75iLNLmAmq+vM5P/d8qa4v1TBzgGVvSPmIIMC5+OgEKJaw1wiaW5HB
	nw9x4eb3EZRoXWoCEsPeDFX/xtwDiKs+6YLcL+OhO768HIbn1eWOCZMOm5mvajE9Mbz+FNBZSne
	GfGgh/tYFfBEfT9893dQTMcAog1r4xhNpl2VyW0187YpilVkfVvPkUQBHOOFMHVarWc7PjAeGV9
	3hO4WbxNGwz4nJX3gD3/n/949HIw0tQNuWOFGMT6H6GN+Y3f2vhloCjqNyw62b+yXJYoXL/TXuK
	4eEnAm1HC+aw/1gqbsK16dCaf7t0ZVAzBvqCsq1iqYKcdZjPo+F8LxyLwyE/RT11cD27iRFNAIv
	QkB99AYY0y09RLVhfbTyWk1Wi0SdSUCaUcSOsmvBoNRR6/CygBchN2Qm2tVDW1XHNMf6VfOkQMD
	RvD6bnHd5xiZqPMpaMyDYqM5hGX4RV2qhv66yI1HKu4ZoEabTNtFXuSmBRKAU8i/9Ezc6F7wxv4
	AZUU16a/Z1YlnNUnB+3z5XrZepCab8Yc3TI=
X-Received: by 2002:a05:600c:620f:b0:4bb:e25c:e9f6 with SMTP id 5b1f17b1804b1-4bc0ed34186mr3024115e9.30.1796753440675;
        Tue, 08 Dec 2026 10:10:40 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ecb97a8sm2446845e9.12.2026.12.08.10.10.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:10:40 -0800 (PST)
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
Subject: [PATCH v4 1/4] i2c: imx: do not carry the interrupt status over to the next transfer
Date: Tue,  8 Dec 2026 19:10:33 +0100
Message-ID: <20261208181036.1795541-2-mehmet.fide@gmail.com>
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

A failed DMA transfer, such as a DMA write whose address is not
acknowledged, leaves its status in i2c_imx->i2csr. The next DMA read
then finds IIF set, returns before the address byte is sent and reads
0xff for every byte without an error. Clear the status when a transfer
starts.

Fixes: ce1a78840ff7 ("i2c: imx: add DMA support for freescale i2c driver")
Cc: stable@vger.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index 89f2b764bbc4..f20727ffb5ce 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -1657,6 +1657,8 @@ static int i2c_imx_xfer_common(struct i2c_adapter *adapter,
 	if (result)
 		return result;
 
+	i2c_imx->i2csr = 0;
+
 	/* Start I2C transfer */
 	result = i2c_imx_start(i2c_imx, atomic);
 	if (result) {
-- 
2.56.0

