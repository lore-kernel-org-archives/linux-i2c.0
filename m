Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810885;
	b=GFRwN8x1U6jN38qipclG7ysL3++oNivXfZCijAXVjVtycTNovr0Y/8JUhNgP3jG/xAaA
	 nK3qiRtKu7JQl2ro8NYlZWkHX1BcU8LK7/rC1oWQ+e5n0waaQQ0c+x34VT/Zx9kSDYjG3
	 y4WnNXBbsirclDtMXS+MJXb9U7+aPUIjHmctxqwtmFdXMBt1A/7OHlAUcrjfABI2jtzUm
	 ea3wxO8lv13U/jMgaCrH0ltvF0Qlc6cuyDLIBOLBnUOeBueKBdaRazAtL+Jw+BluY+qLB
	 v1QcLK+aUcyCVqIqkglDNW/lFQqaCb1BUvZrPz2yULBAd1E7xuIuIVYmyJ5su+seiYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=btIE9EzhlZjiD2+0tDsgCBr22o/yUGq5fnCS8ucvfxk=;
	b=TYFhkg1iXkumQWCnsuLjym67q9lbo5ebgwKq/zDxxWCNXXglPpi+S6WVGfuOAmYDKRvQ
	 y4EyCibq0QgG8NouTj3M5jwMZ5R2vuLXL/AIK1PjW283Bw5GZ72BD2r5fO2IPf0GoX6Uk
	 EgVrTn7e0cT05OsUi7e4V5CfkDfdzmkueZDRPk/C0d7L91nULEHfU9PSKj5/9Buh7gcG6
	 Bw2T+YnfYYADl57wvn7uUyhEwG4of53OU5wbKFJbCF41n4/ylHWcKTKAt+AFMlJpDK3XS
	 bdxTmFyODbE5wTerbM0tclFy8a8dKeMwyhBliw1xDVirM7aDSqtjf8geKb7+AvJxk0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BRgdB5VK;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33D82606A32D
	for <linux-i2c@vger.kernel.org>; Wed,  9 Dec 2026 10:08:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33D82606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BRgdB5VK
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so1077315f8f.0
        for <linux-i2c@vger.kernel.org>; Wed, 09 Dec 2026 02:08:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796810882; x=1797415682; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=btIE9EzhlZjiD2+0tDsgCBr22o/yUGq5fnCS8ucvfxk=;
        b=BRgdB5VKgSqLuyHSB4GwlAI/CD6jg0TWTHPZNiTlgi/9yHUEKhGghDZUpzuBx+QtpT
         BxkzWnviISrqfyHPAsAuM5EVakv/vPWSVAOlMe8QMR8nRexT6ayu0sL9JOh/o3EIRbuK
         zP7FftWBEavvWwhAw6XauF1kRD0sB1Z3Vjhx6rDyq0zyZEwFuKZPQPvhXS+Iu2imLBiO
         l3pL268NfR3MtMKzUwb2EHN4k2xEqyJzi5jzXNVBk07VwBfyUG1LR9du+FUunu6LihnQ
         pVvh0kqbamJH9ZX32sIGJBfHAU0sbsiqGW+rt5wxiqpTxNuLP8A6HNj6TzyWw83qTCK2
         +8yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810882; x=1797415682;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=btIE9EzhlZjiD2+0tDsgCBr22o/yUGq5fnCS8ucvfxk=;
        b=srnXQ2qM51uR3MXaKqxxDqHKi82gNq1ubpSv3bDr3n27NSQMm1mife1IC/DeEfoey+
         LodbfMSMBfin3f2ycNK2mISA3qjfrixDmiKhlptlHR6qiUve2+0RZYnbmVkCJ4K8bSfg
         qXdsPDOOQc1gc3wT+Zk0ApE5pypGiUMiS9otq5mZEj4dMZlXU4wiLrUJRwNfLa5rxrOW
         RFlimRVn6kMO4U/ZolZWWnRknkloqQtvS6CyMx6kQKnzi3faNMhelKbWfEXwS5ymIzZU
         T9lGfggDKZ1rjY6oV3Xsh9VlZaG+KPl70Glo6mf5SzeG6llAPrBqzK9fR3WbQX3kzRcz
         tg0Q==
