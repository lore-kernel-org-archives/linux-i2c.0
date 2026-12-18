Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590996;
	b=iPeRavS94SKd0o5dc2RYoHDOXXJLy+CXQNc7amsyr9CVS5/Rnw3MLU3bh0b2T59+J+VJ
	 zLwzFuFssQDZG0KM2at54LBVN1wGbuEWiyjIPj7ETd5/VLxVj2iodPTw27XHbhC8cEY6r
	 DhDmB2AwRavCoac7vjYFGSfdJWeMjiGAQSskRA+/xlk0MuABteQGxroE4OdAeCJcoaML4
	 +U7QF3YpTcldF2gMqJtCy7CzS0knbvZp4oB7HS3r0K19aBqvzZk61cr7GzvqipUR2lX+l
	 4vS3jNpMcGDaCeJNZSF+9zCF+hi6NKqLJOHMpRSNdzETPpMVRZLytLF0DTHB1w8bZfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=V2EJMeFiDcNNRuZ5A9ieVpCcm+Y9kan7AUf66JcQwZk=;
	b=dIFpotNSKHVQTWcaTUW6MI1+sv/CNtg0R/aTeIJcjdBBEjzvcTq0cnI+AP/6DvfGAZhK
	 lG87rdZAplmHIVg9wZLcDzEls4V/6fWK88PvO2Dt5h+u/J/C8BpAAQIZRIEKklyJb87F0
	 YCXU93xaoceVupwnt+70YmCs4E2etInL+InorzKNefo+1YuZPbAwvyg2Qog/Wk8vh31Y3
	 M0445irtEV5bjJDAHdvVNQXZ2216JUPNsD6d58B14B8sLFSNic1aL08TltFE7iubYds4Q
	 pAMFEc6CfvTp75lrYmB5tfnNHdM+WzoPpctP006QHonX97PfJcw2SZQwRPeSYmr+bRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xKUZoFi6;
	arc=none smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8D86606A32D
	for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 10:49:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8D86606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xKUZoFi6
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c51a145899so506635e87.1
        for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 02:49:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797590994; x=1798195794; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V2EJMeFiDcNNRuZ5A9ieVpCcm+Y9kan7AUf66JcQwZk=;
        b=xKUZoFi6mZi5DH1/P3wZtisKdUZylsDO9YgklYZMdFd9rgHSoh4najdCfuHbGodGmD
         h5T2WdWer+Dqzf6BpPxaJ7QChz6RN10c5liuvPoB3UC0SUTqUaoQ+3MBRjCGMAUxrhYK
         T5r+KV9fLmZOTQ8rotS/Om4JLwIrGwR0XYjoeCbxym+gScCIq/zkFuu9cnBiCRPmXDPX
         X/flLmBANs6zUu7x7kdUpZuyB3cM9Dg8sg13Mxp0RA9cQ3HviDs7TSbPH7dyop1ZOCE4
         lLVd9Os560SHmmOX3FwO8unu9jOubQr3ujmmvmFf5hBENeRmJ3DwLOJW961+ws7yCBXJ
         W82A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590994; x=1798195794;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V2EJMeFiDcNNRuZ5A9ieVpCcm+Y9kan7AUf66JcQwZk=;
        b=WS95g9K6ho7CDX1ZDboGgZEGcsMG28IqFSjV+/KjG8HsejK6lx+vpfxrTKOHGzdzIh
         v7HjzqqtLmq040PlImORmTFQFU9Q9kAEta134WM7waGt922cI9QbrcU7XaXrrEYDm8MC
         YsCrYVRdgpJin70fF3a8sXazxQhNuJXdLBhSrz86gbquykTxmybX67qf87NccDoDpWmb
         a/6oRhygB0BEl0ZcW1Ezqlsa1jWtyhyTNuGWqVu5rHOdn8U+Tvdc7PCXy7gOI7wcH1Qa
         iYc7mCrcLTRcCy24t3Q9QwutSQ/pj9iQMckPMChsqGkMBz8RMg1VnW2Z9jmynknoGatc
         6BKw==
X-Forwarded-Encrypted: i=1; AL+hErHfpXzm8GIy1n/555PjRGk70b1r6iFzgHCux0hIKcdXosk/axmOK2XXBbF41anDfIx3MoGwz+OfFCM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCzGcHZ0gsCBpzYXgy1fCpg+EjeIs9ZFMJK/3lUiQdXo6rbr8l
	LY9ljRpeJsO7BWBSgFMqNU/RdHbWwADOPc3Ml/bFGdnMJm1xy+YlVtG1
