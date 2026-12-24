Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798132278;
	b=vsUp2RTdO1KnzRQdesD7lW8QcOZES8n6ASGBUcLkARzDTToA0pBcNMav4TVTXrFNLiAR
	 y/TuRY0d3tDnHNYMzKcAJaEIqEU5HNzYodVfJSQekQlFk6S5Lr8PK5zcPW5P6GxukiaIB
	 /A6+hwL0swX24iTlxyJiMld91Sy/E4W4JkMesEeMM8YyYvcN3KMubGTjPGmSvH3w9qgIL
	 1N/xhl75YMLGnLz6H0Ww+oDXhVtHQKGO9vyoOgc/X4BStvGQ7kRjEx/G4uqKjM0skqApy
	 m+lLxFHcBvtryq2p3d7VlerY2pTOYxskOKz4EKV5m+/0O8LVluV2j9hBgZnnr0BF+TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798132278;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jFj5g+6mHtYjDTHZ/oTy3bP8u4+pIkLuQ79bFNZCjgg=;
	b=r8HFqdxkrvVF3fmuRbzIDImx2QrJ2/QL1Kn+pTSb/cNK4LqCbUiQfdyeerZvD1O512oM
	 NReRtlRF5UX3jPkPApoct3+xhrUQWXX4AL5d7afXfeZJUdn0aVDexQjAdz2MQAHcY8LGj
	 /4WZzv++AaH1GcN3k+vG9o2kDF2Lyrg5KoP749u2MT9Jil3xoJ8EZuofpfkiH3Xj9L+rV
	 SZxH7OuIfhU0zBzkEglrRVgy0S98YoJawb/thRfHNYNFQ/IQq7iFnDetgliOFUL8fuEzv
	 eXAbpccGt7PIL4QIwk5K7+EFG8ghVURROog3n0jU4hNj/8ofk3vPnOVV3/BNm5DzCZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HVPERAs0;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82446606A680
	for <linux-i2c@vger.kernel.org>; Thu, 24 Dec 2026 17:11:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82446606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HVPERAs0
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso21337045e9.0
        for <linux-i2c@vger.kernel.org>; Thu, 24 Dec 2026 09:11:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798132277; x=1798737077; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jFj5g+6mHtYjDTHZ/oTy3bP8u4+pIkLuQ79bFNZCjgg=;
        b=HVPERAs0QXfW/JSVs2M0npFcwGfEWrKnq7y71aY1YdcL2uAPIiyxD0k01oR/Y65r9p
         KCyphKfh8tkxyolZHgfndALUs15bVdbpqi0RZTag87JdMJxKfWrfXjIBju6HWTZ4ZAb+
         CZt9CRIPfGyX3VrNtk6alQRrly3zWBU9IIeskREYNLC+8DaU4X8z+9D5H/bmnZ7szVdQ
         sfKKJWpN+eTx/r//TyeGEbD8sS5scK0mBkid40TFBqjvIorf1rGC2MCRhi2wYXkBrBoK
         YyEcIP96s1092tSVr4eis0BUFvKX1YKa+RDYqXqIdYzPNVU4pNUx6p7mAS1j6ecSJNx2
         Uu3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798132277; x=1798737077;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jFj5g+6mHtYjDTHZ/oTy3bP8u4+pIkLuQ79bFNZCjgg=;
        b=tyJJzKEFQFwyrpz/v+zbXifO7PY26iLn7Jmdq+TkvlRQ4WV+EN1eVUtgbH2EzkMIsd
         WS7LoNmzYx40+bXYKCGZY9zm3WCC1WqZpSlwnpYhH40jtSijrxnT2VMVd6L5ejlYdms3
         /PNl9lWmxZux2xZrWrcKIsDj2GovKM3iymprPsAIQlACMwDURgTTd85CzaSSesixqjQY
         5B5rmT9KHDqnq+yGGCOvbEx5en58mNghG3/6F8KRa1PgjPjXK8S7Dw7HP+JttxwjMzrH
         xs6jv7WcbUpN/gNHVysR9PTBc8OM7RN+GMThExdluGh2ZvlqC0yMwO+albVQ0HvNTz8O
         rcCw==
X-Forwarded-Encrypted: i=1; AL+hErFXnZjcbwarRr0DGvgKoSzb0rmQVH5klxYUWB5yCenmb9sGlCTQiy1AgEFISkd/1EDIeVRAGQr4XVY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVOVCPEWcOlpLxkMGmF7qBgtekTmd2bEdd7htjrMZS0vrN4s78
	oGymiYNkKfmkSUAGXF9XiCPcOOxZgBdqkourwruVNBuxfeMX02JQg+9I
X-Gm-Gg: AZFdTZfLROExC7ccQRlzX1NdXF6btRIDfoMKZcAy5wFNZxynveLxwLRRXX6qvmEh+1C
	qM+S7W6dodFcpAW3yatIwGAOO65Ils6hxC0sA/DmFSPaItJCnMI8Op59Mm+JW35BF7rjn+hElpr
	PB97YxkF355ku2iQ/2NgjxrOsxC2EIV0PzihWriuFcsxNAalB/e8Ky9Y1Ks12BH/i4Sc8qNO8oD
	6W6qDn4fypp+RnYbewgpzIeR2sQPgtWJJ2l3xWc4CPn7XmjKp3ZFFHPbGnjxy6BtTXT7jxYYkFE
	9tJQRs48mZJ99FC/AFqNKpDNe/3WkpU8Ja0Nceqt0vBgsA5fP0pjpb6NUEQeRU5SUwZKX9IwkAj
	WZ4ZiXMNZsBjCaSOujUjgPXiUDaK5qC+Z5z5LgVCl+JF+6SZ9wB4NwmznfH0K9Xz6u+0uaa4WK9
	Oe61TA/MZTxdVUF+OPPro+8VoXk/8OjMrup90L3yxiyn2rGvTVqshGWrAXxFrWgMRVFL8O5g9sz
	vYGpWWPnLVH85Hz0tO40KKvkcQcv3KzwT/4LhjC/6/7lvDsa58br7ZbMyqVQwP+pyavqSrMHCMY
	w5DDvy6eFuI14N8lRjLepZUiq/9BUW8n9rIzAXlzPsEOo6UgMBr355eO3eG12LDKtgBFUCBTKp7
	UCQ==
X-Received: by 2002:a05:600c:3f0d:b0:4bc:2e89:8d05 with SMTP id 5b1f17b1804b1-4bdcf85be62mr141415055e9.3.1798132276662;
        Thu, 24 Dec 2026 09:11:16 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3635415sm235276675e9.0.2026.12.24.09.11.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 09:11:16 -0800 (PST)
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
Subject: Re: [PATCH v6 2/2] i2c: imx: return -ENXIO at once when a DMA write is not acknowledged
Date: Thu, 24 Dec 2026 18:11:13 +0100
Message-ID: <20261224171113.426680-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <sashiko-outbox-287488@kernel.org>
References: <20261224153537.321345-1-mehmet.fide@gmail.com> <20261224153537.321345-3-mehmet.fide@gmail.com> <sashiko-outbox-287488@kernel.org>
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

> Can a second interrupt overwrite i2c_imx->i2csr and cause i2c_imx_dma_wait()
> to skip dmaengine_terminate_sync() while dma->chan_tx is still active?

Yes. v7 keeps the NACK in the state (IMX_I2C_STATE_FAILED) and
i2c_imx_dma_wait() tests that.

Mehmet
