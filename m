Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345268;
	b=adhSuUirqOak2og1KP7yiFwhUo9cct6FjauB3uf8cpyahAHOW8DZW6c+oUh02y6wOOx/
	 l8di9Ns9sSFBJ3Cp/JfNoJMFamYca/bjPdY+/RVJbfiGhYTmu497JJAUSn2vy7FwkuD7v
	 /yJQJFG0SjpCp/809PT+xgRLWSAHMytpRW2H7sw0/y1faYfyp85eUHsTizXgxre8rHlR8
	 jBi4KljuE5n8uoyORRavRGViYBdLWF1Bn1+BAtgRKJ+qVW5+nzqPKKgHGF339WBIPoYV7
	 hMTlig3s69uF/RX7ZwPbdc2EOJ13iJJHBhkVgpHfIegdz5KMDvmKrHJ4ZfFEZ+cSlKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345268;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=djdjWSAvLjA0WgKv16PC3qhSRPsVMqCfErgHoxN9sE4=;
	b=vVKhu+pWo9Maz1Do2K/yMFxHUCm2wjHthmxYMQcxnlAZIGXM58drnnxxY2S8O5OdmlWM
	 3nlbTUtRLQkUjqc1qlmXArJEDDHuGwkvUeOkylQRyO5Doh6X0mJQWCOrvfRwEjLAjXbHs
	 AHV6lKC8fqM655ll3q6eGC4eP3xUAbCsNzzRHx7Xoo+MAIg0Cz6VnRUKhl5MmCtspOdbO
	 IRMBcIYm7un315lNZB1JH170Hx6oC6lrzhc/bM/d77ZInoV4YK7mw0Nfbj3U0ijGmTDn0
	 +JJbKxvicqWTHMnTdMpO14K1MhgO/8npPylD/QVXkWLnX6NefEBRad9IHsI7IIgoZ3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=jA+ZV51T;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A006606A31D
	for <linux-i2c@vger.kernel.org>; Tue, 15 Dec 2026 14:34:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A006606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=jA+ZV51T
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=djdj
	WSAvLjA0WgKv16PC3qhSRPsVMqCfErgHoxN9sE4=; b=jA+ZV51TfLpv1eiSSgMf
	vCnuaB2gSoljBFihpJuvajlVakE09fW2cInKkw9YSz8DFmnBd++YK8+9PT6PRX4W
	u2Ops7izx/1ROPWj8wKaO/xGTTWsWyXK/Nyw17/+AZTTmz82UyS3lkQNiqX0JQ5v
	07vvblU/IIsrcTCcJ8olD/3cQC9N06okg7Z4FOABn+vTGPjnmmjDV050VSsNf6Z9
	UUt6yNby4hyT3S8fMRj7mipp/HABnPUtXxWZVHog6o+ls1HyFLiiYOthkkOYMsW/
	kEiIVUTKNz+NckxCVkvnrWIPNbX1E1Pr3gbCEGurg/lt5K0atMLpTswKqnavNK4/
	9A==
Received: (qmail 665010 invoked from network); 15 Dec 2026 15:34:25 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 15 Dec 2026 15:34:25 +0100
X-UD-Smtp-Session: l3s3148p1@RpYMDq1iFrAujnuH
Date: Tue, 15 Dec 2026 15:34:24 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Herve Codina <herve.codina@bootlin.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Peter Rosin <peda@lysator.liu.se>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	Allan Nielsen <allan.nielsen@microchip.com>,
	Horatiu Vultur <horatiu.vultur@microchip.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	Steen Hegelund <steen.hegelund@microchip.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Subject: Re: [PATCH v10 2/6] i2c: core: Introduce i2c_get_adapter_physdev()
Message-ID: <ayFP7Dn3EsP4KwHF@shikoro>
References: <20261118133927.366482-1-herve.codina@bootlin.com>
 <20261118133927.366482-3-herve.codina@bootlin.com>
 <axslCCxj-DavQg63@shikoro>
 <20261211093557.6321e654@bootlin.com>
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
	protocol="application/pgp-signature"; boundary="Aqu003UkcnQkhV9Q"
Content-Disposition: inline
In-Reply-To: <20261211093557.6321e654@bootlin.com>

--Aqu003UkcnQkhV9Q
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline


> i2c_get_adapter_physdev() wants to get the &pdev->dev device (i.e. the
> physical device handling the mux). Without the physdev field, IMHO, there
> is no way to get it.

Okay! Makes sense from a high level point of view and I trust you with
the details. Thanks for the heads up!


--Aqu003UkcnQkhV9Q
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmshT+0ACgkQFA3kzBSg
KbatUQ/9Fv/nP5dJINb76Z4FQaxVwa2HWZSp3KeTKwIMezyE32+aNd7ZnD+c6Qm1
0ZU2lwa00Ockd5I6ZzxLFgoEYBff4e5RsBrBNOaEg46Wlo2Cpd4A1Olmj33SBU7T
QDUdTP+Bgf39hE10Qmw0KhG4GdxJoRJkI828dSHp8zBgrImJyKDB8NqiL3hz8SX3
zQcCnQIadrYZHRtglHTrkKJ0kwI6bTA8T4IBlGPR+RN73NOFPlUy1c8po3sW6LCF
/jbSMef+kYtnW1Jha263SBQ/z+qy7LULdcFPVqhdD3A12aB6mG37lCDpXyEytH1F
teywrwbdYFqoi83GgQPzO26CEf/0lfWjdYQxwSTZwp2NtLKlAZYQ3VGhxEk4PK9N
XnkMHRaa3AqnglMYOZsEK8BC3Dh/yBieMLxK79L18aBIluAT9sBOfwBiOZbmuHxZ
Jbhz0V+LBR/Bk6SZYtQD5FHj3m11zl5RzHJy+xYlP4OF+12fj4x/IbQBl2TEgylb
/tdG7C81LrKeK6mLTVWfRc3kOiPA0j86kMBuf83Ybvxj/NUddMtgRj4R+1bETQ1A
g+GP1dqDWWMNeagT1LXiYndnoFVqXVV+Yk89hxwDRf5dasN9tZVxfuKZgiN88wXL
au9+HQiaw8PZUoWKIKiodCWuDFDOSVejrGtVAuvysJAD12w72fI=
=lXv+
-----END PGP SIGNATURE-----

--Aqu003UkcnQkhV9Q--
