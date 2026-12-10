Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902995;
	b=zzqoeK1yJXj9prS0vNBRHw6EViMPGShaJJJQdKR1HPDXn/UMDTEfhaq7VF9uJ/KjT5X3
	 EjdnyOGxGWfO8KILtjbqdMhX+l4U2AEMhioU+SOyjS0J4XhdPJ0SMu9rc99eDMe+gDToO
	 Z1e0wYZr4h64nJ5ZkE3N578J/wky+18zEoyUhkyiwPpEGP/44FkjELvVr+VzIoGiGd4DD
	 D4OywCACk5mqHkzIuO/6te851xRkhJlKVTwjH30QBx83g9+ROzmW4GAZfWTG6Vq3rBTsR
	 krjvPTVjYKVCXxWeT19G6NQ297An54kQQilgP08PrMiYOdeLCU7x240JrDyWd8Yb76Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902995;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=weyaPhGaDgh0hFBHlcKepYaWooP3tPrW8XeZtSze/Q8=;
	b=M2kMh0rPE262RHB3r4OKbF+poNlu2bygC/wcQ2pLDZVkmKbWtaJO6JEAS5B1PmYzxpUs
	 +kjjP40iKUXgrI6zmBa23LKxhm4iHOVfzIi7r8iGFNoHaTS+UzvJYoUf6rn7R2k/9mIN3
	 AHMLc61DTvrfkahyDBJJZDzIBanqf5QyXbhsIk5U91Sdd3p1zPBo3QdUzlyAd+fwZc/9J
	 rwFOVWL/p5Z7KyZQGmsLuUuWjrylb1FoS79fkx1C9q5qHSeSfdUakz7kTdgMolXzYYPIK
	 0WA8rqqw+Z7ey9QPpuJfbxkgGu0hPUBJY8nJlcH80WEhQTIx14Ui0fa4HwVBthk8ubQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=FjnRdN5R;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFDA9606A31D;
	Thu, 10 Dec 2026 11:43:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFDA9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=FjnRdN5R
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 339CF1A1A10;
	Thu, 10 Dec 2026 11:43:13 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id F1EFD604ED;
	Thu, 10 Dec 2026 11:43:12 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 70D2F11ED000E;
	Thu, 10 Dec 2026 12:43:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796902991; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=weyaPhGaDgh0hFBHlcKepYaWooP3tPrW8XeZtSze/Q8=;
	b=FjnRdN5RZ2vHJpPKpxa/O8qfawOrfaweAHgtEatjodlIkg8ZLO61ikOn9SquT/WXxmUEi5
	gzz1Yo2vEac+U9+ciW3w7NgdOrpECH/oOdvcfp6zBrolS7ozYRFGr/g/Ka87l9sHt+AUpa
	ud2SKb9RwaDLqggPSdBcltgOvKNJoqrFRcgR6TlOK6CMPzww5iWlT9wPzz0RxU4xoWvL4L
	sKeBQzPNLxb8TyEMtf77hGMxxdLhapwCrLahjx8U8o9aGMdRElUqDVzfSLBJ+dehEFUMjQ
	THU/ZNkeTAGRx1h9hrJcYJxU+juzx837H5JY1so/CQzYRzsRI0DbK+VWxhCVnQ==
Date: Thu, 10 Dec 2026 12:43:04 +0100
From: Herve Codina <herve.codina@bootlin.com>
To: Andrew Lunn <andrew@lunn.ch>, Rob Herring <robh@kernel.org>, Saravana
 Kannan <saravanak@kernel.org>, Wolfram Sang
 <wsa+renesas@sang-engineering.com>, Tomi Valkeinen
 <tomi.valkeinen@ideasonboard.com>, Luca Ceresoli
 <luca.ceresoli@bootlin.com>, Andi Shyti <andi.shyti@kernel.org>, Peter
 Rosin <peda@lysator.liu.se>, Mauro Carvalho Chehab <mchehab@kernel.org>,
 Hans Verkuil <hverkuil@kernel.org>
Cc: linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-media@vger.kernel.org, Allan Nielsen <allan.nielsen@microchip.com>,
 Horatiu Vultur <horatiu.vultur@microchip.com>, Daniel Machon
 <daniel.machon@microchip.com>, Steen Hegelund
 <steen.hegelund@microchip.com>, Thomas Petazzoni
 <thomas.petazzoni@bootlin.com>
Subject: Re: [PATCH v10 1/6] media: rtl2832: Use I2C client device as mux
 device
Message-ID: <20261210124304.645af953@bootlin.com>
In-Reply-To: <20261118133927.366482-2-herve.codina@bootlin.com>
References: <20261118133927.366482-1-herve.codina@bootlin.com>
	<20261118133927.366482-2-herve.codina@bootlin.com>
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

Hi Mauro, Hans, Andy

+To: Hans Verkuil <hverkuil@kernel.org>.

I didn't receive any feedback on this patch and is blocking the whole series.
Andy is ready to apply the series.

Mauro, can you have a look in order to unlock the situation?

Even if he is not mentioned as a maintainer of rtl2832 driver (orphan driver),
Hans already applied some commits touching to this driver. I've just added in
To of this mail. Hans, can you help ?

Andy, what's the plan if no feedback are received?

Best regards,
Hervé

On Wed, 18 Nov 2026 14:39:10 +0100
Herve Codina <herve.codina@bootlin.com> wrote:

> rtl2832_probe() currently passes &i2c->dev, the driverless parent adapter
> device, to i2c_mux_alloc().
> 
> This leads to the mux device set to this adapter device instead of the
> physical device handling the mux, the rtl2832 device.
> 
> This is an issue when consumer/supplier devlink are involved. Indeed,
> the physical device with a driver attached need to be pointed to by
> devlink.
> 
> Use the rtl2832 device &client->dev instead, as done by the other DVB
> demodulator drivers.
> 
> Signed-off-by: Herve Codina <herve.codina@bootlin.com>
> ---
>  drivers/media/dvb-frontends/rtl2832.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/media/dvb-frontends/rtl2832.c b/drivers/media/dvb-frontends/rtl2832.c
> index b31cdb44b383..57707d84701b 100644
> --- a/drivers/media/dvb-frontends/rtl2832.c
> +++ b/drivers/media/dvb-frontends/rtl2832.c
> @@ -1075,7 +1075,7 @@ static int rtl2832_probe(struct i2c_client *client)
>  		goto err_regmap_exit;
>  
>  	/* create muxed i2c adapter for demod tuner bus */
> -	dev->muxc = i2c_mux_alloc(i2c, &i2c->dev, 1, 0, I2C_MUX_LOCKED,
> +	dev->muxc = i2c_mux_alloc(i2c, &client->dev, 1, 0, I2C_MUX_LOCKED,
>  				  rtl2832_select, rtl2832_deselect);
>  	if (!dev->muxc) {
>  		ret = -ENOMEM;



-- 
Hervé Codina, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
