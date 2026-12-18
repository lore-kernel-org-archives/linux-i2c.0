Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613007;
	b=h0PO0Z2xNwYE8zR0zQw7Ab2Iy91alt/qsK217NhAo6Na3GAgChBUaV01x3VtYsSXi3xy
	 VdSHFLgFDMG39qPNzBaj0kxN3V0l438vODtuqVoRdizAwO83SO5TrQLbJpOhYc4OdFOfa
	 so2WVAGS8wiVShUi8Rx5qNtga1HwOTZuZV/XXF6OnUvefgUEV47VGTFq7DAW5tmeUtWO4
	 gBViuSFKpendyabFe9c1JqviWWd8mTATq5ZSR1S9MW2tNp+qzytDLg8Bx4cHQ7aTDJpEW
	 gtqaCQ2HXNb3yigVAM0TN6YHY+MwdDPNFZPx2W6FYqx6H3kze8xBRAsRBxccXzoUvMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613007;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=s1ja04joLt4UySFAZsz8n9Lb30d+m464MrfpDM5jxIk=;
	b=MRZzhHIe0gGJXcF68e02f9NvY3nI0Dna1vB+NUHPVW/hVPqyMDsUkPAGrogaJNqK+0dV
	 IW98PPJsfmYoB8300bHDwsmjoUiBMLf9zekREyOdo5pm16a5Uj4l21RRBVfSBseMC/hzg
	 aJ/gZr4MHIcrJnkGYqoS36ndyIxXHUJ/NyQ50BujZS/bqUC35Fb2FniplH9MQZ+k+A/TP
	 tWlT6ZaMs2uG1xhbJDBNZXhZL0HHNgRBup4vptCtZW9JBI/DGeq8QpCgqW7PN/oBEfxpc
	 z2xd0SRY/laERvUIEagEB8Q23K2AXu7OiQXa44BrHRGP8Mwt5u7YkF1IxeL76t5Q6GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uk1ZGw+M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A5C0606A32D;
	Fri, 18 Dec 2026 16:56:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uk1ZGw+M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C7B61F000DD;
	Fri, 18 Dec 2026 16:56:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797613007;
	bh=s1ja04joLt4UySFAZsz8n9Lb30d+m464MrfpDM5jxIk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Uk1ZGw+MejIS+ALTT4aEPakDYzYXk9tsvRMa6mdT5kUdb9J3ApOSwk1xdfnuDLMGd
	 UYNih/o7TbxOxY/eKP1P7nZsoM78UjkRXGeIXkxIeEiVAcjNPjeB3lojrHgDfwgdb5
	 rDRVMPWK5/suSLYUOQk9s3sgys0iKHLnZsufMO9SZyu5DaWAGuHEhvKtbq5tqvfh08
	 J29FlC51EmOAQccF7eMyeUCRu39+rgdjzbGtk0WuEFiX3elxqJr+NW9UxBCb0njJ12
	 0n3MSOShGKoh/b+2roKrXwwVyO94+IEsRaoxonZvnLG+wAq8wHrE/+dx1wy5IzbAv+
	 XM94jrnJsCbsA==
Date: Fri, 18 Dec 2026 16:56:41 +0000
From: Mark Brown <broonie@kernel.org>
To: Aniket Limaye <a-limaye@ti.com>
Cc: Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>, linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	gehariprasath@ti.com, u-kumar1@ti.com, s-jain1@ti.com,
	andriy.shevchenko@linux.intel.com, lianfeng.ouyang@starfivetech.com
Subject: Re: [PATCH v6 0/5] i2c: Add Synopsys Advanced I2C (DWC_i2c) support
 for TI TDA54
Message-ID: <87dec84d-e767-4e1c-a82f-00e849369b5f@sirena.org.uk>
References: <20261218-tda54-upstream-i2c-v6-0-3d9453e0ba9c@ti.com>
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
	protocol="application/pgp-signature"; boundary="ZQeisLQA6nZzZfEJ"
Content-Disposition: inline
In-Reply-To: <20261218-tda54-upstream-i2c-v6-0-3d9453e0ba9c@ti.com>
X-Cookie: Alaska:


--ZQeisLQA6nZzZfEJ
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 06:22:43PM +0530, Aniket Limaye wrote:
> Add support for the Synopsys Advanced I2C (DWC_i2c [0])
> controller present on the TI TDA54 SoC.
>=20
> This series supports controller mode only: no target mode support. TI
> TDA54's DWC_i2c instance does not implement an SMBus block, so the new
> driver does not touch any SMBus registers.
>=20
> This revision also includes Mark Brown's Arm AGI support series [3],
> adding reference-clock rates in match data, ACPI bus-speed limits and
> ACPI matching.

Thanks, this looked OK from a code review point of view.  I'm going on
holiday for the rest of the year in an hour or so so won't have a chance
to test until after the merge window.  For future posting feel free to
squash my changes into the base driver if you prefer, I'm not sure they
need to be incremental patches.

--ZQeisLQA6nZzZfEJ
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmslZcgACgkQJNaLcl1U
h9CqWQf/Xi6SXHdddqmoN5y+Q+4+PxsG0gKOVKHhBuWCFMkD5DMgiYb/xLMW+T+a
/ufoYeNVFClY7NKpK2Uo2w+UKHn5Kb6wv/SR3EEulz8q8FGoyJgWlFXoL2AYqq0w
cH0eqqleQrhFGsHpj+WiuqIVXlYzm/QlgOfzmwjIuuR8YILuaq4pwqKRqtqcJpNW
kiBzkLGXTWWDZnXBiBoQClFPsojbxNO/bul62eTvSAhmQ3HhyDkf8XX48MXLCmuO
h/5DsXKZJpb8G1JjK4YCr2gGlWORZtwvzLDfOdiyR/E0idDmLvgYtqOEMgmHaUOV
h3LNOPXGVWxq7mVGgxWHjbdrO5vwvw==
=XbfE
-----END PGP SIGNATURE-----

--ZQeisLQA6nZzZfEJ--
