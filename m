Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359397;
	b=nP9qpgg03eueuhz70zP0h0u175luCaPiuIu8F29UQReummE20IFzX7VkirSR5z/WWGpp
	 WQJB6QcLYiPN6fKHfa9eGdymUbTCSP/dHocVyiXejeF3bV22E6kv2UQaEh9eha6o0tilD
	 BakENSnyAThsjflr8hetLAgiyQBgjXKji9WfIMjTutZVqThofveDhvxGCE/GBQE/r8IMr
	 cLABEp3Xss6LDHDaR7ERPJpXkiiSn+G/ZAlrzhjrhZEnWtP9bISxAcUAm1cLXU1tu0nLK
	 rCDNpZi+FXRZEcnR9v+rcnNPt2bLzIw0ndh+ZGttppaXfEFTCRXZ4wUp6SXwAQGnWig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Z0Yx6j0XtBBjz/PuCJAa82Oe1BXxBt/b0UJpB9oOWjk=;
	b=sFzrBBNtP+uAsu3gMkUnxBL9m7qrPjV7lzmPej65uL1lUtVJUfiypSirYS0t38FM5jRf
	 bPn1HWRYB7D82kxw03elmMr/syMb1RBj9fELa3JFWnjUfhTwvVx22zKNHtHY80zvz6KOD
	 g3MmfsR/IQ4uARk8AdUV+0dbFM5+qstGCmSOGU1t8dUUfKqQidlhYZX0LKsdZ2wgl8Pko
	 T+iWidb7me54VYYGCoB5EgVff6TIwem9LoiiwcO++D08ESPjdZfqQv+w9LydBQUkAQbmw
	 c6dPdMZgqgFF6yKzDOy8DsDAr+MUpCR1JmAWCWhSlGE3EbFDPncLfkOeA3XorkEYBOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HTGMttvr;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B3B5606A331
	for <linux-i2c@vger.kernel.org>; Tue, 15 Dec 2026 18:29:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B3B5606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HTGMttvr
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so875120f8f.0
        for <linux-i2c@vger.kernel.org>; Tue, 15 Dec 2026 10:29:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797359395; x=1797964195; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z0Yx6j0XtBBjz/PuCJAa82Oe1BXxBt/b0UJpB9oOWjk=;
        b=HTGMttvrXZ6Ub2q1Zhr8P3zDtnYOuHGd4wyFl26EEceGcK2+9ZLjuc+qb+Hq2qVgeJ
         PAg1iynhkU+vKo6tU8pwZAbBZSJytSkVJallGXBSaq96BzOf7WtMCa2C2bgudeQz2n7b
         SQSvEwsjNpOCA7HMb0bPHO9hLlZVXjar1rRPngVplEhdvN+ZThqPTcY31mMBBz3+xRDM
         FeOlSd0/GA47QnCGnI89rDe9ylBsCzxBDbQGz473W/Bjw2tS3NWVr0IvKYuCG3a+SrVw
         IKrX6iw1nILSy8gjFD3sP8Twce8I7mV8ttbEZzbLOm7JzmnPQJGXB4YmXmcB2DDlo0+r
         ESCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359395; x=1797964195;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z0Yx6j0XtBBjz/PuCJAa82Oe1BXxBt/b0UJpB9oOWjk=;
        b=STEbOzAsczGu/yzjB6l8trrcdJzsHFr8KlLEi/N5mjPBXw/XdU+3NpqjD36Y/cmX7m
         CaigDWM1fEvA/c/lAOiqGQuwVXDmg/+zHBQbz5Kut+vWaFLVZPpym7qfxPnEHAsPsuO2
         DpPd869Md3YdjzIpm1ly/Ze2NSyp2EXHSUhJYe4X6cQujeD75lD6HgCb56I3eF4kSD4s
         Qp2HIr33L39GJ7PSDQhSdPuBhO9QrUM8Yw91i25tJXmLE8mHlG3O8RDcDBK+pel0ZD3v
         hkIBB+8Z/fURCy9lShUhfqX0XoFHypzoQgEv6fVjcsFxXJhOEp5vRK7YW4Oigx1yU7zM
         sZ/w==
