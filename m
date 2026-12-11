Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796978171;
	b=zzIA21Shi1/QceS8mivmsFmRB+QleXD5wJXYWmhPJfMjX/NKP0FXLVvulakBNw3sFipc
	 hpLnL/ewoi3nvDnYYSdOefqv07N8Ydb2GWZED8Wg1ZY/KlViJ23Ji4OP/t7M0DivMi7AZ
	 vTieRQEt9EnaxAIs7UDrvfIegqtjmhCblIWjPUIrdHkONtO88pc+fQEGJQKasklbwPH73
	 JNu0ESiRiN6v42p5hnX0+a0gsoLpIdnO5iNYoasGAbSfArM2XzhEA4ILLnylV3z89C9A/
	 C7s+i6Cb/y9wleFkkqY7S+Et6S9Z/gV7M5I1hHLK1ijyY7Ido9zNacU/yaPE6Fy2W1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978171;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=tZhzkhTM9/fXw/wIvUoRP/S7OInMM85aWDitgHtWdMM=;
	b=I51/Avjw6DzVUN2ARVXcxRYUsGpZb5rRr5hPbP2IHhB0dK8IDZr4jOZ2dy/wGzBEmiVy
	 icYdM3BkXOpePZvnwHpGjrDLSNbSo6pEnH8GNI7OxBtW4Ib/GI+xaq/mgxZonhpU0Tsub
	 vYqDxNtkDztFyPOtVN/FGw8zQ/Fp3uMgJfYkYWtmxZR5w+wVgblXACgZWJQmQlSgHXGj/
	 qxObGUqtuwmW2EHvHk1VzwvhAhBF2Xl9K6asEOMJQxHwzXgPJ8B0eiz7mfYgzk4WjHwck
	 Q49NSiAIiDljL17/9/ryb1yXyv8FVSzQ3GLG5dUtletFMhZ1U5unxi6bLC8YxQwVefQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=uWdqEyzY;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7AF0606A334
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 08:36:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7AF0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=uWdqEyzY
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 6AA5A1A1A4B;
	Fri, 11 Dec 2026 08:36:07 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 214EE60223;
	Fri, 11 Dec 2026 08:36:07 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 53C7611ED12CB;
	Fri, 11 Dec 2026 09:35:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796978166; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=tZhzkhTM9/fXw/wIvUoRP/S7OInMM85aWDitgHtWdMM=;
	b=uWdqEyzYeqzN9iLTPgSnzP2AXZ0fuHLJ9LswIQ5FPd3H0F+ulH8g6wPxwemKUsNr6DQ40S
	O9leGmqaSR9Xj3yqxnESXyKaZSvkKu/dWfmotBfpqrBZTgm5NsJ9SSBR0VXa/anJbe140U
	JvNNHbjcuMsDPpCFvoIO+uO2t3mjDU50o3yY3f5OvgyTfa9rujCV5IVXmm1PlPaXcyeFlu
	5V3DdiSzBxCUQNpyeCuy1MPJbO6K+lQuXL84SZzK2JqqP9Aaxl7fivvdcckOkk0rOCJadH
	3Ctmr7mygYII59IOBzxc1VY78hzNU+3bPlSW3FbUWOs5knI53xrxHXePmGDkaA==
Date: Fri, 11 Dec 2026 09:35:57 +0100
From: Herve Codina <herve.codina@bootlin.com>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Rob Herring <robh@kernel.org>, Saravana
 Kannan <saravanak@kernel.org>, Tomi Valkeinen
 <tomi.valkeinen@ideasonboard.com>, Luca Ceresoli
 <luca.ceresoli@bootlin.com>, Andi Shyti <andi.shyti@kernel.org>, Peter
 Rosin <peda@lysator.liu.se>, Mauro Carvalho Chehab <mchehab@kernel.org>,
 linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-media@vger.kernel.org, Allan Nielsen <allan.nielsen@microchip.com>,
 Horatiu Vultur <horatiu.vultur@microchip.com>, Daniel Machon
 <daniel.machon@microchip.com>, Steen Hegelund
 <steen.hegelund@microchip.com>, Thomas Petazzoni
 <thomas.petazzoni@bootlin.com>
Subject: Re: [PATCH v10 2/6] i2c: core: Introduce i2c_get_adapter_physdev()
Message-ID: <20261211093557.6321e654@bootlin.com>
In-Reply-To: <axslCCxj-DavQg63@shikoro>
References: <20261118133927.366482-1-herve.codina@bootlin.com>
	<20261118133927.366482-3-herve.codina@bootlin.com>
	<axslCCxj-DavQg63@shikoro>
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

Hi Wolfram,

On Thu, 10 Dec 2026 23:17:49 +0100
Wolfram Sang <wsa+renesas@sang-engineering.com> wrote:

> On Wed, Nov 18, 2026 at 02:39:11PM +0100, Herve Codina wrote:
> > The physical device providing an I2C adapter is the device that calls
> > i2c_add_adapter() or variants and i2c_del_adapter().
> > 
> > Most of the time this physical device is the parent of the adapter
> > device.
> > 
> > Exceptions exist with i2c muxes. Indeed, in case of i2c muxes, the
> > parent of the mux adapter device points to the adapter device the mux is
> > connected to instead of the physical of this mux adapter.
> > 
> > Introduce i2c_get_adapter_physdev() and a new physdev field in the
> > adapter structure in order to ease the adapter physical device
> > retrieval.
> > 
> > Signed-off-by: Herve Codina <herve.codina@bootlin.com>
> > Reviewed-by: Andi Shyti <andi.shyti@kernel.org>  
> 
> Sorry for being late to the game but why can't we use
> 'i2c_parent_is_i2c_adapter()' in a loop until it returns NULL? It could
> be implemented as a helper function. That would save us from managing
> the field in the struct adapter.
> 

I don't think walking adapter's parent will work.

i2c_parent_is_i2c_adapter() uses adapter.dev->parent and so it walk the i2c
adapter chain.

For muxes, the adapter.dev->parent is the adapter the mux is connected to but
the physical device handling the mux is muxc->dev (muxc is filled by the driver
handling the mux and passed to i2c_mux_add_adapter() function).

This muxc->dev can be a device out of the i2c adapter chain.

For instance, in i2c-mux-gpio.c [1], this call is done:
  i2c_mux_alloc(parent, &pdev->dev, ...);

parent is the adapter's parent retrieved from the "i2c-parent" DT phandle
and the physical device is &pdev->dev.

The i2c_mux_alloc() call fills muxc->dev = &pdev->dev;

[1] https://elixir.bootlin.com/linux/v7.4-rc2/source/drivers/i2c/muxes/i2c-mux-gpio.c#L161


i2c_get_adapter_physdev() wants to get the &pdev->dev device (i.e. the
physical device handling the mux). Without the physdev field, IMHO, there
is no way to get it.

Best regards,
Hervé
