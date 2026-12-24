Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798115408;
	b=MzLokgbmTVXClwZLRaGc0uZK4SDKLKIcK7fY81daaZji3n4Lufw1cGHC/fbSgyb7zPkc
	 6CSbJJFQz+6gi1QEA2dOBejbouV9Th4YRldh5JnVK8jV0hhoP+ZfgaEvFVnRQPk/XR4le
	 Su9XbnXMjO6XqhK1UQKxtWrvIKCDeg81BP7Uie3Dp+flS/QZxVKQWqBznnNTHoero9Mg1
	 k6JEIna+/Ns2NZuPcNO3VEtjwwWSNsz2ZTewMlck/mNUF8lRFfVejaKvqbaAFK1S7jsbH
	 wObTkdCmJAbJNE7YuTch6t5mGxpGvMAncWmOUQxbAVSMHC5sTp+jJFKlaEM1PFzM2ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798115408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Q7M0w/XWtMAX+I57gz9CCihB8N8a6tiUdeMj00EnDHA=;
	b=zC+HEsnwMkVF9kQax//A4E0EB64UrLr9Ks+xXeddbQapcE+MgE7iXP41PrE0NAInYd9j
	 ajOPnbmBcZafk2oCNhF13g1fU7JD84OJu9S15X+eKUVglch/4vf5ncDF50j46AQj5JQro
	 9W+JfYfdsNmjJjkQYtoygwevlTaGXt7thZmfWgh10F7JZ4Iar0J8ATWzAYzVIt9S81u8x
	 9KlT9f+B4Z3MIKZYtn7k80+Bk/9HROGb2eAhq8zS60UF1Z+0/yFXsrEQN/seJjoyuxCH9
	 4bLoAtksV9b/lhOvmnGBrbcJucgmNN56QX3s/GCF7Eqp8RoaGBFiIVXqMJAmyv/+WMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EAfBSLv9;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1D32606A32A
	for <linux-i2c@vger.kernel.org>; Thu, 24 Dec 2026 12:30:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1D32606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EAfBSLv9
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4f14dee8137so525267f8f.0
        for <linux-i2c@vger.kernel.org>; Thu, 24 Dec 2026 04:30:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798115406; x=1798720206; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q7M0w/XWtMAX+I57gz9CCihB8N8a6tiUdeMj00EnDHA=;
        b=EAfBSLv9qoPEgX6PUF014SB/drP3Tc0mLo0ZG9qZ1gIMbmbAqdKtvUWyQLDvMEH6p1
         Ty1BLRhGol7X2W8gVThqKFcOk+b8ghpQD3jRMRm2+mcukAO/E5ZDxm0cLYpMHA+e1YEE
         MA5tNBVNNiE3uC0WKpBUu4WQOEIznIpIrAyuH+D+8ED/2EpxgvqddBW5N/wVHImZE988
         vBySCxDPkKZWs3pgqGDtI4EHuHEmMrN2jgtFQElsxrPue8l9sV40rKgcb06gecuBKec6
         xb0TTBByGqPKh8kFBn/V3khmZ+dKLce/1NFIQV2UldOTFnAaDj3hqB5BV+tU2mhm7Pam
         147w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798115406; x=1798720206;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q7M0w/XWtMAX+I57gz9CCihB8N8a6tiUdeMj00EnDHA=;
        b=IARXKo/sEQSRU1VYYx4UVnElhvqTG2cKMxr8o/SGIxK3coJO1MCTLoRww9pyGoriBn
         DLciH5VwN5nJOXK63kq6UGWP9D5m39ezFKfzoMmI6tgyaj0LPO7rTmV3l0tqdBzR5z5a
         R4wfIjlpcDBq+6fzcug8aqu3uq7A7JMk8f3TW7gHYs9nU+03MKyR6WdFT097kyovXdyi
         urnHfHRcL4sglWOn7ILwm98Kf4ngsxLbQgB4+orMXTLTyw5MNwqsQZFL74ZW85v3eL9y
         NVuGYyoR83Pn84XBskAvtmaGFWuqglH5H4eWtPxD9ARlsR3j4a3a7gG2PxkYrOjuY132
         YD3A==
X-Forwarded-Encrypted: i=1; AL+hErHc02wCJ8jwvOV2zJaDFmsfKMjLyrUOnDbYTemPLrZvbZUMMJ4+6Mrv3QR5E0qB1MwKLVuWCZzam24=@vger.kernel.org
X-Gm-Message-State: AB4q+uGiZuZNY0HLmlzRuEXtrYY/Ob5/0jMA01FLMuQugXoo3mVWAlPq
	oc+rQ6xFP7S1JiMsVvAqNo+XE66l5TTLOYChW5aF+XIRkNzApTee8L4Y
X-Gm-Gg: AZFdTZe/O4j4dlvaeQcV45u44e/iXdXLjQ0oM5L8ss5xvVZz7ZbYif5Tm8cRbZSZpRV
	zsHofxhgmRdrxZpwqSLKaoQfPn4IerSrZ725p30u+boyAs/JoBg1t4tx1u+zz5MlcmcsRhHZBYZ
	GFmjSdnEJuVMEC2fdS5FSiyh8HZ9+td5QaOJn+IHs3KPZFVXSoESxOl3Iv6NTyN6SCZYlxpp7Af
	ZQRAWcfe82C2PzTl2M2muI26JUtTGgCIqgz0SlQNCXLQ8x72I/72+GJ66TqgnDzSKd5eL64ltyu
	NsCNJPbfybUvyL0lDQduXe8caJd9p1JSIR7d1wPYEsT4HpSwFbCY2Ht5OYu0svk2DFy/ASZhzFI
	+8Khgs2lfmm/5fIcLVlLqbL8oNX89gdsjDwizEV2p3C1a2agjYVRzr1YsOc7rbjgsdYCprTbQ43
	/LGKuscTnB3Jh2qRF1sp5dJLHv4zvBBWIstsxfSSkJWqfoBqjOtREcRetZVKkBfEeqwrNuYQM6e
	FkOPXs4sZASsNzTt7/qULlSz3z5cBFcgQ7vJRuVkVf8Kb14JIqCkSaKzo5fSJIwPVM7rgjlXn4u
	4dD2YeVLLwovdrRHE6vC4doD20EGqDxrgUgI9jSaKT186x5yUEfVztfA
X-Received: by 2002:a05:6000:652:b0:4ef:f2ca:97a0 with SMTP id ffacd0b85a97d-4f00e1d50f6mr13788478f8f.41.1798115405823;
        Thu, 24 Dec 2026 04:30:05 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134464036sm15501991f8f.10.2026.12.24.04.30.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 04:30:04 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <stefan.eichenberger@toradex.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH] i2c: imx: keep the error of a failed read
Date: Thu, 24 Dec 2026 13:30:03 +0100
Message-ID: <20261224123003.221478-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <ayt8_a0UDoGJroBl@zenone.zhora.eu>
References: <20261116125940.1368194-1-mehmet.fide@gmail.com> <ayt8_a0UDoGJroBl@zenone.zhora.eu>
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

Hi Andi,

> this issue became visible only after b126097b0327 ("i2c: imx:
> preserve error state in block data length handler"), as the error
> state is now preserved and the next interrupt ends up in the
> default case, hence your patch.

Right, before b126097b0327 the state went to READ_CONTINUE. Thanks.

Mehmet
