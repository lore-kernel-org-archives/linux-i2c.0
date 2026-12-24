Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798126540;
	b=KQ5txGHUIEl2gEN4Dx8Q5rCK3xRObdf8rizTg5QqewLwoGav2HdZcuu7DXszFDcKFoPm
	 WkQYGPB7wHnfKRNyhqCKfrnr5YRjnmzZ4+s5p4hnq3AtZfLZoH/t+LuoIjvzRjTIAJPXq
	 JmIrvcZYRKLbcd9XkBlvFJousP0b1e5QCWkN1c5S/ktEfRUh9Esy0njC1GfNpuRMu3Q19
	 pWaU5yFjnmLtUIPA8ZTgFf5sxuFJHXJIcQk9VFX3COSxRgxmDh32Em6RSqEAxyAEgksxz
	 gZh9yA+IvJVrPeMtt0iuJmXDFsNSAf4hIuBniERabs0aJTiUgcMbYB76n2sHhBLjsYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798126540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Vg8GdqthJhN3BC1A3gtpH7UnNiDy3OO3QzX1s4AUUYo=;
	b=AOKlXt9R8V+NZFVxU8GgnLvftXwWPe4WoESrUcfhNzSd8370t6GFoVC0my6CrzOgyvR0
	 JPmzj7xjo9fPKVWmrQX7ZkdbrLg/J/OVi9MJ6xsYW3afFVEFOf20VtUjXKbzkK3m5QwcA
	 Yv0mvj9pYOw/m3LxAYHlP0T3tsz1UMGgmuODkl+Dt0xLDomyKKKZ1Do5BOKoTw5cCmiEc
	 VXLdgKehH6LPvGfkFMAIKgP94bOW/FQoSTZCK6JtGpv08ROcfR31cnUh9vzNRa8JwcMpu
	 KXGkCFdVtApjOwPUaLHc1CN4EKFGLKJ6kVuCQ/69Ca04/UyAbtQtgSXsHL/RogyAYEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ZNPTq9S/";
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8751C606A321
	for <linux-i2c@vger.kernel.org>; Thu, 24 Dec 2026 15:35:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8751C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZNPTq9S/
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f13ac1b5e1so1802595f8f.2
        for <linux-i2c@vger.kernel.org>; Thu, 24 Dec 2026 07:35:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798126539; x=1798731339; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vg8GdqthJhN3BC1A3gtpH7UnNiDy3OO3QzX1s4AUUYo=;
        b=ZNPTq9S/iieyTKVJMwWtDHQ8c8/SuV2t2wQXRwWw7SXpXCSnwN4d6gDCXtbSZHxxEy
         PBQ5Xk91tCe7F//v3+NMcbXXLnCgvBtgNQtnTX1i+x43VSdWWXXOny5C6Iv6OlS45iCG
         SyCVGQT08wJ4eDCAfKeB9qdHD9gzi71QWFEaHG1v/p8msaLRd57zsMG0WmEA5tTbjrBd
         hnNYCe7Nl8mlN86Lbrk+J0XcZe8V3qKbspa4AZQayqQGyt4uMuANsC+WV4oP5FuUi1xI
         /eg3XyhcCOJ6nlytsjReHBvvq1vgOA3WAENpkGdA9CM9dAWLU+SZktbCdKc2Lbg8mrOt
         QaUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798126539; x=1798731339;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vg8GdqthJhN3BC1A3gtpH7UnNiDy3OO3QzX1s4AUUYo=;
        b=nm5Qz9jVllpg6PLzpAX+YfFZwotAhNsLLEnZBRDMLpbtilUr6u8JIOm3hLycVK1zdw
         sRxazeTLXWD73LXPgTc3xGDc/LZi8jcaipriwNLHYVTvZUeU9VjhgaZBm0aK9KlRr6tl
         Vn26Fro9l/OLFShs5n7yNxQOiaB4XlxIYaVqHp4BO3+2Eo5zjAoXTWxJQi5BKPYTC9pg
         8ItrcJIm/tW/qa0IzG/gyqezD1GUhI1OjAcWrPWugIpJMCRtuat2p24c+K2jGQO6B1I7
         LBLOD/h0wbf16+sBnsREc9Z6glmUf+JyR6GmhoDWLaQ5ycWZaYbaViCR0764lcZErS8M
         /G4A==
