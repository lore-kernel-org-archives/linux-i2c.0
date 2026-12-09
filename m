Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813455;
	b=kuu+JhUyUWv8Wn4+yurW6iSaBb+Lkd7qrDdYB93fBEdLd0taD/D88dh1WhgXI28BiFSq
	 LEXfmCky4odjfDW70qBM9d7BfJVLcT6++ToCfy5jTd5m836kPsKixtN9BliHTYwhBFgvb
	 aVzWyrOjC9CC52tbfjK9c8zw9qK+ybtMOuagKMzax5t27IT0zuCYcIo/vWN6cS0epAb0Z
	 W9365y86nE2cJV58TG+4OXHVRTNFEyQ0gwRWWvmE8yQBu0uKUEzVgHDCn2QMZoKVMJTjf
	 c6p4adrOdVBYp226Eh0vVjlKrF7yeBJjGcZwwE58+iW6+dcjPuVTr24lC45nSC0B4og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813455;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=EOtUXj9ucG+MPdLg6Klm/dwnkracfWOkFCWTDyNhwDg=;
	b=Ool+ywegWf67TT2qj9uPKrE/ZlbMW38UMRo/8Tp6cd6y67K+ti3d9nF05Xv0RMJ07vxE
	 sfDwtWSet7BT3m/wiBhPMxFR7MUHwy8Z44GKVuUwCoTlUsony+KVYs8D5/mS9eZpSDTWr
	 ZkO8r3UXC+EzbeFsUUXAD6GU2BWDzvN00F3OtyTWpyvhYqlXoF/LYx20gQ6VytTZLrR8l
	 7IEW/xDYl0MX0kDYNO0/zFeS7T+qObt/AFmtU7jsErZorc0SoK+L3zQdYLLZXGNa3/Xqw
	 IGW5xTCKD4v9pjuOdywoj+bw2V3NrOlsFTVo1KtbH9kYCqTfRUFCjlABodupe16RJLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b="f/IVHE00";
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73F12606A31D
	for <linux-i2c@vger.kernel.org>; Wed,  9 Dec 2026 10:50:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73F12606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=f/IVHE00
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=EOtU
	Xj9ucG+MPdLg6Klm/dwnkracfWOkFCWTDyNhwDg=; b=f/IVHE00qmlHB+OvOSn3
	xLWYzmeWmHEDs+In1QS/6xOYJxpCxY9FwwPCxWnNc3kecjTXYi0ut8UT/GByBMPq
	GW8AQE6zxVSLjYEbTOjRPeRipoU77D2W/edPeaP2NFSDx16p1KVrEKdk///rqxQo
	QM8m9yXQlZkGhgy3tr9/wS2x7X37hf9hnlgpq7r6U8sYQC5kfN5YwTGzKGI39PIM
	aGHjrkQB2LRGIgF1irX75IVTg2n2VaV+A5zEI4lA0xfzvuPJOhuOzhkmbiXSQJcK
	vf5D6u5DhjbB5mtgY306iS51cz8+E/DLAE4mn54Iwem7MeZE/ahEm9N4Cth12iww
	kQ==
Received: (qmail 260397 invoked from network); 9 Dec 2026 11:50:49 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 9 Dec 2026 11:50:49 +0100
X-UD-Smtp-Session: l3s3148p1@KRVjOzFi7s8ujnuP
Date: Wed, 9 Dec 2026 11:50:49 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Michael Demerling <md@sensorsoft.com>
Cc: linux-i2c@vger.kernel.org, jdelvare@suse.de
Subject: Re: Using i2cset/get tool to read SHT31 in single shot mode
Message-ID: <axkyiaDB-AShcI_Q@shikoro>
References: <6B19300F.80504@sensorsoft.com>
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
	protocol="application/pgp-signature"; boundary="Ak39yrRzyidvZhGN"
Content-Disposition: inline
In-Reply-To: <6B19300F.80504@sensorsoft.com>

--Ak39yrRzyidvZhGN
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable


> Could this work?
>=20
> *i2cset -y 1 0x45 0x2c06 ; i2cget -y 1 0x45 i 6*

'i2ctransfer' is the tool to use here. It is also in the i2c-tools
package.


--Ak39yrRzyidvZhGN
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmsZMokACgkQFA3kzBSg
Kbauag//RRpd3zDcWi5nJSYqSf8xC1R29M6AWbeqerCC2iAMwrcvrGqymKASRB0F
cWYwn1W8VX3sLOWQFgqIZTFRNv8e7CclL+lfRjTjl0BtsRSZjCpTxD8mkGvxi81W
DCCKxfMp3RD1HeUmafv6Z6EVlkaNz+PC5Bnz8IHVl40TGgVJ/fICpIJUrE/rpHJG
3S+9WYYE0aF/MjE60qh51NCtWDJjtXuhJOMBBGQKkiS+UX1wj1hh1quBzkwd9KvE
NEczhLW217b36kUEJXhOsCO/S4uIDTt2Vc46EXVzLMCRnwGq9WMA5nA2/U+yPbot
ayHiETicOuapnvEgpkf73P+9Bcl46X7jvdHvJ1wpBGUj9AROLbreuj0QWZAsWMhu
vfhTh8HIyL9T9cQspxGLaQRasqzeKcNHfjALvo1SeK6zkd3tzqKE5jB6GsDY7oDf
I5FddriEJPqZKxvU2jyWcwRj95nM/ug8DxhgYAoHkAP6nVJMay1C5YmYBAiIxVjy
8nTuhQt4gd4sACdvRnVXzSh8mg8BwFPf6+m59msmC3BUo+mGCf7jp4eP1UXGXSl7
h2k6mfMSECb22Ap4AZY/ftCdEQOKLykWWJRx0Epr8V0MSS6RNkrikeiG+vaxvkm+
Qme4CjVtJS/92zNhyNaVY/RhV/OxiRhqhe0W8MLUoezOLlt859s=
=tsS/
-----END PGP SIGNATURE-----

--Ak39yrRzyidvZhGN--
