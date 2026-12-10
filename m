Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946040;
	b=SSl/CmFVY1br3xvwH1r5XEXz9Cg7TR9Cb/Ohv0cIke8WCHFC0H6Ault2RBOoUdz/mtT0
	 cSstdQdcT7HDAkPcBmvOQggCwwpr3LUr43XK0WBBm+16UZjKiOtwEhM48O1U8iWkXhW2y
	 17FoAuu0k51g67hSy3D6uY1A0WtWP9A6s0npf1rSum5/S3pkM51j0eVh7kWNqa/IQWi9G
	 lsIqGxxUeOviEkL76ltHgOVqG52FqDAwYa0FCsF4DioB8TItbSAYufo64ssCm8K6w3Nb2
	 shrIzM2bDP8N72fhLy1lIrZGPmnfyuCVhCxAeZlV3MN0DJ/V48/CjYZjGCh4M33mvQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946040;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=djL3Ju65a3YHLlFxBFVO1KQFX3f56jXpLNssgPDNFnI=;
	b=kKC6OZ0PDRiM3qRGp2+DV4NpGrwXPDujDkBBAvgs19uWOoesyhO/E6T+3hSCYZbk7iKv
	 gUUZK3C0g0CRCWiR+5ENOVBNRk3Rm+Lf1L5/qxa+0ssYFP/sqB0B/E1sDeCJORcWgYpVo
	 hMXekA8GpYS9wuuSC6bGvbP5Xo+RF7+cyFu8Hptx837yKUrTNwYzBa1xSoxjC1U9pMXdQ
	 yoVLC/uvT6C+F1jAfkyqeijq5uD/oApBHKRWCHQ/A8A4zbG//mpdzEzBzWmtQqpR5eSGd
	 upmNuYkrmSpXnS9rt9o3E3QpfzNB7ncoduaibegoXFuknY8WJ4f7fsJaTj3axhp6zzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YjV79q+3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6A47606A31A;
	Thu, 10 Dec 2026 23:40:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YjV79q+3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D82101F0092B;
	Thu, 10 Dec 2026 23:40:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796946040;
	bh=djL3Ju65a3YHLlFxBFVO1KQFX3f56jXpLNssgPDNFnI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YjV79q+3yMiNuANXaim8xEj+Fapslb0eNtm9Rl0TxBOkHjK45/50CLigSOS5AT1Wq
	 5XLCUTV1+CgxCzfQjqJJcKSa2jL8CekG8v7DENU9Ite/qxPu+REXjkNarZXXDpnJeL
	 tRCjGXzIqlXtWhc8apWGQxiDYydD+yfowDyuRQ3Rur5V2QfGDZf0MdpmQLE16tBV9g
	 XJY92UaEPcEo8ESbL8+JxxHBHKV4EFgTdNGA2jycmYIb1kOITXT9orxncvtr8Ni8F+
	 zskPpOc8Lka6I10Ruu2XJ/LIoehzGNzho6bmHJbhm9zacV94DHNMX0tK2Hp08g/rLE
	 uKvHBahc1CFzw==
Date: Fri, 11 Dec 2026 00:40:37 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Herve Codina <herve.codina@bootlin.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Rob Herring <robh@kernel.org>, 
	Saravana Kannan <saravanak@kernel.org>, Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>, 
	Peter Rosin <peda@lysator.liu.se>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Hans Verkuil <hverkuil@kernel.org>, linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-media@vger.kernel.org, Allan Nielsen <allan.nielsen@microchip.com>, 
	Horatiu Vultur <horatiu.vultur@microchip.com>, Daniel Machon <daniel.machon@microchip.com>, 
	Steen Hegelund <steen.hegelund@microchip.com>, Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Subject: Re: [PATCH v10 1/6] media: rtl2832: Use I2C client device as mux
 device
Message-ID: <axs4UpaVyiBv7Eeg@zenone.zhora.eu>
References: <20261118133927.366482-1-herve.codina@bootlin.com>
 <20261118133927.366482-2-herve.codina@bootlin.com>
 <20261210124304.645af953@bootlin.com>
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
In-Reply-To: <20261210124304.645af953@bootlin.com>

Hi Herve,

> +To: Hans Verkuil <hverkuil@kernel.org>.
> 
> I didn't receive any feedback on this patch and is blocking the whole series.
> Andy is ready to apply the series.
> 
> Mauro, can you have a look in order to unlock the situation?
> 
> Even if he is not mentioned as a maintainer of rtl2832 driver (orphan driver),
> Hans already applied some commits touching to this driver. I've just added in
> To of this mail. Hans, can you help ?
> 
> Andy, what's the plan if no feedback are received?

I'd take it through i2c.

Andi
