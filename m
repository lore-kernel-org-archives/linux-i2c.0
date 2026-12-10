Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941076;
	b=xLlWURomMGn8R6t+R8tQhuPAeDMlhElsxgmVVXfdApN1GoIqa3oHfBRdoIZAJU57mLLo
	 b4FLJZMsPI97HV0IdUWDt38caKtrEq0HZ1oBKWqGVGec4y7blPPYHHeh7mz6e5Eita5Vs
	 RR+psxct465BQyUMZ7+jjTo8eJew0oFU/d/LZLMLZ+/Vpgp4a1ONjhx1PP8FAp+6mjkY/
	 m3ZR2IGlbkEB1B1Lqdqqf1+O7cSbJAveBpV0kIOjzp5b/QRAG4j5JHwOHGOSK40VW689C
	 GROqtZQ0gpetHywq0onCsVFMX7hIzXSUf8Mb3vJhb4+MtKrjSTs3XL1mUEffG6dtRbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941076;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=QpGuenvCDg7FdNO1U32QpFuWKohaSMWdKmlg4+OhF5c=;
	b=JXC1T9CU27bjRZXk1yDqR8gqSAPgzo9NzOBeIr+7Sx7JpUppTK5ZzPxCFe+f/fzaY2Jx
	 RcPT+FkJRyvDlEqm4rg1O6YB7SWLjU/A0E5ms3n8zIHXWNv36rG93L3dsLJgqK95yDWRQ
	 6YtdUsixwwEQ6boEONSZ2K3eUzd6KAVDM/xR4MFzoccxochPVai4a2tZYql80oAHJ+znj
	 vdGQespMUH1/xbF4+wGEpJ9jjaoZESA8zzc1nTOAWivyLTEB2RwslYA58AjcFXDsnGUl5
	 OugL6J62o4wAG0x7T1dbweBtr+FC5h6dAj+hcqbXwSCJkcTcLnLl86TxJWGUeEHYaRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=Kme9HLo1;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7F67606A327
	for <linux-i2c@vger.kernel.org>; Thu, 10 Dec 2026 22:17:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7F67606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=Kme9HLo1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=QpGu
	envCDg7FdNO1U32QpFuWKohaSMWdKmlg4+OhF5c=; b=Kme9HLo1mr5LC2Nnl54e
	b0VpIFZlOnkZRr5IU72HSNahWv9RlAua8Tp6U/XrJzUZcuIYvZlVW4NjtSFIFILc
	kjBVWRUzor0Nl5Vh8ZinZWiyaG3gkjXAB69jOxLR/z7PmD3cZA9NYJkMSSYb5v8c
	CBfF4ifJfURuwT6olZYzn0Jtbn9DGE7mPOdDED/mUuwBlgKuxXImopZbZ+Wiea2W
	yezbZ7AXjPo1Z8CUei3PC5WMuXSlPepRZ0As/9DQ5h4KGBBx+XcCCI3lizFdQSam
	nZk3TYGwUInlhh+JZrgoYX8aYRmpnqyQhg4QnTFDywWcfdgY8FHoiQUk9tXZW8Ec
	Vg==
Received: (qmail 933803 invoked from network); 10 Dec 2026 23:17:49 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 10 Dec 2026 23:17:49 +0100
X-UD-Smtp-Session: l3s3148p1@Ufkb8k5i7scujnuq
Date: Thu, 10 Dec 2026 23:17:49 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Herve Codina <herve.codina@bootlin.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Peter Rosin <peda@lysator.liu.se>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	Allan Nielsen <allan.nielsen@microchip.com>,
	Horatiu Vultur <horatiu.vultur@microchip.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	Steen Hegelund <steen.hegelund@microchip.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Subject: Re: [PATCH v10 2/6] i2c: core: Introduce i2c_get_adapter_physdev()
Message-ID: <axslCCxj-DavQg63@shikoro>
References: <20261118133927.366482-1-herve.codina@bootlin.com>
 <20261118133927.366482-3-herve.codina@bootlin.com>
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
	protocol="application/pgp-signature"; boundary="vU9lgV61ehdPPCOD"
Content-Disposition: inline
In-Reply-To: <20261118133927.366482-3-herve.codina@bootlin.com>

--vU9lgV61ehdPPCOD
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 18, 2026 at 02:39:11PM +0100, Herve Codina wrote:
> The physical device providing an I2C adapter is the device that calls
> i2c_add_adapter() or variants and i2c_del_adapter().
>=20
> Most of the time this physical device is the parent of the adapter
> device.
>=20
> Exceptions exist with i2c muxes. Indeed, in case of i2c muxes, the
> parent of the mux adapter device points to the adapter device the mux is
> connected to instead of the physical of this mux adapter.
>=20
> Introduce i2c_get_adapter_physdev() and a new physdev field in the
> adapter structure in order to ease the adapter physical device
> retrieval.
>=20
> Signed-off-by: Herve Codina <herve.codina@bootlin.com>
> Reviewed-by: Andi Shyti <andi.shyti@kernel.org>

Sorry for being late to the game but why can't we use
'i2c_parent_is_i2c_adapter()' in a loop until it returns NULL? It could
be implemented as a helper function. That would save us from managing
the field in the struct adapter.


--vU9lgV61ehdPPCOD
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmsbJQgACgkQFA3kzBSg
KbaRFhAAoXOzyfnjtT7rKvv1HoJbMYDYKbw7Tgrdps3Rf3TtFM5jqMo46zVNJYxJ
ETfoauNj5ZT4T+9TIXMBMYXosUDgPV7YwG4pzVnW3uNFl7AsV0reogWSiTd4lRWr
bFPjqZ6frnK7OfV8vAnpHz6+whmX1M5Dl7ybtQRvLhiVKkco3EdVPm65NEr4UYGe
vE85+oYnfweOUDUjUAsgApVkWHrYGNjILA6iI3G68MsTReK0PucukNKYtLuvbK/a
tbRblzCmdwB1zXCyI2g2CA3NfaOVTFYXM4p0U/n9arA+vlzk0pm97dJISkBm3uMD
VfydxU6ezfiIjTkHE/aENhiGoJk2espq9K7IoiNYBwIDzih6HIWc2oF3AmPMk1hk
t8tI9op06BEFNppkIE8SOEea96DUvQSGIyRa90oYjL+3GdG7zMY9T1ZbzHI/P9Te
o7unO6M84I6Onj5hCI2rg0YAu6h2yGzAGzSjl8QanBtsPlRoo/k+Tsyob/oZnsXa
YD4wRskNeWGIaulYZ7bavUKXVx2XUAnOu/IfooLEdjr0XzOpBREs/oS8VFapORar
hIAT8asurYVHxLZUy9Lad8ZNw3R0cGoRSofJRTGYHTwjTb0yKFy1GFB4gl1e9lvv
sNZ0rWeVBIUyQJLbo8v5IW5GlD/bKbNSNdgtFNr7CBXU9nJyJrM=
=QCWv
-----END PGP SIGNATURE-----

--vU9lgV61ehdPPCOD--