X-Forwarded-Encrypted: i=1; AL+hErFYIEgadlKTxRbOyK3dRq8jSutRBv+OGC1GN0fLJ873lYhTwSEVDzAGaAAAvvprOWyMxpOuktJFG/Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9zkMOFeGi2/vdB33GIQQCUEva8Xcwy+S0sLn119Ec4fJcV6sg
	UkNAQCRlPcHUXWON6+LHGLtZbtlgbm0S6pLWG1JwBob9BZuZcye6LJPj
X-Gm-Gg: AZFdTZczWMkmMU9YwAELeWF6vRuppeanUpDKxGBKVWjqRz2bjMpEvj1BnpquTBzyeOd
	35GrbjyOg2JBwGVCKJ/6H4jXBlFcj6NL96XXG5vh7aQoIRQDgVUD7WbWv9a4saDIylOtuzHYjg0
	6NQsHbEjOKEd1apRs1vW4r874odJ0nMI/FhbWIrgZJ1laQQVpe/RadD9wcYQovGIaSRYxWoyEsB
	qqJu8whVM573AYc54E3gKXemuFAbol62d3klgzNtIvqApHyCQ7ge6lLGF9FgtT776kJn04xm+8T
	0XdRkOMQx/JlgSEH65W0cm55cNiYXjoySBFClwjzPjOskfC4TTE2/Zg+DPNoVsIK/HqC+D2ecgh
	uY6kbill3u84IrMBoXfWYAVYeryhsr88N8bYwqK1qJV35KGPnMmvEFEoqBYHlBlfyfWZQaIoan3
	hiTH/d57m0bj2aq/lPZty1jHnl2QoszrVYHPLO/y2q6rD/0imGY4s9r75hO9a1KoPc+r/kcUu/U
	29J88Dw80ZeVHMYoCf8RXujeQxPXM0ZVylnIFLLk3jxhu/BmzW42a5zsYF9AyXIwXJF/y8S2VQk
	WKE52nNpTEfXCah56RZSUnnHu8BC4roTFsPTj0H8vPrruxwD125BfQK+CGxvAjTxWBeeDwVrZSX
	N2Q==
X-Received: by 2002:a05:6000:40e0:b0:4ef:f30f:28dc with SMTP id ffacd0b85a97d-4f005ffb7c2mr16111342f8f.26.1798126538821;
        Thu, 24 Dec 2026 07:35:38 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effb00e476sm17846705f8f.41.2026.12.24.07.35.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:35:38 -0800 (PST)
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
Subject: [PATCH v6 0/2] i2c: imx: fixes for a DMA write that is not acknowledged
Date: Thu, 24 Dec 2026 16:35:35 +0100
Message-ID: <20261224153537.321345-1-mehmet.fide@gmail.com>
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
-ETIMEDOUT after DMA_TIMEOUT. Patch 1 ends a transfer under the lock of
the interrupt handler, so that a late handler cannot end the DMA wait of
the next transfer.

Tested on a Colibri VF50 with PREEMPT_RT and with lockdep.

Changes in v6:
- 1/2: handler lock instead of synchronize_irq() (Sashiko)
- 2/2: read i2csr under that lock (Sashiko), Reviewed-by dropped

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

v5: https://lore.kernel.org/linux-i2c/20261215182952.2883404-1-mehmet.fide@gmail.com/
v4: https://lore.kernel.org/linux-i2c/20261208181036.1795541-1-mehmet.fide@gmail.com/
v3: https://lore.kernel.org/linux-i2c/20261207172344.3616028-1-mehmet.fide@gmail.com/
v2: https://lore.kernel.org/linux-i2c/20261119134225.265242-1-mehmet.fide@gmail.com/
v1: https://lore.kernel.org/linux-i2c/20261113073250.1037215-1-mehmet.fide@gmail.com/

Mehmet Fide (2):
  i2c: imx: end a transfer under the lock of the interrupt handler
  i2c: imx: return -ENXIO at once when a DMA write is not acknowledged

 drivers/i2c/busses/i2c-imx.c | 77 +++++++++++++++++++++++++++---------
 1 file changed, 58 insertions(+), 19 deletions(-)


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.56.0

