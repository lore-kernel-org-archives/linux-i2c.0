Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757913;
	b=RzQBFmmFRMmaKDe5280sGyVzox6H/59uUrGtmjisTjf8I2hGoKxwjkbXDLfDB4mIj6lZ
	 85ra6eUOvIZbqGZZzTbQptugUGf5g6rdoJUQO/5lqieEYWqTxq6L5rJ3GSu/tdcT9Me0J
	 19Kz700U0HbzrFC4OBLgXqnjg49pQd2PHAbDQVBGxe9mTbXl4JN6Cvyw6voLjYJh5SMMg
	 jbdOTmL7fVdutjNzqqfYLARV1UWJzQrLIpNo+ZDWXdCmyHWFW8et5eTp0Wp/odAxuyXWQ
	 0B/uZ1lyTrGRHJtS69TIFku3aK6A6vWxDdT0A7vc2cpMzwrIVCO/xDGyZViJlAV20/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757913;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=nXIYwQJZN+afulROVNadkO4b/5SiHSF2Aj1sQm/L1Ck=;
	b=1qlv5ouVDd6jyXPR3U4plMwh37nfHHk+i+PlryM/LSKF9k7/PxHAOIa6zsKTru4gh8Hw
	 Z8548stSfG7PQ7s7T04hjNMX8Hrd5TPyzFlxMM1hitbhwMWAU/EYOtIv42q7MG7saRRq3
	 LG/Q6678BmmHAMtpuWYjepJ5UAY/gqUOnfQqZxTFHuHpdlKgRD/r+SBiTh5kQpQ0p788R
	 4ayCxvFU4ZzUio+M6ARZ/v455n/iVEBweXbDEh7Zo854arbpo8D967hgT/Uwib6sjX3WP
	 x/G8gqkGzVcKRwGaKfJLWFiEkz+9BBrvKV6fXMlnkcF2A3zWfIYuhwuSo8uE/14utlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=gWIfZYZX;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 989E7606A330
	for <linux-i2c@vger.kernel.org>; Tue,  8 Dec 2026 19:25:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 989E7606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=gWIfZYZX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=nXIY
	wQJZN+afulROVNadkO4b/5SiHSF2Aj1sQm/L1Ck=; b=gWIfZYZX2nStc1y34Bi/
	FioCMEqPpOzOxcgNNEPA5f5sjL7kfoCvtrK0m6Fyd6GrJwXkum64LeUKmhE/57mo
	zyklqyiCm/M7llyOQ8Ry8Us+AncjX5ongS3ug2uURvL5E9M4azAI0M01/vmPzIHf
	D8eiodVvMVksWqCjG56bzpOw4huVsz3fGTLluIJ6Vig/i1tPx3j2wXDIWESLMpSa
	v31CRAdIdA5ahuqiXhaMBTHmiV6cnL4pZ/gdago1V2tWJFWdxT30sW/LOjRLqJk2
	zdD71vheFOeb4y7SZSVGag0f96VSgKJpzWbcqIr5Dr+nyg9uD9K+al09AnsSLLGD
	kg==
Received: (qmail 2421274 invoked from network); 8 Dec 2026 20:25:02 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 8 Dec 2026 20:25:02 +0100
X-UD-Smtp-Session: l3s3148p1@U8CCTCRi+KUujnsb
Date: Tue, 8 Dec 2026 20:25:02 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
Cc: Andi Shyti <andi.shyti@kernel.org>, linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] i2c: core: default read events to 0xff in
 i2c_slave_event()
Message-ID: <axhZiQKpYJ-tlo3q@shikoro>
References: <20261204052916.2712613-1-ericyunlinchiang@gmail.com>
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
	protocol="application/pgp-signature"; boundary="c3LCdgOGP5L//sBT"
Content-Disposition: inline
In-Reply-To: <20261204052916.2712613-1-ericyunlinchiang@gmail.com>

--c3LCdgOGP5L//sBT
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi Eric,

thank you for the patch!

I understand the motivation for this patch but...

> Sending this as RFC because I am not sure the core is the right place:
> it hides the mistake rather than flagging it, and some may prefer to
> keep fixing backends one by one.

... exactly this. Documentation/i2c/slave-interface.rst documents the
READ-events as 'mandatory' for exactly this reason: the bus drivers need
some value. So, any backend not taking care of these events is broken
and needs to be fixed. It might not even make sense to use 0xff as a
default value because some protocol may define e.g. 0 to be read
instead. It is specific per backend.

So, thanks for trying to handle this generically, but NAK. I'll happily
ack patches fixing the backends, though.

Happy hacking,

   Wolfram


--c3LCdgOGP5L//sBT
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmsYWYkACgkQFA3kzBSg
KbZZkBAAmTjgLJImtgOE7CsjKwVcU3jqZil46liTeGYT3Xeyx+XyRFf9vF0vgRSn
95VV4YxOvK0PpWwCLbbs+fy/wcUvZz+Y2bF0YvgreNoTSY+MNt0SyXlZ4b8+P97C
2Y99a7p3m0U0bWm3ruY8pzx5Mw3gB7ET0JXkzv1DvTc2f8yD0DHsUA5bDamo6ke5
AGAQ6kvrdtEq3kC2xAW0yQP5idQCkNp+Y3RmJNCjUhV6ET0qa/nmiDX+Z1IONXb+
ecXA81tMxgsxGY8yATVy11jomI4lfijx04wfVfJd4UhYEYw22PGB7fAHKr1P+APb
WqxfIrsRzEcfuVJzDfHiekg0mri4Y+KZfFLU1qdeppPeKwcyPi1M966QrEPlWqWN
Vo73DIzaFFew7X9DiEK3/Ws7/Cy1lYQ4SYJIf/jRIlayUH04tlIWUzT6UAxHRMBd
kV+90FnKXHkvp7nrkbnt3TBF47FG/rONWFAWiLMCd1ljlpJnzzIZGS4DNowj3yKT
Fy700G2MOlMZ3m/FSRAW2GettmwaQGxhI1YtUZ9acCmKqXCjUIPkiuItHZaT88ni
FG0BH0mOdze3CZYNWBVlA3LeG+HNpf9RfSXkiTkZ79sYJz9J3IcCTw5KfSYZNOBU
yuZkSuGP/BMuaS0GKv3muA7YvTzVeVFOEWY98sDNPm0Jgr+WxAo=
=J30x
-----END PGP SIGNATURE-----

--c3LCdgOGP5L//sBT--
