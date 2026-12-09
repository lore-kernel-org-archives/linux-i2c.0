Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797661;
	b=vW7hGbZuqbbT58UPg2LehoZ6LxX/JwkgTpBvgt5/ldiUvCX/iEr8/FbS2uhy7yK+aRhR
	 Sllwdyb5w2X5aY19TKvqiNfbK6CjQALgesIG5UNOZwUmJ9U6t2LXiIhxf0EukTCf0z5rw
	 /a5Jb6viFrczHArGvfkimWYb3Wee+CUwNyj0iI3q/R3gET1GbVcCaYFe0zk3sqmN3FNhT
	 j0ZB7sd7Kv2u+NurU4HYO0wh2SqcJzBv98A/Df79vxap9jPc0HD3ZmDB3rqSaqyuaDjWu
	 tATxIHXFHjExPg8rnEb0xU0x+r1jV7eEpL6NRTYJpbMQgQ+coUrRqUO2wHVSUTbihRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797661;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=+gJyE08hnDixdyk4tZg7XgDx1Ba0r6dOkreO6AjbodE=;
	b=DIkd0FBebqWNr/54RxZj/uvLteUVjdHxYd1tSVd8BPQ4Daw1dch6/E+xtVO/z7499rD7
	 Tg1wdzlBvxcXXEhWQ2VA6J1p1UMZD+telLnkn3/PLeuzlJcQ352FamJMOO/XSDFoQQoid
	 31Zb6ySMsQ8B9lJYQtXef9JUsRAoGd9iqLZCpxuIWGEsjiDTeDyfW7FLBlqLogtDFCYpz
	 gb34e+AShZKxJ91aQ7Y3/5zlDDxRIwl+xO6lcQab1SMUrfU3Vk3eHV+GBlDrlZExTD6OR
	 R9Iz5keV1D0cYRroFzz2zqyzReytfF3EhaQ0EB2z77ItlVapQa7sK6FfWfxymHvDHiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=dsOvIKle;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA332606A320
	for <linux-i2c@vger.kernel.org>; Wed,  9 Dec 2026 06:27:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA332606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=dsOvIKle
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=+gJy
	E08hnDixdyk4tZg7XgDx1Ba0r6dOkreO6AjbodE=; b=dsOvIKlehaKSHBewmbFM
	oaQibiqg4YlQP6k19rncADtHUuxpnH1TZTEsm8xkPTqZyDfeo21z70Tuad+cQAWe
	o9c7B18HqQLE6lFJiPqG3Gt2vNf6r06uSGvkoL1nMMCTX1M2ntyJqu3PlVWkpJro
	+QfJbQhVGBXEk+lhblg0Im13QCcRrSK+5Wa1BJp4nkFDZhU90wwaDdDQHoJzhyHy
	w1cc7qiWL2+Od8LBCu1xwFyDw/WMqUHwN1ToQhp464gDh5nV+i8OMzRm71fa7Aec
	sef7AuDv8DCAeiZbIZdZliRcxGsdaOyi2Z5PotsvOB7s9xwYrxiMB0DRtMO3CXhx
	eA==
Received: (qmail 171493 invoked from network); 9 Dec 2026 07:27:30 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 9 Dec 2026 07:27:30 +0100
X-UD-Smtp-Session: l3s3148p1@w0WvjS1iLMMujnuP
Date: Wed, 9 Dec 2026 07:27:29 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
Cc: Andi Shyti <andi.shyti@kernel.org>, linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] i2c: core: default read events to 0xff in
 i2c_slave_event()
Message-ID: <axj0w33azM_vHqJv@shikoro>
References: <20261204052916.2712613-1-ericyunlinchiang@gmail.com>
 <axhZiQKpYJ-tlo3q@shikoro>
 <20261209024412.1551919-1-ericyunlinchiang@gmail.com>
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
	protocol="application/pgp-signature"; boundary="pjyepGNzF5Q1urSS"
Content-Disposition: inline
In-Reply-To: <20261209024412.1551919-1-ericyunlinchiang@gmail.com>

--pjyepGNzF5Q1urSS
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 09, 2026 at 10:44:12AM +0800, Eric Yun Lin Chiang wrote:

> Understood. I went through the slave backends in v7.4-rc6 with that in
> mind (the 8 callers of i2c_slave_register()).

Thank you!


--pjyepGNzF5Q1urSS
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmsY9MMACgkQFA3kzBSg
KbbA4w//QNGcsycjeTcglrCJ5eo+18oGSGJt6l4wOVy/tA+XR9DREeiSl6lF7jjl
H10jhcx3P3UnSbMDZyzLglx+ApEDHC8vhVWtbtfmYKdFoIS+l+X8zOQvL1LbRqVt
6H2afnY9Ii6QHqvqSGxEzKcHDwDb/1I56W7BKxHRozKkaMTOv65X9mor5zDe5yJH
YUxUXq/ptA0zsCHH4CxpXhPLy5X39EnJO0MpflGatHkdyZ5db5xB/sBW4Sr1tAW+
yLPPz+oyBymzkvHkYMfVR311xuUrTeQKzsI+aQaxrv0MR9pwesqQFeD5xkA+4Li7
bmmfl0wJywKT82kQ5kD02jNF0nGQ/roak7sHlXbC+A9/luUN9WCY0i3ueFu2dr9O
Bg6FBskOd9WpQX0lN2uzulHcRNoEE/hklc6zSVgbkRSfFoYSNlUMomdiaeSzhxdj
rL0QCnxybgtjKv9q9r5A6qfxmsbb6WSX7GLScI8PlTEM/Ggs69DQUDqxpqxUcCjs
RIiuqtRgbpx1jGYdaU8NGPjmqp3DAlOcM94PdD2DzP+hAd35vlNMIwbTjd3MDoKt
Ua1RLFUod6BcNUxlJ0AR73bdctk2OGBsMYQ6Tu9t4zpEBcMsS3D4eJoE+7dSxuAu
px/TJE6b/4cXre+FPxo3JlIYhC3ITS2qNWvZb7K2dTsRGest/Eg=
=ChRC
-----END PGP SIGNATURE-----

--pjyepGNzF5Q1urSS--
