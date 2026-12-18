Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584430;
	b=u2qhJAIRwFL2Y8yh4hhJ7KUGDnyayRfRQqtFkFJwRCy5zpLGTOJzF1rWMF9W1emZKiHX
	 WGgG9CMGeXbMohlXhCD75fejUbhHl+iM7xziMFvtGJEFbDCVt9O0+5z08zUCpY8W/LUHY
	 k+iF4YJBbfINLM+IIVeBGYCMjrQgEw1BDhsx7EYf4Vlb1lywVVDWW6gCipXtrY+63WUZm
	 vd+KDkPzGCkPoHb9h8R+Yl1d5Bhw37Bg24PQrizlTP1nungSxoiCeV2nzmqyTummik1bk
	 eP9Rny3BAAu58WYhmG9ut103WqW3eoAR8fBJ84yyaVdMhFWtEo9k0TX1oBAWkYFBu0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=fvjnjm48GnTOjh0KtSf61Gof+/q7oSuKjtappVqmHXw=;
	b=fnmoR5V5+nlvqZr3Llw0QYVWGGejqqeiXZhXjJvUJGVvEnfH2j7U9YzMYcBDvWvtIIB0
	 nrd67zaceYxzbnz5ruQEFPL4pHLIce5Gca6W6NHcrSROEjhUpSw1mu6D1pk3P/g0UKwJV
	 hVBf/u3lxkWKyYdn0LShQs8/+VeALFxs4+IPe3e0SGCGTsPCWXb2S19CrthCG7w1K6Xyx
	 iYMhuJpce3kSRh0EY+wNunA3rNqnPM6xaNH9PocJIJJGAjowKWVWCbBnUseHnXoRPCQw3
	 9UntUoyTABC+j+v15QXEwY81+Pn5EQ8abcI5YuVfPmKUxFvqXhCyzqWivroXYUuO9hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R3wJh4HH;
	arc=none smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A289606A32E
	for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 09:00:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A289606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R3wJh4HH
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c50f64df7fso1365094e87.3
        for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 01:00:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797584429; x=1798189229; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fvjnjm48GnTOjh0KtSf61Gof+/q7oSuKjtappVqmHXw=;
        b=R3wJh4HHX3KZzDW6ZM34WTz+oIgWQE1bY4wQDieObpudskDJoAb3XMVfvl+fjsuqD6
         NbZlejNrYmBDLFnXlaTtUg26SNRtjTx/oFuH1oiFL9/aNIkBLRPtmQMbeXxV2KM3VcOb
         FZpM4zMmTqzvYC8ysdaa4OZuMZX4QcEz82hk1QlnwIe/6jSJKCBw5im0AdV/1XT2bqvI
         etw/WT58Ece79VcDZAbfznhxNhPllI6vgUDMkijyOp8BeGBHj0Hx0foEMF+aWuhothqk
         RkYY+I1mXBDJbdk/RBcjDrqWLYDOJI+dd5Li2m5DEhBaZJFn3h/Z+k7n+zQxoRIWVCiq
         aldQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584429; x=1798189229;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fvjnjm48GnTOjh0KtSf61Gof+/q7oSuKjtappVqmHXw=;
        b=pOhKZbgFbEIEEAGs0OdqDJATEyrrSN1aukO9IwLlugWi+RxrTTmdfOWdcGWCfWQ12G
         wifHBD2Zf+bMyOvbZcI59EEUmwuXR9rp+x632eDE92c6vfTYuN0BjccxG07yuz/Apnbh
         eXmwV69mbqvpuWx4DFV6/7yvwbl46Kt4bM3ACLKkPTaPaxXqzPyjOf6R8kKxTZNhWbED
         oyqUaAdRx2Or/9YM7tuIwJAQIg+7D1Tk40BO2Vo5aOl3RUy+V/55cVmSGXzY6SvVFVPX
         fxVpIVWs6kmZ0OvCEHIeflqcD4sR/seBO+KfMhqhHQkq5S5YV6HwBXykdFNdUElFVm+o
         uGeA==
X-Forwarded-Encrypted: i=1; AL+hErH2xpK5dvAi15FqHFzgq3gBNiR4df4HrddHKpSgmK/dl/GPdOzwNOiGFggBB6X5PEDzDEsdFRKnVm8=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/hK44UcCgUEMuiQtq3qtxfHLpEZqiM9+H7Vjs+JbjkZp8BbH0
	RwpPlRqzdx7OZa8V4V3SV6iRRUHtlD5QGVhb1nUuKmjsRydLC8eZBHo4
X-Gm-Gg: AZFdTZdzfAVAJBveWN8i4LqjSO7f0Oj84pX48TrSwY3dQJi2N5O5QINJGNQ1+XBJOWa
	zp5Wu1qOuYFYoUdJiUvsFo2m8XDrSObVToxQwjwGMyBvWOz3udBVA9VUdzzxHmINXDbu2ZTXsv/
	OANaYfJVHC1RbjWusj9hb9bV2M4zHdBDcGiZjzzBIng8ZRU7Kf2FIwkZNfhZWNRV3URoLdEOQfC
	4QdIYz8XOW36SrT86gCi2r5yZlLgItB8avP5WQhWaOdoOQIJUDqm+QLsBpEcTc8WDk8HYKIropj
	HI204nr1Mk6MLcF9zG3ajUKa2+ZootEwaXjaEYA7Yn5Z6R28l4oxJvo3TDZTW/c9VcVataYR65d
	l3EWAo90bGNaMELm23HcL1VuXsO+38l/xuHhwOiZe43onvkMjCNzmFC5on3EpKXCIdsy3IhsXfe
	t0gCAiP9UmpQPB9+s/Az+lBjwsF9GLKzrBNj0opWrRLVyJCbLKGe6WwoH9GLHPHJQb6cgOevZn0
	IGZKRYUqwa3zd2yzKbwuEb0uetCMja2WK6OzPbfb6FIFbiGGRuMBnQpsK1rKuWHKBNwfD1PThO5
	1+vhXyoNJNU59sigQFoTrh2XvztLMb1HvhSvBEROCLwd1D3ZmFESx49Ryu5jm/fVZakqxAwV0g7
	QShL+TRjTDhPRbBCNjtU=
