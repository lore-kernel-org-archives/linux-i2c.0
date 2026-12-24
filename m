Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798132277;
	b=fUWYFIuctOyKKZGSVJIR/rjk4QyweWrdd5fMfTBeriXzoIWpl6mVFlUEvxixRUpcG22d
	 QCCkyS1usYKr1ZYA9taPnToZBHdl5nYT0wnsW2Pa9hIvI9EY0/lPvYSYCOKlwG1+viQLp
	 Dlg026IzOyfFcTPCMVLbI8C6hZ+lBTA8oi4ko1NbDoWn2yBl5Vhr3bqdxwm1DyjO2PTN/
	 iTBhINel/ogVAhJEdgvrdDg5QYRS/oIqmgZ3nrb4Zn2QL32PRiPav21sl2fWMM5Mr6QAD
	 ZZm/WRZKqw67nLOsfMzUyQiPCsQ2jv4Oz7iy/kYFnN5Ya11ObLJmX3PbYP75fvH1oOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798132277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SQQ3UmocmzX/cDuggRNBI9u6+Vx4imgU+4c3THPUP/s=;
	b=W1k67inLJggam0OREWQ3f6IX3Qtot0pI9pqP71zOx1XX5WgaxBnRNAvun1i671d/Y3OV
	 j7Med9XNIhBOocfgzLnKuJqGbS/smRhy9dCIUCF8mUCNHwBQhp7iPEK0DAs04h5Y4gWwJ
	 7x0lXnI9iAvAjjfH4WXDVwwEfPzQRaS7gbIB1S2MPgbJhlhDJf4Y5HpvyG6p4GUa6oUOE
	 fdLFHryCmwDHPT3I6LP7eBN0K3GJJIt+VZrW71+wbyJU7fO8mvisEVhz6knjtjhVfsA9s
	 gQLhOA5uZQSWLSyepCCJZhd8w8GI1ullVrVGW9hXKAvrodZ8b4mwiiHyxU5bOSUENdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jKd9dyux;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8D01606A322
	for <linux-i2c@vger.kernel.org>; Thu, 24 Dec 2026 17:11:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8D01606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jKd9dyux
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so22037345e9.0
        for <linux-i2c@vger.kernel.org>; Thu, 24 Dec 2026 09:11:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798132275; x=1798737075; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SQQ3UmocmzX/cDuggRNBI9u6+Vx4imgU+4c3THPUP/s=;
        b=jKd9dyuxbZb6SgRHdeOxwtqiZrzLJZZpyPfClbtUL8gVe/GWXlInH+CseA4QNwqyW1
         2hCOSwnuCSn4P1lsDlsL5F1aHUPEYfVuuYwW4t1yqN8E6ypNLMjeM5Ok0p78M9XcewB8
         hLg41kD/O+TVL1dv5NFIuIprine3PrtQS4WWAO8wUyeIX/miIHcRrCK0o8QQ5Js0uhFy
         N8WMgnA2Jd9Stnc9F5VcWlitoLvneYUqFDEqJSrpk0ZucGobdN9+hRdEMuL08+LVt8nv
         f4jbFQCQSTDYDs1vmlmXuxag5bnh2c2maJuyZauEfYdOArnr+TeNANWNO42jw9oOxxDS
         wg7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798132275; x=1798737075;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SQQ3UmocmzX/cDuggRNBI9u6+Vx4imgU+4c3THPUP/s=;
        b=QYK79W01rt17MWhnAG3UOLpp8k/t+3IAGPvM8+vuQJunV/uRU1BzAdCCybQMNoqumo
         Ucm26a7eExIfr2fHyZpVaymWUn67zv3q4l8aYJj4v5Vwj0U6pT9utruu4OtZRoic5jZQ
         zlNO3z5jcQzDGQsZhSRHxVLxfsw/tX6q0Tl2gYoNG6QJ+y82RraG9tS9sTEnVBLQSGYe
         bdUzdRCEhDWtNjhFRRtulK/VUOl8Vm3ANmUxdmY8DXFqwr68rokdp0vOkgxhVuMCRIV0
         8K2DcqpTcckJnMuShpmOd2LjVnn154dy66rHIJ2E+kfr5W/VOdL84wz8TGODmv5kbbZL
         1vbg==
X-Forwarded-Encrypted: i=1; AL+hErH/IWDj+jPb6w/s/n4q1nE9rUzGq+wrUXXS11VxK5sY81pQuybGhLtNZEHC7i9SIExsb2dLNyML+4w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGRI0G8V+nTu52kxQwwp2h0iBE48VrD83A3mj5tU75N2yts5rx
	a3HhCbxoIC11SWid9Wqj08jY6E84km9mhSDyTHBWruQS1Uyo86/K59Hd
X-Gm-Gg: AZFdTZeixgDZodTG2of42qaTUjj4RDS/Bdvho0a/C8L+3WCSlc7rXhLOVQJCy7AUZ1L
	G69d2NLI+XaJKmcpr62nqPambkg3lC7EcjmRcP0KccrWDXU4A3kUxF1BKJxXPflE6fZBBns5d/F
	PXgaFh9xaTcHRtctNGhzFgk3ljz4KoPvWqqmW2ISiikjLN5usmEPVyHYmLZILAj/SnTg3DSvBTG
	s1oNmeHWSzcsGDj8X6dnoW8J9Oss1LVkDTM9QbB5liwf/hh4X9HrnHEsLY9QysKdTU9BbmdIt+4
	hX+DpEWjUOVBKhhwKjf09noVTFIULSv4sJrSIgcAOoVLf3tH7F5UFINKPAhEB18RZclRBvjOJ4v
	uVuwBNx5U+g7u5F3v6QtA2XrYnpi4u7KvBmqLpJ00JjlErQZPDPKS6EIYTv9ERhq4W1wt4h2PR6
	mDx7IF0eLLSm1tazPdX+pOslKeWXSN8O3kA5dRihnuZ/9CU8t+Q5WEDljioAK+YGIfeJx50S4Qq
	LbAhkaSGf/gE51M0hAgTK0Vhawpfu28lEQULH1pJZu1OCHAK/xfvGBrJXX4LsJh6Zm6W9Fxcx3b
	8ySOyRlzirajEix9Z67IkxD4qW2gUvBLTpYoSA9MsCHzboiQl8jTr8CK
X-Received: by 2002:a05:600c:c107:b0:4bb:6687:5394 with SMTP id 5b1f17b1804b1-4bdcf8ba145mr132480835e9.9.1798132274832;
        Thu, 24 Dec 2026 09:11:14 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3635415sm235276675e9.0.2026.12.24.09.11.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 09:11:14 -0800 (PST)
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
Subject: Re: [PATCH v6 1/2] i2c: imx: end a transfer under the lock of the interrupt handler
Date: Thu, 24 Dec 2026 18:11:12 +0100
Message-ID: <20261224171113.426680-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <sashiko-outbox-287491@kernel.org>
References: <20261224153537.321345-1-mehmet.fide@gmail.com> <20261224153537.321345-2-mehmet.fide@gmail.com> <sashiko-outbox-287491@kernel.org>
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

> Can setting i2c_imx->state to IMX_I2C_STATE_DONE here poison i2c_imx->i2csr
> before the first message starts?

Yes. v7 leaves the state idle in i2c_imx_start() and clears I2SR_IIF
before it enables the interrupt.

> Does i2c_imx_end_xfer() actually prevent further interrupts from this
> transfer while I2CR_IIEN remains set?

Only the pending one. I2CR_IIEN has to stay set there: a registered slave
can be addressed as soon as the bus is free. v7 corrects the comment.

Mehmet
