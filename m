Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797036279;
	b=v96M0Gwyvr/SK30U1z1RPzGWcGNOWR0Q3Mhx4jICCuWYoSzAal4/mtz6PJgplClSuDOc
	 219MO4xyVNq2wLOPHlFpYKHpJExN80049N5HkYUOovX9fi0V01Mq5RtC3ZiSeHc2v1JpF
	 JJNOzCLFZ4tVuRbMrE79EhVGp6ONS/r4gUTTabZ5RQ8AKDWI9POCYEnN6eTWtPFYFutjp
	 3p4qdIszNzt0An3ESfkSj7PVKCYXOEArvWZYq56FXrab5CMz1qMEY3Dc3z69enVS1cCg2
	 XJrX4EP9aGigmv6QJB2nEsC1qbmOC9nUsIUF8okgqd5JoGpbIn5WTQPYv8kty14UVxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797036279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NmL3AwnmhKbMr87ropxPatdz4Q0Q6izpgx3Ws0UsbGk=;
	b=lTqZECfYlUxjBgArj2G0JK42ZSDSHRlmAy9aEXEt5q8XjT35ovmF4cnSxthLcBPF9dIP
	 PQYX+TrDyYa3xvxNYt6Al93rDpLvDdMo1BO/avPflkqmwMA6gWHmfJ7C00euXbSj0aaHZ
	 FM7sieN4VWKILl4uy/sOXgu97HAM8UCN71kVIhZFo1KyQaPqfJmgkvj94UnGZ0I/JMgT0
	 dkrzjayGe3F3nMYTPxjCvNUFK86kSTI4q4bJSB08XWrHCw3rW7HmeoZGWFR9cfAGEH0vF
	 iPfZ9GtKqW9lncxEzk4XEaRfEb3JOPhO+IW/fAjAQZf6OasqBA6DYoStSSgRfADd2OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SX1IZ1Wu;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15F91606A32E
	for <linux-i2c@vger.kernel.org>; Sat, 12 Dec 2026 00:44:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15F91606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SX1IZ1Wu
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso938469f8f.0
        for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 16:44:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797036277; x=1797641077; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NmL3AwnmhKbMr87ropxPatdz4Q0Q6izpgx3Ws0UsbGk=;
        b=SX1IZ1WuGeKdJpI+7spgyw0oCmPBXlUDgtqhWgM522RlvvqIPpHrryVUN/TZYoPoh4
         7hVRMb/k2FKV6XL0zPtGdGhNVOsgGnHKqHG2CElpPl7XMfKdmCF2Et407PiDSy3BGRcz
         GDCwmVjCu3s9V86YA099SPmcn7ohFraO0ZVKjIneP8ZEt8tYR+9mChN9hkcdCtKHsPs7
         1ozhIZxsh4NwNawXYsGWjY4bzeEeG6z6tAqzcTc43nfFqDoVr3xQuzjnTcPhM+NtcZFY
         jkce7178Ciqm64nRb0YoKGzaGL8y9c+fK/ehN+ya9r9H182FZXwQfhrixh4v/kScBNIE
         +w7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797036277; x=1797641077;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NmL3AwnmhKbMr87ropxPatdz4Q0Q6izpgx3Ws0UsbGk=;
        b=eM02/EbGB0B8+MIPS8mPz5VOkYZpcc/uusqLwwRdgD6wgDXJwPOZtLG2uZGdDGLjXB
         lx526Wv+RnPXXLncmu64lm8xOdDDKljlEdYReMJlViEZ79g3fdgOs2EdV7wKQyuUvlNo
         B/3+KAfKA3ak8QedYylFb/92sRz+Kva9dUubbHFBuBj8vDusqzxL2eMVvtNc2fHdbAW5
         zzllmGG7k84rqQMveepNeveKUC/2c/78fdHmuPc19ABj6qU+640kXDHmppTrUbgXzrBr
         oA2EweyTfxYkZQ6wMtfRBGQdGWfLLnzS5snJC8Rv2fozNkJUnyr+X7p6v2lZiMr/peSL
         tU7g==
X-Forwarded-Encrypted: i=1; AL+hErH11sksboCojKFU9TRwU4T33/RanhuPb5LGyTXIX5DqlF5wGmynYZmYvveDV8p8nbabwnRciAiQlto=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvKUswQuHn0S7YamRc3iEnTQtrtzV/R2XrjUzCUNL5rtfeXq8q
	3w2nXBIjH6s0ynxydsXYk+aasKO8KKPnnt12Wu0rEbEsThNLnBDKBfk=
