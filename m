Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798126484;
	b=x+aD+WhgZ6cRxVK5h5fajzRKB0TwanOavgzhiTnwjrlwun+JY+8P9ND+n1TiOErW2mHg
	 5anOAZpV0WGsL/xWD+PATeFkTq4/R2UdmvgKSIQ9a1HPLKXvE0gx3zhQbWmV+R5eN31bD
	 f2TM88Tx/INhEaJ3oNkTGbFhS6kbzyI4Ofs6lkyZOprFpx+8FqW+JFQwgNaojuUWNCvsQ
	 ysL9fghPxM/BWV3eOjsUfj+32eBZEZt4Y36KqrfH2EZpj+MhLq26PyNIXBxW3iAZsZKJm
	 Fo+5weVWWPJ4ihCiitiAtAXTvyLl8joCo3ZIHOjIBYyHpXfQZTnDCyfgBxHVfiHntJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798126484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VHjUG8vePaWhaLYIzeWJeaH9kHwQcjMURX/L0gU2WZQ=;
	b=LwvFmsZNybFpAV5EayMr6g7oowHpMw4fLGp465oLT6T5zrJqZr4Ylm8994NMxF6tcEaC
	 BmqgKzjStoxuVV55zWLo4r0MGGfed1g4Loq5yj9NGNImBAm7p2yuTZ/R0ZdKfXfNNuFWo
	 5tB0BzI0ULi82JrbHygYsR+OnMSXfmzbVGxKiw4riw5/N4ivdJYyDvRTkqy+SmpQ53YZT
	 YOEBqSAJlhn/KPlmicrZ7BgvGOva99yw15CtvxoDxypexOLk7q6rzJkt7CTzhFgbigZKj
	 aUsonziG5OpaXgyPxwha5C1+RgzSkWYwNyDGN44wCEa/1wG7Q3ZLVanwxOyVuCfWJPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cjDyTlVW;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD25E606A33C
	for <linux-i2c@vger.kernel.org>; Thu, 24 Dec 2026 15:34:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD25E606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cjDyTlVW
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4f13ac1b76bso1248205f8f.1
        for <linux-i2c@vger.kernel.org>; Thu, 24 Dec 2026 07:34:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798126482; x=1798731282; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VHjUG8vePaWhaLYIzeWJeaH9kHwQcjMURX/L0gU2WZQ=;
        b=cjDyTlVW+fYaCRz46/8rpAofYI3LPm/cBeKEfbIvI/bysMkD9bcaEyyM90QUwefJv9
         7rcy7pi6Xrq7t2ClFOckl5UrujgZN1OxQagbBAQQadx/xoXrseMQpeOu/0Zssy7HEgKX
         LR/eugCck7TUGWqE0la8duxBllH9oQAfJFD3SVpQ2mMsjp0LTHP6aJfu6VZcJVOb4shG
         7HAf8Jlu+mDcsSr7ECJwWfY/YPSOlGzvjQrg3jVElMedKUtMOlAON69xWUYD5hIu6E3I
         hV8ck05NpKXhqnCb2mP8Ua01LbX59iWfrit487oyJZn/hWfP1guqv5Dxz1c7z96YR5sP
         ZMYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798126482; x=1798731282;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VHjUG8vePaWhaLYIzeWJeaH9kHwQcjMURX/L0gU2WZQ=;
        b=2R2EHLSHaUrZKknJ4SUCFHGL6U2D/zPK/M9mb0rs68h+J+Z36Nq/AN1W+4OjUqi2Hb
         WZ8bdU3l/Zxt9wLJkKi0SFBXbWqhM/TxYv+2U9dcmsmpwZumG7ndv2zThfdWvpXmfZyk
         oQok0ZMfZU1f+azlhIT0bFiG2ma5Mg1Ev1aeC4KM44NzLtmEyKw2W7480obcwVYw+23c
         6+Uur4GOWwPhg+5hfkcJ7CC1ZhzeGwOL1h3dfwa5eNDGKS42kCod+qq+EeqRjl8KtARU
         NBAKHaLVdUAh6gq/lp25JSHB/WEF0bgsCJfzMQNkUkA+GEQ4p8LPw1QKnMzFMyPpvXWM
         OdJg==
X-Forwarded-Encrypted: i=1; AL+hErGs3xI/6C1NTibLkko21gexhisovWPt606OpHs0L5JkryyAYj9hRf0SFzwAbi920LubeVwOY0EhVaQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFU1E9Bdtqkc+6j8pilwC7L6Cn4scJG8jBVZHnj+zW5YnrHLhwO
	3OfYE+KQ4L9LOej7rDEOlU4H3iPw1b4KHnzq2V8W11t2nlLP/SegaZcG
X-Gm-Gg: AZFdTZfwPHm/FM3TmTh9cUDq19k8yHstnw6pmn9+YEYhzgkSi8LQY08SE6oqG0/T4Si
	INob+w7PmNIAwPTcOr9nsKl3rMvJDz/KT9h74CjQwq3GtQeB+f41vRjnP2IhMcTpao78JnofghI
	TseiF7Um4WSRY/5tWU1snWzqh0qLzZFRE3eJXC2amGiRTtpwfWjWJwdXO64KQcNBEszLyU3gz+k
	sdpdeJMcNf1OtHSDDlAyhlOtEBgdr8bU9HPBM2/QWnDe5v5U19ikfCnrdzO2U1X46g2KYf7gMQJ
	nlyGZ2OuvwhMfUtI/jwQy4rflYpug2AwegikQkkWt9K/3tL94bsFSQdamxi5vQJHVeMGth9Vwla
	fZNowepk1xxUvrij6936OIU+bDb+xos/iQy/Of3pbp7uWJfsi0rPw3a02ITuqqbwSSxniE7hPGk
	28xizubAV6aN/5qCrzJVLM4cRksDWr9DGA0j+jp11eygkY3/CrH8zjWAQ7d0YTk0WoIzj5e9q+R
	jm5ImmZKcTTsAz86vwfv0nrULh/a74hzrAzJhPYwXt+dv2EGVw78aWKtAPt/oCjbREs+h0Xce+r
	C0JXZbaA0KaIGqw6pxjX0l5WNPstM9SRNMhki6dMiGWoTIzs48JPz6APKI17m+3TkJ5LSs0NafC
	3RA==
X-Received: by 2002:a5d:5f46:0:b0:4ef:9d48:116b with SMTP id ffacd0b85a97d-4f00dbfa426mr16841225f8f.51.1798126482320;
        Thu, 24 Dec 2026 07:34:42 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm29877944f8f.37.2026.12.24.07.34.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:34:41 -0800 (PST)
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
Subject: Re: [PATCH v5 2/2] i2c: imx: return -ENXIO at once when a DMA write is not acknowledged
Date: Thu, 24 Dec 2026 16:34:37 +0100
Message-ID: <20261224153438.320788-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <sashiko-outbox-271258@kernel.org>
References: <20261215182952.2883404-1-mehmet.fide@gmail.com> <20261215182952.2883404-3-mehmet.fide@gmail.com> <sashiko-outbox-271258@kernel.org>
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

> Does returning -ENXIO directly from the polling loop leave the NACK interrupt
> (I2SR_IIF) pending while entering i2c_imx_stop()?

Yes. In v6 i2c_imx_stop() clears it under the handler's lock, in the same
step as I2CR_MSTA.

> Can this read of i2c_imx->i2csr race with i2c_imx_master_isr()?

v6 reads it under the lock.

Mehmet
