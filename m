Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797362182;
	b=AY5NaKk+KmaVALGl0OqZNYVqHXXr3DYLdnfgusHDI8NLg5RgImA+KBnbTav1M3JRKkF1
	 YwFUCIG8Q6fB5CvIciUE4CJGdKZaxA4oTXHif9EV+3IdizwdXjLRWnOiG8pAUPkTD74h0
	 O6AghIq9/QGXNY97trpXOjOSfaVV2SBgff4ueNHp5dKkTYzebk7a7flON2SKWpVIexHaE
	 JtxcoCzk41el0wWeV68QXhPEmxvzCEZI9fbK+rj1BacOh54+J1f6mmRNI8Peqs/I+N2XZ
	 H3rjE1jxmbnRoCEUfzsOud6x2J7qto7eDBtAvJG0SNcMespINKK7U8cr9uxzBsF3/Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362182;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=tiexVXcb+iw6u8ap4D9ULrxRYF3qXPrmYT0VGL3jQhc=;
	b=FcwCuMGNmvGSd7tTSX31WEHXA+l90yf2PN4kLS1rbo3VFpI/PEIRENo99jofxvyLdhCA
	 tFL5Txu+DQ4LDb+WN/uky5+I+QbZ1HMvPxO3eyfi5zCbZi7/m+VcH2Oc2h8IGmBJvV0Vb
	 v6sHHIhfHjxFIlQCtNK0CbdJh5J2DT9Ai2V/ckIFI7IIUFH71PzDeQtlJNEAmUOvHSG23
	 Vh20kPQwQSLE/tfR25ItY3UttJvUUtfQC2/Di+Parrh3aVFGezC6qNC05tjHmPMyRnpv7
	 JKIQswck/WzN2OYZnw6r7p3cDoFJr7+HCawNH3hBE4V0OXfXNYq2kGzJfu4U8Td1vjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ReGtkpuR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA2B3606A31F;
	Tue, 15 Dec 2026 19:16:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ReGtkpuR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04E991F01568;
	Tue, 15 Dec 2026 19:16:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797362182;
	bh=tiexVXcb+iw6u8ap4D9ULrxRYF3qXPrmYT0VGL3jQhc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ReGtkpuRcznXHrHioyfzt1W0hSBDz08/1T/7j7J9DGE/fsIbOY5Nyx7rGK1NRxp3y
	 1uNxHWR2nvE46ftIkCPuICkEycJunXm5BUgHrZpWaHncOf0PImAhn2apVv5QB3cJ6f
	 t11Yq7zISzbpNmC9PO41CqXtdxb2Aox21jGyqz3HWRn06LIj1UopCOy62ivjv8kvrg
	 MbZdlcZDO3+CLouxTjNJQO7y1KKKiXUVON7hLhcxEoMIVuIbMT95/B9CNbc3qbWzir
	 Von3W3y7lG/DMLO9NHsiH/ifdMjdRNmz/giZbweXiKzYRJoppGHSjlHRGXnmWO8+XF
	 jtSWpCd4Ohf/g==
Date: Tue, 15 Dec 2026 19:16:19 +0000
From: Conor Dooley <conor@kernel.org>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>
Cc: linux-i2c@vger.kernel.org, Andi Shyti <andi.shyti@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: i2c: use inclusive language in macro name
Message-ID: <20261215-purging-john-46f9bb29a38c@spud>
References: <20261215140855.7567-2-wsa+renesas@sang-engineering.com>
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
	protocol="application/pgp-signature"; boundary="WVJSLkuzLdFh1l2M"
Content-Disposition: inline
In-Reply-To: <20261215140855.7567-2-wsa+renesas@sang-engineering.com>

--WVJSLkuzLdFh1l2M
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--WVJSLkuzLdFh1l2M
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayGSAgAKCRB4tDGHoIJi
0tXVAQDCxGtetk/eXPviVmwQUpczMmMxNZ35099Q24fhEsgPwgEA3dF5HmUCsVgY
GBoCvm3fx2wYzqGbIe9UwtOU8BgWUAQ=
=26xi
-----END PGP SIGNATURE-----

--WVJSLkuzLdFh1l2M--
