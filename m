Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046652;
	b=Ngi8JU9aBmsOPGPSDEbb/clrMrYHz9R26bWNxTxH2550xENFCIgIrvltJWg7gb0l5xYr
	 f9H+J3q85Ri+rAXh9bQL+nCeayr6CuFrakyNm6LgFbW0akUeyxBdfOp8j1hCPDc17PlRz
	 9yF0cQ7VS6SND3RGq56O+mOxAqgw9QdE1NLo6yUv6rmVSavLGmskFdy85BYPVx8cWB3IK
	 Ch26hXA3wK25/CTCWnnKwallAFtWPdIWPsw+HJEJq7ETFPzeaZYK5ZU47HWEH2/72afAl
	 wOy2cBngCjkLJy7rIvSgLHxmyfn/U0R209IxVi9IqReg+fNUpAMpS7s/j1SdvAorelQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046652;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=djMR/MWWEKLJKA13neLuAdCAdqz/qKOQ0XLmEv1zQ6w=;
	b=QkUuFGjNlDOoEw3KXYdzkEggEDNA++WrSh5/f+3WXHXIHDYqP7BppLqMn0ahRMOkT5VN
	 FSecupKipABHIzs6twFv/OWnrauJTPZNkteS3SF6Lrn4nN/b2Nut0b8Z1djfUgJx6oO6A
	 UcXNNgIILoLk1nPx/u170EmsQ3wfsseEe1NHeNlRwRyXu5RQghryXou1A1c2yOzlhbH+D
	 4+g1TProrKr3PDQl1zuuxlhlVnT8/3IKzjm+orVpHD19AqbKay4mebqy01M7tKEXeDMu9
	 Isvi1QE+MuPeOtdF9C53CNOHeLV2YXsmJSvfCchJV0OJRNpU8WxxehhHDSFDFN8DKLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=uPRWcZAO;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC48F606A325
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 13:50:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC48F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=uPRWcZAO
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 382801A187E;
	Mon, 30 Nov 2026 13:50:49 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0B9A46007C;
	Mon, 30 Nov 2026 13:50:49 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2742D11EA055B;
	Mon, 30 Nov 2026 14:50:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796046647; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=djMR/MWWEKLJKA13neLuAdCAdqz/qKOQ0XLmEv1zQ6w=;
	b=uPRWcZAOw612Wats380rNZSNuwu2I8QBVaHbd1uD85EUF1eyI+qBU3FCsxA2/9ppEMrR4p
	dsN6SMoP3dHDKBRRf+Ye6ahB2h9xsZzXUPlrkU4bOURZ4+XDkS8swi1CYu/tztezWRsuWC
	pKtSC08611QQ8jlxaA3DdmDi+mcCkK1xICictXQkv/HZ3zp7g38nYGXTW8v/Uhs1jYK6mT
	KQMXfXxenPGsqioio+z4diP6EgeL7aUWNxmHToyO9cZUs81yFoCRcFY+PjEUvaxJxvZ/Cu
	G/s7UWgQvi32RljfkRKDms+JX9aGyBG9Hu7mLsX2+iGFybTYYO3o8dhEUb4dvA==
Date: Mon, 30 Nov 2026 14:50:39 +0100
From: Herve Codina <herve.codina@bootlin.com>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Andrew Lunn <andrew@lunn.ch>, Rob Herring <robh@kernel.org>, Saravana
 Kannan <saravanak@kernel.org>, Wolfram Sang
 <wsa+renesas@sang-engineering.com>, Tomi Valkeinen
 <tomi.valkeinen@ideasonboard.com>, Luca Ceresoli
 <luca.ceresoli@bootlin.com>, Peter Rosin <peda@lysator.liu.se>, Mauro
 Carvalho Chehab <mchehab@kernel.org>, linux-i2c@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, Allan Nielsen
 <allan.nielsen@microchip.com>, Horatiu Vultur
 <horatiu.vultur@microchip.com>, Daniel Machon
 <daniel.machon@microchip.com>, Steen Hegelund
 <steen.hegelund@microchip.com>, Thomas Petazzoni
 <thomas.petazzoni@bootlin.com>
Subject: Re: [PATCH v10 5/6] i2c: atr: Set adapter physical device
Message-ID: <20261130145039.2951e152@bootlin.com>
In-Reply-To: <aw1qxUWguBWqroT4@zenone.zhora.eu>
References: <20261118133927.366482-1-herve.codina@bootlin.com>
	<20261118133927.366482-6-herve.codina@bootlin.com>
	<aw1qxUWguBWqroT4@zenone.zhora.eu>
Organization: Bootlin
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Andy,

On Mon, 30 Nov 2026 13:26:54 +0100
Andi Shyti <andi.shyti@kernel.org> wrote:

> Hi Herve,
> 
> ...
> 
> > @@ -824,6 +824,7 @@ int i2c_atr_add_adapter(struct i2c_atr *atr, struct i2c_atr_adap_desc *desc)
> >  	chan->adap.algo = &atr->algo;
> >  	chan->adap.algo_data = chan;
> >  	chan->adap.dev.parent = desc->parent;
> > +	chan->adap.physdev = desc->parent;  
> 
> Can we drop this patch? dev.parent already points to
> desc->parent, and patch 2 uses it when physdev is NULL.

Yes, we can drop the patch. I though it was clearer to set the value even if
it matches the default value.

Do you expect an new series iteration with the patch dropped or do you plan
to handle it on your side by just skipping the patch?

Best regards,
Hervé

> 
> Thanks,
> Andi
> 
> >  	chan->adap.retries = parent->retries;
> >  	chan->adap.timeout = parent->timeout;
> >  	chan->adap.quirks = parent->quirks;
> > -- 
> > 2.56.0
> >   



-- 
Hervé Codina, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