X-Received: by 2002:a05:6512:86c9:10b0:5c3:9d33:248c with SMTP id 2adb3069b0e04-5c55aec2a21mr824346e87.58.1797584428621;
        Fri, 18 Dec 2026 01:00:28 -0800 (PST)
Received: from gmail.com (78-71-189-157-no2450.tbcn.telia.com. [78.71.189.157])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f25b3sm2275402e87.24.2026.12.18.01.00.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:00:27 -0800 (PST)
Date: Fri, 18 Dec 2026 10:00:26 +0100
From: Marcus Folkesson <marcus.folkesson@gmail.com>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>
Cc: Michael Hennerich <michael.hennerich@analog.com>,
	Bartosz Golaszewski <brgl@bgdev.pl>,
	Andi Shyti <andi.shyti@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Peter Rosin <peda@lysator.liu.se>, linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v13 7/8] docs: i2c: i2c-topology: add section about bus
 speed
Message-ID: <ayT2Knoi_g-toZdv@gmail.com>
References: <20261015-i2c-mux-v13-0-778a12cfe93b@gmail.com>
 <20261015-i2c-mux-v13-7-778a12cfe93b@gmail.com>
 <ayTySL3sl_u8J5Cj@shikoro>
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
	protocol="application/pgp-signature"; boundary="rW0dazBtfr30Kvk1"
Content-Disposition: inline
In-Reply-To: <ayTySL3sl_u8J5Cj@shikoro>


--rW0dazBtfr30Kvk1
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 09:43:52AM +0100, Wolfram Sang wrote:
>=20
> > +This is probably a bad topology ::
>=20
> Can't we remove 'probably'?

Sure
>=20
> > +
> > +                     .----------. 400kHz .----------. 100kHz .--------.
> > +    .--------.400kHz |   mux-   |--------|   mux-   |--------| dev D1 |
> > +    |  root  |--+----|  locked  | 400kHz |  locked  |        '--------'
> > +    '--------'  |    |  mux M1  |--.     |  mux M2  |
> > +                |    '----------'  |     '----------'
> > +                |  .--------.      |  .--------.
> > +                '--| dev D3 |      '--| dev D2 |
> > +                   '--------'         '--------'
> > +
>=20
> ...
>=20
> > +Supported controllers
> > +---------------------
> > +
> > +Not all I2C controllers support setting the bus speed dynamically.
> > +At the time of writing, the following controllers have support:
> > +
> > +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D
> > +i2c-davinci                    Supports dynamic bus speed
> > +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D
>=20
> This list will be outdated soon. I'd rather add I2C_FUNC_DYNAMIC_SPEED
> so it can be even checked at runtime.
>=20

I will remove the list and look into I2C_FUNC_DYNAMIC_SPEED instead.

Thanks!
/Marcus

--rW0dazBtfr30Kvk1
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEBVGi6LZstU1kwSxliIBOb1ldUjIFAmsk9iUACgkQiIBOb1ld
UjKzzg//VMCuIMqbkcK0WtJ5iEDllMPjMJ+k4KAsTSy5emdvw024gsBJb/1RZUGS
88nJvLVGkckL84BVGA9iCEi1m13SJSCg87m1ujFRev8RLk6+b+SkaYr4pxl+ngx3
LVMufSACSvlu24d699iwQSQJ7D7fCHxj8oOH6G3ccyPRj1+3179MKCLBcLb6NZSc
s1EGmu0ciFGSQJI3iPDrAQ5o+MX3kYvGV68M4W0eRchdiwnZdestqaMIEHSTSiWK
HxT7beboMNf306yKGNBM5qRx6E36gsYjOeJPuczJilU65ONwxNMZ5Ghr0YeEKjzA
n4dtFHI+msvYdVYZkPeg09CTlYJ46r5LpV6ChlwRc5K33uDJVcZL/34ad2zu09zR
bCILz5RlAc24vtJeJB6QwvINmV/uxDdevIO2hyMDWLj04i3ZHO5oRgUEfwhSd3Ka
i0OYDlsONXMEa5vjFnF2mXthyQ/+draLp5jHSDl+95UKsk/SdavOlsLyYyq1O7Ly
MVdBgAvI0LbXBYnxVj2hs0mLHVhjThTHYWl+DWsT3T/6oT8zBzGwYRDNJiOiSisW
iHJ5zhZWoyv9v1FpAxCIk+oZDZxVKbujKUVHdPggGxqOIMn+sgQ0mz0PTnso0d5Q
S8xoCkaOJ+MwUodWC7gcWoOrTyupG0g+AKthjKmlR4NtUmO6Zvw=
=GeZF
-----END PGP SIGNATURE-----

--rW0dazBtfr30Kvk1--
