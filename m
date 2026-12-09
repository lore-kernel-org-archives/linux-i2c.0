Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811690;
	b=WF+Bh0NC+EkPTiYprgjyLIuR+r0CDuBa4R78XQlq8H22NAxcZijQrrV4uk0PnE0SyvtY
	 vn8JIAIc/u9q4RRAy6VqPnVDrVlNWf2dy7AuIfO2AzAoykf03b8crsbziwl2Yzam1J2+2
	 feJ6FMHJrVm9btsDefD09+b8Cp5pldEmlT8RZRZHGQRqGXBNtoJ/m8AonuhfZFwcCCmod
	 q3kDp2Ys6Fy0pZ0MIaURyouGVsg+htR+jeqYTO6Wn8L81VU39QfRQ0Jjb8GuYqCLMSX8b
	 42fyOLfr3iTo0HY77/k3I/+zFZRJSJeBWqq84GwOCifvIM9yWRcLKZYWl59KdHdPtbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811690;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=ZSy/P0YKzepfwVOjC8y+N1u+0JwMC+Yj2ct56RHyeMo=;
	b=xak3V/hg+f6Awj7ibPa4TvMahmn7H3KJkoP2d9f5aNwltgrZoBl+dyc2c616OqmHGwcz
	 dZh7iK43e4tQKJJuN8mG/3fDe3oMERatBA+TwM4H+PHRqWT8ly8kMsYv0VVI7YWbQSDPV
	 yHfluyjuHuXmjroyXAYdoMsx4xBqYOTqoHTvAxJsnzCJPSAbX+cSTa9uY2vxzM1AqXRPl
	 t7cjx3QyEOpjnvTFRehZnvT1L4cU7l/xzI3l29SELsKy2BjO6+oFMT55nSgfeBVX1QJJ2
	 6ZYdElPvlFm4DnKTy9m4Bpbtt+gOVwC2YItjCivDTqYyniaSwRRfjOhCZRUxc/ZYuSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=uOk2AZkI;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80EAB606A32D;
	Wed,  9 Dec 2026 10:21:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80EAB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=uOk2AZkI
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 440D4C08CA4;
	Wed,  9 Dec 2026 10:21:41 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 21BED60439;
	Wed,  9 Dec 2026 10:21:27 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0419911ED0890;
	Wed, 09 Dec 2026 11:21:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796811683; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=ZSy/P0YKzepfwVOjC8y+N1u+0JwMC+Yj2ct56RHyeMo=;
	b=uOk2AZkIiuhFizqFgg4Kb4tLzPOzoGtjdOW16kdttqU+qNild4ldEAlywlKZemCZQ5XpmZ
	ZlFuemJzursQVgFvBJX1UXpljPV+1q2UScnzbn6oE3W3lWH/oP07gWczEWgkBGKTl80uCP
	BGJNfxSRhoLam9hgFPfr84ZiABK4pZc9r4bLUb1afvKwFrn0bftq+dtrOROfayO+gyO5Jt
	IUz5uY65qYSAg+M68ti0SbhnkD8gybsHNKgVxN+XiWmQFpsEUzhgbQKfXafRXeEyJs6aCY
	FejARa8DlSdcQ0rp4IYVDqnV841kvAefi+8UxXyBqWSsSJIY9OIF1WmF7210/Q==
Message-ID: <747cf809-3b0e-4718-a223-3f57cd2d48f5@bootlin.com>
Date: Wed, 9 Dec 2026 11:20:58 +0100
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 1/1] i2c: drivers: Use HZ_PER_MHZ and KHZ_PER_MHZ in
 the drivers
