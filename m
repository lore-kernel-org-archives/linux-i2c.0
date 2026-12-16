Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797406993;
	b=FNxPHTjOgt7AGU1GUFSpAVz7bm4/3/qQeDkREYqn+K2C17YupTCg9dTHxLWRe3w/x95n
	 IGqz/yHXGnKnHLKYCEHvraY54pFtR7Po6G4O67AP6zAs2zjPbutU7E2v+EIkzO6EAg9nH
	 UcasdE7+DjF/21yZeiyD9GXlGI29Py47l1BVWBf6xzgNU9XyV0mHH/OYFLLa2ffMGnOQQ
	 Z57T0tW/L5cKTpbebvfh0OiqZOHEnJ/7XUNBmlk2QObUB/hD/Yo4chIoArb3GzZfapVUf
	 3YgYQIyHPtXwyTtgGfUEleB0buwYzi4rYB1tSmDDNfW53FImbRrdS/BeK73XELLLD4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797406993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=RQNjK+MulIpirsR2AI3tofHCANq/Q7cfitUOKwZC8vY=;
	b=tOE/Vl/BJNTvwsKutEAfGAOKy8PwnhF58W9DuzUxhkAYjMByYLqzhs871aDVTNa2wHq4
	 rSqSDp3vKCzTssKAwtnnNMWgi19QFEN4Xn695CQwFOrBssy/ZbHyChPsBFQGxJmIlyXQv
	 e5UTT6axnIqNQrS2Klp2fsK/Qv/sEh+4Nwhc2eLNqhI+1XhPsJt8wAWKntTuMaJsJwd42
	 s1yfYTobEZn7U0pzPhzC87Cy9kwkd7oWL/cJAocG9F/LZBFkhmKTCZML+AaYBZ3muw5pj
	 kpdfXPry8YFLpcdYtgZUw+cKBCgl+ZwuZQW3LBymD645E36WVw874+PGhdQGOkb3i+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0DXRIcy9;
	arc=none smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7EEE606A31D
	for <linux-i2c@vger.kernel.org>; Wed, 16 Dec 2026 07:43:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7EEE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0DXRIcy9
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c39f13dde3so1060903e87.1
        for <linux-i2c@vger.kernel.org>; Tue, 15 Dec 2026 23:43:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797406991; x=1798011791; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RQNjK+MulIpirsR2AI3tofHCANq/Q7cfitUOKwZC8vY=;
        b=0DXRIcy9SSozVah2qqhbadHRrOglWSM552UyG0iZ0aXQrtA69omQFJu54rgwxpU/Ds
         QTb8ZuIlIE1HN1YZ7uAwePPgx6kIIKUYdpYGoCPn4cvMrhaNzcDCGMcFomNba3BxkIM1
         JgIZbdEwS4IwWAENMjhu21p9DOiIClyaj6tJUlWCinsRHpN5p0H3L5c7QrBslWEHwf8V
         XuJZiBk7QqYN8XjbYLAzXY7kt8L2MLQGyA/aN/iTOaekp/Dl4vAtPY3cvY6fZbofXluZ
         /sUcznKTmRE4aFfGI0IFD0ncRH68pzxg4l340eK6joVgPVFOFgbYjpbD5ADe0v6AiZM5
         r0Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797406991; x=1798011791;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RQNjK+MulIpirsR2AI3tofHCANq/Q7cfitUOKwZC8vY=;
        b=AiRbSytARt5dLrNVW/1jdog1nIiX6zAC7IMp45no6vUckbqZSLb0MAGichFbi+arey
         Bji4/naOqOYy6BaoFJDCXqBYD3cJezbOSWyYWvW2WZt1OFnd8mBh6KKg640rcBsy//IU
         BEDO9hkohOVISYJGbfQlL3J7MuLZDU+WuvweaKBUHDnZNICUFvqkW1jOI5Cm/tNWKSc8
         UXdUcyK9Mj2g/BBPisEYssJIhw9Q9D2wM9q9PbXoNZlPFjjR6HCQa29YZzgU95taLHnJ
         sroDBUwk7rT9gY9AsmreQMKHQXFJGYtF3+5HP6Vv6F4/3I4A7Wp9dTgg7YGmrC1jr+BL
         +hAw==
X-Forwarded-Encrypted: i=1; AL+hErGVyCQKFK3TjUvIERq+x2B5c/Y5oakW7ysnkL691VXVn1kDatA53/p1G4h8YuwPFeHQ7xA3CHtY/I4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEADexQ1BVJiHq2r9XMovG6kCYshlir0+8ZdRrtquRope8xDPd
	zpXKfGvtYA/cOslGGvi/OWgAP4CTEj9skyBF2ApBkfAmScLo+Q66WRFh
