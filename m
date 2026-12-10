Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894415;
	b=eESdpwUiqu7Y3vuLn3lY+MvwXRSUu4to5I0yg4HX0BL4j7bkEk/KO/PFB1NZsSHyroQg
	 dyTX9hvnrOwUtGaJOXSZNaGhsHWR6Hefv6LbOZjojKuujQbsnKGJnArWIcUmPl86a3OwM
	 UTqZuaA+fNyCGrVlcJwUd2cs8zUquKwQQTv/L5/MkVWJovMH8CL3Ld21KMuPJO5jYnRDW
	 BfB8StCVxfVCTR1JB9ne7GzSnKOZhRlgQR2XmcvQEilUxjLZkyU8h4r3ombB1LABX/9gw
	 91jN4HswsYc9pqIqPVK9OAaiNkKOWZq7PGehmfuRxjBn2j0TdW4//FjNnCnMaH1B73g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894415;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=f/62hoKqzP2jl01REr4dPwS0vqxMOfJW8yvMw0upUIA=;
	b=mf+7bx1IQPzNY0RUv2BEueMqrqR6EfVC5t+g5Vt5RSr4xksaei0ocGLP3EhnHfqTTofi
	 RPwPxgjLmRjNx3j2NDqEV07jzFyGvtpD0Jprjex7vee88P11ndLxQU0qznVVJ26iz/rgv
	 L+Wa9L3hSPQovVkyMgaC3mvxF+u/USSF1ugbD+LQtbFzdwDGI6ogSIzn56wq9CuMRC0NZ
	 tBFQL/3U28mVI+nG8kmUhL0F29JRcHCFtx8/YTf9ug1UXbWJ6DIY9lm3fWM/H2hZD9v/X
	 AxCeMqbvtCGr6cpgVGVctWDq+TtPk/Qygiy7HqZNTTtqF9doVFkDlIGoqSUK6HRq1ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FGnhq2Nw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81B01606A323;
	Thu, 10 Dec 2026 09:20:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FGnhq2Nw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99A0D1F0092B;
	Thu, 10 Dec 2026 09:20:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796894415;
	bh=f/62hoKqzP2jl01REr4dPwS0vqxMOfJW8yvMw0upUIA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FGnhq2NwDOJayd0twTf8dIsjR4T8uVVd2Qu7KAhsXWuAJKxDhQDu4fqrnT0lp84Rf
	 00inP6m7bYFyY+2V0D1Uedhg4EaleNya9x1pbySVkqWopqk/0ZGyLUHJJ73FtaOYrJ
	 cHW3kk3bl32Nw8DrUCicl4XVYJaU76UaUY4b11Wn5/xwXoB+IrDgmuydv6/fQOkLeZ
	 nZ7tixn71leUzCaJwBuainoHJVLWtCBpDEtYZv+mhG62brNPoJffmj6rXf7Lpw5Sxx
	 Yh2NChTvLfh3Nbzo9sB4VGzUpXflhirwstK4My6CIyTl2NddXttYeFJD2FebwnTfFm
	 z3aSvU2xdNGgg==
Date: Thu, 10 Dec 2026 09:20:01 +0000
From: Lee Jones <lee@kernel.org>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Sumit Semwal <sumit.semwal@linaro.org>,
	Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>, linux-media@vger.kernel.org,
	dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org,
	linux-kernel@vger.kernel.org,
	=?iso-8859-1?Q?Cl=E9ment?= Le Goffic <clement.legoffic@foss.st.com>,
	Niklas =?iso-8859-1?Q?S=F6derlund?= <niklas.soderlund+renesas@ragnatech.se>,
	Akash Asthana <akashast@codeaurora.org>,
	Alain Volmat <alain.volmat@foss.st.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Antti Laakso <antti.laakso@linux.intel.com>,
	Asmaa Mnebhi <asmaa@nvidia.com>,
	Bakulchandra Shah <Nehal-bakulchandra.shah@amd.com>,
	Carlos Munoz <carlos@kenati.com>, Carlos Song <carlos.song@nxp.com>,
	Cedric Madianga <cedric.madianga@gmail.com>,
	Dong Aisheng <aisheng.dong@nxp.com>,
	Elie Morisse <syniurge@gmail.com>,
	Enrico Zanda <e.zanda1@gmail.com>,
	Fabio Estevam <festevam@gmail.com>, Frank Li <Frank.Li@nxp.com>,
	Gao Pan <pandy.gao@nxp.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Hans de Goede <hansg@kernel.org>, imx@lists.linux.dev,
	Israel Cepeda <israel.a.cepeda.lopez@intel.com>,
	Johan Hovold <johan@kernel.org>,
	Khalil Blaiech <kblaiech@nvidia.com>,
	linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
	linux-i2c@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>,
	Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Pierre-Yves MORDRET <pierre-yves.mordret@foss.st.com>,
	Piyush Malgujar <pmalgujar@marvell.com>,
	Robert Richter <rric@kernel.org>,
	Roja Rani Yarubandi <rojay@codeaurora.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Shyam Sundar S K <shyam-sundar.s-k@amd.com>,
	Siemens Networks <michael.lawnick.ext@nsn.com>,
	Suneel Garapati <sgarapati@marvell.com>,
	Vadim Pasternak <vadimp@mellanox.com>,
	Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>
Subject: Re: [PATCH v2 0/9] i2c: Fix 9 critical and high bugs across I2C bus
 drivers
Message-ID: <20261210092001.GY12361@kernel.org>
References: <20261208163248.1658285-1-lee@kernel.org>
 <axniCDnkOnPp2RCj@zenone.zhora.eu>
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
In-Reply-To: <axniCDnkOnPp2RCj@zenone.zhora.eu>

On Thu, 10 Dec 2026, Andi Shyti wrote:

> Hi Lee,
> 
> meanwhile...
> 
> > Lee Jones (9):
> >   i2c: imx-lpi2c: Clear rx_cmd_buf pointer after freeing in
> >     lpi2c_imx_dma_xfer()
> >   i2c: qcom-geni: Clear dma_buf pointer after releasing DMA buffer
> 
> ... I pushed these first two patches to i2c/i2c-fixes while we
> sort out the reviews elsewhere.

Thank you Andi.

-- 
Lee Jones
