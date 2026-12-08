Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727913;
	b=ULnV72MyZ8cOF0o9SLRl5Z59aPH/4+4BWrhOZ3+LtUj31dS4WdFXLNWs4E59m34loxZQ
	 k6wIk4rvU/I0/G8kLpOEQRdqrnR+7uojEOyp5+oTex8S612LWH0Om4OQKaPiaeOb1Sgrz
	 7IuOdq3iqO1TTLn+PsPTb7GTGDXqeg5T/Sji0BZiBMooVZyBuvQSpRVQN4IcShSyRDFYN
	 muKJ/OfdnKA9NqKZTWg5NZHMTqTzaw9da0Sy5UEF3UhT2iTWzgTt/ThZcVEHoh4Lb7BVB
	 Bn70ms5sB/8nby/AONEGTTV5MACy/fLWZ88S766bAdifvsXBhGOBr05c4cPLmMCBChA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727913;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=b2T+mocrJwCwUjrnxgn1bl3yEhF1zDWstQ3mundF5cU=;
	b=4iprdwm/ZJmeNdgBiJU67yNtgbp1Ckzi5b0JaWHXRpCv+tbGphQy8Wlew4F/9c5/YJom
	 nwP4JrfZ/50gQhFrNCQbf2Axv+bpymjUGxeoopX67CU05FYiEkUifoJI8oCBpqL7XfsKE
	 ToszvfBtWlFIX80w8wy50lWETeveeY2390ea/ZFwgr31/SE5YXvhlezrA6boAyj0NBWsX
	 psZDaeVyoXoVNCjx8CwuKhMMwvdtFhArRGhaZdwUw/O3pqvBqNbfQyPqrKDLiKSbPEopj
	 o4T5q3nquBEXsJXZdyA4kwqgwGRTK//sJM/5VRSm3GbupygUpcA/5b8kyWNgDhxLXSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="dRl/ytXG";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F5C1606A32D
	for <linux-i2c@vger.kernel.org>; Tue,  8 Dec 2026 11:05:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F5C1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dRl/ytXG
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so43183475e9.2
        for <linux-i2c@vger.kernel.org>; Tue, 08 Dec 2026 03:05:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796727912; x=1797332712; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b2T+mocrJwCwUjrnxgn1bl3yEhF1zDWstQ3mundF5cU=;
        b=dRl/ytXGia3AHQDtokD9N741yjRaGv3SyskwB1MWpNsKtU0OV6HIOBzMT73o5JDVuh
         X9piWdItyqmxqOfbyHdgw/S8yWxjVXRTWazWgecMtd1+I92DVN2ySOuIA3UIQBjSCMss
         y/t/+S2C8jM8eTQL697WTAaghhXO9wEc6QB/cZ3VOdJ8RL75YWvr3xMTln6Z+ZHD1FLP
         24MAV8rfpH6i3mGMD765tlqZCJWYRrWDt32nhZEI8UcW8QWOIiEFa4M3yNOJA5TrUm8G
         y7zRweN2t1A9erwi1KiVQe9zawV6Rs2Z0s0cG0LRrj3rBgTaVy0sNqGyV8YdGQkeSL2+
         5x4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727912; x=1797332712;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b2T+mocrJwCwUjrnxgn1bl3yEhF1zDWstQ3mundF5cU=;
        b=ro36VBt9PUugaEnoDI+wZN+wxhWPcnoHWkAQOI7DS1OIfvYmybTtumH89+xEIbeN8s
         i16QRbBMBi+rMA2vnkBDol8GhzD5ja5L0OwBx7GzSSEBicfGJe/5cH4tSNIRenQ3ylsV
         BRmWUh2KiWSCwwOz/P/y3BiYj3goXipwRjx+Fs6/8xG1xdYx88LThx6VsdTN3XWwFIUs
         t1hHVypkR8e7fZbgqdPQ/QyYiEheNF5KK6+GQLkhtx+OnGATkdig5SL9+zOVFwqCzWhJ
         hgtdr+hvZmncbf6IumvGkO3PrmZ4seYQoSmRdXd9xMNzLiaX0K2JlAxOxtI2axACGlCE
         e03g==
X-Forwarded-Encrypted: i=1; AL+hErEkKXe01Owd1a9E+ypO3xvp6InPQ2xTufcD4ogQSJfQ/9/zNuwBWTwOm22zQ+uyxTWAZGgPMg0Jt78=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Kj0HJ2Hkq5K4jmfnqvh27r7ycx3bcp2psTW+sGj7MoWp70Pq8
	rtA9wonKYcQJD0jZChfoPr3kW2+o+V8ySjxMPS3DfgQGxae014o3UO1WPO426VV6
