Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170603;
	b=elB9Kjl8xFYtRgCrsG0oE/Y1da/SC8GRXVJMxYueD8qZGADSKupJp/Zf63MpD9Hrvflk
	 NA2TrrG1kAqQ+roWwEHxqjhzoVu7TVlB4rii3XWIX9jvquZm99Snrht+0Gnpv914xXyJG
	 U8VMobfusyn71ojIPHFE9t5iVwUa8+xDKDYJGKSfa9ysGp96agHWz6S4mgkPewA0q0B9J
	 DLCfqZ7/TgbpWvEW5iH+J72olJvL7Rnz+c41jl/TEYUb9KMyqNvwmDNvaPXjt6CMxPqPp
	 s6Vn9ppTpwILY+aLWTAx//f3u4jervEP8kKnKJktnNgOWXBkLjCCNJWnlw5VPIne+2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170603;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Wk58crcmJxpOYMaAFgVyn8AUq3VRwetKZFsXD5m3OwI=;
	b=cpyI3+ULIGMm/6T7jul6PnR0aq8kGtr5FQPi8XW2hhzrCQRyJXIHQpQVvzLGCT4rQNun
	 iAnI8OG+rIqv5INE053Wrd7Ws7wBkUvjNigfDOnLjntJIRZ6GJ1jfNNP7wb1wV+X6pa+v
	 7lexPDn/D/8IEhhJDEjbIUJPUYE51vNxDpxsVFQvQgWgCRb3vUtCXPROF6SYgZ/pDdw/2
	 Cku5rZGW4FYBKRCEULmXBeij0oV03/yBDnGkaSuRlqzjMVGgAPlKYyBfyETPOHdADZjvw
	 Tqhqm3S3DSucVAZzbVfLXtgUpB3nrgbM5HOh4XDWYvAQqA++ORnz2OjAJ9V5K2FGYAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oAyMtEF0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0FBC606A322;
	Wed,  2 Dec 2026 00:16:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oAyMtEF0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4C7B1F00896;
	Wed,  2 Dec 2026 00:16:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796170602;
	bh=Wk58crcmJxpOYMaAFgVyn8AUq3VRwetKZFsXD5m3OwI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oAyMtEF0R8RZR4SZxb45n/DYsZU0ezx1UELiJQLFDtP8VUFH2/2sAv0IxkVQhyU6g
	 dczm2a8VWHi018urrwPLpg7CwK9qu1j/4AkRy6B0ipYhoSv7EaRQ+uiZIyJ+Wu9qMY
	 KpsnjicME4Z7LYonxDK9B0hcNpG1yxS/nT9gWi0ggMheg39bqnEdQWgi1Gf7stIMXQ
	 AFyFTPw8k7tEKWOV2/xE90UgeHh+dgDkl6HySWg404vGh7CwzhZ9N/Jug1Vkc7987H
	 ffzc7x81vjd7OMDxM97ow/LzOTiLPlRwTEpmElbOrpfGdezvw4hRp2MejfY5yA8rd6
	 qgGFNz7N7piCA==
Date: Wed, 2 Dec 2026 01:16:39 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Herve Codina <herve.codina@bootlin.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Rob Herring <robh@kernel.org>, 
	Saravana Kannan <saravanak@kernel.org>, Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>, 
	Peter Rosin <peda@lysator.liu.se>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
	Allan Nielsen <allan.nielsen@microchip.com>, Horatiu Vultur <horatiu.vultur@microchip.com>, 
	Daniel Machon <daniel.machon@microchip.com>, Steen Hegelund <steen.hegelund@microchip.com>, 
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Subject: Re: [PATCH v10 5/6] i2c: atr: Set adapter physical device
Message-ID: <aw9i0xwpABVtPX-s@zenone.zhora.eu>
References: <20261118133927.366482-1-herve.codina@bootlin.com>
 <20261118133927.366482-6-herve.codina@bootlin.com>
 <aw1qxUWguBWqroT4@zenone.zhora.eu>
 <20261130145039.2951e152@bootlin.com>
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
In-Reply-To: <20261130145039.2951e152@bootlin.com>

Hi Herve,

> > > @@ -824,6 +824,7 @@ int i2c_atr_add_adapter(struct i2c_atr *atr, struct i2c_atr_adap_desc *desc)
> > >  	chan->adap.algo = &atr->algo;
> > >  	chan->adap.algo_data = chan;
> > >  	chan->adap.dev.parent = desc->parent;
> > > +	chan->adap.physdev = desc->parent;  
> > 
> > Can we drop this patch? dev.parent already points to
> > desc->parent, and patch 2 uses it when physdev is NULL.
> 
> Yes, we can drop the patch. I though it was clearer to set the value even if
> it matches the default value.
> 
> Do you expect an new series iteration with the patch dropped or do you plan
> to handle it on your side by just skipping the patch?

I replied also to your patch 0. I said that you don't need to
resend, but I need an ack for patch 1.

To be honest I can also keep this patch, just for the extra
clarity you want. Perhaps this can be clarified in the commit.

Andi
