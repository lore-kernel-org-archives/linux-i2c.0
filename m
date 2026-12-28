Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798436651;
	b=OtiXum4k79xaJSwiEiKQrJBsQPQk6GDvIxhYSHHg2ixhLljGETjydh6zcumtjZrZrxxg
	 iEbrgZeVS93ExIsls50CDd9DLQXR8PvhOhdiAot6YRuJmgOSeFBTKOwAdUtgeZn/S6ygX
	 HQbGbuz27ciDAe6nzgvjIOlry0yh6VCrMqDneC2WQ10q52PuKVy5hk3sv9tAAsmvzXrZ5
	 a/NrF0mE1pW6giaDkH7c+uxgdDAwvWiH0JxeiF6o+lNw7rw/jR5+TuGQvdyecf+L2a9UT
	 juSH9A0JvrqVNUe+hADKe9HKxPQYV3eouCudHqBCcEOVIuslyciY4CNr3xmDjH8ELnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798436651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=an88n/jp3cwlIBc5W09ifbHWe2vL6/vczqb+g9/eT4g=;
	b=fHDfz69wMhlRClI/ikpGV/mQ2vaoV/d//Tjw03H4YNNsmJdhkCaEWzEMl7qUNl8/T/Gn
	 p101du6O0MfTiFU9g38AT2opQWEwOLLHOF+RdP1BPSt/svXD06/6OuqwfRAzPB1y2UZ9o
	 hr//8NHn9+mwNu0Zm5UBK5KU0gLmJGbksNVHi+EtIwBdhGmvZqU8HmtV008mwA7Dz9dP7
	 uz4B6o2fY/7LaXh5xHcsqKUumMO4c9uu2JFbZAfewLRQTLwkcRHGB9bumM5Oqvk8w7SFu
	 R/+p3njx3pWyGHk2BImHI8CnL8UiWc3fbq/8XrLo5p85MR4z5HkiBi601B59txvCaqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=FAAO9kvw;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FE49606A684
	for <linux-i2c@vger.kernel.org>; Mon, 28 Dec 2026 05:44:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FE49606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=FAAO9kvw
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so33826805e9.3
        for <linux-i2c@vger.kernel.org>; Sun, 27 Dec 2026 21:44:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798436649; x=1799041449; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=an88n/jp3cwlIBc5W09ifbHWe2vL6/vczqb+g9/eT4g=;
        b=FAAO9kvwSmmRy+HiysMySblkJXI2zT13FEjhtPPphKwfjY0ZGjecDHSkLoDJGFz1jt
         iKVBxPeZj6I9C+LcrzoF4kMLpEQDJSI0Vxm/xfAkDtvbyXEH8sMvO/NXbi+XybMrMoHB
         z3UyIVyHaR4wkfoatzFIuwS2QB5Ff4estwICBSdZlUZh5N+nDkhlcYwmzANJ0EHv3FDU
         51ySuCNEMgOhET3+g6Y9bnTFq6niZ5UXceAS/tLrsDyNTSFJ7oEYIUjfYInEcBz7C5nW
         d6xK103Z/ZIiR/1Kul0KxLOuOOT6bEg8nTBSU2BFCLno4rBi5Tb5zjqBbYPlF8b+mLgV
         11VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798436649; x=1799041449;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=an88n/jp3cwlIBc5W09ifbHWe2vL6/vczqb+g9/eT4g=;
        b=lvpw3gknjUvjteXlmSFsxtUhpJ3dKbS/4LBUEwJ0LjdlM7MAX72Y/0ul1QczS7Zji4
         sYL1Z01W6lxXcNrfSbavhe9Eb8v8Yt0pA6iULtGEFmVY0khNK2IDt22rWKG75sTUwNcq
         50V8yOG0hK4Krw5V3Z4PvjsQvCZKSOFoOoU679eoEqdYTMRRh37tUNDjqHFZaS6JGWZJ
         S0/SJKk/a3vAXamWWwLrIvnqnEtYQLpE0iFl6qn01x/5Ml+HbmyE0Jw5KnXdFQC1NNhj
         10ConaOzCWWDoOn7Iy+3wxcPJNCQnoVDM28/hi7ckCPwWUx8ZpiPYlp+yFUnMDUjgxcH
         Uu6Q==
X-Forwarded-Encrypted: i=1; AL+hErHXC8+aWW4/YxaUd1zRObWZZHmGHns26zf0W98bX5o/5GLgXZUZ3o+hsysksPiMuBlhxnufPlXJUd8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKpldRz/Iq5zrexmSAWROy7jj41msNYaomv1LBAi3i106d7Q9p
	wPqingdmV1qyM09tZQ+z5HDuwehg78sQG5XxE7kcGHHjWMp+y0O6ol7jJAw1PDWfAPk=
