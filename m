Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796660941;
	b=5s90eiw7otxwjGpx2R+XxwVcQr1OWDSQcB0qrfnqq/1VWBukGKfz9cYECbgZAiKluc32
	 OZ0CVbLDpydqswyKh5KpDlkTXZ9O2icpHyhGNR4eaN2yBCG2diW4P1Okf30rbxg5q0DtI
	 IwORLc36+6LeTGy8gtnRcf9dHKWNO8k13C0XqjfO3oyhoDVcaRMRyjBOxWMb0C8PoICtP
	 K2xppNia/NJZIz1c8djWJ4wt0nqbXYNKQ83lQAoVNrx9ulu/dqmf73gogrnjFeKYFDyon
	 E6FTcUWYu6HB7jsDuyeJJt3RRhfqOgwE714VVk0C9zxPrUTpwQ46pE8CW1Sr3Kzn6Nw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Gk5o/OYa83FvDMNgG7T1Xd9Hc11gWrh1+NIpfqXg5co=;
	b=f5rrjudYAc/2UDQ3ml7OiCt8R+tzxCJQT1k0RrATInpkhcueu42sJCf0L4F4WWH8WcyD
	 eOfI6ounDrwoZJfHUBenLF6xOfqjOMS4l43ovVA2PTLWteevdEt+bEOCgW+sbU4xUE9Wd
	 MX2fhGffaUIjCkjjd2E7x3P7EkNWAu43qf/jSzCWc5XPCCvclUeCxacrnZy5yLbjBVx0Q
	 eRVhSD6RQ6C3tEEdwzOdp00aRvgUxy9pQK+FfYbBD5BpfokX6volSbjg9+ATYZg2fr6qd
	 krBcjt/QWLmusYOsOfbWppOX+gS0l2qxEE2I+8yVHdH4XuoMto5mv72lfJWZ38f18zw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZzEGMEUO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26936606A334
	for <linux-i2c@vger.kernel.org>; Mon,  7 Dec 2026 16:29:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26936606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZzEGMEUO
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3ae25dcbd81so29018811fa.3
        for <linux-i2c@vger.kernel.org>; Mon, 07 Dec 2026 08:29:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796660939; cv=none;
        d=google.com; s=arc-20260327;
        b=BcA0U7K0BAM4T4JjLMs1hwq8D5xRWQ5iHw4RNHAb7IgY/Dxk5/EU1zC0Go57cjdqxj
         AWOMKCfT4wXHeIvfY1zSK4HlqhLkqBfke//kmMWRQ+cJwNa4/mGJHCs0Px7FlFSq6ffW
         Ij2DkkdCQCcOL3m3NWHN8IeP9PJ2jvGo/7vGoC4em8fvzcmo5Zm02vFFPaRgFHgLldEU
         XrlU9xJ1tiuZFZpYJyTszQMadrSq0yoBadJJ35yGo5L2AOL9asF/A8abU68Hj0r092IB
         UfxVgS70ivsp/sJUkePrdyG2Brqw8EgISBHgCwLqspAcX8xcJ8r/Pr38p7HcQHS9hmB/
         FxXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Gk5o/OYa83FvDMNgG7T1Xd9Hc11gWrh1+NIpfqXg5co=;
        fh=VWdj34uHxfRYMwRJ4lQaWtLCU8x7nzltYPKxDOcrj10=;
        b=efMA+kY+MrX8/VV9toFCnchEIWQcjjTe1R7yJ4bCa0qSTee9ZVWv5AXqSfjFMJ+I4A
         zxr6lVVRCuMNRxdJuN2vwPyOV+lULjGBVAh+Hj3CgTp7KZLF0IDdXfKO9wASzlf58Q0u
         1txi+I4CPskEddfqYIjjCsAtsgtMUAq974wO6417WS0DHpsrglodHWrFbmCuGYT6ysTd
         6bi0s8psrxV8qIoOAN0HwKXIqqilHCWqGGtUK3mqy1SLfRU6Zqtl8WmJJPq7vjXigFCc
         sX5xjc56os7Um561dpF8Wg2HceThTXukzNpPKu+mkRXPqwOy9+3VQs7WS0OnFxtIge3f
         r3FQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796660939; x=1797265739; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gk5o/OYa83FvDMNgG7T1Xd9Hc11gWrh1+NIpfqXg5co=;
        b=ZzEGMEUOXlB2o8q/dCEMv0x7nL5JrNuvTWBNRhxdkz+PQmcwa/IGOi3qW6GNT61Xc/
         CDH/14BJKYkhY5+noCR9d3EYN+IqztY3dnjhrhuiE5OwXbaiHs0qX5CChQiMUop5h0lL
         71BwypRvYurcuHVj1j51pyRA72/FvUsV6rLy857UIkfFE3Q9EYs7+Vp5kKWtqi6awC2o
         eDokRndDFRH3X9SpUQSJENdH8tkpdHYr8+sU1qW17B1+3rQr/dwzTGP9G8iJxZfNQXC6
         xrx1lj+Ci+hixo+oHTRzy13b7pXOR7oBSNMUYCRLZkeRvIeZuqlIkG1TMvx2fCGyGJEf
         zRVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660939; x=1797265739;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Gk5o/OYa83FvDMNgG7T1Xd9Hc11gWrh1+NIpfqXg5co=;
        b=erj/WaOi/+TeNUtRF9BgXQv9Nd3In7a8Fe2EoHKpv3/folK1EO01K6TwtbwsV41P57
         SZ9ZQONPQBWLMqXF4SkndnFXDZ+V2VYmrYzrExZDUFN+uWEx6Oe0ZaqSbjROgg2BFimN
         XHMBt1++nXyyLAHwSMueDWjkh+raTELv/eRRMVX4nijGS3Z7VstZGnUuQ4mTkthdQ68G
         rsLFYbGj6c+rOS3bhVyJRkVXpzqvhS57IGsySa8nKnWJ5WV1SjBsQ2rSnTfxgxNhX8fe
         zBwkJKSj7B5tUiqdD7/aZgWxjNtt4YcuPSdK6wddo81amzOhEZK+NPpPTWJzgcxoxgvH
         0fjA==