X-Gm-Gg: AZFdTZf2via2Sobm5BWVnBpctmHezx1Cc2rXYYY5p2/sd7tyl5GSzXqJvGN1iEpdBr2
	pykNDvKnncml2WFpK8cd+3K+JFN0bdxqE9BdZ7vik0NTKRuE4o8h6Dcbt2N+Nz+ZBKXBzAw30Hm
	luI6dtsCwdb7GGTiZTPQtc89J1TeSSt0S0MqJ1rHTPiy7qZ4eL1w/WXMaNBiY6AFTI7Pg0PhK0a
	XCsQhwkKkhmlN+mdiIm3CZTGyPqwZYYC/QOkuLv3Ow6K763aIi10ZQrLHs/YptRaeTLORhmFbf3
	Iz5jm/qX4CCyjcNUHS1byccl+t7FKDhQ0Qd6Yvyb36xaWeoqmMUicEjRzacv4AFNQ3DOE5KlntS
	yOh0qUgnuk/VevhRsSD+v7axurW8rjg6Psf7J+Abt87l5UdkWE+BBaTM1xZgU9ljYoOn1i3v4nR
	5fxEDRvo9rSKALELxQryTixFMn5SMKxRKxwNvqc4MfFouMrXMHA63+s6GcbivFn+zgQfzAwo0OM
	ch9QwUwEn6xQS7gsezfVmHlg1oyPf+KCHza2JBIgfkgGwF9tdswfJW+Z+dnnFN4/HaQiItVVpqR
	+d275Yq3kvQCgBZYUNxV/ldR2VgnPXD0NNhd4VgQ/ojvHp8YUvSGFPblsO/aFAbCt54pxhHpXDb
	ebOHY4pklCZDgm1B5Y2Q=
X-Received: by 2002:a05:6512:2511:b0:5c0:46a:af07 with SMTP id 2adb3069b0e04-5c54bede1d0mr524365e87.24.1797406990865;
        Tue, 15 Dec 2026 23:43:10 -0800 (PST)
Received: from gmail.com (78-71-189-157-no2450.tbcn.telia.com. [78.71.189.157])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540272337sm1037950e87.12.2026.12.15.23.43.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:43:09 -0800 (PST)
Date: Wed, 16 Dec 2026 08:43:06 +0100
From: Marcus Folkesson <marcus.folkesson@gmail.com>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>
Cc: Michael Hennerich <michael.hennerich@analog.com>,
	Bartosz Golaszewski <brgl@bgdev.pl>,
	Andi Shyti <andi.shyti@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Peter Rosin <peda@lysator.liu.se>, linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v13 2/8] i2c: mux: add idle_state property to i2c_mux_core
Message-ID: <ayJBCq0d8AGd9F_I@gmail.com>
References: <20261015-i2c-mux-v13-0-778a12cfe93b@gmail.com>
 <20261015-i2c-mux-v13-2-778a12cfe93b@gmail.com>
 <ayGx2ThOTEi75Ubq@shikoro>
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
	protocol="application/pgp-signature"; boundary="vTvL36KTTDXmj6Zi"
Content-Disposition: inline
In-Reply-To: <ayGx2ThOTEi75Ubq@shikoro>


--vTvL36KTTDXmj6Zi
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 10:32:09PM +0100, Wolfram Sang wrote:
>=20
> > +#define I2C_MUX_IDLE_AS_IS      (-1)
> > +#define I2C_MUX_IDLE_DISCONNECT (-2)
> > +#define I2C_MUX_IDLE_UNKNOWN	(-3)
>=20
> Very minor: my gut feeling tells me that I2C_MUX_IDLE_UNKNOWN should be
> -1 to ease debugging. If the default value is -1 / 0xffffffff, then we
> can see easier when states move away from the default value. Also, if we
> add more items in the future, the default value is not somewhere in the
> middle then.
>=20

I understand exactly what you mean; I believe I used (or at least considere=
d using) -1 for UNKNOWN in a previous version.

The reason for this choice is to remain reasonably consistent with MUX_IDLE=
_* in include/dt-bindings/mux/mux.h.

/Marcus

--vTvL36KTTDXmj6Zi
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEBVGi6LZstU1kwSxliIBOb1ldUjIFAmsiQQUACgkQiIBOb1ld
UjLsOw/+K/PhOKGX1Xa/dzJIXoSQAeHz1kbxhguu/QIvqlyZKUz5EYGtSkPHde4X
ZBMGZp8qRK3N2H0rMbOtVo6Su2WVkJrAxJmgNhC3NUret9NgMQFl/hiBvUe0AFh/
CT0ue1htXVX54Mni13eWsRyG6qXsOykcLd/KHfSMpRMutczm3PQG9qNdrME8P+XK
WbVCKEsgXjakwrqHmyh3kkfQEmo4RRxl0R7hS+OAMFkpeaJdpoSn8hBU7L1eixrB
MV27+ePV1TKeaB6lcdTQ3+PXYSaBUmQc+XLJTFnEz+IwVlZE11LBAp5N5S8f+fjS
QaqzH9yy/P1l/IU85OLxsrQbWPutKhlvjHNg/mfSYcKEerSClbwaJFr1QXP7ZIFi
//MFqs9lFs7JCc9sS8YJW3SaCGHFE0/ExDeQtrUz/3oC85EpPz6DFzkoEZ5V+sp2
9FhLbMJX1CdBixye/p6cjzLUQKvCtkNOKDqweg9MpLysUbnxVPAKo5OPkES93c4N
hrZzK7D46aAsemo27OAYJ+ZBHC+T05s3pOviwXRL+0YLJog6JCNudkuVm4E2q4zt
M5dFsZKznoK/c1ZwRApLm/NAULJGy9EnB+3NxFzVMGFLKG0UfcEsXsHIpkUVwQCa
kAFOLiDpleX4W6Lz1I2q3dSIkR2nSEYqNmGmiT0wfsvoUlddy30=
=gw4A
-----END PGP SIGNATURE-----

--vTvL36KTTDXmj6Zi--
