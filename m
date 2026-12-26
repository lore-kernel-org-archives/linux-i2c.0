Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798327986;
	b=Yk33bO3QOSl2ktNDxHPNB08/GZjrgBMYnCFrj5Jk5ItVwgkySJ6Z2tjbBIvUecczKtlI
	 YAg6DliTp4MQV82iSOj8QOWa70rRyh4RL5BqUzmrvvgz+B27Jq4FHFYAqxI8kaJo1eNT4
	 tiO0hj9XZb5IA/bXFjxRf3FtVHrjdQzOrPzhFA3yBHSmkkzAaMMX25qPj0shqDx8JCvSQ
	 QEZWdqBZh9ZDCU+vUdGYvLHIQF5er2GiO+hmxG+L8Kn4J9F+8X/qZsr6CmcXWsttCzIHo
	 IypQhdkRhj/iv4XSxWAQ9BlX27voaM2FhMDPsCPHmWisn0/EArVPm1mQ/pCDLAUiI2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798327986;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=oL7Ed7QXpv6LLBAZVW62yNL3RcBEJCogW+Z5hp0x4hw=;
	b=UunxTESf5tfAdSFib+oT6mA/4Zm+/sQLddLxBB/f4CWwoRsIQTj1NlgzuDedn+Azl2LY
	 80IHwcqaWtTgVLrMPeds0eT9gNsuxM2p44gvNGDWKgF3s1gONSXlG2rkDCsBBp+E9eDLP
	 gik+l3QPO9EAJcjDQ9oP2aB9m/C2BCqu/aWGLUODad0Ytp8JTk5BRunkSECsq9ycvHGpR
	 Ie89YskjC5aTS/9vI91K9QXMkxRLV8wpt+5G0OWFzHQzPUTzFyd9xYLkO02iLgREqDy7i
	 M024A+Gd/bi02aZBV0k6S9c+PuSCfuR8vDwAhFrFlNwsjvMLUvNvnAaqLHSXfUUoM2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=weIQdx+J;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABD5C606A31A
	for <linux-i2c@vger.kernel.org>; Sat, 26 Dec 2026 23:33:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABD5C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=weIQdx+J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=oL7Ed7QXpv6LLBAZVW62yNL3RcBEJCogW+Z5hp0x4hw=; b=weIQdx+J6AGAXuRTul62gw7+Mp
	SXkEWU+/hgwStWV1Orhdv3DPsKyS8AcyDXerDJUMqFrVV4UwKV5v6p2CuXSpLQr4OIhvqkXO/6rN1
	BWXoaKQGOvutGwx5sC2sree+vmDnWAa+oOUghgBaypNDLJhm99uPV+DDVnK3QUYt1mjzxUXXofrsP
	D9kS30P75b7dA9usvdjd8uANab3N5c89gy9LH2V/dcth+Y+B53jMSdps8KWHXWyIKUff+Y1yCqsqT
	IUsQuKWhkTOQUM2GLmolmovJph1iQ71/ivw0sdcTLDjcZ72UYbL2cIMhdHvjcCAX7u0Kn1AdsloOA
	kwV/646A==;
From: Heiko Stuebner <heiko@sntech.de>
To: Andi Shyti <andi.shyti@kernel.org>, Li Ruijian <li.richking@gmail.com>
Cc: Wolfram Sang <wsa@kernel.org>, Max Schwarz <max.schwarz@online.de>,
 linux-i2c@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] i2c: rk3x: Only combine messages to the same address
Date: Sun, 27 Dec 2026 00:33:00 +0100
Message-ID: <0iFyiRsBSpGHYcVG45eh0g@sntech.de>
In-Reply-To: <20261225102556.1689374-1-li.richking@gmail.com>
References: <20261225102556.1689374-1-li.richking@gmail.com>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Am Freitag, 25. Dezember 2026, 11:25:56 Mitteleurop=C3=A4ische Normalzeit s=
chrieb Li Ruijian:
> rk3x_i2c_setup() combines a write of up to three bytes and a read
> into a register read. This mode uses the address in MRXADDR for
> both messages.
>=20
> On RK3588, writing a register number to an RTC at 0x68 and reading
> from the unused address 0x69 returned RTC data without error.
>=20
> Only combine messages with matching addresses. Otherwise process
> them one at a time so the read uses its own address.
>=20
> Fixes: c41aa3ce938b ("i2c: rk3x: add driver for Rockchip RK3xxx SoC I2C a=
dapter")
> Cc: stable@vger.kernel.org
> Signed-off-by: Li Ruijian <li.richking@gmail.com>
> ---
> Tested on RK3588 (TL3588-EVM).

While that is true, how much of this is a constructed problem?
I.e. where does this actually happen in the kernel?

Both i2c_smbus_transfer as well as i2c_transfer lock the bus before
adding a block of messages to get processed, so a driver would need
to willingly misrepresent the addresses in this 2 messages.

Nevertheless, I guess

Acked-by: Heiko Stuebner <heiko@sntech.de>

>=20
>  drivers/i2c/busses/i2c-rk3x.c | 1 +
>  1 file changed, 1 insertion(+)
>=20
> diff --git a/drivers/i2c/busses/i2c-rk3x.c b/drivers/i2c/busses/i2c-rk3x.c
> index 773cbab8c85e..6eeab2aa2fb8 100644
> --- a/drivers/i2c/busses/i2c-rk3x.c
> +++ b/drivers/i2c/busses/i2c-rk3x.c
> @@ -982,6 +982,7 @@ static int rk3x_i2c_setup(struct rk3x_i2c *i2c, struc=
t i2c_msg *msgs, int num)
>  	 */
> =20
>  	if (num >=3D 2 && msgs[0].len < 4 &&
> +	    msgs[0].addr =3D=3D msgs[1].addr &&
>  	    !(msgs[0].flags & I2C_M_RD) && (msgs[1].flags & I2C_M_RD)) {
>  		u32 reg_addr =3D 0;
>  		int i;
>=20