X-Forwarded-Encrypted: i=1; AL+hErHnmveEubKTpNvIWoLXyr3lzeazxO3j3vG7SSDxdyZkkBLFXMBbjLkm46Ng54aqPeJM4ZtEVZ2JzFM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQt/tiPVzL+mi08q6eDtva3r+MLlsywIDyXrurGSD+Mvi+CbAX
	BAbDqfKUBUmDKLLDdtbPnypvMHS6SO2G3kFEWXkNMPcre0f9EiVuhQogkZveKxGFcSA9Xc6wCkw
	dRLnhCSruIpxofJFgGobnelVwcfceS8o=
X-Gm-Gg: AZFdTZfqQJIKl8Y3jMYMY9KEVlIQiOAxamPGA9dEq+xNpQqChW4Kh3XM1JBPPM3y+Te
	1Q09sPQ8sNQ9FXc7O3Jzeed9OqkVZaK0nX+JJTMIcFgX8mo+gGGRQx2jdr2Pt445XoSPlg5iLF2
	p5gIFbFXC5iHW9UYRHURJTWJE/AQnKsQBzs5kEkI37RjV+q5jWcQHQTUzfpJqI8dI5mUg9SxbE3
	7UGRjaBaNSFSI2b7HXHEUz+rkNvQnluuibiaj2Huc80sTyiGJTgKr11KlIvEPgpA1dC5rVp0Ktq
	g7vb1uNYVkoqR/jG/qQwAsZjf40AqNT8sSYWnHHVDJ7HQUUky/d6NMFG581wWdpvrrSHKvt0AXG
	SX8XIjBerD4+ExDcnuWd41QbEcDmVxmGmc0M=
X-Received: by 2002:a05:651c:a152:b0:3a8:380c:9fb6 with SMTP id
 38308e7fff4ca-3b0044f8906mr25296781fa.28.1796660939263; Mon, 07 Dec 2026
 08:28:59 -0800 (PST)
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261109155743.83740-1-muchamadcoirulanwar@gmail.com>
 <d644f5de-42e4-481e-a2d6-799f5bd1fb3d@kernel.org> <CAO26r3TC6E=Fp41r+EkwCdxSj+Hf77Tj0qTOM9Vztg=D4F5Nfw@mail.gmail.com>
 <877eb91f-6116-4c25-b61b-5896e892b445@kernel.org>
In-Reply-To: <877eb91f-6116-4c25-b61b-5896e892b445@kernel.org>
From: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
Date: Mon, 7 Dec 2026 23:28:47 +0700
X-Gm-Features: Aa3M54rk71W5JCA260aeQiQBd1oEeQKC9kEvUM7WWvgXlFOMagI6YqIiY_qth-s
Message-ID: <CAO26r3R2NtHBcc-m42XLvhxucXufDne=hd1mS_b8wNbh-=6+UQ@mail.gmail.com>
Subject: Re: [RFC PATCH v7 0/4] iio: position: add Rust driver for ams AS5600
To: Joshua Crofts <crofts@kernel.org>
Cc: Jonathan Cameron <jic23@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Igor Korotin <igor.korotin@linux.dev>, Danilo Krummrich <dakr@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Alice Ryhl <aliceryhl@google.com>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Mark Brown <broonie@kernel.org>, 
	Andi Shyti <andi.shyti@kernel.org>, Shuai Liu <847807867@qq.com>, linux-iio@vger.kernel.org, 
	linux-i2c@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	driver-core@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, 4 Dec 2026 at 17:01, Joshua Crofts <crofts@kernel.org> wrote:
> >> How about adding entries to MAINTAINERS for the driver and for the abstraction?
> >> Would be good for you to get Cc'd on Rust related stuff for IIO.
> >
> > Hi Joshua,
> >
> > That sounds interesting, and I am available to maintain the Rust IIO
> > abstractions and the AS5600 driver, though I am not sure where to add
> > them in MAINTAINERS.
> >
> > What do the other IIO maintainers think? Maybe they could give some
> > guidance on whether these entries should go under the existing IIO entry
> > or a separate [RUST] section, and whether I should list myself as M: or
> > R:.
>
> For the bindings and Rust drivers I'd do something like (only a suggestion):
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 02015eaec312..9f4f09dff554 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -12983,6 +12983,12 @@ S:     Maintained
>  F:     Documentation/devicetree/bindings/iio/multiplexer/io-channel-mux.yaml
>  F:     drivers/iio/multiplexer/iio-mux.c
>
> +IIO RUST SUPPORT
> +M:     Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
> +S:     Maintained
> +F:     drivers/iio/*/*.rs
> +F:     rust/kernel/iio.rs
> +
>  IIO SCMI BASED DRIVER
>  M:     Jyoti Bhayana <jbhayana@google.com>
>  L:     linux-iio@vger.kernel.org
> @@ -13007,6 +13013,7 @@ F:      drivers/iio/
>  F:     drivers/staging/iio/
>  F:     include/dt-bindings/iio/
>  F:     include/linux/iio/
> +F:     rust/kernel/iio.rs
>  F:     tools/iio/
>
> Shame I don't know Rust, I'd offer to help with maintaining/reviewing this!


Thank you for your trust.
It is an honor for me, and also a great responsibility.
I'll update MAINTAINERS in v9.

Cheers,
Coirul

> Kind regards,
> Joshua Crofts
