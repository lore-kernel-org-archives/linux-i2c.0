Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043770;
	b=to85ZydsUJSTEYzR4Zq+sJIP+cqRGwzeYsUDG8HbuGu0Ug1ZZLc0NftwUWk3hQwvG3fX
	 evoEk3gn2UHgeqYIfrNMl2kdvEeUNCvJjcLJPwMqeqUBMVRnI4hVq2ijL3r9uyMvg1AlX
	 0OtRVBdALbhF89gCU3NTD9Jb2GwbupbWyx/ihlnmBfyGz90SK7XUt567BWpL9yVpxcsGK
	 9ZLp0isXUsYezh3noh+zorWyi9tAD36SwtJRAbMr5NL7383Tg0S1g1v+WofL9x9uwzRan
	 aeKhojlPz/NOiBHkb0hNHYu13VNrh4HYPXF27bZ+Wl3k5AgYjFOEDaH/KDdHChfPTCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043770;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Subject:From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version:
	 X-Last-TLS-Session-Version;
	bh=orkc8CTVXzyiyC36oe1k6bb7LNFiU0N6vGPkcjRAxp0=;
	b=K/QMcOJN7uH9fSnPhdyLJWCXoKwxY0M0UuikXBHq2QsRFLlxAv2i8LgGlcWNgDdKYDrH
	 rHWTDqmdN4IYkkz5u2wRyVu4v0ekmjFbF32fq9Wrx4/GbXopIhuPDu7gmL7wYaZS1WEyI
	 kxpLzzbvY1Q7MVdhzdNXlqoWQV6jJDEAHBIu9PIBKO+9Ml2w413SAFkPdrQOepBbdrdDs
	 25cvSZvy3b9tTQA5GX299lVMToLFH0LegpqqaOrmDNw6usO1z/Y/s37QVgcpsZpqoFfFX
	 6xAHLQZBrsexLdgJpqEC6i5OrMl7Wufu5boilyNIn3z9yPUOJFiKTrf2/+BubMpQ8mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=TOzqLPsz;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B9EB606A330
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 13:02:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B9EB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=TOzqLPsz
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 4EC31C2AC67;
	Mon, 30 Nov 2026 13:02:57 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3275C6007C;
	Mon, 30 Nov 2026 13:02:47 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2BBB311EA007F;
	Mon, 30 Nov 2026 14:02:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796043766; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=orkc8CTVXzyiyC36oe1k6bb7LNFiU0N6vGPkcjRAxp0=;
	b=TOzqLPszJI/lNt2gslehUL/ZJbxVlPUzBdZnwVtZGNLJOIu4jgqCoMx68ipPNeCqRLyB1c
	ThiVA/wpT4q6REieq3AxyuMIm52DV7MY1LFsQCy/EKlko1cPa5gfr5Vnt/0oMQJOtk9rm4
	97OVIlig2pVFnnbPobbfZuvidWMBPY+Hvsf2XoyJMqyie1rEPYSzJSNb78+9jPm8oI1DeO
	vfB6vS0j1MeVeSJCPTu7hpx9+oqmv9fjC895ev/tZeIv5iyXIoFeIWTnYN9Fgd8Kwt6+gT
	u3UNWP3pAq2RAdZbGaZQ0p1LhoRYT+J25bXy/+N52eMneO2DBUAUB/daDngzVQ==
Message-ID: <75a39c16008c803bf93bc35ba2873f7dce6b3348.camel@bootlin.com>
Subject: Re: [PATCH v2 0/4] i2c: octeon/thunderx: Fix DMA mask + improvements
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: Robert Richter <rric@kernel.org>, Andi Shyti <andi.shyti@kernel.org>
Cc: linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org, Thomas
 Petazzoni	 <thomas.petazzoni@bootlin.com>, Sunil Kovvuri Goutham
 <sgoutham@marvell.com>,  Umesh Kumar <ukumar@marvell.com>, Shashank Gupta
 <shashankg@marvell.com>, Tanmay Jagdale	 <tanmay@marvell.com>
Date: Mon, 30 Nov 2026 14:02:40 +0100
In-Reply-To: <20261113134128.58826-1-paul.cercueil@bootlin.com>
References: <20261113134128.58826-1-paul.cercueil@bootlin.com>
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

Hi,

Any feedback on this patchset? It's been more than two weeks.

Cheers,
-Paul

Le vendredi 13 novembre 2026 =C3=A0 14:41 +0100, Paul Cercueil a =C3=A9crit=
=C2=A0:
> Hi Robert, Andi,
>=20
> This patchset adds a fix to the ThunderX driver where the DMA mask was
> not set, sometimes preventing MSI-X from being initialized properly.
>=20
> The v2 brings an extra patch that fixes an infinite loop in the clock
> divisor calculation.
>=20
> The other two patches improve error handling on the bus, and the latency
> in HS mode.
>=20
> Cheers,
> -Paul
>=20
> Changelog:
>=20
> v2:
> =C2=A0- [1/4]: New patch
> =C2=A0- Every other patch untouched.
>=20
> Tanmay Jagdale (4):
> =C2=A0 i2c: octeon: Fix infinite loop in clock divisor calculation
> =C2=A0 i2c: octeon: Add error state recovery
> =C2=A0 i2c: thunderx: Set DMA mask
> =C2=A0 i2c: thunderx: Use polling with delay in HS mode
>=20
> =C2=A0drivers/i2c/busses/i2c-octeon-core.c=C2=A0=C2=A0=C2=A0=C2=A0 | 35 +=
+++++++++++++----------
> =C2=A0drivers/i2c/busses/i2c-thunderx-pcidrv.c |=C2=A0 4 +++
> =C2=A02 files changed, 24 insertions(+), 15 deletions(-)
