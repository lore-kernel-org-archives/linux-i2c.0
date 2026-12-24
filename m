Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798126483;
	b=a5Gkuru2s2+bDhj83/ypTTOsiGxC+Dp+0JeyQH/N+Z8QDqDZKoJBa3D1sYGVhJgBPxRb
	 SodmGLNo+YPhsbThSroiGBhR0+BGRFk0ERNaEJ6nJZRd4O5h23bTgsFW8AJCLtFAWEWdX
	 OdwkHFKcu93CMrQFX0zP6rHlOVWPDmofnjnlAf0l8O+88ERatFpFNBmZttmIVssppFnZN
	 JogDrJNtw76U/GKytTFo9QM6bm5tLVmn5ivmNFGRAWf9MRjjWqcTvM4T0YonCOK1SdxtG
	 HLadJHlL/ZMr77YnInOWr85XvSLUtuNjWTkdqfSYgMDO6L8QDZiIKFyaIxcRa68L+Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798126483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VskIClnsDv8HYJ9cURqLUYUdmcypBpWfZoxEJnpVIkc=;
	b=OfmodIijqZqbB5c0XbgFQXqdXHQI+3SRmbPDbxpeIS5R+4zzNQlTb7kARxx/QlObt/Lo
	 KBr+iQ8q4CeZPQVmYo5fhTfvO84pI9OY0wzuO2IktNTYU+deQG1zxzOqUZEtZ7Jwi66++
	 aSUsfIRFEqh6uXmlIdjJUdjnKoZR5StRjygi+k8OhGSRrAaSaMc1CPkP7MC8UWWRL2LVk
	 3Nn9mMIp7K3t8Wa6K9mSbUyczbzh0VC/b8Wr6YxNXJY7PX7mcW98bSuwRJuwKzfalkLQ2
	 meXWL6i92gTeamUH1+JrQwekSMImk9HyiqMu8/KvcSu/k9vqqUohYhU4fY93ccqA1mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jp07pAq6;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CCEC606A31A
	for <linux-i2c@vger.kernel.org>; Thu, 24 Dec 2026 15:34:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CCEC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jp07pAq6
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso1902758f8f.3
        for <linux-i2c@vger.kernel.org>; Thu, 24 Dec 2026 07:34:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798126481; x=1798731281; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VskIClnsDv8HYJ9cURqLUYUdmcypBpWfZoxEJnpVIkc=;
        b=Jp07pAq64O7uzrb/7SIHu1AwE8IDEZL2XJ7WGtS9pufJKO87SgTGnZ1M154jyEoK5U
         UU9av9MwhtWuKhWmuf9Uk31vFgs6RLMSoJFtI2zDOGqKMUHEK3w8c/D3caSBBoFYuRnh
         WwKV3IU8/IVyA0Q/4fTjqkg69DndO9LugPd9Ld7mPfFwFn4oZJx7IpKBJQECrGQ1MSVp
         rncFLyt3RgFvVnonU239g6UT+brKxY0YWdvA3MToE7z6PavExRI8+uBR3z5VjxLia2uv
         yRElmwbuMFLAfXgta+EYm7Jtl9PQAM/vkemU0m49mWa7coYjhlO+Z+cjb8hEvmOhDLVY
         pTpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798126481; x=1798731281;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VskIClnsDv8HYJ9cURqLUYUdmcypBpWfZoxEJnpVIkc=;
        b=FQ4Qz3Mzs7dDYsB95mZLOtQUVvols9eo9JqwCfk9q9uAC39+GJPc2XAUCHSX6snsvG
         51T6ue7f062PVNlYHNQaKPuEHHTFpeIAgOamtPUyDKrZPfijaZEmpwh/XmjnCIOzb9Do
         TSmtFEsZ+y8c/iO9zRUvbUrwBf5M/BWd8P200lnLDn4cbbLWQ8FIyelTS88iHCBZoBT3
         BF8O0azPubL87CEnKBabnUHCJrk9TKzkylfRxEqqA/qi+D+9tUdlKPZnFmQnOmKUzNXX
         z5OWP5++3IMHb0uKt5XC8Un4LHZkyxaBMgTT3odBO75d5d+liD7liICwD3OP8t2UZoIV
         Ml5w==
X-Forwarded-Encrypted: i=1; AL+hErFY/fuW3zsU9b0qN9lRQo9ta/MYAdCkpsLam/6jmprqrFHR5i0Ez0hyVQ8ifcQgtl5K2HkUdHuREag=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVfqArN4Qmh2umcFsPq0PGGrYLh0sjU3koe6KytzMl0+U6usI7
	S7jDVqI64o1Z0h3hUdGcn8CcB29PvQgzRskAgr2zKJVIUryD0DWB+ZmN
X-Gm-Gg: AZFdTZcFgXrUb8WTFd3xiEf8W1P0JB9WgBtQ7j+Q4zQ0xY/PcK7M023XKU2o2QrIQmA
	B3xoG0S6khP1XoOvyh0J46ZlqExVZXh9prMDLejPmq07GuLl9fSOz8z/+j52UmIMq38B8OTR7K6
	qMYkmqjsa4xAXWdM/sfuG66hjMGCJdVXmCfEcYoiD4Eo0a/oXl/P6r12Ca/6BKepMrXyeKfXzoK
	lq2FdWFqsMF8VBzYhVGKm4f3Y81HiuVCRcHlq0MM0g0/rlgHn1f7Epf80mY0Atqk7meEi7AJJHm
	LnG4FQoJ0N6Ni8TmmlmiJVI3Jn1Ys1YZdk52gl93NLv11fJ6gWyl3sKutgj7HGRFEnFNPZPz52w
	XT9ZB/ao9vwQBjs3Har8qjlJ2aPODR1cvw5k6yWSC+eNjHPk2uxIMk65g6TZLQnIoxg7w+UGCua
	iOdxL8nZ/QUnS9/Y/a5CA8aHJo3b2uaKs+wJeUgZsUERQ7Y87Fu4bUnd0vemcApdPfGDyx4ICRJ
	Cgj00gFIpRiGEjjOIMHN1rH0OobzNEsMY4Qn/4LPehA3UEEo/Upu2Xo0uN3YOIbWzYziM9WV1Lm
	UXBKonnS6X4ww/dW6La0rhQNB+yWhk4JDf23uAzHIpBbxq4iZmPCNW1y
X-Received: by 2002:a5d:5f4d:0:b0:4ec:1f58:3286 with SMTP id ffacd0b85a97d-4effbcc109bmr17604128f8f.24.1798126481338;
        Thu, 24 Dec 2026 07:34:41 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm29877944f8f.37.2026.12.24.07.34.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:34:39 -0800 (PST)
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
Subject: Re: [PATCH v5 1/2] i2c: imx: wait for the interrupt handler when a transfer stops
Date: Thu, 24 Dec 2026 16:34:36 +0100
Message-ID: <20261224153438.320788-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <sashiko-outbox-271251@kernel.org>
References: <20261215182952.2883404-1-mehmet.fide@gmail.com> <20261215182952.2883404-2-mehmet.fide@gmail.com> <sashiko-outbox-271251@kernel.org>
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

> Can calling synchronize_irq() unconditionally in i2c_imx_stop() stall
> sibling controllers that share the same IRQ line?

Yes. v6 drops synchronize_irq(): the handler runs under slave_lock and
i2c_imx_stop() ends the transfer under that lock.

> Does synchronize_irq() need an MMIO readback of IMX_I2C_I2CR first to
> flush the posted write?

Gone with the call.

Mehmet
