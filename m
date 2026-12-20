Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797771474;
	b=lDAMNNQYSpFlSEISNhkpV/tNFOnIAnNHMxi5CWXwEKFP+SWNql4st1VfFoNVwKzwR9zx
	 ac6h3zKNbEmkI2jhwFz8z6NTPEOcGiok4mE49E2xPl0ErECt6In+/foJyWOY+WgWE5Tc9
	 2UDCoMdncuMTq04mJ6t9tnK+HdJTXH/TKlDFnOJwmK5EbetwrpOP7tBcl6mcCYjAzcgky
	 99ISbSrtKKKFppoD6sat1oymaKRDZiUK+uCFz0bNTcI4aAy5QOrBuo7iTAbdiXlQJggTF
	 Uk2ZwuoZRwdyV+VHjceW8gbd7o4N6McqpYXxLxCVWzP6Fmc3Epg87YrZfcoFRYfgR6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797771474;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=bIt/pDX2ZOROeNxrvncBlE2Ek7tafAUWzddOQVyXc2I=;
	b=p0M1EYwOZvck8dQhkOVteHZcXP4ZI+IL7T+gMWQBuoEGkjC8BlyV+2WwH0nB2Z5nKHvf
	 wPZESZNa8Go702pppU0pNfya8yHON1SaDgcmORr+DHDVZZpP8quzjAM+0Qh5QAemK5GqG
	 4p9Xqq9D/HIcdkewHIpRrWny33GJXcbTx12dt074KC3mg+BTQ2AweS1ChXinzxNOvPOmS
	 G/7nh1wrM5Wa9hLZwHjFT7h9Rb/8PcukQDeV/bRjfNuiFWCd0YnTC8vJavqrvlx2oqMgS
	 wXvWGL3jA5xvRrDrkCZeBLQyd1x4zTXDxXup/zyl555AjFHfbqDbHtmFwOce8jQlVNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EjL2DDsP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F7FC606A31A;
	Sun, 20 Dec 2026 12:57:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EjL2DDsP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00B971F000D9;
	Sun, 20 Dec 2026 12:57:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797771474;
	bh=bIt/pDX2ZOROeNxrvncBlE2Ek7tafAUWzddOQVyXc2I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EjL2DDsPLGtIp7o5LAtx0f5QuRwgT632/MLGpaUXOZYFIZuuFRoljkgDbDfPii9g9
	 T7/ZatSvFRERSlE1s4hZvxRZ4EuySNBcAdf0V+14sI+xyXdBET+Gi7MqWZ0o9j4xTh
	 dEQwkRwEwkkKmwbtrHysuWmx4BsBBvEuwax4dDiawz+E5sQFuzYMY3SykxGLi2yo3T
	 mYEbUKh6dWU2yteDkVGsMF9L1cf9SHKnD6K/5K5NUvtQGuLD7f1ONCrshITSkUoKc+
	 Saxfu0vscUWOnNwFiI6OBqAfFHsKlX9BjOqBRHLXmJZ80nTMONAKmM3WHniYA7vKeY
	 j96Q4KWNs2Kug==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id B88323996D8B; Sun, 20 Dec 2026 12:57:51 +0000 (GMT)
Date: Sun, 20 Dec 2026 12:57:51 +0000
From: Mark Brown <broonie@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Aniket Limaye <a-limaye@ti.com>, Andi Shyti <andi.shyti@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>, linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	gehariprasath@ti.com, u-kumar1@ti.com, s-jain1@ti.com,
	lianfeng.ouyang@starfivetech.com
Subject: Re: [PATCH v6 4/5] i2c: dwc-adv: Read ACPI bus speed limits
Message-ID: <324daf88-9941-4349-9344-472a45fe2082@sirena.org.uk>
References: <20261218-tda54-upstream-i2c-v6-0-3d9453e0ba9c@ti.com>
 <20261218-tda54-upstream-i2c-v6-4-3d9453e0ba9c@ti.com>
 <ayWspHTtAqlc4a9n@ashevche-desk.local>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="xE+4TtDCFwY7u+30"
Content-Disposition: inline
In-Reply-To: <ayWspHTtAqlc4a9n@ashevche-desk.local>
X-Cookie: Phasers locked on target, Captain.


--xE+4TtDCFwY7u+30
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 11:59:00PM +0200, Andy Shevchenko wrote:
> On Fri, Dec 18, 2026 at 06:22:47PM +0530, Aniket Limaye wrote:

> > +	if (acpi_speed && t->bus_freq_hz)
> > +		t->bus_freq_hz =3D min(t->bus_freq_hz, acpi_speed);
> > +	else if (acpi_speed || t->bus_freq_hz)
> > +		t->bus_freq_hz =3D max(t->bus_freq_hz, acpi_speed);
> > +	else
> > +		t->bus_freq_hz =3D I2C_MAX_FAST_MODE_FREQ;

> This reminds me 1:1 copy from the other driver. I don't think it actually
> depends on the I=B2C host controller IP and can be factored out into
> i2c-core-acpi.c.

I thought about that when I was writing the code, it probably should be
factored out but I looked at all the existing implementations and there
was rather more variation between how they handle things that I'd have
hoped.  It seemed like something that was worth going back for a second
pass just doing the consolodation, I'd be nervous about breaking some
systems due to differences being workarounds.

--xE+4TtDCFwY7u+30
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCayfQzwAKCRAv73Ows9A4
ifJ0AQCsyqkRFMO1TBqmYhY2h8ku3DQSw9HJj8hRbfLKdLLUiAD9G4YB2cWAuVVs
Gxfgmx2blLj5M2v9sxavhRwoGwua/g0=
=E6ZA
-----END PGP SIGNATURE-----

--xE+4TtDCFwY7u+30--
