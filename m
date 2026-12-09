Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796858456;
	b=KbeeQ6vO7qI+/mHElSCw6fdvdCZOqvDWMjpnRGyfOtiWz0hkepns3jR7qJTkXdTaOjzL
	 +zyEqS/gpXeChXFPSA817Xw+I+sNiDgdS94SnGKnguXASRDQXJ4p8Khx3N1S3VaNZejht
	 LyRe97dlaVUwXM40PejcL4wOIdn/S+oLDQRzRA41n0pKOgkLOl2Zv0xb+nMjiYOwycx4j
	 w/2JJJ9JyT1De3F+0EeZCzZbF2Ecl6lfJaRrm14UqXkxzVvUxcCcsPNdZhtavhi0xSxN0
	 XQBTseFv8zPnFjOXEbfDnWtl7FF41d1O7l/YVLqWX4Xmjnl/b3V8lwacD6uRwpDq5gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858456;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Yuxz7jv/Jb7K+RqAZpI03TApoxdU61nsvuLajJnoP5U=;
	b=tMN+fVmeVKbIwNHJxAVQi5kLnFTWcBJHompwXdUzNMuHbwQK13/Sl9fuJ6N+4dFPHIJb
	 7H1ZI1Mv556NfWX1KUgRjty3NxeFK7oBa5Nbku0tw5XiJfcrXd2QT1ej8RFwlJaNGjBoB
	 i2FIQR3vE6ti+nDvUvHNbaMuAs/t6MxShlJoUQs2YFv1KsSJdogXIaFOA0oIV2sJwOHNZ
	 Gu5UjJYtVlvmxwFi1r2/HtfCloS82fyDU/NV1sasZ0IzaK7HSsSChr7IdfFmtJIJs9IOP
	 cZ7k1uUfRQDOjIZRirAUskmzk/5DkS7iYlDFyxAj5rzptBktBgl1WX1TUULghDkjqzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oygBm6Ja;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C31B8606A31A;
	Wed,  9 Dec 2026 23:20:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oygBm6Ja
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 262431F0092B;
	Wed,  9 Dec 2026 23:20:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796858456;
	bh=Yuxz7jv/Jb7K+RqAZpI03TApoxdU61nsvuLajJnoP5U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oygBm6JaviqTcwLGfkXGOItARpV086/VvbRF1jeQvRrWxjItzy32ou4Rj/Q4YydVf
	 ZWAxZ+FzV5cEe3cWhnVfFf5VczGKA+6K4+KQ8ZF5KZioP7ErU1Q9T0MaMkOzo7inIX
	 Pjgw16eLfM6+5Se966RdMiIlezCWd+m9uCtn8AHR73hUCSyTSc971CJZFk6vA9tOPn
	 UrGVh6nqbJlGf6p1WynQtEPzxPyXuoadnWsV3fJW5peWJcpYWQzLir+oZrgLtkykwq
	 6Dj760ps0afLmUiB85V4y9T5E2zU/zNBPRUZPelyehpvdFMu4e+4Nz6m2Si1H99CJw
	 fYdWOKIThkAsg==
Date: Thu, 10 Dec 2026 00:20:52 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: Sumit Semwal <sumit.semwal@linaro.org>, 
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>, Philipp Stanner <phasta@kernel.org>, linux-media@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org, linux-kernel@vger.kernel.org, 
	=?utf-8?Q?Cl=C3=A9ment?= Le Goffic <clement.legoffic@foss.st.com>, 
	Niklas =?utf-8?Q?S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>, Akash Asthana <akashast@codeaurora.org>, 
	Alain Volmat <alain.volmat@foss.st.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Antti Laakso <antti.laakso@linux.intel.com>, Asmaa Mnebhi <asmaa@nvidia.com>, 
	Bakulchandra Shah <Nehal-bakulchandra.shah@amd.com>, Carlos Munoz <carlos@kenati.com>, 
	Carlos Song <carlos.song@nxp.com>, Cedric Madianga <cedric.madianga@gmail.com>, 
	Dong Aisheng <aisheng.dong@nxp.com>, Elie Morisse <syniurge@gmail.com>, 
	Enrico Zanda <e.zanda1@gmail.com>, Fabio Estevam <festevam@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
	Gao Pan <pandy.gao@nxp.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Hans de Goede <hansg@kernel.org>, imx@lists.linux.dev, 
	Israel Cepeda <israel.a.cepeda.lopez@intel.com>, Johan Hovold <johan@kernel.org>, 
	Khalil Blaiech <kblaiech@nvidia.com>, linux-arm-kernel@lists.infradead.org, 
	linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>, Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Pierre-Yves MORDRET <pierre-yves.mordret@foss.st.com>, 
	Piyush Malgujar <pmalgujar@marvell.com>, Robert Richter <rric@kernel.org>, 
	Roja Rani Yarubandi <rojay@codeaurora.org>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Shyam Sundar S K <shyam-sundar.s-k@amd.com>, 
	Siemens Networks <michael.lawnick.ext@nsn.com>, Suneel Garapati <sgarapati@marvell.com>, 
	Vadim Pasternak <vadimp@mellanox.com>, Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>, 
	Wolfram Sang <wsa+renesas@sang-engineering.com>
Subject: Re: [PATCH v2 0/9] i2c: Fix 9 critical and high bugs across I2C bus
 drivers
Message-ID: <axniCDnkOnPp2RCj@zenone.zhora.eu>
References: <20261208163248.1658285-1-lee@kernel.org>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208163248.1658285-1-lee@kernel.org>

Hi Lee,

meanwhile...

> Lee Jones (9):
>   i2c: imx-lpi2c: Clear rx_cmd_buf pointer after freeing in
>     lpi2c_imx_dma_xfer()
>   i2c: qcom-geni: Clear dma_buf pointer after releasing DMA buffer

... I pushed these first two patches to i2c/i2c-fixes while we
sort out the reviews elsewhere.

Thanks,
Andi

>   i2c: sh_mobile: Terminate DMA before freeing bounce buffer in
>     sh_mobile_xfer()
>   i2c: stm32f7: Prevent duplicate execution of
>     stm32f7_i2c_dma_callback()
>   i2c: stm32f7: Allocate smbus_buf separately for DMA safety
>   i2c: usbio: Validate full reply length in split-read loop
>   i2c: amd-mp2: Synchronise IRQ completion with command timeout
>   i2c: mlxbf: Reject zero-length SMBus reads to prevent stack overflow
>   i2c: octeon: Guard to_pci_dev() with dev_is_pci() in
>     octeon_i2c_set_clock()