X-Gm-Gg: AZFdTZfzqFmu5RZju+2XE4/SgBdmCDK5OxL6ZJ3aZymVxuw/TsnJsR2ZXa8EjYKC6+X
	Ph0Jjh/1QvRv3DwKO0Zo0ZaZ0uqQMGJYmbQZ9t6DipXlhj2f8fOu2dxlSewXOTh9l8ODjZsrh19
	uiGCGoJGKTmf1HGUBYf/am/kQHxYBOIkeMTgs6jSSbdssxGYtwrN6H2/pqYwT63uuMaMlPz9epQ
	ZcyzUIpUO5szwprz7mzoPZflcbFoa6JaZ29W8CAcdn85AbznfeO1pdV7+MO1em92WIozBiY0KPM
	d8wW18fHrYTH7WR8+mDw+40ZlZvtP305RyxnbHVylQHdNmsB/XL+U0xMoM2EAch64TWRBOOTyX8
	HMJABz6LwDhhlnxMJh6RuE4p9BTsP9/W38tFYOZP5x1eaH5t1mMNbka6KoMZm3M5d7i/vuegIEp
	m5EJ0DIntZ8GupIc8EZQp8kXCfw9vHhpXYxwz+YA2zf4SVBdjk+D3oiIv90DbRRC1j4hFrxz2x8
	p3raRpZtD7agvN0J+7rStwft/ttSXMeRwAEElHUkgx/LVV0WLLAWkvXxdcmpSuiWP6bE7I3oV4u
	692pPaaku+79sRU/9aMz7dyxKeX9Yn71gJKDVKc2TSKcKlWx4LMgWVNPujVdRIc6JViJQyAnUg9
	6Sn2q9Flw2RItlsEI3Tg=
X-Received: by 2002:a05:6512:12c6:b0:5c5:4fe7:f470 with SMTP id 2adb3069b0e04-5c55ac3bdaamr1111819e87.2.1797590993886;
        Fri, 18 Dec 2026 02:49:53 -0800 (PST)
Received: from gmail.com (78-71-189-157-no2450.tbcn.telia.com. [78.71.189.157])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f2085sm2388543e87.16.2026.12.18.02.49.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:49:53 -0800 (PST)
Date: Fri, 18 Dec 2026 11:49:51 +0100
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
Message-ID: <ayUPzwC-HyvIcDFu@gmail.com>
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
	protocol="application/pgp-signature"; boundary="W4Ej2PT8noXFfLCq"
Content-Disposition: inline
In-Reply-To: <ayGwnoIZA94appxy@shikoro>


--W4Ej2PT8noXFfLCq
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 10:26:54PM +0100, Wolfram Sang wrote:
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

Just to be sure before I start with the renaming;
Is bus_speed_Hz with capital H is okay for this subsystem or do you prefer
_hz?

Previous feedback from Andy [1]:

"While at it, I would dare to suggest _Hz as we started doing in IIO (id est
we start following more closely the SI units in the suffixes of constant
definitions and variables to be case sensitive)."


[1] https://lore.kernel.org/all/ak6lWKWDM8XwqLgw@ashevche-desk.local/


Thanks,
Marcus

--W4Ej2PT8noXFfLCq
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEBVGi6LZstU1kwSxliIBOb1ldUjIFAmslD8kACgkQiIBOb1ld
UjJfBhAApKFbu6EM37awgrNMINJBqdV1KB+fI3qufMxW4OkJINT0Z7QQN3rgLG4g
tPXHHqmG+r3cUwdhr+EIdyVd2nSBhQvBgEJWZu54xNHqFRHOJbNlVGdgJ+mvvS28
2TxPARNcASDb0hPa5Ao4Yhre9yBWtE13UjGAyskd5DelfQ9V/KvgXJpSPpu1vKxG
ln6GnTXxxPNekcTxr0IgU/bZgKRnzgLdTfuRawfnVOZ4M2Q9tD65brc55wrx6rVc
fNgtqOuXIrRjQYx8KK8GDGPTNpzxvcjIfvnvx4rMW1A0AhklA2yyGrsD6oIEAFc4
YySTI09HShVBPcihX0tqQik/j/vKsvzXWCKVQ0c049bSxnC2vih4kZk4FdEd2gcr
c/0Mm4jpT3KTM/BeO3tKooRU9xBWEyj1qWTK1jr4QMIbuOV3Die6V4M5TVPdjmsi
PBiyP6gSiulGQiaYjF3HZuRR31lyGS07PDgTXgdzb/7CD73BHsJcjs1p7cuSPNN8
JQjS5jtKTciYVMmkzWEV8jZVz9vK/HoBxDppLWlgdczeqdD37ADumCvZ4I7TU2TT
TOd+hBCqbL31lU0K7T6bUkShSN/YOKv4oMEKvbKNAtwQbXMbDJ0uDlTI7DJQ20hI
wfFT76qwis5Ar3BFJKtapPdYuuDIcPWCn4+lcZm8X0QLDgaIEsc=
=E4DG
-----END PGP SIGNATURE-----

--W4Ej2PT8noXFfLCq--
