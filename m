Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359396;
	b=DOgGqfLrmsfqw0xhcSckI1QwDAU7K146tzr5OdXd9u5EeG7HH4lV8GJ91FspaOqV4nxu
	 UTv7RrMPHPuytHo88ZqNhngPUSvTYqCmkJf39qEAtaBZF7J4gXH6FWa7erNBEqqtKM4sA
	 PEHD9IiwQnxj5UwiwICBMSu3+ohdmPo/x0VAOrbmQL7bkon+4KXz0yW4sL1/5sU7/FPzH
	 jy6QUJiTxF+3NyF563C9q2iHXCCXpTjywoAZ6sP6bygGzhIurK0axQJDv9ReoGAswz4U0
	 t9j8whdjqnvlHJ/t+pkveLtXuOLkpTGpSpNk/46U6ldwmNwzdfsCFscOx5utQyG3a8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KW+SMFEJd4+19L3LPIuSmosGf9A6D0+F+0aoC2/oWPs=;
	b=d+xZlGhP6T3ayeoeAGAjCmyRyKJ8eT+BgHT3KgChfEovKUSL36pZswGau82ZoOAXFVJO
	 YK6EDuRmgN3KfOT6S4T2ffLzsr4yix1HUCyPS/5XgAlFlmPveKZ/F29qV7xCaKHCUlTAy
	 LedGL47skZ/uL5E6bsaa5OCnd9xRRuMwTLJvcRGnpVISk9tkeaVn5foMpoj3FDPHK376C
	 UOHOMnihHmzGdylf9hm/4UgM3II19fCyobZ0mbVodnzj8dMAK+KRLbgE65EZ7NUYqlqeg
	 SI49Z7JYBf6uYrtcTg46Kq52vvhaKI/hhTs/Z/nc+HUdhkmf5yeAdZ+YLPkz3R/jNVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jaUmGMMF;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A713606A31F
	for <linux-i2c@vger.kernel.org>; Tue, 15 Dec 2026 18:29:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A713606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jaUmGMMF
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so11365225e9.1
        for <linux-i2c@vger.kernel.org>; Tue, 15 Dec 2026 10:29:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797359394; x=1797964194; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KW+SMFEJd4+19L3LPIuSmosGf9A6D0+F+0aoC2/oWPs=;
        b=jaUmGMMFXzNEXwoXgl4C952GRBW4N1tQVkW/roznigv7tbLsjJ2ghHR5GNUfj4Qh4e
         k5lxyo84FW8p9gOVKLnjxMefxjge+d5hT3A31tUKuhMBPYwkp2WjEp+53+TXbdAW8fwD
         u4zJ+JDREzQDM8vEVHW3e3O7MOG2cx4n6/WGHosGDejE/3zZDmohldDLqcbhgvYhjJyY
         8ZUY/Z79qXbnbY8u2dkvJRBb9Gr4KLtahhM9R4etxMNsFQ+SYeS639Q62RB1V8ZU+Kn1
         ulBERefWGQodZSk6B23EUNxxhrvZmw6dK559H/jbvWm13adTltzo0Qf2f4+95JyTiAY7
         xcBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359394; x=1797964194;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KW+SMFEJd4+19L3LPIuSmosGf9A6D0+F+0aoC2/oWPs=;
        b=TXdQgWMxAOOsYv72+QHuSkjFc4oJFlox68BMpi9zNa4cqyI5l5bH9O3/jh0Dc1iPWp
         IqGd88UwmPuMr2SRfQJQapH1CUOmppPJSHclOJeWGizwGxUim4V1Rr63gYZam0FnrcWm
         8XR83l8X4ZWblz7y1OenwQc/1c4cwLwpTrt19GI+ET/WzeOzF1GaZZNnuMRUydAwHjC/
         psojTYUrUaazBQ8bKUjyW56oUmD+JgesEn76fxgHX9DCJppVbg4m7wDMQYs7xDUxyoY4
         /+MO83BBV6IMSU4XSeovKHDwIQX1csQRv32TVrMw8F/MSUVZhHIjuWzFn64aQFONF8rS
         BHng==
X-Forwarded-Encrypted: i=1; AL+hErHZBcfVYEs66ahVUOOPWpNeYicsJnkFTD8iSp1PsORLQmv9qmrylL4D6omVIA5VhGv48kUpzgeoXUc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHyZYbKi8LYxJ9lDmFY1DUV0rzScIf+Qd41OxBlABOTGyJJ6aQe
	hoGtPkYuF5LHziv2S4Q9BWIVfvVJXmfRpKbkXG50Jj8px6XTABbmteAK
