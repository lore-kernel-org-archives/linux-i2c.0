Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796425487;
	b=Z8xFohoG3U5ftTYfiUGOb0r4CSwYG4nWgiT7bke+vf0dCTa5ZeP1VCiDbuZuDgC2YhHy
	 9vliYzX4iEAdAlQ6/CdXxPniSMHMUZhpqEBjINBHGWCQh/wLzNpHHyrLS1ebJbZYsTKE/
	 Q5eJWHIdY7BjiY8Zr90OemQ4ThZrCeHip/VT7tntTxvYJTuSY0xstW8wJhf18NK0mz40h
	 Z1Gfr74POwEC7dU+O5MzgJ0tOowcoeqo3XfpeNMyx3x/s8WuJpv3XSHhtxkjEH8QybsSl
	 hEzEqKexWAVSfUHbOLjiPkNYwvD1PLic4dY4Q+K54pDufFp19f4iM6Vvt9vwNPqZx2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796425487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tmSnG7JNHDDrSXkklRZWdpioC/KwRtizRt022vPA/MQ=;
	b=y5SQomJYADEWdCpFDvBnZWrECu7Mj6XFSONd0NYISAj3JMrlowxr34Jpg3eUqt8wXjOf
	 zMr5HLHU9DiRIbiNvWBL3AkxGR+133N0yPxfGZES5CT6cLrbbSbCjJuFH3lnZCMHfc3sp
	 DTV3MSzm6ELh/htd+IPi+ZRE9HFlZvhrYvlk5lgUIw84LPRxvZeL0/Fp3AJVNqPW/qEBM
	 +WDu1oPF3G12KpSjdbNQ3jp1cJChvQwMYUszl2g3761ivQWqexIhmlRP39/hxsEX2WzF0
	 mIRAeFBPm1aV4WYftpuMYayyu4P8NR9O3u/bj0KL1lmb1NSrdEgFoNCEB0JCzkWPV8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pNLw3SHB;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1D03606A32F
	for <linux-i2c@vger.kernel.org>; Fri,  4 Dec 2026 23:04:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1D03606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pNLw3SHB
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso8419585e9.0
        for <linux-i2c@vger.kernel.org>; Fri, 04 Dec 2026 15:04:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796425485; x=1797030285; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tmSnG7JNHDDrSXkklRZWdpioC/KwRtizRt022vPA/MQ=;
        b=pNLw3SHB+Zcd0Hl3cPGM0IRwG1nlZfsb49U5U+b8ELFhhxJSCP5O7lOLDTahciBZJN
         mA0uU16Ow4YPEAUDA3UiJTgxJD1WH27uI9o6S152VICUSc7hzthJsBJZd8MR+tkwqH3y
         bMLgjuO0NcGoTRWAllgzHm4SWXjgEwEo37jk2o53rVLZ0HT9Ng3vCq6uJ43VGjCI4n3P
         iTRNILGfmPARtozEgfLXkztHLLLdOPyAHc+AxCX4k7d2/01v/sEFDnUXPXGmPzl2Ykkj
         hMteUBZCIpgO6NHwao60aRLtYR2xgxW9FDT71GQCcr0N0Me1TLRfM9PJRHTKS+iNKeah
         soWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796425485; x=1797030285;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tmSnG7JNHDDrSXkklRZWdpioC/KwRtizRt022vPA/MQ=;
        b=TSu4q4/SAfwSMGBOVZ0+Ktepn0dPQU9JL8VyR1k8dFC1CwlTnQmwhTDeOt3KfYjTdr
         V+LrElDo8+lBQo45HWk6hbxXB3UMSfwCcIBBn/By6m8ukEWfP4S3WIfh0Ufl8F6iH9tC
         phl4BOpicnBD8mIr6bPZInPlU1t4HR7Bx08/1/tdNqAukyxn1UpJHI9MGg1fSW6EK3fy
         eqHqqWsVVz98T7iv7OemVEDeLELleTSlBYoZYbn4J9vTB6myLzSqAj9XkN/hgXIHEA5i
         jblKpc3MuxoVgnEfBI63VInNXgR/auH5u0S9vRnq8sa4KI6woysy6wkMcIJdif6Of0sS
         Lz6w==
X-Forwarded-Encrypted: i=1; AL+hErFv0J7Q1KKoJXwo+mxZOd6DOqOigKMNQ1JSLDd6vEh8aZY36t+GbC3VrQeEWV0GVgMj6IynaZQY1Ag=@vger.kernel.org
X-Gm-Message-State: APuU4Z/+XYgvQ9N3ZDvY8S3sixrbfxed1ErhcUuC722Im4cziKeMACyk
	I7T0SKZbnbAGV11jOzkNhf/+CGmr1BiLtcOUtHKYpfrljXqRDAwIGkxZPf7y9Uyn
X-Gm-Gg: AZFdTZd79Ys5uFI6da6GVZRCJgPp3bf/AdggFFULJ4Oj/YmbYSpgCT9rBdQ8ldY1Aam
	RuOIV5wCIch3OG74zn23oYoZmIKq5lTr99621ibXzq4ONPDxBExmO1AkR4ncvCibw+1QDcjHkFo
	2NUt1z5IrGBFVJsE1ggKg3ZhYn3vtbgJN6Ws5+MiVW4SIC0f1TCIIJZ/bkvlc+eqwebro22FKjn
	NAFHjeQYxeL+SqnUqIUkZzDQPJJaO+Lgf3VUN5FobDRYkX6CKJn+etEFXNJXXpuzbgqnwmZnLK/
	m6ZDoCWybS1jADxlwMlUY1pkUwpowYYpeXLIbyrgtSez1XTPqZTyQR+pRNYuAHa6/WgCVH/2csx
	YZtjN0yZ3uYOgPowXXENgIGrEBYIPC87QEVJXWb3tHr7FunIw3OsxRocWAaOn1IdReZntANoL9J
	ETv0H3r3yUUmKHOyiSX3lunqSJBrWz/jJr7ZTVf6i6weDaR0DJrppxBtxbhqkX6al8Ugk6yDkbn
	FbtHsiFKbzqvFOR1RYOfQTHvih0aI6c5i2RVJVsz2utaOVRsZaocTCYc8h9hL0ypBuioqRsB0Eb
	G8PSLSkvlmtldRL9PsSdK9cnD+cmgq7j30A=
X-Received: by 2002:a05:600c:354f:b0:4a1:f377:5c68 with SMTP id 5b1f17b1804b1-4bbeb8d0d7fmr63828695e9.34.1796425485014;
        Fri, 04 Dec 2026 15:04:45 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25ce51sm85355575e9.5.2026.12.04.15.04.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 15:04:44 -0800 (PST)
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
Subject: Re: [PATCH v2 0/3] i2c: imx: fixes for a DMA write that is not acknowledged
Date: Sat,  5 Dec 2026 00:04:38 +0100
Message-ID: <20261204230439.3287121-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261119134225.265242-1-mehmet.fide@gmail.com>
References: 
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

Hi Andi, Oleksij,

Gentle ping on this series. It still applies to current mainline and
i2c/i2c-next.

Frank, would you have time to review it?

Thanks,
Mehmet
