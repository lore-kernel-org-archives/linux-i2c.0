Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583881;
	b=qTBKB8zJ2/z0Oej+bsaLfjm4Ji0MP+vVSoCxJNRf4r88acRi6P8anJcL7MLr9hSec2p1
	 8VFYUszal6+wmT858qhuTw8Jh2auaYz/KlAVdUh4aCRn2jEnXiL3GOHPqPZRakuzLE9oI
	 v0PBFIyMGVtYzf5xUrQ1AtrdeQvMFy6VVAMORpwQy3OhjYtWoSEmWlEUKjZlNOvpkXU8m
	 WhwbYxCQ10nZzmEJEeoGOm/sedJEfe4yI6uMus+DO70qhhLim7YhhxC4MWDE3hbPnRGqx
	 WBlvQZ6T7DgUfQuopxoPQoozx6ka//PEmPjcCwYcw9QiZuPbB7EfWjkdQGuuTVNXapw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=6N4a45a+iSp680jCJy3F9ilCT+IhjigcGD3YNZdp4q8=;
	b=gM9ELLLXHiEcVEiw2yK7AapnD3pATdA74i+CHv5nP4XDjNdRz2U2rAfx4foLlqVQCNob
	 A4i9JHSH5IXkKRWZg006/qZETAIWa4Cfvf+wDNqiYIQbIhAaKoMv+DGOaVoMGsSFmTOTQ
	 NsIZXKruZpIK7IcWMVQFAWIZYlvxBYLl8iUVDC4s3wBhzL1Q/7TprsQCkIBvToFNR1XUe
	 EQZxsYJmUFLX8PUYzo/To8Fb+ks9DTaRbyVOYznXTgMEXnQcpdTG3dGaRTAR6lj4YPn6T
	 NAGns8JUsmK2bvlmXnbYsTSvYj+ERn9qYmsjZzz43hxiy3faXB6U8Vhygap07wdAnnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VdR4CEcZ;
	arc=none smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A037606A32E
	for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 08:51:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A037606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VdR4CEcZ
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c51a145899so400809e87.1
        for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 00:51:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797583879; x=1798188679; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6N4a45a+iSp680jCJy3F9ilCT+IhjigcGD3YNZdp4q8=;
        b=VdR4CEcZ7kAo+x4MxejE0VhnCb8uing4LUHyt83s8Bg9GYiBhTQbDOn2YuzEtSIegp
         cKSGKLki8TZlnIbap7NMZEKsCWKx352+I9LRFWgN17UZulNVgSlYJIp+hG6otPXFVH9H
         ydNpMMUyQhplVtULJCjYAIdHsAYHpmQ8X2ZmcY/WCtIK7Y4OhzgMdKDW5/tMPs4ee/Vq
         gbbxuv8XUwSoMnopz0wIUEqVAeiPxY0LD33dPPNokclo766EcooeCrC35KwOkHYLQoAw
         Y9F22iOyVqzBcUB7SCphOp2AEKwzvjI7dqVI1Swv6XAGf2H3jr/KxosNPBX1P3zaRnhI
         Lotw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797583879; x=1798188679;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6N4a45a+iSp680jCJy3F9ilCT+IhjigcGD3YNZdp4q8=;
        b=xVPGJEJCjxLGfXUhVLfAarrLNRhjKI3n0t6XTeUT0vDI0Vys0sJXkvoPtrC2Z1Gv3T
         mwlOD//wTmxGG02N3xKOJRGELln93hIh1Psmzlr+OYs/oXErPj2Z6B8976jUgXUsJy7g
         aa+VFHUfJc75EUv7nS963L7HGpKlrjSJab91guHRNf51Dxuf7EY5HAPWHTLvbWTSQzGz
         hSgP3HJXvMzSMinWqLTZyNwlQQLpIiblbH11TM75YPXKmAet40Vi8Yji4ccGbBaB/jtt
         cbzng4TFpUAs0jq9k5Xz84AdcMuuXR9+Is/wB9juV5LK9Io34gadYXe8gHEEuk8lDb7C
         9ALg==
X-Forwarded-Encrypted: i=1; AL+hErEp516UHcUc+hX++UgJ+OloO4SZOWvIWkWonr0VI2YpB3eC3YsQVBXbUxHFQjchHooR76Ymlkaivbw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgqsPoVdmB6UYC4QQ2HN96jgE9yzFl+TYBOF0XDYjzHgOZIn2Y
	Vly6KGcMqB7U+0NN0ZHAoqfyxAaFWJPDJM161EhdgC0zxe0q+qRgYG51