X-Forwarded-Encrypted: i=1; AL+hErEJqp48c7BtGqRlxfMLwy8ZTlp6cZP/6pAl1rmdwTReJ6XpV+ynfQSCEYi+ZJG60uwAC2gsCmdZeis=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLh/vSFbytNP5JOzLbO3zoKsnAWNmaIqWr5cmJCRqOV6SYtfl3
	LhM2jW/J6Pca6VrwkcK3W07AUSKAKpgUhhvTKYnfyuXWHZHZHBOqcVYAHLbYFN0iZds=
X-Gm-Gg: AZFdTZdEjAS7CY+q/ZYNDeyaSmL6CjBGZeM0K6V2lQeF9ywxYo48AtZSm7tEte9isw9
	DHuH3oi5kuPZ5s/V3NZyCMf95lN6eBTOCjvWRKmCi5eZxyfZmLR6CQBtB2/XrCLg3VoyfHO7Lnd
	5GCdmZQVZrUsDkDweOyo5FNgjWrGVwwas/uB1xQLfrvS3b+MNxHAOuCzNmklN4ivzDuHZgYfH4q
	6bfsN552+91LDvbAjKTr3TPYMAYbf89Ak6y48c4fJb3x40VaRIudwAYXyBuTRCoKU+AMkVRV/Lz
	QSO1Tguvk2N4VlEzi8IQDvs0DLDX5TAcle3cN66l1ctC1RbsxtY2LVs/d9AVoPZsBXaSg5FxTHj
	QYCgYRdfN+5Nifgum2d5rxxmXlSd6bFVwYviEF3TMWBEIJ6KmRhTXTgIScdcDy9iLLGfkGsMUDE
	SePCZDWWlHUatcKv5CGFIf1CdTleOjP7lKzqRyR3cqC9GHauR+qPodZ8dTbhDZZXksgFE3NkWS1
	No/7FR6IFZZ0I+vUpfng3PhgLVIR403BxRN373olF93pA/Nlejg57VnwYSZwT82fVsQjB0Yj1T2
	wldT0Y6ILF36JXsKzLcEtvALRFL9NE/fcu36k5YQZKdpCsOx+gAVx6AOHQV+L4EPpeRjbvlETSa
	zzyUGLUS0FZiB+wb4ync9mQteH7fyTSkOfEwb
X-Received: by 2002:a05:6000:4310:b0:4d0:3569:698e with SMTP id ffacd0b85a97d-4e04622ee80mr3892853f8f.7.1796810882456;
        Wed, 09 Dec 2026 02:08:02 -0800 (PST)
Received: from localhost (p200300f65f125a08a4473fdbf8a76269.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:a447:3fdb:f8a7:6269])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e027be5a54sm5423872f8f.11.2026.12.09.02.08.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:08:01 -0800 (PST)
Date: Wed, 9 Dec 2026 11:07:59 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig_=28The_Capable_Hub=29?= <u.kleine-koenig@baylibre.com>
To: "Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Ajay Neeli <ajay.neeli@amd.com>, Christian Marangi <ansuelsmth@gmail.com>, 
	Josua Mayer <josua@solid-run.com>, Enrico Zanda <e.zanda1@gmail.com>, 
	Andi Shyti <andi.shyti@kernel.org>, Abdurrahman Hussain <abdurrahman@nexthop.ai>, 
	linux-i2c@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, imx@lists.linux.dev, openbmc@lists.ozlabs.org, 
	linux-omap@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, Codrin Ciubotariu <codrin.ciubotariu@microchip.com>, 
	Nicolas Ferre <nicolas.ferre@microchip.com>, Alexandre Belloni <alexandre.belloni@bootlin.com>, 
	Claudiu Beznea <claudiu.beznea@tuxon.dev>, Michal Simek <michal.simek@amd.com>, 
	Jochen Friedrich <jochen@scram.de>, Bartosz Golaszewski <brgl@kernel.org>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, Nirujogi Pratap <pratap.nirujogi@amd.com>, 
	Bin Du <bin.du@amd.com>, Paul Cercueil <paul@crapouillou.net>, Stefan Roese <sr@denx.de>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Avi Fishman <avifishman70@gmail.com>, Tomer Maimon <tmaimon77@gmail.com>, 
	Tali Perry <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>, 
	Nancy Yuen <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>, 
	Peter Korsgaard <peter@korsgaard.com>, Andrew Lunn <andrew@lunn.ch>, 
	Aaro Koskinen <aaro.koskinen@iki.fi>, Janusz Krzysztofik <jmkrzyszt@gmail.com>, 
	Tony Lindgren <tony@atomide.com>, Andreas Kemnade <andreas@kemnade.info>, 
	Kevin Hilman <khilman@baylibre.com>, Roger Quadros <rogerq@kernel.org>, Vignesh R <vigneshr@ti.com>, 
	Heiko Stuebner <heiko@sntech.de>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>, 
	Wolfram Sang <wsa+renesas@sang-engineering.com>, Pierre-Yves MORDRET <pierre-yves.mordret@foss.st.com>, 
	Alain Volmat <alain.volmat@foss.st.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Ard Biesheuvel <ardb@kernel.org>
