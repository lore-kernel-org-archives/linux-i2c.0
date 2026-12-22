Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797927646;
	b=srZF7YIZoX6j5APnRug2j7myishv9OFQytcomcG/BMl4ZtErhBs2EQSrzwZ21N/6DtNB
	 WcF9jEnxxczHd5iKwr/TAtsH7EuG7C6++N0jvcquo42b2tx94L+HMqICqaiU36Ux+uRTN
	 NnZrpKPzj8Vp/+G0g3fb59wsmczn9Np8o22IfPYYeQ/M3O97zAzFtdwVbZYoo0r2iNz2O
	 1AM6qPNwYzkaOia3NQKAxm3yu7BnPraaXVx2JiE2owjNpVcwAfblrPhFZRveiPpFlvgnb
	 NTIG8IDXvYZA2LgZwf+2CUX7LQVhBfQzvld4mUnsjU7IKsX+AAQdEZfLZl51ED98h+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927646;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=yTploWUvTxVuQsnuwBd8rszUczvmGDIph37xjY3B9C0=;
	b=hvQL+EfsdHm8UXUDZirbjVsfN0Dq9HhNHgIXR3e1sQZLilc+mdrS8gRBH9cgE/rT1Szh
	 oI5SrGNATfxuZSFjarjzoMkbTJUiBx4VX66SvT8r+R6fx9LS3itxD68bKzkrkOOo4pMSN
	 tAcNLH4m8Wm+2TcHVxsynLs0RPNgOsmTJcn6aImjY70TSfJfgqROIHOHTjtZKUK7SEKtr
	 1HZBD4YMDL9oR3331ge+sfs85QK6POB9zixAcayfRUh1jPTVGnQLik36CSiukMytKebZT
	 8firzs3QZ6nDf4cjgl5BGtIqgok2dpm2qD4s1ZaZyW3WIZEAzyldCPXfJG3Pb8eMStg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AzNc9yPS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BE95606A31A;
	Tue, 22 Dec 2026 08:20:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AzNc9yPS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C9921F000D9;
	Tue, 22 Dec 2026 08:20:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797927646;
	bh=yTploWUvTxVuQsnuwBd8rszUczvmGDIph37xjY3B9C0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AzNc9yPSdkYrub7Yp1wTJhk2mlP5J49PU1BWElFtNYxUza1giRgCWieZyP8SFuswy
	 nUISGUXRwzya50N6+7cZgQI52WUD6tYGB59J+SFudIvrxOroZn9QSAcM2vqtp0UV4I
	 Zb9IXfwKjz6Se6SCzZnEDpGcZu9nK5ps0Yb+11IO/5mvDC1+GspwiOH+YKfOUqLaTQ
	 SoZkNj8Z1PFayqsXkSBADcH2nPuUDWyMXHwcChm2mz40nWwFXtkwVVpNMN+zHU6w7Q
	 3zC1YZdoaf+3Gfa7vd3S40ooT5koCO9J+BzgALSYDViUlpnJs7IyRu2g+0f+ew1ViK
	 eMU3kga63OyqA==
Date: Tue, 22 Dec 2026 09:20:43 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aniket Limaye <a-limaye@ti.com>
Cc: Philipp Zabel <p.zabel@pengutronix.de>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, gehariprasath@ti.com, andriy.shevchenko@linux.intel.com, 
	lianfeng.ouyang@starfivetech.com, s-jain1@ti.com, linux-i2c@vger.kernel.org, u-kumar1@ti.com, 
	broonie@kernel.org, devicetree@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	linux-kernel@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, 
	Andi Shyti <andi.shyti@kernel.org>
Subject: Re: [PATCH v6 1/5] dt-bindings: i2c: Add Synopsys DWC_i2c controller
Message-ID: <20261222-granite-marten-of-merriment-cc7fec@quoll>
References: <20261218-tda54-upstream-i2c-v6-0-3d9453e0ba9c@ti.com>
 <20261218-tda54-upstream-i2c-v6-1-3d9453e0ba9c@ti.com>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261218-tda54-upstream-i2c-v6-1-3d9453e0ba9c@ti.com>


On Fri, 18 Dec 2026 18:22:44 +0530, Aniket Limaye wrote:
> Add documentation for the Synopsys Advanced I2C (DWC_i2c) controller, as
> found on the TI TDA54 SoC.
> 
> The block needs SoC integration, e.g. the FIFO depths are not
> discoverable from the IP. Require a SoC-specific compatible followed by
> "snps,dwc-adv-i2c" as a generic fallback. The driver matches against the
> generic fallback for IP specified default minimal configurations.
> 
> Signed-off-by: Aniket Limaye <a-limaye@ti.com>
> 
> ---
> Dependencies:
> - This patch depends on dt-schema commit d1fbcafd6716
>   ("schemas: i2c: Document i2c-sda-hold-time-ns") [0] for newly added
>   "i2c-sda-hold-time-ns" property, without which dt_binding_check will
>   fail for Unevaluated properties.
> - [0]: https://github.com/devicetree-org/dt-schema/commit/d1fbcafd67168c1f736d81f335a05e18183148c3
> 
> Changes in v6:
> - Add "snps,dwc-adv-i2c" as a fallback compatible after the SoC-specific
> [...]

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




