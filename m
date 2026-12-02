Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224168;
	b=jADjh9WnmZBIOQlZEpystQjXKLzdpq+iVow71aWiYRPtwYmp7iv7Fp09hPoEezGW7rbL
	 D5p4n8lGpfRVDYfMe6deu5FI1aMzZ+IZs6lYZkrhtjagk+yEw+cJ3yxJrovu8xJyT5e21
	 NQhSjbGTlMYX2P+X3nAoPlGwgjLAMDQqm5TiojoerhgKTyh3YmDVvA3Ow5tb8nBpFYlyR
	 pTZFol4ucAVt6tbDhnciflHxZjcNaYnYIYoxKBc6et24aKuWVBHh/ajDsX8y6zWGAcSCb
	 QPWe51hdLkKwOL5/9/H8jG9bnsXtOovfOycV3bgdwRvX1ZuPBk6sLS8J0wcTjaOpd5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224168;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=r+2D6yj59hZ7HqdmiJNciPQSUyR2gEBGx8vi1e/Na04=;
	b=NYmDbFa2RhrH5hZJqF7SnoyFc+C/hkTbycE3PxC8Iyj2ueFIiBQL+HXQCl8UDC8cl2LD
	 UpOSvUmT2bKpHw7X6gnbNoe0jpIomqjS56Q/XVNQH7z4JWJqZTcZ9eZ42ZKetrflko6Uf
	 +q81xtSmTrCDK0/Y/c6NKwKbQnpu8i9OBGQwaLKDernVEd3kGceV2oAx0jYMRfAH9p7h2
	 XbTHoZGL4/O47cd5fqeqeHg1HEvdFeY5hfT/olZuT7DYpLvnBXNhkUOTsVRNwuLMOOrAI
	 xk989U6rsCHo64NRFxd+pwIraIr4KQz6s/VSeyZtkNtv+zXc9MUG3xUrf7WfL9QoZYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gPl14CTF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4789D606A322;
	Wed,  2 Dec 2026 15:09:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gPl14CTF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 406D01F0092B;
	Wed,  2 Dec 2026 15:09:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796224167;
	bh=r+2D6yj59hZ7HqdmiJNciPQSUyR2gEBGx8vi1e/Na04=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gPl14CTF2d6gcGoPqAjWC72Ae6dqqZG3fIJcHywZuNLaMnpTKCAcAiysW/Ugy7qlQ
	 aWHJjoLrbsM6Rzt41bO4LvwTXbrcSKML67okefTRM9XxYdxg/9uCmTR6QkhIYiXFeA
	 S88/ANLdiAWzNFfFgWYrM72EUYwGIeA/kdVMU+QP/FO7sYA2DSel5498vlEXw5335O
	 qI5VvBeKiCIHjpgNyIPLbz0ZllAnECg7VL2htA5AXAqjOrS4K+qk1a5Ah2fJ/Pz0dz
	 8PrFjH0oBaxmHW0/wlTgMGG1DB4OZxTnJmLabds9UC2mYmo1OHoFgVLf4ueRj+5vqI
	 JTIu+djfDmShQ==
Date: Wed, 2 Dec 2026 16:09:25 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Zi-Yu Chen <zychennvt@gmail.com>
Cc: linux-i2c@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, Jacky Huang <ychuang3@nuvoton.com>, 
	Shan-Chun Hung <schung@nuvoton.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Andrew Jeffery <andrew@codeconstruct.com.au>
Subject: Re: [PATCH RESEND v12 2/3] i2c: ma35d1: Add Nuvoton MA35D1 I2C
 driver support
Message-ID: <axAxYeQGI5HEZ-yi@zenone.zhora.eu>
References: <20261130032346.1720769-1-zychennvt@gmail.com>
 <20261130032346.1720769-3-zychennvt@gmail.com>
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
In-Reply-To: <20261130032346.1720769-3-zychennvt@gmail.com>

Hi Zi-Yu,

...

> +	if (!device_property_read_u32(dev, "clock-frequency", &val)) {
> +		if (val != 0 && val <= MEGA)
> +			busfreq = val;
> +	}
> +	/* Calculate divider based on the current peripheral clock rate */
> +	clkdiv = DIV_ROUND_CLOSEST(clk_get_rate(i2c->clk), busfreq * 4) - 1;

I would use DIV_ROUND_UP() here: rounding the divisor to the
nearest integer can make SCL exceed the requested bus frequency.

Andi

> +	if (clkdiv < 0 || clkdiv > 0x3ff)
> +		return dev_err_probe(dev, -EINVAL, "invalid clkdiv value: %d\n",
> +				     clkdiv);
