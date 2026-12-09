Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833780;
	b=HtIJ4lKSAMdN4Jkc1AzPh2+TsGO9Ea+NXlN2WiQVCHRkfDRApjv+uxl+uxSmXZXUZDiO
	 rVsNDBTDlUDaw3dNjFpEOzA6PEw0UcAt2q/2SFBuF1uoGk1AUJ1zGXelV864OZcmar1s/
	 BLSNGvGOJ7CzZBbwr7PuiGutqLI6z7PFzaKNOFmw+pDrlfze3b/Cb0bkvR4T3G2NYF8CF
	 NXRprdcZRH/fTi/AbO6on2xDI4MDbU6PCT7rUWmkMlnnWdhgabwQOYUEjx1StnkANykBS
	 ihF9XcaSdTmRzZbtSlShU6vr4+1SnXpmqKN6a6nvMQGY33roycqP5JdOmb5KqczkFUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833780;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=BprO1jGaA4AOEvPKo2KtZ+oneqbc+EHUJxLIMOR7T2A=;
	b=S9wi3qWPDQN3Ip3cYgCq9O9VoDRAHDfiONVR7dhfm6k0KBhTParak3gAdvYMJY6fw8QA
	 jLKxhj2b6aVsl5ejpCRMsH7qR2Z2/SZ0WuxKRVzPFZSFq6MxtFzRkB+8BjWU3STQ2gmZu
	 oGJs0oCb/pM7+8KgTxo51lgnNyAzwIezoEAJ5FV/C9V8aBy1hNBUPUvAI4U/H8LVpqfdS
	 oKOFlGIXCXggYV+5id2t5aVzldQcwqHJhDylonb1KnUTk3THJJCCk9PVmithMGY9pzgJA
	 AISKjo7nAMNpDv5kH2RjtZ0wlf4DX2W1A28GAj+ew/sTS69uOi2C5UWBx2shH7bGqGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GIzAnsI0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11550606A32D;
	Wed,  9 Dec 2026 16:29:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GIzAnsI0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23A861F0092B;
	Wed,  9 Dec 2026 16:29:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796833779;
	bh=BprO1jGaA4AOEvPKo2KtZ+oneqbc+EHUJxLIMOR7T2A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GIzAnsI0U8eTJ2JxHoKi/jBNiUfa1mmqHH2n6co3qLkgoLS1A3qjOJb6q5O8RJHuz
	 oweU4T/PB/D/t7KL62CAkOvL7ffcIEhSPQFeIc/B7ur0wUOPsbtgvuutvlZi2ChrSH
	 X/jc7bC5WuU6G5Z0sDaFG4ia2ICpsAGOD5LTeZMxoqYwvMnJl+cFRsxuZ3WNdnsSCg
	 TDJA68QE6qtN0rzKp7sOKxpRcWYbaZsjInNIoN8q2dH0HrexCqL3M0QAiXzXgNzbvk
	 1OiqVPZ2jgMp6ocVY3DmSxo36XiFroGQ3+0LbKS9F9s45QOVE5PnRZ0VVg7nthUozJ
	 1TrmDLHSHsZjA==
Date: Wed, 9 Dec 2026 16:29:34 +0000
From: Mark Brown <broonie@kernel.org>
To: Aniket Limaye <a-limaye@ti.com>
Cc: Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>, linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	lianfeng.ouyang@starfivetech.com, s-jain1@ti.com,
	andriy.shevchenko@linux.intel.com
Subject: Re: [PATCH v5 2/2] i2c: Add Synopsys Advanced I2C (DWC_i2c) driver
Message-ID: <a91ac72f-7898-436f-8e0b-31dc1cc87d11@sirena.org.uk>
References: <20261111-tda54-upstream-i2c-v5-0-280a4a779b24@ti.com>
 <20261111-tda54-upstream-i2c-v5-2-280a4a779b24@ti.com>
 <9c6d2830-f502-4b88-84fe-59f2dfb4e71e@sirena.org.uk>
 <af910e71-4f7b-4f27-b659-4c5875d6dce5@ti.com>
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
	protocol="application/pgp-signature"; boundary="QKf6iEMdppFnybOI"
Content-Disposition: inline
In-Reply-To: <af910e71-4f7b-4f27-b659-4c5875d6dce5@ti.com>
X-Cookie: glibido:


--QKf6iEMdppFnybOI
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 09, 2026 at 03:30:55PM +0530, Aniket Limaye wrote:
> On 01/12/26 23:13, Mark Brown wrote:

> > I need to sort some non-technical things before I can send the support
> > for the platform I'm working with publicly, it's all extras to support
> > ACPI enumeration and add the relevant device specific data.  Thanks so
> > much for doing this, you've made my life a lot easier!

> I will incorporate the backup-compatible suggestion in v6.

> Although I am also working through other commitments, so will only be able
> to send v6 by mid next week.
> Hope that is okay

That sounds great, if I'm still waiting for the non-technical stuff by
Friday I'll try to send out the parts of the change that aren't held up
then.

--QKf6iEMdppFnybOI
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsZge0ACgkQJNaLcl1U
h9A7Uwf/Wef82N3vv8Mw6qEOMPV7nlrE4xW4Rlkka6SH9r3ue+Sb8EKjdJ4iuE2E
w1yKt4z/z7R8b41qVbY8LiL3U4HQ8Q4OUtu9PxWRGPf0ozsGMWzYHJdHsvOu/LcZ
t0u1pRxx851VSh5xQthWVq2LNFPHDz9U1iAhbYG4UcCesQE4Zw4Z2pdc/Fpbict3
jTiTCj4Fb1DvsMzW2GsQ6UkkIIaduipngNrqc0sHGjvrIm1METSUQ28Mwsr6X2rN
Oj4d3crv+9tNHN1YruPRmtLhU3Skf10jashZQVRlsQtn3YoAcL781hHRftbaSFB/
18KXdnrerjRAlboTfIWW1+3A2fom1w==
=eYdl
-----END PGP SIGNATURE-----

--QKf6iEMdppFnybOI--
