Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848018;
	b=GDDYzB439DhmKyvfAus3TsZRmlrkFBhisgjnZHualml1whpuJutDECWn55BF+0Y2uVyI
	 9uBTHT/LReVMpbCK1/wKQBCp5PkMd+SgAy9VmSdXk2wJOQBn08wtSpVZSxIPB0rZsmwmC
	 gfNSRVeS085TF8i0yjc93aSpziK1EMWdWJIM26KoHOiHY0HIHJlAOTuoXS77iPkO+Rh0w
	 gQixnjDtY2+i0Pj7kUglHHKZMTmT5VMHbFvhqf52g30y1+XimUNvf9rz0l8CQIbZJiHOb
	 fQTTdwJ9IVtLb+y27cHO+/jnAy86nSZimFGSZX6nq25DqHAhMZdY1z4EF1p4gchE5/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848018;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+EFGxkMWCNwRBLYt4PRuP55eWfS0gEQ5OwrOGaLPTZo=;
	b=ucfZCKVVxHgsmXPSA+SpQbFap+7JEf/gDZN5cBJQSQ31V8AV70LbCADex7ybo50yLgPQ
	 xgwRCYvkZtHM/OukPw7QFj/yPSttRt82CvhHIJRnWrUGFUv7wf9qQ75AYO8ovhV1U5y7p
	 YjGJXGpNvlcxh3eTW/Fgdh6Hn1C1ryBZWE23rBV2lwlPQkciUK5QSTE1I62nsKsJGpFFt
	 gXGhkiH14e1ar18T/xJ0/Scr7/WSanZ4udVWhwObugphmV3bzb2SwbEvzGMr9M3ORdjyx
	 I/FO0e3uRwTwKSOdgiOXmJTCHURTX3rz6JNNHj0gw1/4w0LWm9kNMvfDc98QYr964KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SF42nN+Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C53D2606A31A;
	Mon, 21 Dec 2026 10:13:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SF42nN+Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1D211F000DA;
	Mon, 21 Dec 2026 10:13:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797848018;
	bh=+EFGxkMWCNwRBLYt4PRuP55eWfS0gEQ5OwrOGaLPTZo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SF42nN+QzSM4OKHcgd8oJSRdfiI9YvXVsZVT1/YUBiNMQePqcJNJYcXHZWG68aWtN
	 sN0dbL236ftfOzXAIChjdTdcCUNUmK1Rjolbif+6R9xF3Gx5LhI831i7BDQBWCIr46
	 F2MBR+3dVMWyKr+DXn8UfWNYHruIhbWgLeavumbau++qIkbSS7QsxO9WV+lSgiYiqv
	 1/ZU0RIQY4PSdD+3HRQpHMn0pPfxzfDEFQxxP0fyB5W0wVAL7lU0NIuDTwl+8S4Xwb
	 awE0/2d4WRrgHpuX+c9rZhhy5yTaM6EZ2AcKWmhz/PHCgdmqhA+Y3ZUKjfY2/b+Wi3
	 iWVN5KDcOsiUQ==
Date: Mon, 21 Dec 2026 11:13:35 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jonas Jelonek <jonas@jonasjelonek.de>
Cc: Chris Packham <chris.packham@alliedtelesis.co.nz>, 
	Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-i2c@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 5/6] dt-bindings: i2c: add support for Realtek RTL9330
 family
Message-ID: <20261221-swan-of-inspiring-karma-5feaa7@quoll>
References: <20261220232305.2548219-1-jonas@jonasjelonek.de>
 <20261220232305.2548219-6-jonas@jonasjelonek.de>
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
In-Reply-To: <20261220232305.2548219-6-jonas@jonasjelonek.de>

On Sun, Dec 20, 2026 at 11:23:04PM +0000, Jonas Jelonek wrote:
> +properties:
> +  compatible:
> +    oneOf:
> +      - items:
> +          - enum:
> +              - realtek,rtl9332-i2c
> +              - realtek,rtl9335-i2c
> +          - const: realtek,rtl9330-i2c
> +      - const: realtek,rtl9330-i2c
> +
> +  reg:
> +    description:
> +      The four ranges must describe the control registers, memory-address
> +      register and data buffer of the same hardware master.
> +    items:
> +      - description: MST_CTRL_0 register.
> +        $ref: '#/$defs/register-resource'
> +      - description: MST_CTRL_1 register.
> +        $ref: '#/$defs/register-resource'
> +      - description: Master memory-address register.
> +        $ref: '#/$defs/register-resource'
> +      - description: Master data buffer.
> +        $ref: '#/$defs/data-resource'

Individual registers are not an address space. If you pick up pieces of
an address space, it means it is not a separate device.

Also, none of the definitions are actually useful here. Do not
complicate simple schema.

Best regards,
Krzysztof

