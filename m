Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765415;
	b=rZHbSHWo4jh9xpypgQBgdYZelHGPstdUPjEwA1J1E6cFps2PYC/FC5bFQAVpfsjZRbs2
	 U7Kf90ecbaMluKHAuXHQjUoNWCWSM9NzSHKh8BnT54oV7EHC0w9hFSeAKBi+fU2XmNtgJ
	 gLgbEHBF63ODmfVpO52xs61rUia34QRN9hQztVKpMarTU6vF8QP2k2/AnT1SyNTpFLcvM
	 Ht/yL6KozBUXFjZu6MgkeOnmQ3RUBnUYhVr0ed0BUMVeDXjyRcavMZ48m+tWTdG6DCP0K
	 88bX9966AulwTsWg6Rsx6uKuGbjOM50MwQbnak1XRJn6IKKGEEXXCE6CQC9TtrUzUUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765415;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=PD0YIHSe2LOmV5nu62MYTJEr1GTfa761S6OiCYThUo8=;
	b=wHE+wL2qStWbheD+i/PGqLh1K72/6KDahm+xzf5Y8MgRTpbBKwGSHxMn0xcM+K8vPyfA
	 3RAlBV9wpiJWQpTnzqLo7n1ndT8W1MWuZYaz5nIYdDQvOgGByUEsOcXcxxBSutckEz3pt
	 DnmAnk3ui9LcVO+fEdcOqq6B3rDNURDNm5gSxZZS28P3XSO6dP5E8g7PanLRkIhXl7V0Z
	 M6C8qW3aFNlSgqLg0b+V/3mFGGP/TS6Y8ODm43yfVscjMY8nG49wVJBQsgWtFkw0TEXV4
	 7a25IHgdUhQSqjKkQgobf2/U8z9I10gaOfRXohNUYcS4+K3GFipTm3NLX1iJrwKBnkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=gwuv2s9v;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD622606A330
	for <linux-i2c@vger.kernel.org>; Tue,  8 Dec 2026 21:30:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD622606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=gwuv2s9v
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=PD0Y
	IHSe2LOmV5nu62MYTJEr1GTfa761S6OiCYThUo8=; b=gwuv2s9vWWxJ45vapSk9
	V3dgKwd1hWE5+afAeJci8g2L4nnOX3GWQnWJTGurD3eSVZ605B7yKmWoSPcWNwaE
	yAvZP9En6rPFfuLQ9QOvZhTgdDtFTaST4Hi2SrnEf6NXelVVo4KG+u2wrSlOxP8M
	XavVVx0r4BkWKzkYGnpCs3Wzbw/kGadcWlZc9GYL9DpVNA9TiKe1wAKCV9weqMLk
	2Hka6y9an8mwbWPaXh7vLfoK9agkieNY310MNtX1ULmeOetzEKnKAfD4mmEmmyDl
	/dyxgo6Pxolu//i88YeqiHH0HCbRXv2I5RXwWdw3LiOKPWdrd0DQDQTQSlzIf0cK
	Vg==
Received: (qmail 9637 invoked from network); 8 Dec 2026 22:30:09 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 8 Dec 2026 22:30:09 +0100
X-UD-Smtp-Session: l3s3148p1@SRD3CyZi0OYujnsb
Date: Tue, 8 Dec 2026 22:30:09 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>,
	chris.brandt@renesas.com, andi.shyti@kernel.org,
	claudiu.beznea.uj@bp.renesas.com,
	prabhakar.mahadev-lad.rj@bp.renesas.com, andy@kernel.org,
	geert+renesas@glider.be, fabrizio.castro.jz@renesas.com,
	linux-renesas-soc@vger.kernel.org, linux-i2c@vger.kernel.org
Subject: Re: [PATCH v2 2/2] i2c: riic: Wait for bus free after bus recovery
Message-ID: <axh23FUhuSI-ZJp5@shikoro>
References: <20261207122016.153186-1-ramesh.shanmugasundaram.vt@renesas.com>
 <20261207122016.153186-3-ramesh.shanmugasundaram.vt@renesas.com>
 <axao8LGgawn81VcM@ashevche-desk.local>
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
	protocol="application/pgp-signature"; boundary="TP0Yibivs6onYIxR"
Content-Disposition: inline
In-Reply-To: <axao8LGgawn81VcM@ashevche-desk.local>

--TP0Yibivs6onYIxR
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline


> No need to resend just for this, Andi/Wolfram might tweak this whilst applying.

I'll just drop the comment. We don't need to explain that we are using
suggested fault codes.


--TP0Yibivs6onYIxR
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmsYdtwACgkQFA3kzBSg
KbbCJw//a8KLVSLALgG30vnv7bYofUGAmEdKqEB6PpkojruNELnC0/4Or/1iLO73
wPL1nBQVMsmg2Jp2jCAcyf8/9BsHIbTZX+LuesbqnLx44JzADVHhqQvS6j6FFJHJ
n0VUMO9zHYxWxSkbagC4X6jvKtoJZceig4exKgsFz34zFEEfKYmyTqDOVzeMlPr9
iCnwITaP9HwpOIAJHb6QZy9+ibxCN1+PW5VfFzIvzgWtussb2BfjpUiiqi/tHbT+
bhPk4S75etkRhy+4CtA5qiuv543cKATqJx9VaEeeBmjZBk6DJtwK9vwArqddG7wX
KsNA43qrl6zoAXWunBjUu6O+6rQmkO/YdTe+pA1hQzABTXukfp39/SA6rIxH/xCz
PJwlAkKh3ltHsSgfGb3ui4PWtjcdb9IwgM+Q3KOmWQL6kXfE4k/x+Sk7u9mc/jVc
ZsedDD3fMTQAk+1h5plIo2iIALNE5qMzljF4m24QzwvT6UYq3AcnIWw2pDzLAElD
u6ZZa1zv4APV3x5Npa/tjyeUXU6TK+LjqCBS2EEC3U3nyaSV3V+Suddg88+V2Mpa
xBZ+Y8TCvuU3aIKP+cAoqtQ7z63Vc4/VDE8XA0cUtotErO2CRmBq1co3Hb8ewdPA
IJPRB7RT1gXOeewPnki1fO/GmA3DZcVbIJWwjZrIZujU9FgIvP0=
=bRTf
-----END PGP SIGNATURE-----

--TP0Yibivs6onYIxR--
