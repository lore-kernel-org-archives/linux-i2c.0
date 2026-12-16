Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407294;
	b=u6zhR7amY8Vj7D89UmpY1EyAFFWIIvCLE/OaW3BMUlcbAGk6eDCBvwWzt1UZuHB+0vqw
	 OjUfu6YB5iMHcnQd9WZG6D1ZCtiI+4cZjBru8I5oUe/LwWLLTaqZ3CDxNJXTXR2IiYjRe
	 bDcTSZla2gs69gVMVxqkgV0KFMaQC+lMvxthDc6vHbF40AaABc+FTrAO/oOo4T3STawOD
	 Lhv+uHSm//iyxaShtyFyrU9utWaMHLLy/b12kfrw6EPUOWj909OwXyWnZRzh916O56ido
	 v8KB9Qn5AX+p+l6As6TfVMxkfepI9bRAj2SgwxQRy4ZEVA96BnDEacGVWrtOSK3MxNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=6zZbp7QejoGS2swqA2Rw1lZjvcUOk/TOLn9xL+5Fj6o=;
	b=GfhRdXrf+RHmq9tcQ1NqgEVgLBrz5sGTGOZWEELLgt15r0igJurmc/kFrpqB2075N9B3
	 6iNQPQh/XHB470L+B/y3tEbZyoGHrL5qmcM0SEYse7n0xbadDD/RRMkClcnVkyXBP7k+6
	 7ZINdUBVgDGC6Zz5q97+mu4qndV5By2I8QZtuEzNoeg//NmPsks/VEprZ3AnLoNtQSWRD
	 DOSuVXseERjvNpsBk3D9RYSqIyRxt6hoXWZnmYl28NXwwrIuGi1UzBLRHgL7w9jY8KAvz
	 RaLz98DEaYBQsMRrBaMauF2cC1LxQc3LpDYEoAxvfXgcMPefKknMU+K0osan8A8KstA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="g/GLqXSZ";
	arc=none smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADF18606A31D
	for <linux-i2c@vger.kernel.org>; Wed, 16 Dec 2026 07:48:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADF18606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g/GLqXSZ
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5be4b61fd3dso1691058e87.3
        for <linux-i2c@vger.kernel.org>; Tue, 15 Dec 2026 23:48:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797407292; x=1798012092; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6zZbp7QejoGS2swqA2Rw1lZjvcUOk/TOLn9xL+5Fj6o=;
        b=g/GLqXSZr1h70FG8NpmFpr1XrbDRrG8nBkX1H8ycg4BJ94viu4ciONxJz+tj7BTz5G
         DtnTe8hQyWGKSY7QJeqVQptXhjZhcE/qRCUzgI8KmYO4ASnn+qy1jMQ+xefuTmQ4Q5e8
         b1fkpeKWQY+6N9JgqYYlcHh0PlmxsVAu3ckoTZNQUqgcWvpk/Cq8QZO4tOO6/jD2oRed
         SIUNIGc8y8IiBy7ACYV3gegpPtHqHuQm3MjxhR4oMResbS0qu/ODzZ2TXm6ldAQ1tvqD
         Zz40on7q+/mc3f160pVZi6rr2q+odhNFUtf1LDq8aISunNd7ck3S5gCBxDmPqO4ayJ6R
         eOtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407292; x=1798012092;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6zZbp7QejoGS2swqA2Rw1lZjvcUOk/TOLn9xL+5Fj6o=;
        b=ANwWVqEFgxGVIAgyNeK27pWNQBMwHLjSGzJVwv3CPq4B0OhSa7KUxAixRXFOZwAjSA
         QLuo6WsRJ7ejxCcNQbvfz8hS6Dce0l1WYXdFC9OlTqL+ZnWKhtBiXhnynesBeSH5qAuU
         I/jbygKfLeSycYbCIvfntP3SG5TuK7Ip4PI9MgUS7bDitGVEC55DVGR4WA9Oq6bqgass
         fZMtjxAv1bQIPz6+c0iSiuRD0ddXRjW1x28Ph5LpWlK1kJk0z1Pwd8G4ezXwBcxXkdTr
         SnWTFhKITD0GOAWLk3lGZbr8mUz5F1GYoA9OWUf8THjwnHtVWKvDtUAI5R6nUJr0Nez9
         b4kg==
