Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831356;
	b=Xlf8U8t5KqWmkeQ0bx2g8zHMiaj+WzMWINxEctQa85p9G8EEu5gGwY3CMEYX9GX75P+O
	 qryuBmase2EkwFlTT0A/uAWxCT19cscPUi6oF4TUILbHhOetx37V2UHmfcNSRjStKQBFw
	 daPjHHUOMwlShJ0udBlDKH4zL0mJQkJE57mqXr6a4pX0wkza/FsLsX7lFqy3Bm2Rlxyy/
	 snsgHICgBrJJFWAy4eOLoVl4Y2irLSG7ogSCd3mi2F5ySDkWF/BThm+TzEQFTpW/X7AJy
	 056gXjWFSkkLo9Sdp5BTjmFvENBeOZARcLU4N+fL0PBZ8HP5ZzDcTO/BeTQof6TVcqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831356;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Yt8WfAVukAlhEIFwTORkCIhcLckjsTtEIwfihD27Dh4=;
	b=x/dqsPSowZshtDEzQQMgoegE9Tkqd0yO00adh3Xgcgue5n5d6w94ikZpbUNx8ov/iv5X
	 sDhnQHNNs+b+Lg2KCxc2o6eY9ShZQF76T6OI1/i42IDiwkU0AnwAEIxGC5C/Hk424SpTt
	 TLZ+ysLK5BD6a7iw71craNhFjcov2EaO4aNvwtZDZyyNLTvLNAUIqd9r8fFo9Mqzhgzst
	 cj9M9e3nFMe9Py5pc2Kd19tWHgDSlU/2lws7kQU9TCyIB1uUEHc/92FySgyjzUTK+XwgZ
	 URdehT9ccm5MkaQpRw8uK4xenBOm3GrDP3CTYoSzNPZtxsu2+1JWHz/CgXanh+mwoZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AfVfnoEl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E666606A31D;
	Wed,  9 Dec 2026 15:49:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AfVfnoEl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8ABB91F00936;
	Wed,  9 Dec 2026 15:49:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796831355;
	bh=Yt8WfAVukAlhEIFwTORkCIhcLckjsTtEIwfihD27Dh4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AfVfnoElbcho1SN1IePv2+z+yNhdC/S5fcdL48F1cKZZlgjyjo2EKdrnIT9jYebAU
	 DEnrz5VyidKUlnb2mnHDah+Nyd7P9RtU/4M76lGZL54K+7NOnlSp+eQlUNR2QrcB7h
	 nD142X+PvK+a2sgrkpHcG2xppQWjfNJlbNyV4wyp/ChqXBUhvBTPODr5kfDUvm/rm0
	 c6n/AMqmaE3BxwdAbC7h+eElp4sXuDOkT3EAJK5UlbYR4JPxv2rQlYCvaYqhGTqnHx
	 FmvcyvaGPzQ+94lWyikexFb9DjXHtqV4rkz5W7vdYQt/oIE3k98LW7Ow5NhSkwLe8y
	 PunRIdzsyrniA==
Date: Wed, 9 Dec 2026 09:49:13 -0600
From: Rob Herring <robh@kernel.org>
To: Swark Yang <syang@axiado.com>
Cc: Michal Simek <michal.simek@amd.com>, Andi Shyti <andi.shyti@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-kernel@lists.infradead.org, linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	openbmc@lists.ozlabs.org, Conor Dooley <conor.dooley@microchip.com>
Subject: Re: [PATCH v4 1/2] dt-bindings: i2c: cadence: Add Axiado AX3000
Message-ID: <20261209154913.GA2774510-robh@kernel.org>
References: <20261208-axiado-ax3000-cadence-i2c-support-v4-0-88e9e6f020f3@axiado.com>
 <20261208-axiado-ax3000-cadence-i2c-support-v4-1-88e9e6f020f3@axiado.com>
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
In-Reply-To: <20261208-axiado-ax3000-cadence-i2c-support-v4-1-88e9e6f020f3@axiado.com>

On Tue, Dec 08, 2026 at 09:57:57PM -0800, Swark Yang wrote:
> The Axiado AX3000 SoC integrates the Cadence I2C controller.
> Add a specific compatible string "axiado,ax3000-i2c" to support
> its hardware features, including SMBus Quick command capability.
> 
> Acked-by: Conor Dooley <conor.dooley@microchip.com>
> Signed-off-by: Swark Yang <syang@axiado.com>
> ---
>  Documentation/devicetree/bindings/i2c/cdns,i2c-r1p10.yaml | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/i2c/cdns,i2c-r1p10.yaml b/Documentation/devicetree/bindings/i2c/cdns,i2c-r1p10.yaml
> index 4dc69d54f75d..a850b9e3e2cf 100644
> --- a/Documentation/devicetree/bindings/i2c/cdns,i2c-r1p10.yaml
> +++ b/Documentation/devicetree/bindings/i2c/cdns,i2c-r1p10.yaml
> @@ -18,6 +18,9 @@ properties:
>        - enum:
>            - cdns,i2c-r1p10 # cadence i2c controller version 1.0
>            - cdns,i2c-r1p14 # cadence i2c controller version 1.4
> +      - items:
> +          - const: axiado,ax3000-i2c
> +          - const: cdns,i2c-r1p14

Combine this with...

>        - items:
>            - const: axiado,ax3005-i2c

this. IOW, use an enum with both compatibles here.

>            - const: cdns,i2c-r1p14
> 
> -- 
> 2.34.1
> 
> 
