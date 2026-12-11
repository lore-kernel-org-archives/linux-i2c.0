Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797032516;
	b=iwVOOPn9venFrNKyd49J6antREFoMK5oC0/CE9QH8HOO98Zu1nUxJlWqROpB8RgEcp2V
	 Oy1jdy91tkPfeYFpoQoHcrUZ4sKhQy743DheBIUTacKdI9mEHJNLYW5Nmr+5KShIHKOEW
	 u9UBbKkJ/yzBgZriop3jwQsCyOcmWOIUkPPSKCgoyQdV4SrS/o3uG1n5xHJgNH2xVDcTX
	 MWSA/WgUsEdpvQaha71WDdlPowV2f+IfSHdmYLUOp/NZb3ADL4W9d3smDVe48zc2h6TU7
	 113A1eCEaeoec4GVS2ZvHcBMW2GpGeNgWBFHeYhEP4TGRi30A9kt/ysJ/2mQwZlAvWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032516;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=K4MkyxXzzse9fNfxQT4VPqVorF2VWgNVOn8HElYa0t8=;
	b=osG3UUYAJ6V0Y/r86UtfkxzJ7HeiOoaGh1eCo8XDDllUfTCTNGell53FbdQNIavMS3lT
	 KUDyWVMlJdVctj+S9152CTohFnytn6uylREBp+0+7c8WONovMru89o9hleRXzwo2QCPXr
	 pfRv7SCaAk8LWIK6nASJ73qEZKBDKI0BV/CKW9Eq0fi5ayR4POLCyNR2kdIvzf7TSJxto
	 tyZt6AuMYNCygnvVr+c7+k/xDXnecub08Y+1Xo6LuSNnUcLyaRa0CLOzJIua7yIMRaC+T
	 2MJ5hVfQJmeflrlSYQRCDbZobA2rsOWgWEyo8pzKMnCLXuKgHfj6yxxFt7XGEW9nGGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lJjhBxBm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE560606A325;
	Fri, 11 Dec 2026 23:41:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lJjhBxBm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A88C1F01564;
	Fri, 11 Dec 2026 23:41:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797032516;
	bh=K4MkyxXzzse9fNfxQT4VPqVorF2VWgNVOn8HElYa0t8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lJjhBxBm9I5TJ6sMS5//AE9KfSz6joMr8fg9OrEZ5mSfy7bhMD+HTWRECtThi3n1b
	 L5cZ0MkBZQznx1Qm3lQdwfWfDLiGWr7oRM5o0/HbqHgjUpJ/jOYKK8LUcrV79eLQbV
	 JlsUPY+0VW/CIEI0bGygbXPcJOfHbgU8kqsDA1sEGRMjEI2EEMv4lS1p/wTVyvoglB
	 vp8CkSpLkeVE2qyMnHMLPhx4sKmW7ZrzizgL3u+dCOTtaq0WZvwXT8TrS6YV1rEzqh
	 709hnZ0U91yMZKqAyE191Qy0sXRUx5BD9ENJAWFj1ngTamZds56ow11E+85SJ4EcUM
	 17pww/DhypqoQ==
Date: Sat, 12 Dec 2026 00:41:53 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Hex Lindqvist <hex@freenixos.com>
Cc: Ajay Gupta <ajayg@nvidia.com>, 
	Wolfram Sang <wsa+renesas@sang-engineering.com>, linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] i2c: nvidia-gpu: Log transfer timeouts at debug level
Message-ID: <axyKJ0CYvPV8s5hT@zenone.zhora.eu>
References: <20261114013235.1239905-1-hex@freenixos.com>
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
In-Reply-To: <20261114013235.1239905-1-hex@freenixos.com>

Hi Hex,

On Fri, Nov 13, 2026 at 05:32:35PM -0800, Hex Lindqvist wrote:
> GPUs without a USB Type-C port, such as the GTX 1660 Ti, have no CCGx
> controller behind the ccgx-ucsi client, so every transfer to it times
> out and logs:
> 
>   nvidia-gpu 0000:01:00.3: i2c timeout error e0000000
> 
> The caller already gets -ETIMEDOUT and decides whether it matters. Log
> the timeout at debug level.
> 
> Tested on an ASUS TUF Gaming A17 (FA706IU, GTX 1660 Ti): the error is
> gone, and the timeout still shows up with dynamic debug.
> 
> Assisted by LLM.
> 
> Link: https://bugzilla.kernel.org/show_bug.cgi?id=206653
> Link: https://lore.kernel.org/all/20200921180840.GA18032@ninjato/
> Signed-off-by: Hex Lindqvist <hex@freenixos.com>

pushed to i2c/i2c.

Thanks,
Andi
