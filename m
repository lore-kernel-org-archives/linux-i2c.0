Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797772063;
	b=eQUPAH69zmArIHFWcXQ90oqelO1C71lXd/3x6W4xKKodrIzKa6HvuMN+9kyCPKr8aCaE
	 RxFKWSXh4AoupThqoi+97NQJDG0eS0YBi4CS/vfjnZW1zWsPly+nJW1JHL/nXh8HtMB1G
	 T+ll8rH+CNPv3A/crJZKODKSSJPgOuOXUIva8GJffWnIZcapVybPARvtyU+sEtcVKEYx8
	 XuRbUhlwIdCWEj+Nns+Eye5jUHdtLp9fv+eHCzkpQFPGsNX5D41p0hMGOebJSycz//1mo
	 4MYURzZFNQ1xV2evH7DDK6Rz9NcFB/b3d1WCeEPtPWjUe/jrMPdhYhGcdPNSt2IqbRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797772063;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=eNQMbU+oCUohfPvtVts+535KVvRp7K412CrFo6ZMS+8=;
	b=1iOL44ommuOh4hiVSVnRfX+JwTFRFYaE32bYu8B10BpXEi5VXDuWyybT71i47gRzzyMc
	 wK/cMGlkFhdmO2U6ATVkq80v2y6GnCQyJL3aj9lJiGHRrZtuVqAC6/q+4nxcvM5gDw7Uu
	 p2dcbTLqrbea+/17824AZIKbFuWX1eFnABjqOQTaJqF9N3yGxue3gM2AAV3Om48eMn24d
	 ydV780DSQd0cOOrghsiA2+VDokccKO5ozzV0R+lrk8OEnHOaQjwRa/vT9aOykx5e4WxG2
	 Y+bhgsA1nLZMhc44m3ndOgAmlDcegx4iq66yXjTb87iS/Y65oXs802JyupZewC9yCdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DVuqheCR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AE55606A332;
	Sun, 20 Dec 2026 13:07:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DVuqheCR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A3F81F000DA;
	Sun, 20 Dec 2026 13:07:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797772062;
	bh=eNQMbU+oCUohfPvtVts+535KVvRp7K412CrFo6ZMS+8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DVuqheCR+qTl06l3F6oVpV51AEdc9ESNIQLsnHpo+FyyVQDob5W09iX8wQ53jct3u
	 b79H5WfXF+qUEzmnZcMjwHgxVESx4Dlw3h4R3OJgec3SPQY4R00ZsQ9uDzYWrpWCMv
	 aVXjnkTg+xWyxvJAFJM4lP+l9KYRe+H278SS2ABsa/9qjD2T9yCrY03ZEgm2r6oc29
	 WHXirLKxXE3Q/WZJ2FqirxfCeI/nsgR/k5qKiRGBnIrx858ibUr6vS8jatyDGVJGxo
	 HVe8rUY5lrTskujhfPxOc18v2iOLfIkGAHY7KiLiibNxrCxfK6/maLzNfT+d6tjPqB
	 IXF6yBLoTp9ig==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id 3E3023996F5B; Sun, 20 Dec 2026 13:07:40 +0000 (GMT)
Date: Sun, 20 Dec 2026 13:07:40 +0000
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
Subject: Re: [PATCH v6 5/5] i2c: dwc-adv: Support the controller on Arm AGI
 CPUs
Message-ID: <945c5d7b-9295-40d0-8405-f3953a6dc2c1@sirena.org.uk>
References: <20261218-tda54-upstream-i2c-v6-0-3d9453e0ba9c@ti.com>
 <20261218-tda54-upstream-i2c-v6-5-3d9453e0ba9c@ti.com>
 <ayWtDAXddKT5lJRx@ashevche-desk.local>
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
	protocol="application/pgp-signature"; boundary="3A8dcIIl6VWuanxj"
Content-Disposition: inline
In-Reply-To: <ayWtDAXddKT5lJRx@ashevche-desk.local>
X-Cookie: Phasers locked on target, Captain.


--3A8dcIIl6VWuanxj
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Sat, Dec 19, 2026 at 12:00:44AM +0200, Andy Shevchenko wrote:
> On Fri, Dec 18, 2026 at 06:22:48PM +0530, Aniket Limaye wrote:

> > +static const struct dwc_adv_i2c_match_data arm_agi_i2c_match_data = {
> > +	.tx_fifo_depth = 256,
> > +	.rx_fifo_depth = 256,
> > +	.clk_khz       = 250000,

> HZ_PER_KHZ ?

I fail to see how that is going to do anything to help legibility.  Note
that the clock here is 250MHz, specified in units of kHz since that's
what's tracked internally by the driver.  The define would be the wrong
units.

--3A8dcIIl6VWuanxj
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCayfTHAAKCRAv73Ows9A4
iXwoAQCNArPrWF7JTGUUphAPpL2J0hACtgrSCOBgaKGxwjUNtQD+NRPwHJhRKbKJ
XAD5qdeCdcUUkgeuSnPtUNu3TIu9Hgs=
=lzcf
-----END PGP SIGNATURE-----

--3A8dcIIl6VWuanxj--