X-Gm-Gg: AZFdTZcMiotsxwuJfqZAeU5aegVzsZGmPNTTPvqr39bvFHr8Gspd946S9T5z5MM1f+2
	af4CBvspVrmcoX2LPZ/o3t3YLzfrnXC7A/rM/kUrYHCLGQs3ubUWRbNN4aa2nFnFSNBsGNwkPNu
	AyZcjxWxLwqioMQlFJrUzyipGTqDe0j5MaGknu3Jwr5//Z+C7Mc4V/L8ED8IdWn1ygpmEZmEgld
	+pnAoE+nKuX79Cj6fuIsfVwSrQ6tHYdEBQmuc0PXEYQpWIlrKdN6uDD1YHD6EcEFg9CorNoBA+B
	H8B3ldN3XwmJzx33sEhY/UamC22l33/MI9ma3PiEx10Oi+9hLu2/CHqBJR/STFxJPqKy1c2l4qx
	7HRqFUaNDBr00hhpLbRVWPfdlkvTeCZs4NRIlWZAm5k0/Pmf6D7/OmgC93PhFTd2W6xqp4Oqa2u
	G172Yo+E3tz5AtSFQPWbXnlmxYPKi0zLBvG9QQTsZlZ16Xz6Er5y6vGpsXbo077IGUTsqx7D9WE
	2QZ+uA13LTT5+Ao2jASIhKfvcQLgsE8nBwqypO6bnrLj7TAeNgq9ComE6QWPPytgle35zqB+mJf
	SoO/dHB4c4B6glsxMMGxQI9fyiclAFLTyvU=
X-Received: by 2002:a05:600c:8b28:b0:4bd:8751:8a59 with SMTP id 5b1f17b1804b1-4bd92d0b145mr1878135e9.18.1797359394500;
        Tue, 15 Dec 2026 10:29:54 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5bf52882sm119337f8f.32.2026.12.15.10.29.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:29:53 -0800 (PST)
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
Subject: [PATCH v5 0/2] i2c: imx: fixes for a DMA write that is not acknowledged
Date: Tue, 15 Dec 2026 19:29:50 +0100
Message-ID: <20261215182952.2883404-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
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

Patch 2 makes a NACKed DMA write fail with -ENXIO at once instead of
-ETIMEDOUT after DMA_TIMEOUT. Patch 1 makes i2c_imx_stop() wait for a
late interrupt handler, which could otherwise end the DMA wait of the
next transfer.

Tested on a Colibri VF50 with PREEMPT_RT: 500 NACKed DMA writes failed
with -ENXIO within 31 ms. A handler delayed by fault injection after a
NACK failed the next write 300 of 300 times with v4 and never with v5.

Changes in v5:
- 1/2: new, synchronize_irq() in i2c_imx_stop() (Sashiko)
- 2/2: was 4/4; 1/4 to 3/4 are in i2c/i2c-fixes

Changes in v4:
- 4/4: end the wait only while I2CR_DMAEN is set (Sashiko)
- 2/4: no Cc stable (Frank)

Changes in v3:
- 2/3 split into 2/4 and 3/4 (Frank)

Changes in v2:
- 2/3: new, unmap the buffer of a terminated transfer (Sashiko)
- 3/3: check the acknowledge of the last DMA byte (Sashiko)

v4: https://lore.kernel.org/linux-i2c/20261208181036.1795541-1-mehmet.fide@gmail.com/
v3: https://lore.kernel.org/linux-i2c/20261207172344.3616028-1-mehmet.fide@gmail.com/
v2: https://lore.kernel.org/linux-i2c/20261119134225.265242-1-mehmet.fide@gmail.com/
v1: https://lore.kernel.org/linux-i2c/20261113073250.1037215-1-mehmet.fide@gmail.com/

Mehmet Fide (2):
  i2c: imx: wait for the interrupt handler when a transfer stops
  i2c: imx: return -ENXIO at once when a DMA write is not acknowledged

 drivers/i2c/busses/i2c-imx.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)


base-commit: b707db9a2cb2c808f7012ad068941184eb4383e0
-- 
2.56.0