X-Gm-Gg: AZFdTZf6SVNJGq69YRMMXXXhLTBmQfeVzvaKQDd7t8ebuIi/qQF50HtmguDimh2EUBv
	t0cctUt/cRSPfGQlwh9r9CYirr3BfVhib7LGDfwf7FRWQF/sFnuWUrNI8v194zKWUrED/IF9VDH
	lOr0m9gN6lwua7Jfo3dM4Ow3vk+PjrIx3bm2En31queF379aNyJaOBO2IhxAwEfkLhfSRvpCHW5
	Wl/xSTjq/l+Z/IBGfL1veKHkj954ziK5kgvDDkvzIQEw0qo01e+vxtXNTg/3UMFOFEZJ93QhxSo
	VRN2QcgplYMpaKe3R2PdCA+pIJwNpbyCNV6B6Ss3Wk4BOYgYPrZg9kXgYPKxfc9C6CF+835XCEy
	YkAnLJ7j7wytiqWIiRfyeJpUrRIPzpSH461A6Xl/v8JQE4aPEHec6zsnsMaIqFSIi6cDbsQpeI/
	sSRaFw/42CJQhkkkN0+jmOKi7xNgIPsse7hfkVs0n9n3Pb60HRL0Aibr3qgjDh9xZ52RqckpxI2
	hlX8Q04QYHTw1qSaoESwfrLSz/bPgoNzdoMHzoSbjnehlguT9ygghaud0mvzG7nya6mtN0gd7Vh
	Nn0/5tj3oje/30iuleQnv6v5i5WqxH7r2JbrVazcqbM06cH7rCmSHAZFeFnWalO/
X-Received: by 2002:a05:600c:1d1f:b0:4bb:68b9:f610 with SMTP id 5b1f17b1804b1-4bbeb850fb4mr262350855e9.9.1796727911681;
        Tue, 08 Dec 2026 03:05:11 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07c52957sm45296395e9.2.2026.12.08.03.05.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:05:11 -0800 (PST)
Date: Tue, 8 Dec 2026 11:05:10 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Geert Uytterhoeven" <geert@linux-m68k.org>
Cc: "Graeme Harker" <graeme.harker@gmail.com>, "Finn Thain"
 <fthain@linux-m68k.org>, linux-m68k@lists.linux-m68k.org,
 linux-kernel@vger.kernel.org, "Wolfram Sang"
 <wsa+renesas@sang-engineering.com>, linux-i2c@vger.kernel.org
Subject: Re: [PATCH] m68k: delay: Fix rounding of short udelay() and
 ndelay()
Message-ID: <20261208110510.5f99370c@pumpkin>
In-Reply-To: <db8bc56e-4bb5-451f-9e84-461f02bc57c4@app.fastmail.com>
References: <20261207183029.02ba4658@pumpkin>
	<20261207193340.1754503-1-graeme.harker@gmail.com>
	<b7efd7a0-640f-4e41-9558-4e4a83cc0755@app.fastmail.com>
	<20261208091303.7b0dd369@pumpkin>
	<db8bc56e-4bb5-451f-9e84-461f02bc57c4@app.fastmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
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
Content-Transfer-Encoding: quoted-printable

On Tue, 08 Dec 2026 10:43:38 +0100
"Geert Uytterhoeven" <geert@linux-m68k.org> wrote:

> Hi David,
>=20
> On Tue, Dec 8, 2026, at 10:13, David Laight wrote:
> > On Tue, 08 Dec 2026 09:26:15 +0100
> > "Geert Uytterhoeven" <geert@linux-m68k.org> wrote: =20
> >> I2C:
> >>=20
> >>     drivers/i2c/i2c-core-base.c:#define RECOVERY_NDELAY             50=
00
> >>     drivers/i2c/i2c-core-base.c:    ndelay(RECOVERY_NDELAY);
> >>     drivers/i2c/i2c-core-base.c:    ndelay(RECOVERY_NDELAY / 2);
> >>     drivers/i2c/i2c-core-base.c:                    ndelay(RECOVERY_ND=
ELAY);
> >>     drivers/i2c/i2c-core-base.c:                    ndelay(RECOVERY_ND=
ELAY / 2);
> >>     drivers/i2c/i2c-core-base.c:            ndelay(RECOVERY_NDELAY / 2=
);
> >>=20
> >> 5000 is rather large here. As this is just used for recovery, I am
> >> wondering if using mdelay() and increasing to 6 ms would make sense.
> >> But most m68k machines do not have I2C. =20
> >
> > Aren't you mixing us and ms here? =20
>=20
> Oops, skipped too many digit triplets; udelay() and 6 =C2=B5s indeed.

How about:

#define ndelay(ns) \
	(statically_true(!((ns) % 1000) || (ns) >=3D 2500) ? udelay(DIV_ROUNDUP(ns=
, 1000)) : ndelay(ns))

No one should care about the extra delay - it could always happen
(and probably does).
I do remember some system (forgotten what) where the delay loop wasn't
actually calibrated properly at all.
It was all fine because the function call took far longer than any of
the requested delays.

David

>=20
> Gr{oetje,eeting}s,
>=20
>                                                 Geert
>=20
> --
> Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m6=
8k.org
>=20
> In personal conversations with technical people, I call myself a hacker. =
But
> when I'm talking to journalists I just say "programmer" or something like=
 that.
>                                                             -- Linus Torv=
alds

