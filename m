Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041620;
	b=1VF+gxEtSU/rGm56pLQhPrl4ncvQz9HmLS/nV5cnCNmPS0FLazyIkceuwMFHwMpmPY2I
	 2O1N1IDBocOM42YMCqtFlC3Xv1tebbcGZIG8a/8tc3xs1cFPJizBExBprKoaXHshh6mrw
	 /j4PD5KIzPe6uy2PGpvV3QCRMraT8wokX1/XFrEaDtVvxrexhl2/pgKOIWQV32yGymy1+
	 cJgryQ1On7hkr6lMFhO0SghAYFApe/r+RtCoQaqRxnrHTRQcSbCSQ45k17P0Rhajipde3
	 x50RkCP9duJS56RZNFgUvVrG4wr6QItQBjxH7Pk1zzOCRsbIFLa1LgPMyzfifdAaNTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041620;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=JPkg8glS5WZfCszthxMM9b22e46rJN/pFngpeXT0DPk=;
	b=BmX32P83YV+FTb2wMJ3Mub5zmVu9CXFSdHbzpWaGnp3CnwqZhyfB10ELESQxO3S1osJy
	 Te2t0wcCts6EwhH1AaE2ZYJXeLlJyRNCdG2VQdudsKbI+xHge8H+OlDFFMr7ZqQZCLBaV
	 bejkaXkOw55gvV5xR7UhExHXWr/AKMTSAXn87L4z9BkPiHDAYDkgMYfNt8TJkYpeTS37z
	 s9uocGaZd14pEtJAyO3FA5vfIeG3Nd0kLz2ucV4bp1AbEDig0+fMtjvCRGNmEuf7NzwWp
	 dmIfskZZUUJBphx/VE2rSMOH7EoK1yZUzoP3EDfmkU3IH9psrk58OXMeg5dagmAAfyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iXdOwF+N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 082EC606A32A;
	Mon, 30 Nov 2026 12:27:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iXdOwF+N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDBAC1F0089B;
	Mon, 30 Nov 2026 12:26:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796041619;
	bh=JPkg8glS5WZfCszthxMM9b22e46rJN/pFngpeXT0DPk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iXdOwF+N9cysHGb4ddELyx/gmwW4w7pFpCGIzsGhfsX/bEEtofWyZTgMgzCA09csv
	 JD4fAKnVrZy/xss6SA1REmME3zJ1PmNngTDLLP7YD7bFoyKeKVDIqECdmHDeat1IF0
	 6/btF4I9FPeYdOIP0Ua2J7GWpggci8EM7wnM6syRfuKxgdo5ONP+PxXDPIFz6g3o4U
	 fW200JChySILhiitIIlfC12QFqmYEBj82kHbHr1z9B/3kpfuHTpwO4GHDAmBEwkiMF
	 Ibo2O0nbFPaU129vewYgrO8alwUmsYYsrHk9eq3m+ibDWBgLgK0xyVZ9l/0baXQpXo
	 WK8dE6iaYsW3Q==
Date: Mon, 30 Nov 2026 13:26:54 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Herve Codina <herve.codina@bootlin.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Rob Herring <robh@kernel.org>, 
	Saravana Kannan <saravanak@kernel.org>, Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>, 
	Peter Rosin <peda@lysator.liu.se>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
	Allan Nielsen <allan.nielsen@microchip.com>, Horatiu Vultur <horatiu.vultur@microchip.com>, 
	Daniel Machon <daniel.machon@microchip.com>, Steen Hegelund <steen.hegelund@microchip.com>, 
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Subject: Re: [PATCH v10 5/6] i2c: atr: Set adapter physical device
Message-ID: <aw1qxUWguBWqroT4@zenone.zhora.eu>
References: <20261118133927.366482-1-herve.codina@bootlin.com>
 <20261118133927.366482-6-herve.codina@bootlin.com>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261118133927.366482-6-herve.codina@bootlin.com>

Hi Herve,

...

> @@ -824,6 +824,7 @@ int i2c_atr_add_adapter(struct i2c_atr *atr, struct i2c_atr_adap_desc *desc)
>  	chan->adap.algo = &atr->algo;
>  	chan->adap.algo_data = chan;
>  	chan->adap.dev.parent = desc->parent;
> +	chan->adap.physdev = desc->parent;

Can we drop this patch? dev.parent already points to
desc->parent, and patch 2 uses it when physdev is NULL.

Thanks,
Andi

>  	chan->adap.retries = parent->retries;
>  	chan->adap.timeout = parent->timeout;
>  	chan->adap.quirks = parent->quirks;
> -- 
> 2.56.0
> 
