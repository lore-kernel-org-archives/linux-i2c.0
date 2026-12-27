Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798404277;
	b=ikBYihWb+MV3XYHiTrCAc3xTtk89HNNCJRNvBMKPzLV1TsFiSEf3OZorfMatBIVo+Hmm
	 nu5YrLhS7VHvdaeoolJlnj88hUf+dcHlzqSfP5BTeZsu612lxBvg7M4JKb066yks5JhT2
	 Zzyy32ZUFym3sJknVI8kWVpTN5h9MFlrTBxN2B0AGGPHk9PFz4+EnRqDjdDVRoGX4hTZR
	 fKM9Hiizr2K4xFXr2ySvEJ0liY7ncJx1hjWyIDxkkrhaS6znGD8hnXKk0jo5gVma3kiex
	 4JX9NwXkflKpzpkNQRr++xxXXadBGaCwlYOHkZXxsQZ16XkeRch8/pjve4+lwckBvig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798404277;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9XcK5oPo6k7sy8dPBaO/1RcZse+ub1JbkoXGEtk+fa0=;
	b=gm8WTsrrJaDF8WDHm8jbvsjCVk5ITbgKi+Fk51+CjA7VPnFxuhibfwZY0iBP+0Kfxv9G
	 Ypnzb+Z4FCizvoQOiCZdfe2zeZteGN49WKKEV2/pF97rSMW6gcp0pVgIeJ6k2JdhucoK+
	 8l5078vUsV8JOGIn1TUNjgc4SReUiJXi4FCLL6szI5rd3iQbkVa0MZdXJ4Y2kVCIxmxtk
	 vI2M/3syiw3W37mt5qQJNKCeBTTWFGUDO7NbN/AdARMCk7pi14SBJpJ5fMowpqrQ8GA4P
	 28jOs+ezBpN0RHw/MQvz9R4ctBwZqLg7ziAjc9l00GdumXsEDXfRRoWYr5srpDTYSgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mA9L8XrU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96296606A31A
	for <linux-i2c@vger.kernel.org>; Sun, 27 Dec 2026 20:44:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mA9L8XrU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 695E01F000D9;
	Sun, 27 Dec 2026 20:44:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798404277;
	bh=9XcK5oPo6k7sy8dPBaO/1RcZse+ub1JbkoXGEtk+fa0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mA9L8XrUuKNWK7ZGI5nXZgv9sqARtN7dZl/3uCS1Kzhv6On/uD/rRgB8bP8dYLaUv
	 3zHvv/ncHEaN5y4eALX1FeQDnMbpDSCYkGi7IJeD9mr/CIPTfBfvX4Nre4na7LETXM
	 13pPjGw9qp2UZpAq+PUOY9G5ZYTLoWzWT2tzAWj0o78DaFJ5gbrJafP8zRBTWj2Bom
	 w2doRWJ3843tq4XwRl41K+M5S6t99O/n0o3FqNf16E/h2nc+U3ClH8NHQdb5HUpAlN
	 E9T5zDyqLj4mNsvAgGxv8H+IBZjNYekAHeC03X2me+Ml8GGpHhuPZWtBeAgzrssiuS
	 im2BK9RLFR1PQ==
Date: Sun, 27 Dec 2026 21:44:33 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Li Ruijian <li.richking@gmail.com>
Cc: Heiko Stuebner <heiko@sntech.de>, Wolfram Sang <wsa@kernel.org>, 
	Max Schwarz <max.schwarz@online.de>, linux-i2c@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] i2c: rk3x: Only combine messages to the same address
Message-ID: <azF4lS362SdVZZm0@zenone.zhora.eu>
References: <20261225102556.1689374-1-li.richking@gmail.com>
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
In-Reply-To: <20261225102556.1689374-1-li.richking@gmail.com>

Hi Li,

On Fri, Dec 25, 2026 at 06:25:56PM +0800, Li Ruijian wrote:
> rk3x_i2c_setup() combines a write of up to three bytes and a read
> into a register read. This mode uses the address in MRXADDR for
> both messages.
> 
> On RK3588, writing a register number to an RTC at 0x68 and reading
> from the unused address 0x69 returned RTC data without error.
> 
> Only combine messages with matching addresses. Otherwise process
> them one at a time so the read uses its own address.
> 
> Fixes: c41aa3ce938b ("i2c: rk3x: add driver for Rockchip RK3xxx SoC I2C adapter")
> Cc: stable@vger.kernel.org
> Signed-off-by: Li Ruijian <li.richking@gmail.com>

pushed to i2c/i2c-fixes.

Thanks,
Andi