To: =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig_=28The_Capable_Hub=29?=
 <u.kleine-koenig@baylibre.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Ajay Neeli <ajay.neeli@amd.com>, Christian Marangi <ansuelsmth@gmail.com>,
 Josua Mayer <josua@solid-run.com>, Enrico Zanda <e.zanda1@gmail.com>,
 Andi Shyti <andi.shyti@kernel.org>,
 Abdurrahman Hussain <abdurrahman@nexthop.ai>, linux-i2c@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org,
 linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-mediatek@lists.infradead.org, imx@lists.linux.dev,
 openbmc@lists.ozlabs.org, linux-omap@vger.kernel.org,
 linux-rockchip@lists.infradead.org, linux-samsung-soc@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 Codrin Ciubotariu <codrin.ciubotariu@microchip.com>,
 Nicolas Ferre <nicolas.ferre@microchip.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Claudiu Beznea <claudiu.beznea@tuxon.dev>,
 Michal Simek <michal.simek@amd.com>, Jochen Friedrich <jochen@scram.de>,
 Bartosz Golaszewski <brgl@kernel.org>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Nirujogi Pratap <pratap.nirujogi@amd.com>, Bin Du <bin.du@amd.com>,
 Paul Cercueil <paul@crapouillou.net>, Stefan Roese <sr@denx.de>,
 Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>,
 Andrew Jeffery <andrew@codeconstruct.com.au>,
 Avi Fishman <avifishman70@gmail.com>, Tomer Maimon <tmaimon77@gmail.com>,
 Tali Perry <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>,
 Nancy Yuen <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>,
 Peter Korsgaard <peter@korsgaard.com>, Andrew Lunn <andrew@lunn.ch>,
 Aaro Koskinen <aaro.koskinen@iki.fi>,
 Janusz Krzysztofik <jmkrzyszt@gmail.com>, Tony Lindgren <tony@atomide.com>,
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>,
 Roger Quadros <rogerq@kernel.org>, Vignesh R <vigneshr@ti.com>,
 Heiko Stuebner <heiko@sntech.de>, Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>,
 Wolfram Sang <wsa+renesas@sang-engineering.com>,
 Pierre-Yves MORDRET <pierre-yves.mordret@foss.st.com>,
 Alain Volmat <alain.volmat@foss.st.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Ard Biesheuvel <ardb@kernel.org>
References: <20261207174635.4006558-1-andriy.shevchenko@linux.intel.com>
 <179673403185.1250497.15124791351020476700.b4-review@b4>
 <axkmC28zw2eCITcj@monoceros>
Content-Language: en-US
From: Thomas Richard <thomas.richard@bootlin.com>
In-Reply-To: <axkmC28zw2eCITcj@monoceros>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Uwe,

On 12/9/26 11:07 AM, Uwe Kleine-König (The Capable Hub) wrote:
> Hello Thomas,
> 
> On Tue, Dec 08, 2026 at 01:47:11PM +0100, Thomas Richard (congatec GmbH) wrote:
>>> [stripped 6 lines of commit log]
>>>
>>> [stripped 99 lines of patch content that is irrelevant to this mail]
>>> diff --git a/drivers/i2c/busses/i2c-cgbc.c b/drivers/i2c/busses/i2c-cgbc.c
>>> index 164be9b99eb3..5f599637275d 100644
>>> --- a/drivers/i2c/busses/i2c-cgbc.c
>>> +++ b/drivers/i2c/busses/i2c-cgbc.c
>>> [stripped 52 lines of changes to i2c-cgbc.c]
>>> [stripped another 749 lines of irrelevant patch content
>>
>> Reviewed-by: Thomas Richard (congatec GmbH) <thomas.richard@bootlin.com> # i2c-cgbc.c
> 
> It's not helpful to keep the complete patch (touching 24 files) just to
> add a R-b line for a single file not even near the reviewed file. Please
> strip your replies in the future, that saves precious internet bits and
> (more importantly) allows all the readers of your reply to quick get
> your intention without scrolling through over 800 lines to find your new
> content.
> 
> If you want keep the diff for i2c-cgbc.c that's fine for me, but the parts
> that you don't refer to should definitively get dropped on reply.
> 
> Thanks
> Uwe

Yes I know, I just did use b4 review and it did not strip for an unknown
reason, because usually it does. Sorry for these useless 800 lines.

Best Regards,
Thomas
