Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753441;
	b=VJvlOczAA6oEXvkncSHQjVB/0hYFWNSAbAHBkTcE7dN5TyIgz0ecfC8AeGJ9lVaHidUJ
	 cLVcjrtUim/EDZpuhanD8uibjYvCpvro33zhVs274vrbXpiqHbad3svbn9AgpjClbHiM2
	 dKygruvZXIZP9YhevNZhkKKtmSLDMrKd6kSvdHaIzeIdZvm+P16xLF9wtR0sdxXdcLevP
	 7Cdu7bnldo2GYD+0d1+mydIS+mSfQmOesAC4yR5iAfLIH297NPhqlC3gIVJbkMgAjfLwb
	 1Y7klBon25HdyPoWvYkULo9wg6OxNA7/mO8K/MN/Gtp0NlkE+mXO/opaBC6bbqCJsyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NXxas2puShyRC5cLcNXs1HhblJuFeee3PLdc0KlOwME=;
	b=XnKQKmLWxx4nBisZqMq4ek5Bxmi+W0HK+32UYrmC9fjHSswB1zoOlqWGdfzP6HSg2Emk
	 GahLjqk3AI/B+dMK4bZd6GduijZfBLOOeb+PfSDL92uBNtLH5l5mIo7POejgBmow7R7bi
	 pVq7XfyrL3saIfFx5rHg8vSUXdBLPctLBLP5Tk1pe/A9Es8+zAc7RKbYJ3cBgm/V3tjRE
	 1xwEPv46Ovk4u/jqGyjHcv7AvJFvcxiG1eEIGffcUUw50sodYzFP9LCbj/ICkaFPdq8ja
	 r4+pspr/RAv9V1aJ0luEYF6Z9O5eMfdrxNi3CRnF6rR9hJoXyRHaUS4C9GCg8f7An2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RTCMNCNV;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2865606A31D
	for <linux-i2c@vger.kernel.org>; Tue,  8 Dec 2026 18:10:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2865606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RTCMNCNV
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso28385e9.3
        for <linux-i2c@vger.kernel.org>; Tue, 08 Dec 2026 10:10:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796753439; x=1797358239; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NXxas2puShyRC5cLcNXs1HhblJuFeee3PLdc0KlOwME=;
        b=RTCMNCNVlnCUBttzZnyRwxOehO2/vC0uUHptrWZ5hTMkl/j+7lpDmhb58CrLxQNcbG
         hI9D4WqZNnhnrT6d2xJtCJQcoqo6pdIntZRzHqpycNwhbKwgFT4ok9yXzsg17yVj7038
         tYym1C23oApYFWIquh7mQN+dSpf7NwOQ3bX6QqhrstEnwtuyLdNs5QYs/OePoK14BbSl
         Px2nAkqZ1fdSqeE9BGm5ngHy2DK4BHH0CUNLJGZFHMNzXtElVZG4yNQZ0lfYPcgrOpqO
         XRd00j4LOvvCQ/eKj8xgebLHF0fg6Gi2BF0ZiHamho/1imq+7LyvDB1K1zMeptfVsZ1r
         fgNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796753439; x=1797358239;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NXxas2puShyRC5cLcNXs1HhblJuFeee3PLdc0KlOwME=;
        b=YTio5uxOklkYz9r1XlhG2gNUyCXY3PunsKCgDdVPNTYqCrQQXjEyrzvFGsrt0cZ+vF
         92aI39zCmRzw4lcbSMi6OWmCIYkS/zQ6F9A0FWDS5HtoPM2whlbmVubon2gwipFBMeHS
         arzBfCeGMKK77c2sUHW1BDthbVvyC741FH72B8kTt+FBNeW4kVHS1IsUdXSRtq/fvPDQ
         vrhp27YJvtF2/Ti5JZ2tujDHwaRJYqDjj4apJbj5bfkbrDPd2PuskhFYB80YLMUNc2DX
         4dIJrJT1dQaVx2fwd7SJv5aFWKFlJyR2mJhUrmo+Fo0zkUEdw4TnnjvyDTjAUPwAMHtq
         sUjQ==
