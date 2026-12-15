Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797294499;
	b=qbU1Mx0Xx0YF65qKxxiYPK6OMlCMWRghmL9ch6HUKDlbn0EF6fV3+o7j1M6A93eFiG4j
	 g4QL8x7u57cDCUpVq0Gp56scPVo4dINIhhsMkX2LivW3idnvpvY8Am3vYZV4V4uW/fifR
	 ZoIaPvxDFrr7c22JGTcdRwZ/0sYKeBlaMZzh6LL3OsH5sGKMhdRFIYZ//LNVF4KDOCsOY
	 Pfqw8/ncdUw1Iq9T+X+62w9393iN6O+aIRazTfV7jM/sOshJ8f4EY0M7ORxAl6Y9xQZLC
	 Z2glHIHeR8KJae3lwY2lICmMNXo6RJT0RgLShxQ+8Y4jsc9uiODIBv/Bu5SFaO+tECw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797294499;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3D0KSY8JwkOvBiRJFdVJpxbGE/zGBp+QplcKrqxSl4s=;
	b=1ol0lXAZEPyqQf+J9si/jIBGOubcU4MP/Iid1PK7POHHZ2Y5tICKp1W+UVD6WLpz5PBe
	 T1rvyqx3RHLlPh8lcuL66OYHP9TNf1riDoFZekEKCkqWk5iwFAZDM703QK3L1xyfxU5L6
	 KchQYtGNUFoLLCrRpotQ0MqyMPZSCoiohxS7T/1zIzTm2C2oCUeDxjRcjtHoT/JWn5L8E
	 62pRP5iR9QWMab+2iAJSZWAhaeBk4W/J/z/YS8OmlRxxQQMjz+juKICcF2UxxbjclxA7M
	 6DBWvHQEGbcyYjWijvWntC1t8Tx4ZaE+7hpdiUKDYmdqXwcMVn5oAFVEqgSEhRlNcSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=okRM+6ni;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE11B606A31D;
	Tue, 15 Dec 2026 00:28:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=okRM+6ni
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C87D71F00936;
	Tue, 15 Dec 2026 00:28:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797294499;
	bh=3D0KSY8JwkOvBiRJFdVJpxbGE/zGBp+QplcKrqxSl4s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=okRM+6ni3Eju53/donvx0rW5btt/6hp6M9k2jX/QGFfXpAFv45OeHd+K6QX0f3mjJ
	 SluCTqn1IhlUsg96DXSuJUlkjIQsmOv+AnN7ZR1khwET/h/u28Z1NOnyUvSx7oSwrd
	 z6AUWKrptNE/zFBgmsyShbTD47jbRdXfB7xy3+pu9hrfopABytVkEdPtz80QKPcC1D
	 wuu67e5EMXovAcCxCTRAQKwVBi252QJx8BGdv4hiMmF5010sIVmvva3MnXO5KK8eHL
	 ZhLJ5VREJtzmNh2iFY0CyTu4OtAcXUY/wlTPwXphpkRylnOUt3PnG2fnshX7UFVGcL
	 9poeaqC4hqLYg==
Date: Tue, 15 Dec 2026 01:28:15 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Qii Wang <qii.wang@mediatek.com>, Oleksij Rempel <o.rempel@pengutronix.de>, 
	linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Fabio Estevam <festevam@gmail.com>, 
	Yao Yuan <yao.yuan@freescale.com>, Wolfram Sang <wsa@kernel.org>, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 4/4] i2c: imx: unmap DMA buffer on transfer timeout
Message-ID: <ayCJZSD93F4W1ud4@zenone.zhora.eu>
References: <20261212004418.25588-1-gianfranco.mariotti94@gmail.com>
 <20261212004418.25588-5-gianfranco.mariotti94@gmail.com>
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
In-Reply-To: <20261212004418.25588-5-gianfranco.mariotti94@gmail.com>

Hi Gianfranco,

On Sat, Dec 12, 2026 at 01:44:16AM +0100, Gianfranco Mariotti wrote:
> When wait_for_completion_timeout() times out in i2c_imx_dma_write() or
> i2c_imx_dma_read(), dmaengine_terminate_sync() cancels the pending
> descriptor without invoking i2c_imx_dma_callback(), leaking the
> dma_map_single() mapping (and any SWIOTLB bounce slot).
> 
> Move dma_unmap_single() out of i2c_imx_dma_callback() into
> i2c_imx_dma_write() and i2c_imx_dma_read() after
> wait_for_completion_timeout() (and after dmaengine_terminate_sync() on
> timeout) so the mapping is always released exactly once.
> 
> Fixes: ce1a78840ff7 ("i2c: imx: add DMA support for freescale i2c driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>

this issue has already been addressed here[*]

Thanks,
Andi

[*] https://patchwork.ozlabs.org/project/linux-i2c/patch/20261208181036.1795541-5-mehmet.fide@gmail.com/
