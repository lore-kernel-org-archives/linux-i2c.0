Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797036276;
	b=BaZq9ZEKtX+bHS7noQE+8jC+pb88D+6Hrk2suXVC031owaGGrJ1rh+ew4zl5/aRV8y7C
	 aEjT7sflOC1wHDZMAN16TVsyGVNRlF1JrH3HYhKRo9UZ1KvruTiHiqHl1eo545Fjf1BFc
	 UFN40Dk/ay6EepaAAjJdRTgF4z8VmuVnbchLvS2ihF4T76RAZwYRfJ76Ni91qNiQyDQ3o
	 KlAh+FSYTHxmCoPpYzqBSUWKkwY3BZQZKdZnLUFU733aIu8TOSY/c1j2XINXPbTad4xbY
	 vu+ppZTdC71WTtZ62q0vxUOrYtpRZ2sHKbWTp3gaZgqOWyzDC6jVY/RdUtuAuyVzttg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797036276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=R6YOyA3bko7LzZ7E38NnzJK+qzQobn6TYQNTWubRr08=;
	b=ZhXDOrWXMz2jEXZ2vm51sbvR4q9VT9ocww8e4hXwf/sD3Ekx3agfU2oL6gsA+kgs8tdU
	 GlrWcIJ23aWpF2oPTBqKxf/LsgQooiKJnOIX7B8kU5wGutTOuugOfcbudBg8aQsWpGCf4
	 RZlAN0T9ZOxxI24sXpdrOAoEw0Jso+rbmPFtiEqWaaaS3udvgwHkDNuTVA5IfNfT4rxCa
	 HchObLsYajLkdkJfvM0Rm0a/3lG/GXETIRbKckkZFnWxBFuMiyouDUI9tqSu0JZEkM2Up
	 J6DZCotRI2ToW1F1Hu4YfLOukEhssqMoGXqtqvfVtqC/k4onqDqHnSYQmgqlSFOrPxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wtu7PWTw;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E43D606A31D
	for <linux-i2c@vger.kernel.org>; Sat, 12 Dec 2026 00:44:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E43D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wtu7PWTw
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a357b1c649so711147f8f.3
        for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 16:44:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797036274; x=1797641074; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=R6YOyA3bko7LzZ7E38NnzJK+qzQobn6TYQNTWubRr08=;
        b=Wtu7PWTwW4nZs+rRknKaMVFpCpqO6u4uQ1bQ6ZOmIL8ayhTq2F65HUvBZvXx7Vcs4W
         I9df/y0pN8DQeG5X5CcdMfgG+e58ng0pGAobJTIXBYETh+rWcjmFx+aKKt83p/r6cxaB
         LLmd8H9JZbrVUhgZA2bm3eV3UBP34o87BPvi/uWhFPD8lXboeIHhKyWa9fw5zsnqUAc0
         EJSBTgDimh2nZ5E7HESGbRQ8xLIB3pIGtgscKoZlowfHzfFzJxoNVhUZ9cbaa0MrKw5a
         2XwNSjQjXKrRr6D9NKStHMusVcgwCwpkoCUUiQdeh9lSzkY3pzB9EV2a9T2S/3IBRms6
         PlYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797036274; x=1797641074;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R6YOyA3bko7LzZ7E38NnzJK+qzQobn6TYQNTWubRr08=;
        b=Pn/49ARz6nN2izVw/78hQaaBEbSLxwD0g9u58XPbe8gSxiUBx/VVMBQafmrlss9Qc9
         DZx0/zee9LamOaBiZ93ptAIbTRkWw5ervogmsdYlxAPvnzCuwy2QCS/+MmCb6jSig+G4
         cHQzMueHf2bLGj1P8fEdN4fkc8vDN2tDVQ6MK3L//T4fN416cVih0EfZK7wxeXS8UESc
         m40+glYbQw4TZavuaJLlUHIuEsSCtnSE8E/L9Cc0Ei0cL6f4kL6e7fTABpUmeZuj11LJ
         XvAIA5uDaMr/0mzsediOQ+GIMmiP+XfHbRcrP+zxNIBmZD6iUT4cJeKXyYJolKtTB0ER
         4oYQ==
X-Forwarded-Encrypted: i=1; AL+hErFStUs5XqzQCZkQcOv2j1yNla9cZPkEbqTwvs1nwvmAPdNyC+67ZD9b/rm9fkLjZuWa3IbItLncH5M=@vger.kernel.org
X-Gm-Message-State: AB4q+uHB2QcRoONVwiH5yt3R2ibHzZqUSvkGfe4MJwAtrS8wiDygbmCb
	wVUv+RtYFitOTM30l4fkz+PE9YVuHMXG67CPaPhFiVhPIHpPuk4CspA=