X-Gm-Gg: AZFdTZcjMeG9BARYoKeyRYMreHjYsFJq1hZDCHBjBnQgLzrFnFvQPy/mUHf/ASWf9lC
	3ISHO8ITK2Rmr3jUbAnSr6VnIre/p2qedQLunoKal2wCL2NM5ATJyHtp+YA6aEYPSakPOjfX0Qb
	Mxl3SkIAvm9Lxty6krnk9YEO4S5cBMpgq9r5aLHXfdmswnLCEqm2q+qIYWWfK6U7CIB1/moklIA
	2Po1/wXELwR+hm0q+HDUDQcRM2cvrC7BXChQdA9LWLSAGM3L25U79UOowu8/8JEVswyJ6om3ffT
	5kh9GeVtrI1dtkHZq5rawBH6G73uDHWPYgO6Dt8+4sUTQVd/61TMjlebVjjDKhauiB5+V1/62cc
	3cdx7mhnX9GVJQoDX5snZP8qTyMJTXOzlaEETZ3uuxcjKI7hUFxlyvefQBwSZ3ng59LNwhSUoMp
	BuTSuutj3Qz2canSVNuUcXkVKXL4s1ssX6QLYAINfr7cHRfPqE/UutNGFAwW19utK/JgBZ6M9Gv
	BjJLl9Kt2z2jxcKl6ZOI2AdI7zBEBHUsNmzXYSmXKyPQcUArL/vLHiuIQTI8UtOU424LnA4srso
	1Al2/hcqkbbggyS3aBYHn0oX8Ww0PRAXpuBzPZ5rDsxcRzJEJKasA7kU/P7JuagWAe5vcdk=
X-Received: by 2002:a05:6000:1ac9:b0:4e3:4950:313 with SMTP id ffacd0b85a97d-4e349500579mr8722939f8f.31.1797036277450;
        Fri, 11 Dec 2026 16:44:37 -0800 (PST)
Received: from gm-5411 ([193.207.133.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7ab52sm9159988f8f.28.2026.12.11.16.44.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:44:36 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Qii Wang <qii.wang@mediatek.com>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>,
	=?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>,
	linux-renesas-soc@vger.kernel.org
Subject: [PATCH 1/4] i2c: sh_mobile: clean up DMA before releasing bounce buffer
Date: Sat, 12 Dec 2026 01:44:13 +0100
Message-ID: <20261212004418.25588-2-gianfranco.mariotti94@gmail.com>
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

When wait_event_timeout() returns in sh_mobile_xfer() before DMA has
completed (either on timeout or an early ICSR_TACK wakeup),
i2c_put_dma_safe_msg_buf() frees the bounce buffer while it is still
mapped and submitted to the DMA engine. Subsequent DMA activity or
SWIOTLB unmap bounce-back in sh_mobile_i2c_cleanup_dma() then writes
into the already-freed slab object, corrupting the SLUB freelist; if
wait_event_timeout() returned with time_left > 0 on ICSR_TACK, DMA
cleanup was skipped altogether.

Move the pd->dma_direction != DMA_NONE check and
sh_mobile_i2c_cleanup_dma(pd, true) call before
i2c_put_dma_safe_msg_buf() so DMA is terminated and unmapped before the
bounce buffer is released.

Fixes: cebc07d84ad7 ("i2c: sh_mobile: fix leak when using DMA bounce buffer")
Cc: stable@vger.kernel.org
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/i2c/busses/i2c-sh_mobile.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/i2c/busses/i2c-sh_mobile.c b/drivers/i2c/busses/i2c-sh_mobile.c
index 1aefa1bb54ce0..c294a7d1dfec3 100644
--- a/drivers/i2c/busses/i2c-sh_mobile.c
+++ b/drivers/i2c/busses/i2c-sh_mobile.c
@@ -683,15 +683,15 @@ static int sh_mobile_xfer(struct sh_mobile_i2c_data *pd,
 					pd->sr & (ICSR_TACK | SW_DONE),
 					pd->adap.timeout);
 
+			if (pd->dma_direction != DMA_NONE)
+				sh_mobile_i2c_cleanup_dma(pd, true);
+
 			/* 'stop_after_dma' tells if DMA xfer was complete */
 			i2c_put_dma_safe_msg_buf(pd->dma_buf, pd->msg,
 						 pd->stop_after_dma);
 		}
 
 		if (!time_left) {
-			if (pd->dma_direction != DMA_NONE)
-				sh_mobile_i2c_cleanup_dma(pd, true);
-
 			err = -ETIMEDOUT;
 			break;
 		}

base-commit: 909ef7a9a30fa139e69e555e3606680f5cca7726
-- 
2.25.1

