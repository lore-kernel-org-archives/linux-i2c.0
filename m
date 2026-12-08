Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796766266;
	b=mpnJYmvUfEVhcKRgZ+gqW0MlEhKHfrGAcbatAAlmAyt/Mw1GtSJEq/DyEFHPAq+9DPcL
	 U7zg2WkAj5YmR6SjXChQTVeRBKwJFqKvBaWXnLO1VUFWKEyg1lguefGrBczaEB4JcomMl
	 w9sYfldjxBEUroUNIZEjQ4ytrUtLeOzcQ8FvCua69pQQtQ4WLEUcpKAB4uXwbqsq7yiNK
	 o+9HZusKtgK+BJ2cE+g+9Z66/Li9rm9xYHlpWUpMOzK5vNL7gbMwP7hQJyU6MX3vyKAOh
	 YPHra74CiTbv4oBvukWpSRcYHkGoSk1HnY77vN9SDuUGG8xZJvuzPt5NDOzSgnGDLTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796766266;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=OF1VqwsMtxiiFwvmwfSYcy8o1BhcgX0xJVQbxCSej5k=;
	b=bhbsYDXjwv9mPW98Ko+N6tkW47IsmrhNl3UjxSvOqBvgdwLAa8pFBaEk6xUYP/uX0R/C
	 tS5ACN3i/z7Cb0JRA7J9d36VL99Ce+NxNr04sknbMEA54NGMkXNJP2e1PIB8bdCI/xfIS
	 RHo/q5xkxW2ARkPxYBXKXMVBBOqqZqTzRhDroD6TTv0wADwNNafD1Tfp7wSBe8fdKkKTc
	 4DC1lnpq9sGNjw3RTFQ2d8d4/QP30dCQMI8DphRtlwdGji5nGJqwbJG4wGFHv3TtFiU1e
	 OMJcAb9fEIbVXoUfFyhtoNUiyWpXjDhDCLPngDLezDLNcrBZ77un6xSrHAjIhhxUUGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=IEZCeKKa;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0734606A31D
	for <linux-i2c@vger.kernel.org>; Tue,  8 Dec 2026 21:44:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0734606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=IEZCeKKa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=OF1V
	qwsMtxiiFwvmwfSYcy8o1BhcgX0xJVQbxCSej5k=; b=IEZCeKKag2+U6iILtZE1
	SAbZK7BAGwjwcsXvlA7SZoscJybJj4lJKuseZOc15WGi7rj5I3H0vZSseJiThw18
	LoQvvlIX9dN9t5Bz3uA3cU5sH5YHBgn2x+8gWPlLeYzFvoeAMERdzn1ujmqxr38T
	y11GWD8I8zoKMH3vkVOVDHQntR1Qhk9bzNSvVFXCD+V96+qCLs2mmbf0THdv2oew
	QvTjM//vx+0DfQl8XlJgW3E0CQTmG7Ec5EYXeiOfuXV10ohfjpyETGv747hrrj0o
	FpOTK2wIJNGVrzGWMRs3louFCTSBxtepLpQNY8Qz00INlo8ZUhOEDhMTEGaLteAe
	Cw==
Received: (qmail 13854 invoked from network); 8 Dec 2026 22:44:22 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 8 Dec 2026 22:44:22 +0100
X-UD-Smtp-Session: l3s3148p1@zwvOPiZikqYujnsb
Date: Tue, 8 Dec 2026 22:44:21 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>
Cc: chris.brandt@renesas.com, andi.shyti@kernel.org,
	claudiu.beznea.uj@bp.renesas.com,
	prabhakar.mahadev-lad.rj@bp.renesas.com, andy@kernel.org,
	andriy.shevchenko@intel.com, geert+renesas@glider.be,
	fabrizio.castro.jz@renesas.com, linux-renesas-soc@vger.kernel.org,
	linux-i2c@vger.kernel.org
Subject: Re: [PATCH v2 1/2] i2c: riic: Fix the bus busy poll timeout units
Message-ID: <axh6NZy_TbQsVkU7@shikoro>
References: <20261207122016.153186-1-ramesh.shanmugasundaram.vt@renesas.com>
 <20261207122016.153186-2-ramesh.shanmugasundaram.vt@renesas.com>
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
	protocol="application/pgp-signature"; boundary="frH5izui4t6HH46G"
Content-Disposition: inline
In-Reply-To: <20261207122016.153186-2-ramesh.shanmugasundaram.vt@renesas.com>

--frH5izui4t6HH46G
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 07, 2026 at 12:20:15PM +0000, Ramesh Shanmugasundaram wrote:
> The I2C adapter stores its timeout in jiffies, but readb_poll_timeout()
> expects microseconds. At HZ=3D250, the default one-second timeout is
> interpreted as 250 microseconds. If another master is using the bus, or
> a slave is still holding SDA low and is about to release it, the driver
> gives up waiting too early and starts a bus recovery it does not need.
>=20
> Convert the adapter timeout to microseconds before polling BBSY. With
> the default timeout, the poll can now wait up to one second before
> attempting recovery, including when the bus is genuinely stuck.
>=20
> As the poll can now run for up to one second, raise the poll interval
> from 10 to 100 microseconds, as i2c-rzv2m does. The flag is checked
> before the first sleep, so a free bus sees no extra delay.
>=20
> Fixes: b31addf2a08b ("i2c: riic: Add `riic_bus_barrier()` to check bus av=
ailability")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesa=
s.com>

Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>

Applied to my for-andi-fixes branch, thanks!


--frH5izui4t6HH46G
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmsYejUACgkQFA3kzBSg
KbaqLhAAsqkI6x5AHSffxvcRKwbO0NgNjsI6p2c7G3vIxv+QqwvY4d9jbz5JS4iI
31V5CgSb8WO3eAvw6VYR7YZQKxaC58whiZgsCX48UhE1pO/gguogYk6495kZVaa1
TwOcfy6x8SxOTaKkRsUqkg9xCbLsc+q4eK13kTzMfskU5ZodN8bPyG4ZP8r6SYGA
qnwc3Fi1VbZtQKiFOso/9x/8mg7n3pbgfaWoPza/eaSHOw/5qfcrHvyq1O4DRv2o
TloLe6Ju4xbASN75762SS5TNnBxRdlCP9XMIsTTK2xfM/xklo6fdvhPmSorAtKqe
a37jlPWtRNHRBalBiIq9hhGWkEjgCfjPuaFLzD/sSx8hVUcGWMx05TwzThbbUC2D
diGDwjuftQo98ZsI9E7ZwjneVtabc70umVmABprWgxWBghA/fz6Tm+WAHK7NrhVC
OvzHnIIT0Q3GSQCigQmR6KVauhLECLV83lML44SQy5T30NJIA2+G0GvQHN5bUk2p
s0tNtLVz5+Q/JX4REgPoYj+bn7tsxEwYAZRFdDLIPN9PEd2a1iit2cqr+fr3Ihgq
LH4GXQYiv5Uf6RuMO8bgsM6qK18tdt/J511zIALBB5p4oyx4aTayiWBHS7La8FrY
j/Ab8DqFUhYg4t+mx62QkJcZTm05iFS1Uy45XYcUIFYlJU/oUiU=
=VSTe
-----END PGP SIGNATURE-----

--frH5izui4t6HH46G--
