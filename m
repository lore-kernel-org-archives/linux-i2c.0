Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797294898;
	b=S0hf6c4nIEn0AOQcU64YDXiES0bhQxO/t5Npqr2bg3VVkgBn9Gg4JyRr+LKsp0PhZnXv
	 T7Xd6KzqX1KluSiA96tG1WgUnlS0ALTrOGuK3Vuyl58d6W6bCiCcj2A+dvTf6cSntVQP1
	 pEfl31WhVDnmbduHesWGRGzeRvcCW1InLWqZWzUdwb+ZIJTs6Aj/Z0ywEz2Y2XKtrKq7X
	 CiAJm+dcw8tI3nr7wJtk7O4XrdxI9EIe9ajYF7oHJkhbDqtqWrklpqwOeBx2LynhTUY/D
	 AJqb+thN8u1/50eIpexQvxL4+71MJ9iZoi5EmePROJ7+847w2+QZoE7rGFul61lOn1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797294898;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=AGdGdzROCTwHxFv8oVbK4aA1qIaRN+8y/2HXLWWkJsU=;
	b=XhP76qFJnZnq7yQazMFpDWthkqYwCLxiZztTEDPSXVG25P8GiFrjx+3S/MeSSZejS1as
	 jVJejLjLYBP6AVzQ4VnVpPAvnI1BIfcXY/yCrSz9SZuT4o08lxC2BSgPByXIjWsyk8fit
	 vZDGcYTaS1J/n60f8dJOEsF6Dt0SQkDI7hJDj/Zp9U0MFvlCSl5aWBQnCjWlUlrmjVrgb
	 FA6e3jlUblgLS50K7cCFNQM8hThhQReHWolGTKPDrerrXvD+feh0a4b1LYd6eKuK4Lvgl
	 H+NypgU2088FMHQO/URnDwoCKvA+1Al9gbGm2c4PrQdjHN63XAHGxOWQar34fVIdpiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LAXSpOgs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03F09606A31D;
	Tue, 15 Dec 2026 00:34:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LAXSpOgs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D32421F00936;
	Tue, 15 Dec 2026 00:34:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797294897;
	bh=AGdGdzROCTwHxFv8oVbK4aA1qIaRN+8y/2HXLWWkJsU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LAXSpOgs04BsZgC2emYzKQ482OF18bmVub29iQjenNTEb7wKunlM97Ryel1UdEUwK
	 9SoR6Zk5Rf9qEnOhD6mxmxmq3scG5VEUl+uCcOY2JGu30/NOu7KRzb9FZ0B4CYVJ8m
	 64w6LmPOSV4pgiYQrv+J8q3IpxxIfbmrsJ7uUzxLDzhCRSqKcWMC6WzF1Cgg03x+5s
	 pQWIVaEl10Fz6J4oiVE16DQHBkyGYvtpso0g5fNjhsj8PZWAoH6vxR3d7NpqnOQvz1
	 cgR5gXuuLPt5lcBTymztLVSTXwr5DwYtQZZfo6fhqCar/mK13McIu+R0gcSMyt7nwl
	 UkzTHjsoRZ8dw==
Date: Tue, 15 Dec 2026 01:34:54 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Qii Wang <qii.wang@mediatek.com>, Oleksij Rempel <o.rempel@pengutronix.de>, 
	linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/4] i2c: fix DMA teardown and bounce-buffer lifetime on
 transfer errors
Message-ID: <ayCK4Q0AHf4u1fzm@zenone.zhora.eu>
References: <20261212004418.25588-1-gianfranco.mariotti94@gmail.com>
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
In-Reply-To: <20261212004418.25588-1-gianfranco.mariotti94@gmail.com>

Hi Gianfranco,

> Gianfranco Mariotti (4):
>   i2c: sh_mobile: clean up DMA before releasing bounce buffer

as commented, this issue has been addressed by Lee.

>   i2c: mxs: terminate and unmap DMA before releasing bounce buffer
>   i2c: mediatek: reset hardware before unmapping and freeing DMA buffers

I pushed these patches to i2c/i2c-fixes.

>   i2c: imx: unmap DMA buffer on transfer timeout

This issue has been addressed by Mehmet.

Thanks,
Andi