Subject: Re: [PATCH v1 1/1] i2c: drivers: Use HZ_PER_MHZ and KHZ_PER_MHZ in
 the drivers
Message-ID: <axkmC28zw2eCITcj@monoceros>
References: <20261207174635.4006558-1-andriy.shevchenko@linux.intel.com>
 <179673403185.1250497.15124791351020476700.b4-review@b4>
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
	protocol="application/pgp-signature"; boundary="sf6oh6uusqbf3gh7"
Content-Disposition: inline
In-Reply-To: <179673403185.1250497.15124791351020476700.b4-review@b4>


--sf6oh6uusqbf3gh7
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v1 1/1] i2c: drivers: Use HZ_PER_MHZ and KHZ_PER_MHZ in
 the drivers
MIME-Version: 1.0

Hello Thomas,

On Tue, Dec 08, 2026 at 01:47:11PM +0100, Thomas Richard (congatec GmbH) wr=
ote:
> > [stripped 6 lines of commit log]
> >
> > [stripped 99 lines of patch content that is irrelevant to this mail]
> > diff --git a/drivers/i2c/busses/i2c-cgbc.c b/drivers/i2c/busses/i2c-cgb=
c.c
> > index 164be9b99eb3..5f599637275d 100644
> > --- a/drivers/i2c/busses/i2c-cgbc.c
> > +++ b/drivers/i2c/busses/i2c-cgbc.c
> > [stripped 52 lines of changes to i2c-cgbc.c]
> > [stripped another 749 lines of irrelevant patch content
>=20
> Reviewed-by: Thomas Richard (congatec GmbH) <thomas.richard@bootlin.com> =
# i2c-cgbc.c

It's not helpful to keep the complete patch (touching 24 files) just to
add a R-b line for a single file not even near the reviewed file. Please
strip your replies in the future, that saves precious internet bits and
(more importantly) allows all the readers of your reply to quick get
your intention without scrolling through over 800 lines to find your new
content.

If you want keep the diff for i2c-cgbc.c that's fine for me, but the parts
that you don't refer to should definitively get dropped on reply.

Thanks
Uwe

--sf6oh6uusqbf3gh7
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsZKHwACgkQj4D7WH0S
/k6wSwf/aTVdlNSpxIE4PvB7QCqYtabuM9CWen3AgJg/L6hlyRYzmx3k/sMvDMDW
OQkQu7kXOOuWlZ2JabZ6El0lS8kv39xoBEMWU8MedhHtxOjen2iNWvGwMwdRffOh
2BGyJXvAimDHxgya6RaKn0aY39ktpwJ3is5JnbnpD43BxKtaFkxu+Z5bpv/Z9XvH
bqbK2CnmtNOTXvTep8Poszrw61A4Zzp1kfGKaqimr9VYqd1qlRDqgb40yX6hhNwt
FR5TADfO3QbF3VFPPd/EveYQMyiYrTV4dPmrf1vyT29McKC4XocrGuQxOi+Ocj9t
v6G4tPE+RfHDhn5Peldm+Uys15SyNQ==
=uOCk
-----END PGP SIGNATURE-----

--sf6oh6uusqbf3gh7--
