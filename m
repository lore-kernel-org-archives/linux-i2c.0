Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538287;
	b=eMD6tX0ytAxgis++HuUBpw0ot3OwsU8cpneBuqv7lT4XalanOGl+EjsrgsnkL2sdQk9t
	 9EoD564Q44wTToNQmg/LnVddB/138/SC7h3uuVx67c+pTy4AtTTNigTfg15HczdpL2+hk
	 CR2NFhsJS6cog9Z8bq68E0r9TfqGDB0bZzBJyh2ddybWL2Nv7gMDn6E+zQ8K9aV1/rBH3
	 xXEGnUFX6/eveyV0zJLa8LdWQ8wNil6moFclJ7n2qAgDK2WCVO/e+L+twfeB6v25Jrvwp
	 jVmGdYJZtM5dVzm2PC98Okaq04vWUa3NfvHtOuvjAv4W90maT6Q9PbvFxA6TZ2H9SlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538287;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=df5rhVnFwLxLA9NKUd2F704rkQcmIxKsN9RKYD/H3Jc=;
	b=GES6Wv0duGPVNw54THVRVFHlfK71oCwHJXfXZA4PvBW9NwdUQX03tuRk2SIRI05YRw+k
	 YjbWpqlI08RslL/ZOzmNe71AzomjnP8c63n90PLNPXIGUSOYV37xkvtF8a6c+enRcymxn
	 URv27d5/D0zPiChKICWceilO7KhLYg9PmGv/D8TE4U0NA3GpTB5/A1u05+XWyoXl0++At
	 19YfH6YVrKelav7IapbWhjb7wm54gw/nhZOAZqTVxo6NRGhU7FNBXp3RP2oMe++DGxWKi
	 RhZY7CCJiLphr44yBmpVeDpYon0VooBAvj+IlphktcjARo47QSNTHi58w7xXyye3ckg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IxErvlLE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5088C606A31D;
	Thu, 17 Dec 2026 20:11:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IxErvlLE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12AF11F000D9;
	Thu, 17 Dec 2026 20:11:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797538286;
	bh=df5rhVnFwLxLA9NKUd2F704rkQcmIxKsN9RKYD/H3Jc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IxErvlLEbt5/8pG//U8DtzjqwKCDVZcfwynPIvelTv+l9fFDsBDpw3A4Y0DtPATH/
	 yjJi11J4jnGb9lUV5lvIF3Nx4bnYXWkYQyN3LGu975xYOki6gPPUAv6KIKvPig52UM
	 S/PUZ4HuA1zkXpIHFyVAv9K3E7O2kjordgjUu0Su8EwWBNVwYyzsSM8d3jHwoDuqBF
	 ysydHspZ7pF99cqDmal0KloevOfH1W6AfvumD79xTu69xo3JM1APOd0x+aXHt+G4eV
	 E5BKvoqC1pmIWCgom3QS7dJRWoZcgKDPt6HEWjvu5tkwwj8eE0HFFFfx3vZTqHzIiq
	 F+AJ2+v71c94Q==
Date: Thu, 17 Dec 2026 20:11:22 +0000
From: Conor Dooley <conor@kernel.org>
To: CL Wang <cl634@andestech.com>
Cc: Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	linux-i2c@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
	Ben Zong-You Xie <ben717@andestech.com>,
	Tim Shih-Ting Ouyang <tim609@andestech.com>
Subject: Re: [PATCH v6 1/4] dt-bindings: i2c: Add support for Andes ATCIIC100
Message-ID: <20261217-unbeaten-enlarging-f6806434592a@spud>
References: <20261217134125.370158-1-cl634@andestech.com>
 <20261217134125.370158-2-cl634@andestech.com>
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
	protocol="application/pgp-signature"; boundary="I5Lx88T2i3WJHAjU"
Content-Disposition: inline
In-Reply-To: <20261217134125.370158-2-cl634@andestech.com>

--I5Lx88T2i3WJHAjU
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--I5Lx88T2i3WJHAjU
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayRB6QAKCRB4tDGHoIJi
0km9APoCJiGsg+u0ygsxX6uA1HrhHeQPSnwIXd3aLNukm+C1bAEA1Uus1fTaBRSH
TMNLAC3sLznlDfa+nJElvKDnkMGvygE=
=aKFb
-----END PGP SIGNATURE-----

--I5Lx88T2i3WJHAjU--
