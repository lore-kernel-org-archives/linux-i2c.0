Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679360;
	b=WC8pecbe+/F2xYYE9EpuCCBfcsUhK4/FfRzBKltQqFY+JrFNTZL0YpDrK0q5ECSBeYVC
	 TxfxWkVKJ/r8NWpIpfdL76UDftqpA6znEK0aqxFhmBfezQ6Vkj3pkBHefGvfieNn9EtxL
	 g7S44I8rv1DFXFMgPpvXAxAJvS6yz8pFRcm5Wm5PbgQEOdfRJI5xJug3WED8oH83zBFRw
	 ZgfnIE6gg9LZ+FDjcFXZlEEBzQGolWPlFf20bfoeMxrDCAJdwx73dYUFmCuE3QIVA64xN
	 uzdkLyllvOiZE/sNGovJrTvX8stfNkPn2aLz15v5Qv8H/je6c3LpU1wMqYTkbtpg+Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0E0HVJSHnqfiG54AM1UyLcMbwd3j4dJ3yFjOZ5d9U/0=;
	b=mZABzZygaOSwiUKO4BItU/vluk0VfeV8DsPM0fGWjTc51j1+3YDm/b2rTxyMr0/+L974
	 +ahscJXPgS/p3UPo9TkbgC1ZFNsRI6ki3tlum+IxtateL/kHeBllltDJLorAMFsZIHzuE
	 m5/96bpSPmafrZjJDPTD7tjkyxYqabtf0TWe+GwZgDo2iKwJnOAI62mY64iByMcnQIqKO
	 D4qbEPxk7oa9+kua/la9dWL/ezsFbFQFjoIThM+2Cpi4JaERZpJREJjYZFZ2yZ+HSxbPK
	 oVf1M8CiMTgQDBjpqRwSO5BMViDdfC1QywQG4kVB2tLIYspYlIL879vSchyyl9a6U1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gLHQbTV4;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E647606A33F
	for <linux-i2c@vger.kernel.org>; Mon,  7 Dec 2026 21:36:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E647606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gLHQbTV4
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so3227222f8f.1
        for <linux-i2c@vger.kernel.org>; Mon, 07 Dec 2026 13:36:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796679359; x=1797284159; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0E0HVJSHnqfiG54AM1UyLcMbwd3j4dJ3yFjOZ5d9U/0=;
        b=gLHQbTV48/2EfQQlExrj60z7EOX2ILiq1Jzc3TVaSsPSP8yzeuuTPA1RLNBn94I+22
         6NrfU1K0w4udOHECK4NPY4ZxHIatnl3yoSVmYucPkmrqgXSDlS+XZyOy/AHzzimQqsLb
         SHX/2qPtZ1+72QBSqyJB/QzbId2Z6GFm/woOBmXkQGfWWyChze5M4pW6xkHDsnqNJ5Qi
         bi/HRym3J+UM2vQfL9cZa8qMhyO6lCudktmMi1wy24RMOPT6JWPdYyBHt7Zxkd8kXktv
         w/QsdAnONHpfDG6JdBrmPZJGOu0bxBY/RcltLL6x3xKb4Fcz6kLb+uLvws9CZ95Gf49D
         2h1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679359; x=1797284159;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0E0HVJSHnqfiG54AM1UyLcMbwd3j4dJ3yFjOZ5d9U/0=;
        b=EWTTeQpglBLvs1p9od+4guOnBAxUTbSenCxXUzex8ZWw0go+hhljLYj+TSX3E8BWgr
         aB2GnX+BGIcvnGsKCK5R0LzNFYSExOddnyhBNJ+iUs3E2PqZf1URUfPTJhWDIhv8a23v
         0yYfPfE7BKvqFGH52wnOLIdJ4F8OdhErxvVAQEbf2BhwEHvXK+rRYDMhVMZlctERqtke
         uCz0a4TomemSr45RipcEO00d0SqKQWzDLCyytPRN0woJDHtgHuT15p0cdIoIuEhGBBeN
         llIbR7ZtBA+GUzRSbx8bhg0wEN/ssFyxWQF8g6J7g5IHyw8vKZ5oVbXB/kSgjMyprTzi
         A8QQ==
X-Forwarded-Encrypted: i=1; AL+hErH013huK1TsrdeYiOOxLi6iyB0y0qkum4pWxx54dxGEJoZdi4MGhtN76eCjmux+POUoQWK8heNUR30=@vger.kernel.org
X-Gm-Message-State: APuU4Z/YXElc/jZuRaqeTVBcV31jD7qSluh98aZmpoax4hvaeJMoqMQe
	y4oXIsfj3nN6yxgL95reb/8+wtzipoULEoLP9TSVNjh7pO9/lOX/naxh
X-Gm-Gg: AZFdTZf03XhQX+8GRp54Na63ki3mE8xghNEAjlzAj3u/h4XiT7b1Hcv4NtR2kZoPJIL
	eFUAGacn8Y+DPujdM9qsPmY0cPtI4/UywMuCYRak+3CyDovV0PKwv49uvnwYH8EI3TCCC+4gvw2
	r4K17ndQOh2jfkI+hnkJ8YXzQI3qcQUMbfaBF34pC7xoodc4pRgPff4tzOFjSMRbiymqToMrKlZ
	k8HWg0O98606/81YFiUvVjA4OrjmB64y5mzDDjC7RCvviORN+vctaUF8YVjcBFDphTPZT51/AVL
	xM3U/GlETWrI84+4OF8JMU8teYvl0I3jdcWwou2Eb4zxb902HUv/HIRpNyvMoxTQf5AvkLyMYaW
	cy1MxNE317OR1KyUjlItT4hTI+CjAjEhaRV5j5NYZynyBVOmpxJII6bXxUPmaO1xiW6y47lYXwR
	dJr6OvfqjePwgUtv9JzVVuDJWr2E6HWqcBBjFDjxU8E6GzOgA9oLe3o7o121WPRh137v3hcVYfZ
	0TIeG3cmXImJzH3fVsxEo5D7hjHJXPxWclKO0d3HKQoiPh7+tSiotncm3qb2gFagV7BhYtpjVSV
	Go9xr5eAsW5y+5DTr9BXsvCRp0o3zwAKO6c=
X-Received: by 2002:a05:600c:310b:b0:4bb:e992:1dd7 with SMTP id 5b1f17b1804b1-4bbeb8cf9d5mr249046205e9.14.1796679358543;
        Mon, 07 Dec 2026 13:35:58 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc078a19d7sm4265805e9.0.2026.12.07.13.35.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:35:58 -0800 (PST)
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
Subject: Re: [PATCH v3 4/4] i2c: imx: return -ENXIO at once when a DMA write is not acknowledged
Date: Mon,  7 Dec 2026 22:35:56 +0100
Message-ID: <20261207213556.1093041-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <sashiko-outbox-254925@kernel.org>
References: <20261207172344.3616028-1-mehmet.fide@gmail.com> <20261207172344.3616028-5-mehmet.fide@gmail.com> <sashiko-outbox-254925@kernel.org>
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

> Can this complete() fire after a transfer has already ended and wake the
> next DMA transfer prematurely, unmapping an active DMA buffer?

Yes, with a threaded IRQ preempted after the store. v4 completes only
when the I2CR value the ISR read has I2CR_DMAEN set.

> Does returning -ENXIO directly from the polling loop leave the NACK
> interrupt pending and unsynchronized with i2c_imx_stop()?

Every error return of the DMA paths reaches i2c_imx_stop() that way, the
-ETIMEDOUT one too; the missing IRQ synchronization is older than this
patch.

Mehmet