X-Gm-Gg: AZFdTZeJY6oKqXYIBq/c+17f6+b3FiqlxdKgfZ5ZlgxMSwZGn/x42TfUcuZ8n6cRY6s
	LZ2NtYGf1B570WqshsQpi7pzhyDRIyl5YNtSKgWIzNyKueIeQGfObsG7lgXAm+dfgiMkjVT8pwz
	mYVf6UdCErWDFQUQNM7+r8k1GC5wLp23pxqDSmbKvEhBbjYZTOtTwN2D4jf0F63BuN/bnh1G9+s
	Q39iJkTwwecvXNwIiAhs8eQbFwKarF7MOfzC6QC102rukytnCdtoEOGhdcot93mXJVxOrvWjNk1
	r02FpHXWLz0uSmlcmgGV5rHusTY4PRnmWFBjEQIhwLmovCnoY+nY39DVnVBXhABQLVzW/YgyMF3
	FSP11Xa6g7UM73OGj0f3Wz0TB0dQxpS+P0RwzIdta3XaN6PBqcSMJn08zUbibEggOnsOORl6pSx
	S9NjHseQu+huMdAEGVad1VB5VgppeZ5aoC0g8WyQSrv3aFZgaDWhpIZ8zaq+DnV218YbtIA8vds
	KURQVsKkUYpEr5ul2+XWdPslqafA5r5rFbqobinsMPZAwXSCd/fvSb8J+SMRjmGS/9d59LG9D6O
	xvWNRzQW5aXYPpH7DQjQfJ1DKcgLxQPYdgMzkaRPkUjxT9Ka+JNr/34aWj2vy7ZXAjDMIAvmgUR
	nl0F+ynC6RbSZ/I94uBg=
X-Received: by 2002:a05:6512:2512:b0:5c3:9bae:199c with SMTP id 2adb3069b0e04-5c55ac90723mr985590e87.19.1797583879067;
        Fri, 18 Dec 2026 00:51:19 -0800 (PST)
Received: from gmail.com (78-71-189-157-no2450.tbcn.telia.com. [78.71.189.157])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040df08sm2307551e87.62.2026.12.18.00.51.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:51:17 -0800 (PST)
Date: Fri, 18 Dec 2026 09:51:16 +0100
From: Marcus Folkesson <marcus.folkesson@gmail.com>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>
Cc: Michael Hennerich <michael.hennerich@analog.com>,
	Bartosz Golaszewski <brgl@bgdev.pl>,
	Andi Shyti <andi.shyti@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Peter Rosin <peda@lysator.liu.se>, linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v13 0/8] I2C Mux per channel bus speed
Message-ID: <ayT0BLcnzMCeEt6T@gmail.com>
References: <20261015-i2c-mux-v13-0-778a12cfe93b@gmail.com>
 <ayTwdT_tktKzde8a@shikoro>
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
	protocol="application/pgp-signature"; boundary="PXx2tUkojDvVha8p"
Content-Disposition: inline
In-Reply-To: <ayTwdT_tktKzde8a@shikoro>


--PXx2tUkojDvVha8p
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 09:36:05AM +0100, Wolfram Sang wrote:
>=20
> > This patchset has been used and tested heavily the last months
> > on a custom board based on a da850 (DaVinci) platform.
>=20
> I assume the drivers you changes (ltc and pca) have also been used in
> this setup?

Yes, but with more focus on pca as we decided to go for that one.

/Marcus


--PXx2tUkojDvVha8p
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEBVGi6LZstU1kwSxliIBOb1ldUjIFAmsk8/8ACgkQiIBOb1ld
UjJO9g//Yw2TeRRRKJcHZObpsa1krkiQEe+GdGG9Ov9j1bk9a5wE1x4bJ7NjGi5N
6c0TVedrqzKb6608rTV5GAK4dQUrmgxTGLHyvkgVJVISaUql1/AM0DZ01DvgSd2s
KyHJz+pzHcrZc1q/HOsxvqSk2hPrjin1+4SL6JH43OekUApKh4/xJSmwN/84rjtC
yYzZUSOCp2WZG2OBcqOEO+2DeH+HAW8Ns4Hh9+yPuavKuaJjLAdWPniPPojI5Hst
4KqNpc6kQFwTEXPGEYZiMJ4UrGgRNoDkG5jQVE/bfnmDQOGn9ahMU/U8m1kGobib
tlDJhyswT3/WSwbCy1X57DxRPNzj4fERl4Wg7mAE/S7WzdOm3IAxC32Krkji2Tlq
wvx5o3fyNL7KA3gd88pNM43wXesPvmYxOOPiPQHN4vBeO67QnycP0vXRIJkpwhyt
C6kAScG7sSUXArRPvENoJsi71QVs35HBru5w3uAiUXguQYFlXWUSg0oWhtwKdXz+
PG0cOVHNrB8aaUw/dR2UTEdpGoiif7e97wvqk9Czcp+FVZVRiF9Q1U++n2p5HXH6
GhsTLmVNkKSo2ZRmlICmOAR6FGXe/JIXJGTeadUQLIH9susFEiPaXvsniWv69dpq
NEkVzaGfaA/yZ7O/EBwuRpYLXUIOUrbqh3BpLRf6XZo8z4n8XzE=
=E6TI
-----END PGP SIGNATURE-----

--PXx2tUkojDvVha8p--
