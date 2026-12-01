Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796165661;
	b=l9+kzMMcRIzYeEC+ad4mjw0TdlDB2oefcrzdAy4M2CK6IH8vXwv0xXtOPyfQawBYSMQW
	 uzGRiknjbSEpab+1VZZZ+vp21isaODWiGw8W/N6g7/HlmVnYGH106sw34M8q83tN3KRIx
	 pm6CWksTf5xH7MSp0lR0izVBRXr8Rbt8hYNGnZybI2iz0eCRFMLw+5hNLMPk/fBGiZgMg
	 pHy1efeMHq0fklVxC89Olme/E0URuUEk/t6+B8yuMhLKaPgE37S07HUxn5Y41ObEDEqKV
	 qFSX7ymAMxuKcNal5fmL8sTY9BfRQPbSy6fFAqmYCjud3n77LrzLyzdioinu7Azih/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796165661;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=syaRq/et8pivFSFhqcUp8c2E6biYkXUEmvZ2cri90OQ=;
	b=IfDhzmfBOIUj/pBotLzA7njaNDnKmspCUCxPftkT5HyICPw67vmSBg4/eT41xMW0+IlC
	 1Xbijag0RKfdkC8wehvfq8Av9CC6CLayJC+3w+zo++AvOV6Qj6/kKUwa5tjdsbV+BqJmp
	 S7tcaV+j4kqEBoA8FXw52KvBdgiibzpWFh5J7JfvXw+uEKRRY/ruJ44EVWc1fySuE3sKU
	 fxMufcfxJXQlJ5eAIzUTto17YsJ+ILho1a9IucrLz2WLpcbiPeEfxdQnUvWxhUnZZA+hk
	 dfcvlYs1dr5Bc4t+8MiKTAu072lQT7xwF2Zzn03CRGL9i8T3njItPKOmTl906Lio8xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ndmBezHV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80845606A6A5
	for <linux-i2c@vger.kernel.org>; Tue,  1 Dec 2026 22:54:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ndmBezHV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F53A1F000C1;
	Tue,  1 Dec 2026 22:54:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796165661;
	bh=syaRq/et8pivFSFhqcUp8c2E6biYkXUEmvZ2cri90OQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ndmBezHVpj2YdiD+mnVR//SfkKv2xRGmNjX960H4kKVeGarVQHdfAOYceDsjBXJ9b
	 yMwFC44Kk1OZAlizFZl69tDnYDLrWnnkpw5Fh4QQfnscDmHMO1T4LtHjGWszB7J8la
	 jbaGODpMtVvN8KcVhld5p1sLxPRkdbIFTGtPurDaW9nTDq8u5B+QxTGUeOHyGwDMxE
	 RPEb6xE33SYxvLO1V2DiI4oEwPES9Av2KYSVBfSSO+GnZynCzSAHBmUmld7p73GGsk
	 LxA5dL0H4Zp5OSYJ3jcDZNDFIpRKGeMXUB+VoWiheTLA31IUyKmI3+DSSTwgKtegGF
	 kQSttk2h0FCZA==
Date: Tue, 1 Dec 2026 23:54:17 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Stephen Howell <howels@allthatwemight.be>
Cc: linux-i2c@vger.kernel.org, chris.packham@alliedtelesis.co.nz
Subject: Re: [PATCH] i2c: rtl9300: set sda_num before registering adapters
Message-ID: <aw9P-YrmM-GMIbLl@zenone.zhora.eu>
References: <CAFfD0u3qvKpSntMzhLqs-K9ppoUbFNkxG1gVUX8NBqYvpvpv8g@mail.gmail.com>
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
In-Reply-To: <CAFfD0u3qvKpSntMzhLqs-K9ppoUbFNkxG1gVUX8NBqYvpvpv8g@mail.gmail.com>

Hi Stephen,

On Sun, Nov 29, 2026 at 08:22:29PM +0000, Stephen Howell wrote:
> From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
> From: Stephen Howell <howels@allthatwemight.be>
> Date: Sun, 29 Nov 2026 20:00:00 +0000
> Subject: [PATCH] i2c: rtl9300: set sda_num before registering adapters

Please, format the patches properly next time.

> rtl9300_i2c_probe() sets i2c->sda_num to 0xff after
> devm_i2c_add_adapter(). Registering an adapter probes the client drivers
> that are already registered, so their first transfers run before the
> assignment. sda_num is still 0 from the zeroed allocation at that point.
> 
> For a client on SDA 0, rtl9300_i2c_config_chan() sees
> i2c->sda_num == chan->sda_num and returns before it programs the clock,
> the SDA and SCL selection and the SDA output selection. The controller
> stays unconfigured and the transfer fails with -EIO.
> 
> Observed on an RTL9311 board with a built-in pca953x expander on SDA 0.
> Its first transfer failed with -EIO, and the expander stayed unbound
> until it was bound again from userspace.
> 
> Set sda_num to 0xff at allocation and drop the later assignment. No
> other code relies on the value before the adapters are registered.
> 
> Fixes: c366be720235 ("i2c: Add driver for the RTL9300 I2C controller")
> Signed-off-by: Stephen Howell <howels@allthatwemight.be>

pushed to i2c/i2c-fixes.

Thanks,
Andi
