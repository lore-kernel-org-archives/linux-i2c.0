Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133880;
	b=CdlFNrALIwl/Shuo4wp+D3XtE5Rv+W9uhQPiKDV+RkSAUN0QF7Yd85z5L/EZcAkrv2jB
	 qgH+5TVT3fBAg32Jf8IccLmAzq7OiiN7LgUHflO0OPIzWOMEoYKrvDLUO6gzUmdxOEDPe
	 Kcbnxz/GqotAuT+oNkolrL3Mu9GxODHmx9emjneo9aNCZ8+J2iCY7BSE9e3XWVgme68lT
	 2DV31BHERlZSJ0bJU9Pb531QQ0SrqGlPHSg8JUgkkex4nKCLVMvwbTZVYrsdAYQNDbew5
	 rxxujp8nqzWElurC8bs9O/XFCtCEGqr8SpiNNCdYTSMfDoaohdRCtYk60VlOUaHbykA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133880;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Mv5PNgozSI90W92/AvjglSE/ep43bUNXy+lOUSAI7wI=;
	b=Z5diNU1Hki7tDCTZhp2n52GMFc5yVgce5LV5MCjVxR5HmjPqr6sGbR/LQrzHLuHt6PAe
	 mszBFJAvDEVaWonmc9aOC7dU5U3t+ZP8llpvxBUxrB1H4IIufN1ugEv3YDLL5LuUL6aax
	 9cxjxSLDtOqzxzWvmHfJubnBXkUR6GSwtBlpLmHsweiPXP4NUxbOqkL9Rg/unYRmAsNHk
	 yUGtfNFJUKPpA1BIYuqBGanHU+IXLh2dgE7ojQTNpEbKWyvlgsdO/ZvRN/njggtpop/Cl
	 hVmPueCGla+APd17RxuL5j03XZl+OfhRCYK9Xz4NwWVDgb8jaspuLj7WU7WGBKLIHHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WIkj6iRU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA539606A31A;
	Tue,  1 Dec 2026 14:04:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WIkj6iRU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 496781F000C1;
	Tue,  1 Dec 2026 14:04:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796133880;
	bh=Mv5PNgozSI90W92/AvjglSE/ep43bUNXy+lOUSAI7wI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WIkj6iRUVO/1yN5a4fQUc/xTDYji4U/Fp4g2TidjMjgS1pyE0CQUlHVv6APp+LkvX
	 G4JuL18xn5HOx+h0zoxMzZaNMBoY1vOV4QhDMsepq0P2Eak6t6G+N96M1flA+iT6jE
	 Z9zyFVMN20NW9IB8DdaVYk2Vk+DJbrCoxA6iqJ3wvhU0CF3yATTUxoxfIGQQdlUf+L
	 8Bd11XIBLlZYp2C/T2GDO6hSYdQXOFyMitqYGwGKSTb3liunvHK7HX/ERLrQgVEtDw
	 nZbghV/L52KKGVFCHFtcLbXslO/Z1+oJ6xy0zlBOm3cz7sjljyvE6G09n7ojA+8OTL
	 07XEPZ7B0UrUQ==
Date: Tue, 1 Dec 2026 15:04:36 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: John Crispin <john@phrozen.org>
Cc: Stefan Roese <sr@denx.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Christian Marangi <ansuelsmth@gmail.com>, devicetree@vger.kernel.org, lei.dong@airoha.com, 
	Linqi.zhang@airoha.com, linux-arm-kernel@lists.infradead.org, linux-i2c@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, Rajeev.kumar@airoha.com, 
	upstream@airoha.com, Weifeng.xu@airoha.com, zhengping.zhang@airoha.com
Subject: Re: [PATCH v3 3/3] i2c: mt7621: add support for Airoha AN7589
Message-ID: <aw7RHNwER6VvW7Is@zenone.zhora.eu>
References: <20261116175343.344425-1-john@phrozen.org>
 <20261116175343.344425-4-john@phrozen.org>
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
In-Reply-To: <20261116175343.344425-4-john@phrozen.org>

Hi John,

>  static void mtk_i2c_init(struct mtk_i2c *i2c)
>  {
> -	i2c->clk_div = clk_get_rate(i2c->clk) / i2c->bus_freq - 1;
> -	if (i2c->clk_div < 99)
> -		i2c->clk_div = 99;
> -	if (i2c->clk_div > SM0CTL0_CLK_DIV_MAX)
> -		i2c->clk_div = SM0CTL0_CLK_DIV_MAX;
> +	unsigned long rate = clk_get_rate(i2c->clk);

Please do not do important assignments during declaration. I
would defensively check for !rate, it's a possibility and we
should check for it.

> +	u32 bus_freq = i2c->bus_freq;
> +
> +	if (i2c->soc->ext_clk_div) {
> +		bus_freq = min(bus_freq, I2C_MAX_FAST_MODE_PLUS_FREQ);
> +		i2c->clk_div = min(rate / bus_freq - 1,
> +				   FIELD_MAX(SM0CTL2_CLK_DIV_EXT));

DIV_ROUND_UP_ULL()?

Andi

> +	} else {
> +		i2c->clk_div = clamp(rate / bus_freq - 1, 99,
> +				     SM0CTL0_CLK_DIV_MAX);
> +	}
