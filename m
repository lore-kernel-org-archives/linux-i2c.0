Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796853629;
	b=m5XNKZhBKH9yXirqbMJKQJW0z1PrzOwalumhhzNxVGIlLVvUbDwP/hLWQ++rhHxUkgbX
	 H4BTy+Je3KDVZE8ouve1MBB+F1C42YUzC0jspeyLzWlBGeYkoyZyUz2AcwCUfd7UZToBg
	 9KC+GLRXp63ZMKqRAlqC7CoQ+o1ISeErjN4cp59J/mf/qCQXOc7vwj97RM8eUl1iOAh6O
	 tXwKwph8Yxk1m4yBVEqp99uKtylwFclj94mGiQJyadc2y5RB/nV/VJ2SjU6LqdEiieX9Z
	 yWycHwwC9oGQcEodYgjrXVP/0D32XnL3e96pFbwVgJOvRlqWxWQP2398idSAprTncYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796853629;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ZywLw9tVZ79ONETaFO0FdlhWUxzJVMPcT3cIIAhiFQY=;
	b=fPjCqazCdiRBHt0lWIgT0Gw3in2MyudK1fy/vL+8ac4x5xFqdqa01GVgzJsLQSU5HkQv
	 spEbE2KsQVRHR35KUrQ6QR9k9sjJi6fQwkzQjbhHThmwD4uNbqhgiazZu6bUtkClyQWPk
	 PX1W9QUQYbl7n3UvrIMQyvS9pTmsJaEbVzLhAeMDGr97JbEPdzjIFSBcA6vBYhYhj5yKN
	 UoOIiFUT32wOzW6Jy9/g+JbKDsympI4o08AcAd06Zp5Vrh/vErN68VTRTUXg34grah3xp
	 c3UhsTz6VDQcsURpX0qfLoLA5wdB6qieE/RX8O5L7GjfTaFI8hcHYC/1am3g7ykNtnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b="FFdA/WTx";
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 554F6606A325
	for <linux-i2c@vger.kernel.org>; Wed,  9 Dec 2026 22:00:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 554F6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=FFdA/WTx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=ZywL
	w9tVZ79ONETaFO0FdlhWUxzJVMPcT3cIIAhiFQY=; b=FFdA/WTxxWUAwYp5BAia
	13ZWZ45ZJ4w4Vu9IqQh2OwLTlxtvQ/Myu17rDKDw7Srx8fCBBVYqsovP3fdlBUtl
	C2UYf+9XmZmiSpTmVySuiAqjrVsAyf89vdPwLFR6R8Kaz77WGoTWQX8wSiXvkAIe
	CfabnIh1lv5rTaHhc8YO3SfpOYvRmYEfCqXWNp5dl0tbJ9Aw6cOkDLO/y8U38OXl
	47Qa3iQvOL5/MzBEAzX1xqg4NtNAvpjnzwSK7OYIwNCEdeFUYIlM6detDQhX63un
	3/d5dW/XzHybjMKmkRtEYYlStHHybEwCHXS9KLx/povvneGGyL3EkUrL8jJ9jdPN
	TA==
Received: (qmail 452510 invoked from network); 9 Dec 2026 23:00:22 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 9 Dec 2026 23:00:22 +0100
X-UD-Smtp-Session: l3s3148p1@vKfllTpimN0ujnuP
Date: Wed, 9 Dec 2026 23:00:19 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Rob Herring <robh@kernel.org>
Cc: Arun Iyengar <aiyengar1990@gmail.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	=?utf-8?B?QmrDtnJuIEFyZMO2?= <bjorn.ardo@axis.com>,
	linux-i2c@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: i2c: Add the slave EEPROM backend
Message-ID: <axnPbupnqBZCJ5eR@shikoro>
References: <20261120-i2c-slave-eeprom-of-match-v2-0-0444790a0b76@gmail.com>
 <20261120-i2c-slave-eeprom-of-match-v2-1-0444790a0b76@gmail.com>
 <20261201203808.GA3762312-robh@kernel.org>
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
	protocol="application/pgp-signature"; boundary="7QQ5yOXoNpRi5Hxd"
Content-Disposition: inline
In-Reply-To: <20261201203808.GA3762312-robh@kernel.org>

--7QQ5yOXoNpRi5Hxd
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi Rob, Arun,

On Tue, Dec 01, 2026 at 02:38:08PM -0600, Rob Herring wrote:
> On Fri, Nov 20, 2026 at 04:32:17AM +0000, Arun Iyengar wrote:
> > A node with one of the i2c-slave-eeprom names as compatible and
> > I2C_OWN_SLAVE_ADDRESS in reg already binds to the backend, because the
> > I2C core names the client after the compatible and matches the I2C id.
> > The driver also reads firmware-name. None of this is documented.
> >=20
> > Document the names without a vendor prefix, as the driver and
> > Documentation/i2c spell them (ipmb-dev and mctp-i2c-controller are
> > unprefixed too).

