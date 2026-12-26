Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798311540;
	b=IlD0oCvunW0XOdRYvJLjHWt/HAJH+SvEzSU7OknmnDYm31w0WAWMf5FVMYNvPJU/SRv/
	 Hg7aJG1qUBsOlxIN9yMrMwx+xd2ZlWOcHsZqKMAHYdsAcuoTkvsI58Jhc5c6xmoiTA2Yc
	 WpHSMFq+lm2Cjlij474qKYw74yDzeZfPq2A2VaEkSz6ipTCCPqE82MJtCGuTxmY8j0WZA
	 tTRBfGjAZbUhPgHNWJcuyTjJGTK5DnZ6niKn9umAcfXlT2xVeHkAgLwRw/pvHZlSyREfu
	 Z9oAaOLcyklfYJxqKIOHu4J7OMCQlGGDtp272L6viouIxAs+G7uuB0UNnlRWXQBaJPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798311540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KPyTBTx0/OJRNWvVcTzyDGAp4GpAjz83fchwkRVIwXc=;
	b=BgbP/i87IW7CiNoXVunIwg1ymWHiB3ETP7fpjW1+OFa3lCZhB9U2ZwJuJnruWsprLc7L
	 ZitCZ1U1WewdFe37ek4D8g0MlVaWIqguX9ApTTwlPvHVTizf5snOw8ktlWE7VzCN6uETy
	 512ICog79CRbAFuBekYcqYSZ8ArVAd5QFUyJNnSEUPFh27LMGKcUHKaaE1hr3kaowVaDf
	 o+TnASGGpUb0M9ReOGtVGiTbVHXpSGRP0cV/IGBNT8OJhi6Kuvw3o6uE46lAdg2TSbBvw
	 /zyiik4sJGDf39nNKD0vrtn4wcH4idnjTFX1jBEpnHOIIf2nfNRDRxNF+Hwwi5r1mGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r6mYViSR;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F8F9606A31A
	for <linux-i2c@vger.kernel.org>; Sat, 26 Dec 2026 18:58:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F8F9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r6mYViSR
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so2646670f8f.1
        for <linux-i2c@vger.kernel.org>; Sat, 26 Dec 2026 10:58:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798311538; x=1798916338; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KPyTBTx0/OJRNWvVcTzyDGAp4GpAjz83fchwkRVIwXc=;
        b=r6mYViSRVLsNbGKU42NZ5OclqQWcZt+XClj32fxrcUEt/cYHrJA9YWK7EUgaGaYYLM
         jvSydVCdWAPNvIDoiT1nRmgaXUIdxZs4jcyhBSN9mWOgsvER3yTAjt07KGZd0YDBgoPW
         88GUf9rhAYXG5GhUwKViGH9sgVvuost2/KI8bTWiKZrfvAVjemVqgNoKf8GZ9Xy+y7Yr
         Unk9CkQceTg5VlkFBY2s7ES5uHRL6NkMY4+Zdjh8dTa9LZeitx9cmLZsjgpEPwZp38ae
         IVoH+Luf6ijLGSJ5QLKZszhUMgV0sMSaLesoPaHBg5r9uFGkCUbLOaxfqLj+g2+N9gN+
         SBTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798311538; x=1798916338;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KPyTBTx0/OJRNWvVcTzyDGAp4GpAjz83fchwkRVIwXc=;
        b=09RBJuLzIA05ouR4M54jaKbXM3RUbzPbLcSK0Mz02QgwCNFrjIFF/f5jYwwVIFfboI
         /DWDOAkE8Tmy66t74auGg7sBKy41qQiNdEmfQrzbyDyoTh6LLxQr6hpQ8Gx3QWjijAOJ
         VXVBCfF1eljdIUe2QbqMOsRCi5YQXaV7PA2YDwIR/RSEtTWASdvoUMfObXZ6zlzT1sPJ
         hyNDWH73pqlAFHV1c+uXP8gCQcV5MXwxubE3IASHAy5mGmQJm1XIEHaUnnDSOE99Sj8r
         zKgQeI1oceGbng+ypB8g4RI8dglUcCyv/0jxyPig3gPs0OA+siP4u05xS/pyVWq/Cadz
         i0cw==
X-Forwarded-Encrypted: i=1; AL+hErFFsYUe8pwtO8D3pVTpFpJyYQ2SHwihZGiLc3hDH/0Ijq8O+1jrnYf8yzkEkF0Wwavn2D+n1+Iqo2w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGX3Oy6N3GiB3+diIhH3JLDlnP7XWFydhj8y8NRdXLRWY66XV/W
	lDVVbRAOt8a903yfb+O3P/2FEp+YchPcbvWp81/dUGbK99/rKwzSjKzY
X-Gm-Gg: AZFdTZceOtSC+0Jq7v6xg5I3MY6FL2DeUqNt6rX4H5LXC2HPMrMmvB64biwPwRJSfg7
	wTtJk90ZKLw+FBrNPLAIc6t/ohn6bYR9Qv02r0cKXB542tO2rOauAdr/2sq3FI93Y+/P/nz3Cej
	S2MzMl5iZs7Oe+l3CnXaaYnEVhJTT6VF4oyP23uSdar8fkh6xe1dCShMSQ3vurbQeKOq12Zs1oT
	JRypV/9nJn6oqDeV/Kg6zAhmoJ3yqzzKIA2R2aWSqhEkjv3bFnBWse7ZbtqJDuheL4e3vidoNO2
	eToxf8YbQzIAiFImqB/qZK0RQjS6WIVakwk1L8MEH4olnmYwvA8qOSquAsM7EST7Q58NoN7/lvt
	g92qgoKR9RgrqSvS+3rbEFMURhy5ksD+mtiHBGqnlGi27SAHkDOTHsDtjOBPNXZmkz69BBGigvL
	PKcMBeLp1TmlskcBc7HLv9f3+j56MaIndlSf4KLZOXmlctb8IG7dYFFMH2DZrKVV5XoKWkP8ZB1
	ys03hyNtIm1hDxUa/3gSWMkmZh8XPo7c87qkGalsyu57dTnBRIyBIrd/GjVuiRcA3Li/vZEvLKm
	F3eXEVco0iJe37ADxwJWTHciX8NInrETq4QJkgdiHDrNFdqv2LzPlhRn
X-Received: by 2002:a05:600c:a086:b0:4bd:c0fe:1d5d with SMTP id 5b1f17b1804b1-4bdcf8b06f4mr258036985e9.20.1798311538271;
        Sat, 26 Dec 2026 10:58:58 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm52854443f8f.53.2026.12.26.10.58.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 10:58:57 -0800 (PST)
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
Subject: Re: [PATCH v8 2/2] i2c: imx: return -ENXIO at once when a DMA write is not acknowledged
Date: Sat, 26 Dec 2026 19:58:56 +0100
Message-ID: <20261226185856.1602498-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <sashiko-outbox-289093@kernel.org>
References: <20261226162231.1483233-1-mehmet.fide@gmail.com> <20261226162231.1483233-3-mehmet.fide@gmail.com> <sashiko-outbox-289093@kernel.org>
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

> Can this check read a stale dma->dma_transfer_dir from an earlier DMA
> write during a DMA read?

Yes, between the dummy read and the assignment in i2c_imx_dma_read(). v9
tests I2CR_MTX instead.

Mehmet