X-Forwarded-Encrypted: i=1; AL+hErELuecOSw+ZaHfwPUld332jIovnMCJJfeMIycFHIfxTfi74DTgK+WgBRy3G8AcDyG5UN6wJIn/IDcM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJAGUScBP06iwk3MOyDBMw5MmDtN/C9aPhzcco/eCCNrbHkDt4
	MxRr5xa2zMfpXFfz41LpMrWeXzDi0UHwy4DhCU7W4ltCXGFrG/qiAcw+
X-Gm-Gg: AZFdTZc11gGsT8FedlS+8B6PGbGGyF1JXbtWrcV8JkGhd7TqVp2qU+26b7m1PKe46Xa
	B5pHTVSBIxn896r9O9OUHoRYDeAO+6EkstzZi1AXa1FLlwn0mj5lKgYgYCFE45CNmtZVSAiBxK6
	EzvFGo38j1AWF4QgZ2sAf11ZVMw6mxxHV1v5mgxNncdRySCrXaQROAjCDJuQME34WeQc9H09HZz
	JK+Obx2/r9Ka8kLWJbZnzGnqQhYAe6MsX1Q7C13FpfnUObNnwMV4Q5dooqLV3SArpFgu/RrndfE
	CjHj1fwre83hR3Xuo6476xRpBiUjvqCH0cXARTOmOlHls8PCbh1tT8uH8d+plE/dZaTq+3WiKTM
	mZMyc3qf8xBt6LBdmhl9pDPe6YWToXYZlF0HL6FcQFP/RT568U1Lsq470jdSuyFpFltbnM7iY7O
	cpXvlfUP0V3ZSgMHNxxEVNhYh9UkZ1qtZwjg4aGyxImMTJt/kSFSgmyyCbRvvqkl/cZ8oxE2zQZ
	/Mr+24WRueOuviUsODkiusfJi0rVRWzqxjWzK5dor5zRK1WzGsLsZTUAODkrLUVwnbMtBR7UOrU
	IfFk0pHBJvzy5YpLR1Agx3AbaYHDzTuFaDs=
X-Received: by 2002:a05:6000:40c7:b0:48f:bb92:c5a7 with SMTP id ffacd0b85a97d-4ea5d09630bmr122500f8f.9.1797359395463;
        Tue, 15 Dec 2026 10:29:55 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5bf52882sm119337f8f.32.2026.12.15.10.29.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:29:55 -0800 (PST)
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
Subject: [PATCH v5 1/2] i2c: imx: wait for the interrupt handler when a transfer stops
Date: Tue, 15 Dec 2026 19:29:51 +0100
Message-ID: <20261215182952.2883404-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261215182952.2883404-1-mehmet.fide@gmail.com>
References: <20261215182952.2883404-1-mehmet.fide@gmail.com>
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

An interrupt handler that runs late, as a thread or on another CPU, can
set i2c_imx->i2csr after the next transfer has cleared it. Wait for it
when a non-atomic transfer stops.

Fixes: ddee1e5c8c39 ("i2c: imx: do not carry the interrupt status over to the next transfer")
Cc: stable@vger.kernel.org
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index fbfabceb29ac..ae2ff8689435 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -240,6 +240,7 @@ struct imx_i2c_struct {
 	struct clk		*clk;
 	struct notifier_block	clk_change_nb;
 	void __iomem		*base;
+	int			irq;
 	wait_queue_head_t	queue;
 	unsigned long		i2csr;
 	unsigned int		disable_delay;
@@ -769,6 +770,9 @@ static void i2c_imx_stop(struct imx_i2c_struct *i2c_imx, bool atomic)
 	/* Disable I2C controller */
 	temp = i2c_imx->hwdata->i2cr_ien_opcode ^ I2CR_IEN;
 	imx_i2c_write_reg(temp, i2c_imx, IMX_I2C_I2CR);
+
+	if (!atomic)
+		synchronize_irq(i2c_imx->irq);
 }
 
 /*
@@ -1848,6 +1852,7 @@ static int i2c_imx_probe(struct platform_device *pdev)
 	if (!i2c_imx)
 		return -ENOMEM;
 
+	i2c_imx->irq = irq;
 	spin_lock_init(&i2c_imx->slave_lock);
 	hrtimer_setup(&i2c_imx->slave_timer, i2c_imx_slave_timeout, CLOCK_MONOTONIC,
 		      HRTIMER_MODE_ABS);
-- 
2.56.0

