Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812360;
	b=BcQ1ZRaTHJcEXCl0yQsAp/x9CMl9fm8VT7NrFbdbhy+uh27D+wQu3+ETZBMH4UnxIUCp
	 9NWzcFYRlfhcj5fL4MKUI61Mhi6PeFXESqvbJ33xj7C6RGSCpmQexv3V77orCgTPubMai
	 1I1dvh+v1gPoTgahedX89sw7G0uBGGtctyCSnRDt9qvpCAfAqNxRSAINEKyItm8FzZLdX
	 VcOJr3OWixxBypT0CpIqlpYyzJsM+DiE4pmgv3pgDsVLszqu8PXlMgDsNGqeAmtKMTmta
	 +iInUhefUWLNfFWYCYq/avYJxv1VwVjEPr+s86SgdevLbTn7LIMM7MNqZOigcolLjKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812360;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=oh1rCRMTCrknztq+AGAAE++wcTGLREX3FkyAGkfTBQg=;
	b=IN/WUmJ1Csnbp5X/2/UqntYKUQNC6Vjhi1EFiUtso/T4L9PfwAWW/XbK+D1BCvCNi76/
	 qOSKu/Fr2DUm4d3aGPYmohGNPtLmGJ/pfXPzA2mi33LnOSQFRIww+EwfLqzYpL/S5fZPv
	 /JDLEuAs0ci+XfrBLpgputMPMLigsZckG4dLbGbVR3WKm7aZjIf3jRA814kGd4RE97y6X
	 4k79bweganCZu4ZHoQ7myrKOVYQNYteymco0PjZct1vBRvFOdI9BIhlkt8EcgNQX8ny+d
	 J0grm/+KsGh50ocsJbBqHjiK18xpqChX1+sUta4UFa9kh8NBMxbnVb5T4qhAlxwl0Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lq/K27lK";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD2FD606A31D;
	Wed,  9 Dec 2026 10:32:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lq/K27lK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD6441F0092B;
	Wed,  9 Dec 2026 10:32:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796812360;
	bh=oh1rCRMTCrknztq+AGAAE++wcTGLREX3FkyAGkfTBQg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lq/K27lKmUhVi8PISjfAraMezrp2k0PS5NnoKDozNj1FBRCjIMs7jZySZ8FreF0eO
	 knOawOXzOpqER0xCHfq43uP8YdRZBMxu6+7GylNonFNBro5VCUc7IV7YSPx5caoAL8
	 ZCXAkXzIV+8PHoonhHdauyUWsUyZfDe+nQJdZudTSpnjXTc/E91SFZd1L1jy2VW7yj
	 lm/XxRohrPe6G/HmMKXZsFlnU/uTXOD5kktMvS9zIFj6hcKakb/jePlUBLy8/meJf4
	 DNYx2DKKq3QkjK9NSK3TDbPpswjJCvmms6CXVsAkhUUFBh5ohn606xeAmHaWXE+O8s
	 Ed6xdSzEwWL2A==
Date: Wed, 9 Dec 2026 11:32:37 +0100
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
Subject: Re: [PATCH v5 0/3] i2c: mt7621: add Airoha AN7589 support
Message-ID: <axkuKLeQESMV7_uu@zenone.zhora.eu>
References: <20261202180430.3572052-1-john@phrozen.org>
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
In-Reply-To: <20261202180430.3572052-1-john@phrozen.org>

Hi John,

> John Crispin (3):
>   i2c: mt7621: assert and deassert the reset line
>   dt-bindings: i2c: mt7621: add Airoha AN7589
>   i2c: mt7621: add support for Airoha AN7589

pushed to i2c/i2c.

Thanks,
Andi
