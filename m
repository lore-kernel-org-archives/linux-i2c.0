Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914681;
	b=kP8+DBnnUo50Vrd1di0/1kPcbOtnvXISy2WYRUR/siRlKxxaqXVJYvweidqdGfYPkKm9
	 opCF53x96kUJNGCVw0LGIyetHSQsBlK/u8YmzRwW3ld8fcmIjOx0rtGvDVQJKjOuy9J3E
	 bOTEMn8Z+8bUB8AY8QxIMqDj+8wVCMg4rwzep9+2/SyS6SQ3lm0v6tK7gPGMYvG1LtoCw
	 hUI18ztxgfHEkCgTkQ+Jg7Ha2gA94t8LHaGLo+9q3H50J69t/ZT2wsmr2GHtQoSFQrmtH
	 MRH8WTNqMPrfeNk1TMYGLfi+VOx0DrJJ2OtYAbehA4YrMaT5w18lKeSuxRWfR2/QhoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914681;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Subject:From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version:
	 X-Last-TLS-Session-Version;
	bh=3NpamFU6d6pKEbRBqmqJ7zOb3NMKEGoEO1JeR7KIclY=;
	b=Mt6lR4RTRwWJXpNHNr4Z4iNOiCl1HjDA3dcLL8xgnQRrvZiTjVQC/mnfA5XOWjYSwRgg
	 6/esXyYNqogLVdP6fqsXracbRpSu4oIexYtHYVcIW/oqvqhXLm209UB2asXmrTYrlhWBc
	 XB26N3C90kK6Mkhx7m8mKfEyC4lkfiQ7OZO2nPMgzL79BW5uumKIlqflja8AzLDQ+0hsD
	 ceyIfw4eoNNsbeUFW8wrEyBj1B64W4XcyFAbpI5Jh0tLMVxFQout0ZdGMb5+if49aNdCs
	 +flyIeDsDdFpQupZxn9QMLfiVa0NulkepdK8hcxqC6aaxnMDDwBre2zL6taVRg5+mEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="qMXOdSh/";
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABD1A606A32F;
	Thu, 10 Dec 2026 14:58:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABD1A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=qMXOdSh/
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 4F4C34E4194E;
	Thu, 10 Dec 2026 14:57:59 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 1AF24604ED;
	Thu, 10 Dec 2026 14:57:59 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D3E2411ED12C4;
	Thu, 10 Dec 2026 15:57:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796914674; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=3NpamFU6d6pKEbRBqmqJ7zOb3NMKEGoEO1JeR7KIclY=;
	b=qMXOdSh/V2bDxvpxygl51qm+HoptW823VeU9yBmiN0um2T8kv1XBmt1S6R00FUxyvaXR+y
	lUPVbiyAnEhTKlKpzXwUsQ+oQdZeOUUtzWkkBD0z3yoeJkzWmmEV7nMTf8lTp1xfPqho25
	1xLyFfNy3CsEy1+aqj+R+OI0XpgkrOgXX+QHb2Hd3YQ6dxKJndmNUDFBWNRNOlEuXNBDux
	op3bsIXtr20ivfldcG/pcwO+YD9g/ioWZzlP8SF9Fv+DisOmEO8JDDHYFcRx2BFLFL0f9a
	2hEK7MvaFKC0S4goGG98ECBsAx7sFKWqVRnDlW5RJjMWd2jvNkvHsx1uUbIEaQ==
Message-ID: <48b14c6a18f59ee444f1aed1db1010b6f1ba332b.camel@bootlin.com>
Subject: Re: [PATCH v2 4/4] i2c: thunderx: Use polling with delay in HS mode
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Robert Richter <rric@kernel.org>, linux-i2c@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Thomas Petazzoni
 <thomas.petazzoni@bootlin.com>,  Sunil Kovvuri Goutham	
 <sgoutham@marvell.com>, Umesh Kumar <ukumar@marvell.com>, Shashank Gupta	
 <shashankg@marvell.com>, Tanmay Jagdale <tanmay@marvell.com>
Date: Thu, 10 Dec 2026 15:57:47 +0100
In-Reply-To: <axqeA4b32X10bV-K@zenone.zhora.eu>
References: <20261113134128.58826-1-paul.cercueil@bootlin.com>
	 <20261113134128.58826-5-paul.cercueil@bootlin.com>
	 <axqeA4b32X10bV-K@zenone.zhora.eu>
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

Le jeudi 10 d=C3=A9cembre 2026 =C3=A0 13:49 +0100, Andi Shyti a =C3=A9crit=
=C2=A0:
> Hi Paul,
>=20
> ...
>=20
> > @@ -65,6 +66,9 @@ static int octeon_i2c_wait(struct octeon_i2c *i2c)
> > =C2=A0		return octeon_i2c_test_iflg(i2c) ? 0 : -ETIMEDOUT;
> > =C2=A0	}
> > =C2=A0
> > +	if (!IS_LS_FREQ(i2c->twsi_freq))
> > +		return poll_timeout_us_atomic(, octeon_i2c_test_iflg(i2c),
> > 1, 1000, false);
>=20
> So now we wait up to a millisecond before giving up. That means
> an operation that used to succeed could now time out.
>=20
> How about using poll_timeout_us_atomic() and, if the poll times
> out, falling back to the old way of waiting for whatever=E2=80=99s left
> of adap.timeout?

That's a great idea. I'll do that.

Cheers,
-Paul