X-Gm-Gg: AZFdTZeV11DtvEl9gYxHBI9OJQGYeIo/5nfbMCmJ6YgvLGpOYAltGwShU68Xc50jNKk
	O2DaWtA+hFMav259FsbjJliIieBApLoNOSNsYLHTDoQSn1perz4bAu5rfzzBaQOU3GvoSsO8Ako
	PthgLsSXu0VesO3/58yJrhX0ESFZdLSI5Yismu0NTejKMe9bGycvgylGz++c9nnXXcAXAVdAn/X
	3PCL2bnfoCFgHR0KSqGTbmzXDgL66Uh2cjBfC2lLOJNgJ2bZ2HhFXEoDT0VerD1YvTV4Xqrr1OZ
	nLE4mjdaq6qpDqb2Q1dm7SVIvW1IOFy7GzPIfSSOnNFE2aaIhG1ablts+h2GCkoMjRSMEwgrFrn
	E7DvsiCyXGsvnYcYBgimJxS8sCzQGJq+pjt/mKJ6nJG45jEfCxrFlJfpGDkCmBwxI3YUx87Eyn/
	2QtuHXcETcHIa68Sx6WJWSygWW/2FRvK4E9i+jnt+jGGCi9MhRhaVPCCheB6X1UPZhxI0WgRf3s
	4z7ZIwDEKz7ydpL3oUG/IRUDAaZ61X40AG9Gspmdzt3Fg6rEMJfwaJUPKDqDkw1qoGGMOctJd+Z
	++WMIUSF0KqLAAWYhsYmf+nI0pBdNrSbfd9VTuYETXT1smP0LRiy5Kz/GTIZmJxq6zgEDl09
X-Received: by 2002:adf:e00e:0:10b0:4a6:bc53:246c with SMTP id ffacd0b85a97d-4e4e837f047mr379604f8f.42.1797036274401;
        Fri, 11 Dec 2026 16:44:34 -0800 (PST)
Received: from gm-5411 ([193.207.133.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7ab52sm9159988f8f.28.2026.12.11.16.44.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:44:33 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Qii Wang <qii.wang@mediatek.com>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH 0/4] i2c: fix DMA teardown and bounce-buffer lifetime on transfer errors
Date: Sat, 12 Dec 2026 01:44:12 +0100
Message-ID: <20261212004418.25588-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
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

While debugging a boot-time SLUB kmalloc-32 freelist corruption triggered
by an I2C DMA read timeout on an arm64 platform (where small kmalloc
bounce buffers are bounced through SWIOTLB via
CONFIG_DMA_BOUNCE_UNALIGNED_KMALLOC, so dma_unmap_single(...,
DMA_FROM_DEVICE) copies data back into the buffer), an audit of
drivers/i2c/busses/ turned up the same class of DMA teardown and
i2c_put_dma_safe_msg_buf() ordering bugs in several other bus drivers:

1. i2c-sh_mobile: calls i2c_put_dma_safe_msg_buf() before
   sh_mobile_i2c_cleanup_dma() on timeout (and skips DMA cleanup if
   wait_event_timeout() wakes early on ICSR_TACK).
2. i2c-mxs: calls i2c_put_dma_safe_msg_buf() before unmapping sg_io or
   terminating DMA on timeout, calls complete() before mxs_i2c_dma_finish()
   in the DMA callback, and passes xferred = true unconditionally on error.
3. i2c-mt65xx: unmaps DMA and frees bounce buffers before mtk_i2c_init_hw()
   resets the active I2C and APDMA engines on timeout or ACK error, and
   passes xferred = true unconditionally on failed transfers.
4. i2c-imx: terminates DMA on timeout without unmapping dma->dma_buf,
   leaking the DMA mapping (and SWIOTLB slot).

Compile-tested on arm64 against linux-next (next-20261120) with -Werror.

Gianfranco Mariotti (4):
  i2c: sh_mobile: clean up DMA before releasing bounce buffer
  i2c: mxs: terminate and unmap DMA before releasing bounce buffer
  i2c: mediatek: reset hardware before unmapping and freeing DMA buffers
  i2c: imx: unmap DMA buffer on transfer timeout

 drivers/i2c/busses/i2c-imx.c       | 18 ++++++++-----
 drivers/i2c/busses/i2c-mt65xx.c    | 41 +++++++++++++++---------------
 drivers/i2c/busses/i2c-mxs.c       |  9 ++++---
 drivers/i2c/busses/i2c-sh_mobile.c |  6 ++---
 4 files changed, 41 insertions(+), 33 deletions(-)


base-commit: 909ef7a9a30fa139e69e555e3606680f5cca7726
-- 
2.25.1

