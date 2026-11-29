Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795970445;
	b=U5brWXrYR4S+utgbL6YTAkYjYaJKxnQNiltNhop2Iwndaaji5FN9Os6nrLAOOtLLpaAb
	 Ig5rMMeYFlFsCeo6WXxbR9go0E7WXh3VGaNNauSDx35j1y+Jzc5/L5Jv5C6NVqJ5j/SCU
	 jsKSA9kLzqqLl8gAfWFkCVbeoub3cNMRGnXKLf+FQieoOKYZNMC43pD3v6u9JA8uSrvon
	 hjrMoDsZmdqtwloKfseOhQNQ0Rbt6N/vmZSX9yPTS6PEsrhnvrzM6v36Mj3bgWtffvMAk
	 gZMNjaArN0+H2kaptU7J2wjWBlz+Y+7VZlR/biqnebTHPWJ3I3uyvVqrnLpBmzzS19Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795970445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/qXwDwnw87+KduykkHD1CwzZQCLd9Ji20aR37WLEpuE=;
	b=Nm8TrNY0mm4j8DXLGpUPRShsBqe1eE8z7Qov3tx0x3Xk4ln35U10VExu4gsP+1XLhJW0
	 KDp/NwptK6TebDDf/klP/AUC7f2Vy51zpQuvp3ANlEqqfnjQ4HASwt42M/63uki7XjZXE
	 Xy8gvAeK4heKcFSUKHRsoPWihLQlc/9Qk/qKPV70Uox+/yNKt5Pl+tNToMjgek+/m7X7N
	 zBM3iWeLC9hIloGqXcXd+ybCjxBfljVr2bbu3gCa2cgmCQFWM0CZ/ye11n9x6bHHB2Ogn
	 UNIljaKMurN8ljMHgviZPFw8pncfmCnnL+i9BuIpgVHdIvYP5EZuXv8Rw1C2Bhpgfew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yILRTYU8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F753606A323
	for <linux-i2c@vger.kernel.org>; Sun, 29 Nov 2026 16:40:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F753606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yILRTYU8
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38692f62b22so14100639eec.0
        for <linux-i2c@vger.kernel.org>; Sun, 29 Nov 2026 08:40:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795970444; cv=none;
        d=google.com; s=arc-20260327;
        b=AIdkzWUEX+28ouluOyB2e9uywTmluA0ql1FPz1u1DNeAlbeslJb/LBP0me1zr/pg+Q
         6SxK+fc7jYXsFVz4yRxJIC4DmbME+8/171OUwIqdjLTD0vhIb48K/PclE6T7VeCgIMlc
         sNR4CFFj2+ayCtlQ2udNF0gxgT22xR7MhRO9JrpT5VUs9ctX9dLsBrNRW8wjQz7cQSQI
         HpCjdnnXOc4ugRS9/5Agxs0+UQd4/fMS8y4jtcRWY/xJAbsP1dTeMcSEAnprNEbP+URG
         REpjbv30WOgQ89hqHp1FNE396HtRs1YlTQDa1o6M4yWW79rUMA2FHgRbMoxoZDtrFDIX
         wHZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/qXwDwnw87+KduykkHD1CwzZQCLd9Ji20aR37WLEpuE=;
        fh=JUk3vvkxZVvZIE1gITyEP298fSL9TyR5FeyfJtyshrE=;
        b=T2nhW3oEDZL9CyEA7yPnhri6U8jDYF4Je3ug3rSywk4nd40qIkIvDUf57nG49wUflm
         zJn8uIaQDT4zbo95KM97xcaysg+nm2z1Mi/FIvSRmBDvFHxprR9Mbm4np4Nx0WQ7KlEE
         USYM6Ni6Kn60gfxNT5Cz5UMG4QVMcGVMDw4IZXBlhGgL6W8Fg3Kge8Ob7SxQvwXbrL/M
         O3HMWNsUphn2bIuNy/ysaeviexFsZ7s7wBUxCMiOQO5VhfcOY5rMtf5XAjezUumyjnOD
         SUTe7HPNkE4VQU+QhdDqh0wdGtWpuRS+SQIZ+j8Hzb3INIYNKF6MpH4myOZY4SrFiD4z
         YMTQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795970444; x=1796575244; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/qXwDwnw87+KduykkHD1CwzZQCLd9Ji20aR37WLEpuE=;
        b=yILRTYU8zcDNqtfFHOHg6hg+z6uFfjcROb83ZL9LXeMudtSptLaktgnDQ2RrADUSBx
         h7IyBvPQfccQGTsmWqrENdBVZFIiTk1Nir0cxJV8EJZWzeYM5iHY70oBxWoZZOB+GhR9
         lCut66FpkJl6JA4M/23m5svwrlVbd0soOwKMVuTbnz2yTyIVXpI/uvViW2PdMh8ifGBo
         yeq/b4hB8MtuPJdSVD6M/X9JfZV9YcQYmPFV34lbJCVv7eih1YC0kMmLpa6HsohXAUUW
         v+SyAo/Z4vlyVNLJeH6tX0D3AYAdp/k4ZGjlQ1g/7UPeVQTFGr3Smpt3Py1zZsF+iwel
         3uxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795970444; x=1796575244;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/qXwDwnw87+KduykkHD1CwzZQCLd9Ji20aR37WLEpuE=;
        b=x58aC6fn0LQ0XIEAtZF+6Eooko8dF8kn08KsmCEkyLvrDcmCK13xdJ4udkdMrrXTnb
         Xjodo8ljdmxalxi08yqX3gNYLv13StrAV/prTRs0eMhACbGo59HqQs3d/Jx6bWAFDNB+
         3675ntqAUCOKiPEu4qWh+8zHeDHLHFwsW2YYZWVnaLCowdTFiSVmlwFVeKf9ivoLN4ss
         v5Ny9IZBGxJ5T223sfXflgyi9pJ3dK1XNcnZ8f66rOViyiGyeehy3b4Zr3cajE+8Wq03
         Ix7byRLRfTPdcN8kj2z06jYi8TWBR42p1t7SzySkHwiBemlyFkuUlW8/lHKuYPbRlgjx
         eyXg==
