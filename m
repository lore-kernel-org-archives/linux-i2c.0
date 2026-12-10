Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912138;
	b=q/vaQmkdgaV/a9gxTad3P7VXYowRYhBQQDEaXOYyxoV9oB3mQ+giUrXtf8nYdAWGVeqm
	 0Vz9OWSp9R8HyM3lBFKsHoSE3y8gyrmjkHjtC+3GV5WxMYgIgy9SIyLNGvoUZ2LuvyMFT
	 DH5PuSgmqYzD9ed8mFd/Hgkn+7KUn2PSdUim6OL23AzWxbO+lIqjByva807TLL6BHO6dQ
	 YD7eVnYgJQmVXVhg9OjNL3NYBeUY8EVvnEbEODGVHZ2KewjKNi9oichy9c78SaYx7M+4r
	 WCQb6g668QH/v+2IWHWTlkOe03RtadlobNhrEtrntsWrJRonptCJ3LOioOBE/xT9GZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912138;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Subject:From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version:
	 X-Last-TLS-Session-Version;
	bh=nUl5ok6m0/HP/Kp5TDMARk3fJTZFOPU2V/GwJbv0SZE=;
	b=dnTEPJWJonyMlBMNZ10L8Ie5zUZzbBQUAszNTkCm6LOQ2ZqneeQjlwD3b6zFrG6SW8Sk
	 cvrEuOMjgTA62EIktTR9HiYZfPnJRREmCva+9hheUzOviMsxPTGhadmeiP03/ZsMjeHpS
	 2/mCFZDXNupN90r6rJ82L1n4DlSIuM5NlylrAx4Y7UW/ylMZFVVbWBbIwEAXvWElh6wwS
	 xNHw+uQExowdedJyOyN45si2HrX98NTJDsVZFUz9YRg7ed0j5CwwCNVGaVOZdRx+7i+ZF
	 +Fh0LU811UUuyF79oitr4mPQwS+kNvwiIxc/d533TXnxIkqCW1oB4CSci0c3aAwg3zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="XWoy/y/m";
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2AB0606A32F
	for <linux-i2c@vger.kernel.org>; Thu, 10 Dec 2026 14:15:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2AB0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=XWoy/y/m
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 2FF444E4191E;
	Thu, 10 Dec 2026 14:15:36 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id F1DDE604ED;
	Thu, 10 Dec 2026 14:15:35 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3641E11ED128A;
	Thu, 10 Dec 2026 15:15:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796912134; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=nUl5ok6m0/HP/Kp5TDMARk3fJTZFOPU2V/GwJbv0SZE=;
	b=XWoy/y/mcdjGMhLA/twbsBWCn2qrpGutQoqrQyPgccHei493VWjqK4vzSqmrXrJoQwcLPg
	hZoHGRdDASTFGU2efoHEwqx2hMu4O6lodnbLEtuaYdsLbyBoMl2++wQcpGSaSjvxMjg62P
	x8yvZ2PJxwKrU3DWcOWtYnK6L+3t9Wq8n1NnPJOa5orBdefGqkAKeOXphr3sVe2Gx8Bhg7
	w8EHr8xcGAwgLOz2KX0tTrJNIGQVa9hN2Lkvo+01Y93Oo0Z9VMzsJXkTAQoTWhD4gRrXWc
	CJiDlA0jGhal6VzU4UU2okFfDWmiA/8vfCKcKZOGTyZVynQz9gRehU/aR8tQPQ==
Message-ID: <a3b6c4bc56b5ad0a55a2f48d80831bab558edb09.camel@bootlin.com>
Subject: Re: [PATCH v2 2/4] i2c: octeon: Add error state recovery
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Robert Richter <rric@kernel.org>, linux-i2c@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Thomas Petazzoni
 <thomas.petazzoni@bootlin.com>,  Sunil Kovvuri Goutham	
 <sgoutham@marvell.com>, Umesh Kumar <ukumar@marvell.com>, Shashank Gupta	
 <shashankg@marvell.com>, Tanmay Jagdale <tanmay@marvell.com>
Date: Thu, 10 Dec 2026 15:15:25 +0100
In-Reply-To: <axqQJvu9flEf_hyS@zenone.zhora.eu>
References: <20261113134128.58826-1-paul.cercueil@bootlin.com>
	 <20261113134128.58826-3-paul.cercueil@bootlin.com>
	 <axqQJvu9flEf_hyS@zenone.zhora.eu>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3

Hi Andi,

Thank you for the reviews.

Le jeudi 10 d=C3=A9cembre 2026 =C3=A0 12:58 +0100, Andi Shyti a =C3=A9crit=
=C2=A0:
> Hi Paul,
>=20
> ...
>=20
> > +static int octeon_i2c_recovery(struct octeon_i2c *i2c)
> > +{
> > +	int ret;
> > +
> > +	ret =3D i2c_recover_bus(&i2c->adap);
> > +	if (ret)
> > +		/* recover failed, try hardware re-init */
> > +		ret =3D octeon_i2c_init_lowlevel(i2c);
> > +	return ret;
> > +}
> > +
> > =C2=A0static int octeon_i2c_check_status(struct octeon_i2c *i2c, int fi=
nal_read)
> > =C2=A0{
> > =C2=A0	u8 stat;
> > @@ -265,8 +276,9 @@ static int octeon_i2c_check_status(struct octeon_i2=
c
> > *i2c, int final_read)
> > =C2=A0		return -EOPNOTSUPP;
> > =C2=A0
> > =C2=A0	case STAT_TXDATA_NAK:
> > -	case STAT_BUS_ERROR:
> > =C2=A0		return -EIO;
> > +	case STAT_BUS_ERROR:
> > +		return octeon_i2c_recovery(i2c) ? -EIO : -EAGAIN;
>=20
> The issue I see here when sending a write followed by a read,
> where the write can be a command, is that returning -EAGAIN on a
> bus error during the read makes the i2c core retry the whole
> transfer. The target could then execute the command twice.
>=20
> I would recover the bus and just return -EIO for the failed
> transfer.

That's a good point. I'll send a v3 with that fixed.

Cheers,
-Paul