Just some context: so far, we have been not sure if setting up an I2C
target interface is 'configuration' or 'hw description'.  But while
reviewing this patchset, I found that we have been overrun by reality
and upstream DTS files contain a lot of target interfaces meanwhile. So,
maybe it is time to just document it.

> > Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
> > ---
> >  .../devicetree/bindings/i2c/slave-eeprom.yaml      | 59 ++++++++++++++=
++++++++
> >  1 file changed, 59 insertions(+)
> >=20
> > diff --git a/Documentation/devicetree/bindings/i2c/slave-eeprom.yaml b/=
Documentation/devicetree/bindings/i2c/slave-eeprom.yaml
> > new file mode 100644
> > index 000000000000..b7a6e6653a64
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/i2c/slave-eeprom.yaml
> > @@ -0,0 +1,59 @@
> > +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> > +%YAML 1.2
> > +---
> > +$id: http://devicetree.org/schemas/i2c/slave-eeprom.yaml#
> > +$schema: http://devicetree.org/meta-schemas/core.yaml#
> > +
> > +title: I2C target EEPROM backend
> > +
> > +maintainers:
> > +  - Arun Iyengar <aiyengar1990@gmail.com>
> > +
> > +description:
> > +  The I2C controller answers on its own address as a target and behaves
> > +  like a 24Cxx EEPROM towards the other controllers on the bus. The
> > +  compatible selects the EEPROM type that is simulated. The "ro" varia=
nts
> > +  ignore writes from the bus.
> > +
> > +properties:
> > +  compatible:
> > +    enum:
> > +      - slave-24c02
> > +      - slave-24c02ro
> > +      - slave-24c32
> > +      - slave-24c32ro
> > +      - slave-24c64
> > +      - slave-24c64ro
> > +      - slave-24c512
> > +      - slave-24c512ro
>=20
> Please avoid further uses of 'slave'.

Yes, "target" is the apropriate name.

> For the actual devices, we have 'read-only' property IIRC. Perhaps a=20
> separate property is better here.

Yes, we should use "read-only" in DT.

> > +
> > +  reg:
> > +    maxItems: 1
> > +    description:
> > +      Own address of the controller on the bus. The I2C_OWN_SLAVE_ADDR=
ESS
> > +      flag must be set.
>=20
> The flag can be expressed with constraints on entry.

Yes.

> > +            reg =3D <(0x64 | I2C_OWN_SLAVE_ADDRESS)>;

Rob, to support inclusive language, shall I add

#define I2C_OWN_TARGET_ADDRESS I2C_OWN_SLAVE_ADDRESS

in the header and update the upstream DTs? What do you think?

Happy hacking, everyone,

   Wolfram


--7QQ5yOXoNpRi5Hxd
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmsZz24ACgkQFA3kzBSg
Kbb1fA//SSTVmX5e5rLcYhJROMOEs4NJsXGNp2GO1I2GqGNn/r85jtC0MSuT6M0u
6LdoMpVGMITiKrpZ2QYh9h9s4NQmAB8k8JYy4GbZ0VrSGaBh/DZ447MKjvM7m2l/
96QpXJ9oEH6oeSkquKYOEhFO6pvErhfpU/Men4dCB0aWAp6Dlbr9U6z6Wo3Sw9G0
8YvFckE4F+hTTIkK6RO2wNoSmkM0Vruy/ylLtTy3zH+jQrVg6zzQPvs3cowNcEQP
MX709/TJTq/ftE7Vr1xV58aJs/7IuPgdbjEtPBWBtSA5GtZrjzLjNv7QLdCjk6eR
YqML4vtqYiPdmpRgbTrGW/B1IugEpNjaCRMcOy/249l4EgBHaXMluXf6IOM5ta3N
2IfTU8A0XXfI2XKRvyh6Clpzy1YmsLfWQOLB/ASJROFo+DwtAgi5/codPKKleg1L
ekMPuODnmMNr/hXW+J8LaR3L6quj0GszpTggI7f3uHaY84n3OV2Wtbk19QKLr+M4
1RKpUQK+eKuQ5smomoqVBApLrVi/b1LHs2iqV5hvzAZJhjVvzY+2vYB7XYbCjf3v
sll6T/5TgQRavJMeABwPH5ZWBICljgggfu90jhZrhS/km+Z3yUlvRIodJaE7JGQN
3GHr52NV+MqvZrIkXw2dx03lgqcKxnfGso4sh693QoOcpdwef7M=
=7JlC
-----END PGP SIGNATURE-----

--7QQ5yOXoNpRi5Hxd--