X-Forwarded-Encrypted: i=1; AL+hErFocf5RM5psUemkgCqW9envgAjyvXb3YB1VgNnBOzyyXhQjMIJWWRY5r5nNs9FL50mIokDklE1djbA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHem3ptHlyb2fNvy5/SlNaHcETTjXmqyy2GjhQkbN6QfgxgjqzU
	5Wo2/lm61tFK54uKLQ2JYR0t3obe+jvo2SY1FLSQ0dAOekdVlIkHLpe5
X-Gm-Gg: AZFdTZdUHC3rNRf5NRxghk43YzNi2n3V3mxJj3/j7L8zy+OrBvs56MRHA2YVHeJF5/W
	tXK5FuNQkkpky8OaeFgQkNoIjbP2J/Bxa5hmfTDBg5jenwYOOCH4O/zlC1Cf6ziu28VyIK4JSuQ
	1XIhAHxtlBAMM8pJ5ADnE5cExjqVOBreMS1EkLwJB71KRL5w575Ko1NQlWqZlipo5Jgm41PKAz4
	FoDsy4kCH263pJTb/FiteTac6vL/Me37FazXGCsPaaIPxMeURrqCji6NP1ekFuiNw5hyyRrtUZk
	L0X2lEyPlsA6wdtUvKXSyPcE66CnbS1/dNGeFizgoWNSjMoeePe8xfCwEICtrnkgBfvU+a9kINW
	WnnPdmTzKyqYrSQs63XW4CD4i/9ojzjlYYFYpKW272J5qmsSjn9iZJH6Rmjyv9XCvqkb3VjI64z
	CK+zdByfR+p65kiod5JLlSbp/caALrkWSxy453hP3FMHRuTN7/ewX4Z9PUr98g383unOoFa06pX
	p15pFV6nLVYjhh/eFC7gOtOXHlgUZvDa6/fw9rZAkNLz01F79Mge46lTap6aF5EfLhtxADwn6a2
	upNHktXC0FFXlM+9WauMSqxj9kl7yKkL2RJe+Eou6deCPh62OwJyymSGpUQwQm7KKBjYApaFC56
	zRBdOHpZ7H4j9FECp5q0=
X-Received: by 2002:a05:6512:ba4:b0:5c3:b245:7ac9 with SMTP id 2adb3069b0e04-5c54dbc6bf8mr318429e87.3.1797407291370;
        Tue, 15 Dec 2026 23:48:11 -0800 (PST)
Received: from gmail.com (78-71-189-157-no2450.tbcn.telia.com. [78.71.189.157])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040c9d9sm1048053e87.52.2026.12.15.23.48.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:48:10 -0800 (PST)
Date: Wed, 16 Dec 2026 08:48:07 +0100
From: Marcus Folkesson <marcus.folkesson@gmail.com>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>
Cc: Michael Hennerich <michael.hennerich@analog.com>,
	Bartosz Golaszewski <brgl@bgdev.pl>,
	Andi Shyti <andi.shyti@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Peter Rosin <peda@lysator.liu.se>, linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v13 1/8] i2c: core: add callback to change bus frequency
Message-ID: <ayJCNz6ZHousoYrX@gmail.com>
References: <20261015-i2c-mux-v13-0-778a12cfe93b@gmail.com>
 <20261015-i2c-mux-v13-1-778a12cfe93b@gmail.com>
 <ayGwnoIZA94appxy@shikoro>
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
	protocol="application/pgp-signature"; boundary="FMkG7A0M7nwqaVx7"
Content-Disposition: inline
In-Reply-To: <ayGwnoIZA94appxy@shikoro>