X-Forwarded-Encrypted: i=1; AL+hErEnv8qtGn5yZ5tbyD56Uw9Afdfx6i/tYLapNexMP/CR2eDNSOkYQEZVJtXAvo/RI/y04MFisQjx+1E=@vger.kernel.org
X-Gm-Message-State: APuU4Z/CBK7y0B9X3XrE8wqbd6zl5bo+D4e3ATW41TLGISJ/nTTwsapa
	JoevyL826Fi75jzYAQZ8+vKELbCOUctyT8/5ObHI/+vPp9ThuvAX0nb5
X-Gm-Gg: AZFdTZcXcs6NA4MisHXck1l661EbixV/ZukR7188uY0VcO997A3629/28LSB8pOtatw
	wZ2pErY5SAV3JnZ2JIfWbsYzqXRsE8uGra6BlhzvyOBrRVqZx3JL1/3A5Lex1nloNcLl/FR1hmn
	pMcRm3iatzPEJB37JVc2c9awPss4TXkRDAah3m1Ii2qWPexgehQQ8Bsll1FCAysugqRjiPl+YSb
	TGQ0HvtVzKWOwVY2s4HPDhNMqEKgcByfffh0UTZ4LiWVT277Rd+gCSYKjUn1Li+pSkprYO6SKSF
	h6HBrYdHaDosPg2N4BQpLyC59gBCfHRmgv+9xuY/qYN1nCax/7CwYMWeVKxbtrBSQLip02IoKtt
	WA4FOi3PqgDiXZgAORQZZxKr1ePybCkZNTWPEvJxNXjH1o53RdEeOWB23GArTDC7DkAXib+fJdh
	7xWK9ErsPKfEnGuyCtYFJjgaVtZ/sN/hNkolDQPuWNkMs46hED64jJYRmERt5bNJlZ7ZPAmNBoc
	jahRd4sTQm+ImqLytza1JYKJiCXdty4k2cUQKYuKqm6ii3TgScvrMKj3hZN6iTy2kBcp6sU0hRr
	Z/2U3UbmpaDRdyEbKJQ/Eas7kf8mxielY/c=
X-Received: by 2002:a05:600c:8116:b0:4bb:e5d9:d50 with SMTP id 5b1f17b1804b1-4bc0ed39842mr2871125e9.27.1796753438878;
        Tue, 08 Dec 2026 10:10:38 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ecb97a8sm2446845e9.12.2026.12.08.10.10.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:10:37 -0800 (PST)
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
Subject: [PATCH v4 0/4] i2c: imx: fixes for a DMA write that is not acknowledged
Date: Tue,  8 Dec 2026 19:10:32 +0100
Message-ID: <20261208181036.1795541-1-mehmet.fide@gmail.com>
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

A DMA write to an address that does not answer leaves the interrupt
status behind (patch 1) and its buffer mapped (patches 2 and 3), and it
fails with -ETIMEDOUT after DMA_TIMEOUT instead of -ENXIO (patch 4).

Tested on a Colibri VF50, also with threadirqs: 500 NACKed DMA writes
all failed with -ENXIO within 25 ms and every following read was right;
without the series 124 of 200 writes timed out and 163 reads failed.

Changes in v4:
- 4/4: end the wait only while I2CR_DMAEN is set (Sashiko)
- 2/4: no Cc stable (Frank)

Changes in v3:
- 2/3 split into 2/4 and 3/4 (Frank)

Changes in v2:
- 2/3: new, unmap the buffer of a terminated transfer (Sashiko)
- 3/3: check the acknowledge of the last DMA byte (Sashiko)

v3: https://lore.kernel.org/linux-i2c/20261207172344.3616028-1-mehmet.fide@gmail.com/
v2: https://lore.kernel.org/linux-i2c/20261119134225.265242-1-mehmet.fide@gmail.com/
v1: https://lore.kernel.org/linux-i2c/20261113073250.1037215-1-mehmet.fide@gmail.com/

Mehmet Fide (4):
  i2c: imx: do not carry the interrupt status over to the next transfer
  i2c: imx: wait for a DMA transfer in one helper
  i2c: imx: unmap the DMA buffer when a transfer is terminated
  i2c: imx: return -ENXIO at once when a DMA write is not acknowledged

 drivers/i2c/busses/i2c-imx.c | 57 +++++++++++++++++++++++-------------
 1 file changed, 37 insertions(+), 20 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.56.0