X-Forwarded-Encrypted: i=1; AL+hErGmQgm/+Uy33RpRvX/atuHnJotteuTpbI+2hyEkauPxaHiO5iKD/in/3n3qGCgHof3sLk4yGLTJiW4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9EwtbHblqvLA3jPTzRf7q9l0ZfP2DxP+MGwIlFuunUxBv/f5L7
	nTitsmvVkupJuktjvaXF4KF5g6CsrSSoJNl8etOxSEcpXRavMg8cakmu4HUZaLHGD0BNTNq4bts
	CADviZRaHsaRlETLNWJU1OWg1GnRFsro=
X-Gm-Gg: AZFdTZeFodEKzziZnVseCYSUD9t+0R9+rNfVczNJU3MAsNOjDAqbeC7tjAuVzrk6P41
	K0xwmYfE+xnjIUsojabFALwyUum+j+QiDOgBLMYoS2E4Y01nmP9u7Al+kmm07vxKxHeTXajVgi6
	f3mCzbk8hRInP6ZSKp8odju6429O9eo3fYEAyw/A5XlDXFaxYTQGsnBhcxSukxfb8qzGMoQWyoS
	QNr28Zu9Yr+47FJic76dBU8o7Z2m/nrz5s2kUr8z5tdpqL7239LtFJtlSXSZSAaS0p1xkwBR+FR
	1RNS7g8F3gwdYHPEoYJmFViroUYPO1jnm928U6Xf7RL9Aq0hcDWlL2NoWzUHYseY9BuawA0oNXE
	FG/PH/JNBzfpSYO33kMzTl/j1BsM5smpNH78iyZLSSZcdZybTTbuhAanNEifDwhdD1ny3OPuR6q
	/+Rh+iiNRKa7aGyROAXVUMDLTRvpNeEw==
X-Received: by 2002:a05:7300:8188:b0:382:61d0:f375 with SMTP id
 5a478bee46e88-3856e63b050mr44820296eec.7.1795970444056; Sun, 29 Nov 2026
 08:40:44 -0800 (PST)
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118134555.195479-1-clamor95@gmail.com> <20261118134555.195479-2-clamor95@gmail.com>
 <av24x_dcu2hggP5y@shikoro> <CAPVz0n2jSrZ+ya=7JgARDRTFZ8-cu=209GGiOK8KYAwph1hGDg@mail.gmail.com>
In-Reply-To: <CAPVz0n2jSrZ+ya=7JgARDRTFZ8-cu=209GGiOK8KYAwph1hGDg@mail.gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Sun, 29 Nov 2026 18:40:32 +0200
X-Gm-Features: Aa3M54oRk3gcjm9WuKY5YXy6tu1947fvOFvR6cJXEZ1n4KoXYGi8jr0XnJdamv8
Message-ID: <CAPVz0n2UGgizgQpWgO7KnT-onHMDhcepxCLWRw9eT9R4fNgyJg@mail.gmail.com>
Subject: Re: [PATCH v1 1/2] dt-bindings: i2c: Document ASUS Transformer's Dock
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Hans de Goede <hansg@kernel.org>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>, Andi Shyti <andi.shyti@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	=?UTF-8?B?TWljaGHFgiBNaXJvc8WCYXc=?= <mirq-linux@rere.qmqm.pl>, 
	linux-i2c@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D1=81=D1=80, 18 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=BE 16:4=
2 Svyatoslav Ryhel <clamor95@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5:
>
> =D1=81=D1=80, 18 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=BE 16=
:40 Wolfram Sang
> <wsa+renesas@sang-engineering.com> =D0=BF=D0=B8=D1=88=D0=B5:
> >
> >
> > >  .../bindings/i2c/asus,transformer-dock.yaml   | 56 +++++++++++++++++=
++
> > >  1 file changed, 56 insertions(+)
> > >  create mode 100644 Documentation/devicetree/bindings/i2c/asus,transf=
ormer-dock.yaml
> > >
> > > diff --git a/Documentation/devicetree/bindings/i2c/asus,transformer-d=
ock.yaml b/Documentation/devicetree/bindings/i2c/asus,transformer-dock.yaml
> > > new file mode 100644
> > > index 0000000000000..5f4a40539c2b4
> > > --- /dev/null
> > > +++ b/Documentation/devicetree/bindings/i2c/asus,transformer-dock.yam=
l
> >
> > This is not an I2C controller, so "i2c" is not the proper directory, I'=
d
> > say. "connector" maybe? DT maintainers may have another suggestion.
> >
>
> I have placed it here arbitrary. I am perfectly fine with any place
> schema maintainers point to.
>

Hello schema maintainers! Would you be so kind to point to place where
this schema can be placed? Thank you.

> > > +allOf:
> > > +  - $ref: /schemas/i2c/i2c-controller.yaml
> >
> > Hmm, this bindings only uses "i2c-parent" which is not even described i=
n
> > the above file. Not your fault / problem, but we should describe it
> > somewhen somewhere central maybe? I guess the above $ref could be
> > dropped still.
> >
>
> Child nodes too. IIRC i2c-controller.yaml covers those.
>
> > No comments on the general approach, I'll leave this to DT and Asus
> > platform maintainers.
> >