--FMkG7A0M7nwqaVx7
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 10:26:54PM +0100, Wolfram Sang wrote:
>=20
> > +struct i2c_bus_ops {
> > +	int (*set_clk_freq)(struct i2c_adapter *adap, u32 clock_Hz);
> > +};
>=20
> I was wondering about the seperate struct but thanks to your excellent
> cover-letter, I understand now. We can keep it. Maybe it can be
> reafctored away in the future, but for now it is okay.


:-)

>=20
> >  /**
> >   * struct i2c_bus_recovery_info - I2C bus recovery information
> >   * @recover_bus: Recover routine. Either pass driver's recover_bus() r=
outine, or
> > @@ -744,6 +753,7 @@ struct i2c_adapter_quirks {
> >  /*
> >   * i2c_adapter is the structure used to identify a physical i2c bus al=
ong
> >   * with the access algorithms necessary to access it.
> > + *
>=20
> Unrelated and unneeded change?

Yep

>=20
> >   */
> >  struct i2c_adapter {
> >  	struct module *owner;
> > @@ -760,6 +770,7 @@ struct i2c_adapter {
> >  #ifdef CONFIG_I2C_DYNAMIC_TIMEOUT
> >  	int user_timeout;		/* I2C_TIMEOUT ioctl value in jiffies */
> >  #endif
> > +	u32 clock_Hz;			/* bus clock speed */
>=20
> If the comment needs to explain the variable, then the variable name can
> probably be improved. I think this is the case here. 'clock' can mean a
> lot of things, what about 'bus_speed_hz'? I know that DT uses
> 'clock-frequency' but I was never happy with that name. It sadly was
> already defined back then. I also understand that this rename will be
> quite intrusive to your patches because some local variables later are
> also named "clock". But I think it will make maintenance in the future
> easier.

I have no strong opinion here, but the fact that I did put a comment to make
it clear speakes for itself.

I will go through the patches and change to bus_speed_Hz where
appropriate.

Thanks!


--FMkG7A0M7nwqaVx7
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEBVGi6LZstU1kwSxliIBOb1ldUjIFAmsiQjIACgkQiIBOb1ld
UjINKQ/+OD6bDimyRGHEcq496EJl9hDsoHx5TnGbhxY5VPKo4qFGv9z5Ub9Y1i7a
WdZlbeKmB1N+IvL6zjb6IDY12isBjrhtVjCkdzX8Z1yi2QVtmUIXjl+vJcsBjPSa
P1rkG4NY0hNz9w9wPrKgnubdcFGWDI/O4BmuDu/t2KpUE4yc75ydnyKM8aqzH6Mg
O8DK0dzaS6ZnUUaIolhSnCarfulzeypUmSKUnAg5imDwBQCWIRRzunf7LAsnQK/m
Ix7X2CbAtsP8MIa+G8bhVzkhkujiGJpvLILpzgTvAkb8J3GtuCLRYnp9+BCHiG1G
gUOD6ETn8uLKspu8VVGeF1D5y1Ln3GWnkMLujN+D/0RSQhrO3t+BhB/VJQxK4C9+
NugjfemwOZxryiM9eoraJYmU0DVlLcO0M44CShskH5smX2IREJdebm9c3xC5oLkH
q496grYVEeshOepnUr7xtjcIRuYmoQD9q2vWYRpKm+X7nDyd1Q+9KVnx/OZqXRIo
WxLxkJjhEjrKoAexRshNnEAHMCH3WPg/JvwoepPOydIu6snymT9vVyH4ghFgfnlS
PjOutj0p5KlfOIWujazV1a6YmZsPPDhqt9BUG7WVZzGyx/e7neWCmaCf97hPko1y
ciBZmy7mPrs1maQkFByycbYUAng66fGNk5QoFRfZcPIdFtHffx4=
=xvpi
-----END PGP SIGNATURE-----

--FMkG7A0M7nwqaVx7--