X-Gm-Gg: AZFdTZcoyRXIRzFH1UPLvd/BnoF+wN512ss552BsP/gGPDkfMa+AnH92t/vDd8bBkwt
	aUFHAEhD56W0Bjn0tV1Utd6Dtm3i5Wtamn+TjgT5kvytbagWKaqUTW1bS0mvCO3Jm00TW1rH1ay
	grcO4kJW/QITxDnVrVpwvqHfk/TDo8X+YSL1kHUctYWRDf+hDo3wyx/BWUrXRYXjaJpv3abp4Ny
	2+KviYo5AWuey1b5TdepXajYipgz8EkzI2mbw6Eh3tgRTWbU+jush1a4fEBcbqGKi8J5R/DOvkU
	yI89Z4e6BTHPF90Y3l0jc7y0H/49ujeVfUZ9gv9Q7L1YfecPrqje21YJ6iNizVaXU1dF+A+ydnG
	09CPNG6NzaA60M10D1vtetoDfZUklvjBJxkq2amaxSnmd/+qiUAOHeG+zZo7fxW7zm/KHwJ+ok1
	ZaN6TXUULvL8IjfVXIyNUd4qsjO5w2TrzNpXm0nK29+Xcw0DxGS6Ucjo0fbsC/5NO4TMoHPM0rL
	EhNJRRq82H5e3lIGVEbxBSYtsdZrk3cJRdkSSoGCGHlMPHZFJcF4ijh+iwcs6WT6xwDo8Ft3+J6
	lSJUNJAL5iNQ/cxOMzhvVS+Z72kFhG9WZdCeiRGq0B/3L77rZe5FW3xkabPbOc2yMI7Lb+dIFM1
	nOQ==
X-Received: by 2002:a05:600c:37cd:b0:4bd:d20f:7996 with SMTP id 5b1f17b1804b1-4bdd20f7c6cmr283015535e9.7.1798436648824;
        Sun, 27 Dec 2026 21:44:08 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm729276645e9.13.2026.12.27.21.44.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:44:06 -0800 (PST)
Date: Mon, 28 Dec 2026 06:44:03 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Johannes Schneider <johannes.schneider@leica-geosystems.com>
Cc: Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, linux-i2c@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] i2c: add NXP SC18IM704 UART to I2C bus bridge driver
Message-ID: <azH2NgXUourRcTli@monoceros>
References: <20261222234237.4193143-1-johannes.schneider@leica-geosystems.com>
 <20261222234237.4193143-3-johannes.schneider@leica-geosystems.com>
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
	protocol="application/pgp-signature"; boundary="pqlaam6aovoztyod"
Content-Disposition: inline
In-Reply-To: <20261222234237.4193143-3-johannes.schneider@leica-geosystems.com>


--pqlaam6aovoztyod
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 2/3] i2c: add NXP SC18IM704 UART to I2C bus bridge driver
MIME-Version: 1.0

Hello Johannes,

On Tue, Dec 22, 2026 at 11:42:36PM +0000, Johannes Schneider wrote:
> +#include <linux/mod_devicetable.h>
> [...]
> +#include <linux/serdev.h>

Please rely on <linux/serdev.h> to provide of_device_id and drop
inclusion of <linux/mod_devicetable.h>.

The latter pulls in several unneeded *_device_id and thus increases the
build dependencies and I work on removing it so appreciate if no new
users are added.

Best regards
Uwe

--pqlaam6aovoztyod
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsx9x8ACgkQj4D7WH0S
/k7xOgf/ekBHidrC/ELupf3uLJCnQI85wctKuLOUQiDO1ukjU7q1CtPGt2tCU1aO
z1is6kRuOwkgBSZgkS9yn4lJV3xr5Y81gDh9qruVG0LEYqB93TcjV6rLcj4vwbpv
I5THZvd+Uujwk1WjI/oQWRdAzoZG1yzA0hbjwSNykLU5G9cZKs8BTwieOxepueEt
VBrtvHqq+LTrvosJ6bL4S6Y6aivHGS2drFWs69DcxFtK7BLm/8wyVY7Ek836+J32
om1c9QXVl2g/n+rw7pkXbUW7fbFuHue8ug46DdCMJGhHc86nTuq9wxoaROcAmzW+
+Y7cw5JQ8bgjow1Jcrk0F8jWobswRQ==
=IZ7L
-----END PGP SIGNATURE-----

--pqlaam6aovoztyod--
