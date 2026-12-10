Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942400;
	b=TRfZDmp2ZMrI8WA5SHxe/EHRT8HO1x4HcINfMOzyHk8WfoQ7LesLqkQOKuKpChmJa0D5
	 uSOS9jbcnLjncRsi8vrElU1sbiTb2hKMMA/KMEFq6rv7ANwrjMjqsZ2FpmN6Nzi1BRgm3
	 LMk5fpBegfGhJCIIdrwk+tcw3c9maGW8eU0sqfxBHKHto1OsKnQkiyioHPbiFJpF/poCM
	 w9D4tKn8GCVp2z5LtdOELTzJpA3iFoE7AedPBS3mwYP+EgPU4RUzs8GjNu8k8LGc2m7Np
	 59VjGJ3ZC8ubbcDDKmORKQ/Hth0T28TiMWvOVIXjDH+A7d7RJLvRwU6kbEFB9Psp6hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942400;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=yDHOgJS77zdw3YxkRvTBTF0lRGHzcRN1MsKkbXUV2Ro=;
	b=lkuUdbaq0nqfsoyobph/eSFwqDzuEqdZTRhFyoxMHjg3QujFcmPZ53LXFPzs1VM5d102
	 KXxLxH0vSFZ5aAtolpiUzIQbf4SsHYYo5npbWBc5JBWUrvtfOIkW3UVE0Oks6FZqNHr9F
	 GGIuVZKDCE59Og7fjiF8I/d9vAr23/Kd0RpOXUgrbFF9Wjoe9CYEkI7wCc4tVE1hBCijm
	 EHaFgof7wWSjvTaDbeYACDgAkyamI7M5B2FJYLn/XzNjgdo1+wGaOkyz0nSdxwLMP+KIS
	 AVv2wyDjFjFdQ7vFY+rTZ4J9qjmUSMsybb1xcgxLqOLAUEH9G8hyjGv6IOToHvQleRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=Bbw53RM6;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80970606A327
	for <linux-i2c@vger.kernel.org>; Thu, 10 Dec 2026 22:39:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80970606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=Bbw53RM6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=yDHO
	gJS77zdw3YxkRvTBTF0lRGHzcRN1MsKkbXUV2Ro=; b=Bbw53RM6a+2/ITHGLFsx
	fdgyMkXCCuhUPP1xd9NO7pXi+oH5b8Cdi9T57zkxAmi88FNnZoUtRlGSSqshKOOd
	HKgito6h5FOATRE7xK22pyOrCuj90CrwwfT7fcMIfhJ2Qb+bBDmJYGH1nW9xxZuT
	q9b+gHYNfIMDQ5a6dOHV1SJV86fSbj6afGmRkWj7cP8l5WAASf2sSqAJeY+wBT3+
	utN1zqR0S4pGuaYw7l5ZvennBC//GUaU8Yu7Qi+79SXbmuIqSVx/2YWatqw8l4tM
	O2cz0lyQ7OnMKLaF8IXVc1mI+9ajmAN4hzEC2w9ZNfZEMdx4vP5ue33sMijAWRnT
	Ig==
Received: (qmail 940739 invoked from network); 10 Dec 2026 23:39:57 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 10 Dec 2026 23:39:57 +0100
X-UD-Smtp-Session: l3s3148p1@OnY8QU9igIQujnuq
Date: Thu, 10 Dec 2026 23:39:56 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Frank.Li@oss.nxp.com
Cc: Oleksij Rempel <o.rempel@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Andi Shyti <andi.shyti@kernel.org>, Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	"open list:FREESCALE IMX I2C DRIVER" <linux-i2c@vger.kernel.org>,
	"open list:ARM/FREESCALE IMX / MXC / LAYERSCAPE ARM ARCHIT..." <imx@lists.linux.dev>,
	"moderated list:ARM/FREESCALE IMX / MXC / LAYERSCAPE ARM ARCHIT..." <linux-arm-kernel@lists.infradead.org>,
	"open list:RENESAS R-CAR I2C DRIVERS" <linux-renesas-soc@vger.kernel.org>,
	"open list:DMA BUFFER SHARING FRAMEWORK:Keyword:bdma_(?:buf|fence|resv)b" <linux-media@vger.kernel.org>,
	"open list:DMA BUFFER SHARING FRAMEWORK:Keyword:bdma_(?:buf|fence|resv)b" <dri-devel@lists.freedesktop.org>,
	"moderated list:DMA BUFFER SHARING FRAMEWORK:Keyword:bdma_(?:buf|fence|resv)b" <linaro-mm-sig@lists.linaro.org>
Subject: Re: [PATCH v2 1/1] i2c: use dmaengine_get_dma_device() instead of
 chan->device->dev
Message-ID: <axsqPDbGlw7tpjQE@shikoro>
References: <20261210033236.569603-1-Frank.Li@oss.nxp.com>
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
In-Reply-To: <20261210033236.569603-1-Frank.Li@oss.nxp.com>

On Wed, Dec 09, 2026 at 10:32:34PM -0500, Frank.Li@oss.nxp.com wrote:
> From: Frank Li <Frank.Li@nxp.com>
> 
> Replace direct dma_chan::device::dev access with the proper
> dmaengine_get_dma_device() for consumer API.
> 
> chan->device->dev is not always the device used for DMA mapping.  Some DMA
> engines support per-channel IOMMU mappings, so different channels may use
> different DMA devices.  dmaengine_get_dma_device() returns the correct
> device for each channel.
> 
> This also prepares for making the DMA engine provider data structures
> private.  DMA consumers should not access DMA engine internals directly.
> 
> Signed-off-by: Frank Li <Frank.Li@nxp.com>
> ---
> change in v2
> - update i2c-imx

This is not helpful information. But the code looks okay.

> - use dma_dev var for i2c-rcar.c (Wolfram) and i2c-sh_mobile.c

But this is and the new code looks much better.

Applied to my for-andi branch, thanks!

