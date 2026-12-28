Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798470345;
	b=n1t0GYUTQBVRQpxBTAtBVZdMaTRiKEuMb0Xa+uhtSb1/rufqTbVtvZBQAwQAAVIVBkHr
	 1YfxrTmq7s5WPuhJFcwvtuNe6HB/ronx0ByIvmHVNJChCpDJzQsnBMYj/OildzaJk4OeG
	 nOxcdcbCqKYeeDvYV33zsDPpAopaiqMLahuPA4yPrChWzpADXlxDxYalkd7T6xkRdQ6Ie
	 BOgzVGkbo7Te/bHxKxil1xJZ/4WSv2zfpeC4SwRnGYyR37lMA8HQyXi8s6otrt/2fqdbD
	 UNfBERDdGA8g2rvuZlMKeUGCo47kh7v1vflWNbXofU/i2PVxxMPQnpzJZtKv/erE7cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798470345;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=OYs4hn1k3eCt1EJgsnFHwfBGI2frrKT2YlRWfmonhPU=;
	b=toLmZiS31sMmdOF1JetoXtsNUAjLLpKo1SVL+V+dfnQPQG8P5MXPu/FtlnmUQ+LO5TAk
	 I5dIytbSTxDmwMvMBAUXH/XUsAwH1g7OJ3lBd7oHUXlYfXzZxqQJa9EUHqlAWWYjJMGP+
	 iSblafVwRLIEKhh224K7wyaP4jHak6eKnbgqzrDr00SH+iKP+7f9bNGMNam42b4snOHLf
	 4nWC+eeEC3qBtVLhRXXf7GwyNbqnQFjdXnG+KYfnB8FGF2DUaDpud+vtp0HY5YHkDtCzL
	 seBirFZCkolvbQefRLcbMnM5RZ18Cdzk8lLYOCKRlvioPgb+kTFuKD8KAvjYhSLUI/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FWixOVbD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75352606A68A;
	Mon, 28 Dec 2026 15:05:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FWixOVbD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E76821F000DB;
	Mon, 28 Dec 2026 15:05:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798470345;
	bh=OYs4hn1k3eCt1EJgsnFHwfBGI2frrKT2YlRWfmonhPU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FWixOVbD5wDtOo2WfMT3z9ZtOF+wohUuNBxhL1+NNEerSdlL01qehYVc68FDX+MuN
	 4SB0iEzuROi9chAGKRVKl4kW956Kj6zc2c8NJlkR9dkKgpmoxNVuIikK/JClXtSqHZ
	 prJd+1FrNAVeJ+V9Ulie1473D+4MJIgTJl0ECPECHmPA0Uj6qk8SeIquSgle5h01gr
	 bFQMLoYIN2xCw6hRtr7SIsmUFpOcx3m7LmlIHDpwjkpA9E+o+C7tR0K+qiJ66v1R+G
	 lXNc1cmpxei9i1RBkXMtCdHNmYV9jkLMsopDSn1kILGAz4Q/GUqQa5TaRDLhRFIXX1
	 TCLjl8GB7qj1g==
Date: Mon, 28 Dec 2026 09:05:43 -0600
From: Rob Herring <robh@kernel.org>
To: Jonas Jelonek <jonas@jonasjelonek.de>
Cc: Chris Packham <chris.packham@alliedtelesis.co.nz>,
	Andi Shyti <andi.shyti@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 8/9] dt-bindings: i2c: add support for Realtek RTL9330
 family
Message-ID: <20261228150543.GA4182474-robh@kernel.org>
References: <20261225222611.470496-1-jonas@jonasjelonek.de>
 <20261225222611.470496-9-jonas@jonasjelonek.de>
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
In-Reply-To: <20261225222611.470496-9-jonas@jonasjelonek.de>

On Fri, Dec 25, 2026 at 10:26:10PM +0000, Jonas Jelonek wrote:
> The RTL9330 I2C engine contains four independent controllers with dedicated
> SCL/SDA pairs. Their control registers and data buffers are interleaved
> within one register block, rather than forming four private register
> regions.
> 
> Describe the engine as one device with a single switch-core-relative
> register resource and bus children identifying hardware controllers 0-3.
> Each bus contains its clients and frequency setting. Use a separate
> binding to describe this topology without changing existing Realtek
> bindings.
> 
> Add RTL9332 and RTL9335 compatibles with an RTL9330 fallback and document
> the supported 50, 100 and 400 kHz bus frequencies.
> 
> Signed-off-by: Jonas Jelonek <jonas@jonasjelonek.de>
> ---
>  .../bindings/i2c/realtek,rtl9330-i2c.yaml     | 99 +++++++++++++++++++
>  MAINTAINERS                                   |  1 +
>  2 files changed, 100 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/i2c/realtek,rtl9330-i2c.yaml
> 
> diff --git a/Documentation/devicetree/bindings/i2c/realtek,rtl9330-i2c.yaml b/Documentation/devicetree/bindings/i2c/realtek,rtl9330-i2c.yaml
> new file mode 100644
> index 000000000000..9f874de7e07f
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/i2c/realtek,rtl9330-i2c.yaml
> @@ -0,0 +1,99 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/i2c/realtek,rtl9330-i2c.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Realtek RTL9330 I2C Engine
> +
> +maintainers:
> +  - Jonas Jelonek <jonas@jonasjelonek.de>
> +
> +description: |
> +  The RTL9330 I2C engine contains four independent controllers, each with
> +  a dedicated SCL/SDA pair. Each bus subnode identifies one controller and
> +  contains the clients connected to that bus.
> +
> +  The engine is a child of the switch-core system controller.
> +  Register addresses are relative to the switch-core register
> +  block. The parent uses one address cell and one size cell.

What's going on with the line wrapping here? Wrap lines at 80 chars.

With that fixed,

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
