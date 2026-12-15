Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347847;
	b=o9jB3x5PMpxwIZMjkqbXTazxdtC0A9sHZ1SmYGwmx21kBRbVDW0JHWdw5LPQS/M5d0HW
	 SRUfe51sxgOiMGriNFj73n0LC8gfGBnNpiRIT68HXi2yGQZ/lhHSZ6pQivyZKYPF426Bf
	 Wl10codG4maEwq6jtbHwM7koct9bBTq+zVl/7l8DYSoFrewWTHl+v3FcN4PfW+memcr31
	 P3+n1DrO/FVC5+IL5yDS2JPhqCyfm6QoB5uRaAIjP81ohTO+HE1S+O4Zk39EXMSRPH1w3
	 CKHk2DvJCjHC4coRA1q/wGuUmdidszp+SJULtAwwhRL20lBuZvI1yRELwx0U0tQZqrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=k4bn8yNMjhLt6mGRcTRFW3aG/EbExlgGo4C5Fvf2E+w=;
	b=5jWRg1qL8YxIGSQXokHy0ddbssQivVcP8237pICDeAi9f4dclxLVCvsapqGywtqvKTrD
	 pBDzmkK+QnjvvSenKdhMjwmvCmjvHYlNjdJDkMP5Y8M9/JPOb+VEa6CDU/UQ6PwAL+xOa
	 cV+wDWc6CoXs18Il35+TgW5kysgwrXaHguEsJOke7ddwVPx+9o2koMO0mG5RGW6R35xJc
	 A4t1/RBGgE6jaQ6WR7EC+hydlyiGU6adZF7Mpe4tg2+rPycvR1ebonzJiwGVPegDck/eM
	 9KZylLi/HW/lcMEoShVXBukfLwVHENELR66x+OUmdxWm6u+ZfM0j7dR+JuU8U0vsp+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tj3iKQz7;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83274606A31F
	for <linux-i2c@vger.kernel.org>; Tue, 15 Dec 2026 15:17:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83274606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tj3iKQz7
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso7350945e9.0
        for <linux-i2c@vger.kernel.org>; Tue, 15 Dec 2026 07:17:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797347846; x=1797952646; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k4bn8yNMjhLt6mGRcTRFW3aG/EbExlgGo4C5Fvf2E+w=;
        b=tj3iKQz77Rjr/iGPtH72VAi3MaHciGLhlkhkvVgwBM3j/xky1ec48ta90cKE51v4pK
         citrynSQ3Gwjbiw6KTbSl90AQsHlL2BikRfVVnyF0roLkY2cSYihDQ6Czr2V9ZUIlAaq
         CUmlq/qFsrMH6U8+NpVpgkgbEFQxjpTQZo/tQhD+IMzxGm99sbrVqbhvHtHKhMkQ1Gbg
         ep5qks7ioAgCSON8uQp8Diu/vkuvtLAfzG5GDYf6a041YDK5OaJcQUVMr+c5K4ikhnFr
         kn4fw3duvLq0yD75m9z2rFApDZHmhScFWMBF8obiXhCnM5nAMVBXrAEsebcQJ7bUcuI8
         Ci9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347846; x=1797952646;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k4bn8yNMjhLt6mGRcTRFW3aG/EbExlgGo4C5Fvf2E+w=;
        b=hpwY9ubTuvA/p8e1qxNdgDs/p9r+YAIzpW3gTPYg8vZmKDFgPl9pJDmLSu1K4ioKFX
         qHixJ5NRF3DSsPGot6lIxnB7wlflY9Fe+outtlud0EVfuHSxfqIKVIXSlxPXyvewQxAR
         TgZ2JXZo7iXeHFPlFFafWHQeQGElBuJXp123Bt3D92xfSibL3c0zRqgXX/+yRGleLRMQ
         v3VnBxr0PZ+0ndSjVvaoLofjWGZ9H8EB2PDtHnmt+gFrYUnA5u/y62PYK4CaCIWO2JCf
         CBvrYNfVMXilLWESlBaoILScKixCeundD1YCdjNjn83AQHvdLPciFw7lCpTNFHLhFS1D
         IOzg==
X-Forwarded-Encrypted: i=1; AL+hErEUC50Hx+R7MDvCd1aFCeAVfn2OZ9zrDWvwbeSoICn/q4aZecIA9YpHYjXLVABSaTyTC4RQSOYMl2g=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3VLnfm/cK54VLVOT8bqD3MYZImwWHPlpSfAvfRplcDwQG6p7F
	neMI2AkPMUfTBmUqnMIDmuTq/EzNC0X5HQpaWOptj8WF+C+LUntZksYY
X-Gm-Gg: AZFdTZfDC534tZAuPssgU/HfuEETrLxW2U9RHBzP1ORsB3GokEnWoLgic1V7Eqx8uJy
	fbHQa0+BGHYqcqWVbWBV2PtPl6G/Ucwi1nfeFRRikX73QcmsFmxmHSoN8NAJkeByX4bzozfYDcK
	+Pgq88VglFxbIMrk3+Aijl5U/+mD0TIcRo/VyBUPdjgY7xC+6RwyJMbU18K3S5WfBomZjwQKcRG
	jhvX/IJw9J7jnmJKCS+eLAKiRlTM6OOWWKRONah460ACSOuzp3rG4P0zH9aIJk0c1+xA9ADNhND
	Xoj4MsrzsTbKn9jaSHITztM1BPl07Qa/4bZY8bWJ1mtddFZ9iuDjYNNLUo+cjBAWOxBwahBLlXb
	WrBuY6K1H+uYu8rAJgx8M0x9hTzb9ZsqgPBaDwKMa4D/assDfK7PEdI/JfD+upw1DlWNoIkLfUy
	7qKETYWaTo8ER0471Eq7zKAcfPx6gICW9nLq5ky0TflHiIVbsQicTs9PhzC+EBiPn9OWWskac35
	wzORom+hhKO/FHT3QlT5jVHJMgvRZpuT6quqy3fv5+f2ZbNdjnmL1uMM/TQN7V4yDwcpMt3D9A5
	2fqYmpIbcrzGBRpLPfoEwPXG7SCtFOJo0dfEPuqGGAbCRPXqiB0ryv5a
X-Received: by 2002:a05:600c:3e17:b0:4bc:316f:8cb4 with SMTP id 5b1f17b1804b1-4bd8c4fbc79mr44673645e9.30.1797347845637;
        Tue, 15 Dec 2026 07:17:25 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b17sm4624770f8f.10.2026.12.15.07.17.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:17:25 -0800 (PST)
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
Subject: Re: [PATCH v4 0/4] i2c: imx: fixes for a DMA write that is not acknowledged
Date: Tue, 15 Dec 2026 16:17:23 +0100
Message-ID: <20261215151724.2641702-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <ayCKnCdU0C2ftGDB@zenone.zhora.eu>
References: <20261208181036.1795541-1-mehmet.fide@gmail.com> <ayCKnCdU0C2ftGDB@zenone.zhora.eu>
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

> Sashiko's review here looks legit. Can you please check it?

Yes, it is. v5 of this patch will make i2c_imx_stop() wait for a
pending interrupt with synchronize_irq().

Mehmet
