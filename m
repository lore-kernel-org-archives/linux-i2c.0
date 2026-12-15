Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797309581;
	b=tkYKmpiUSB4XMtWNcEOaScZKch/qh3bacHNFgrbtHrAI6S0fHdk6FaI2A9cJ8z0KCbC5
	 9TOfHLb98VVJ+0PF1ymnBmDZpMEzmXwp7eYRurQ9kGzgxD1Q1QZ5sdYkBfb1rNBGGQogi
	 +0fMyMsuxQ2KfLS+xsx9/Vy1Dhf5/e7R2D/nTli5nIuTRrF5uD6SbS0XRKgsE6oPXywjv
	 5lqksS7npJVnVRtEBLOlVe+G8q83ZFIE7ntFGv4zpZXOx+KoggWM/tdyVH7W26XIstxGT
	 6YN+M2zTdX5sTgvlnrqOIBEZTPwHEpwjI758DD7iUX0fXo9YjFnWhWYetAOFj2oCaag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797309581;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=fQibUNP1lUrTzODMavZGojOraPC+JvT/PtYIL6BqfRs=;
	b=oQtp9GRm25rT1TOU9sJGxdoXk2WY/bLIyhI9PZsR5h7oI1kf+n2ltri86JH2VITnI7QW
	 oqI548pwiR6sb1BTzbGG7npouRVGPcMDj+PpxOtDf8OFcyRlySzjrKECkgt3sIP0H0SrJ
	 11lXwqiK+4N+Q4+8Mynv29kYysqzM3JT2qabaK9BNksBQnlSynk9eQEIyx4akEK8vCdWl
	 rSu8ShIJ8Qo1KjF+kFyUEo3BG+9dPPIOrJlMkHJAtoIU7+/MHaylLkvHLrtzgbJAaZR7N
	 lf5VrAXGmpkY7sTLFBPo3rIjYOT0b/hMmESUemwZl/DXLsvTjAVwLUXbj1u4FezdNRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JN4LdgLy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71BEC606A31D;
	Tue, 15 Dec 2026 04:39:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JN4LdgLy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 239C71F00936;
	Tue, 15 Dec 2026 04:39:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797309581;
	bh=fQibUNP1lUrTzODMavZGojOraPC+JvT/PtYIL6BqfRs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JN4LdgLytNxTn8ydbi+VIq2DNrkNGmYywXwxgXcmT/gYobH0jqcxcJ9ImyJNg64Qp
	 i0cToenjJN7ueRCi1NWDtz2UqFEAbqCA9PMtaBDl2mPKnArhSMFMGWBbZ7xg1VUbZ3
	 ksvWszswuT0sR2MClTXqtHRQ/IYCsbY/4dxt44LxTbCJOKdDWzIM8m+VpYPj9uC3JX
	 9UOs9UfWa5nqCAuX4WnfnNOWmgtliWKXroBbf0nbVnGyEYIAmrMYncJGP4Ptm9yYfB
	 pQn1275S8tbcBQRsNjPGaz6E0K7VwnbM4Of65zWWfJOCoGQSjV1WsISd5BCsybf2ur
	 ab44cb/YKnJng==
Date: Tue, 15 Dec 2026 05:39:37 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jonas Jelonek <jonas@jonasjelonek.de>
Cc: Chris Packham <chris.packham@alliedtelesis.co.nz>, 
	Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-i2c@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 4/5] dt-bindings: i2c: realtek,rtl9301-i2c: add support
 for RTL9330 family
Message-ID: <20261215-hallowed-tactful-basilisk-94d9df@quoll>
References: <20261214103439.870334-1-jonas@jonasjelonek.de>
 <20261214103439.870334-5-jonas@jonasjelonek.de>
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
In-Reply-To: <20261214103439.870334-5-jonas@jonasjelonek.de>

On Mon, Dec 14, 2026 at 10:34:38AM +0000, Jonas Jelonek wrote:
> +            const: realtek,rtl9330-i2c
> +    then:
> +      allOf:
> +        - $ref: /schemas/i2c/i2c-controller.yaml#
> +      properties:
> +        reg:
> +          items:
> +            - description: Offset of this master's MST_CTRL_0 register.
> +              items:
> +                - enum: [0x1004, 0x1008, 0x100c, 0x1010]
> +        clock-frequency:
> +          enum: [50000, 100000, 400000]
> +          default: 100000
> +        realtek,scl: false
> +      patternProperties:
> +        '^i2c@[0-9ab]$': false
> +    else:
> +      patternProperties:
> +        '^i2c@[0-9ab]$':
> +          $ref: /schemas/i2c/i2c-controller.yaml
> +          unevaluatedProperties: false

It seems you are stuffing together completely different devices.

>  
> -    properties:
> -      reg:
> -        description: The SDA line number associated with the I2C bus.
> -        maxItems: 1
> +          properties:
> +            reg:

> +              description: The SDA line number associated with the I2C bus.
> +              maxItems: 1
>  
> -    required:
> -      - reg
> +          required:
> +            - reg
>  
> -allOf:
>    - if:
>        properties:
>          compatible:
> @@ -101,7 +132,7 @@ required:
>    - compatible
>    - reg
>  
> -additionalProperties: false
> +unevaluatedProperties: false
>  
>  examples:
>    - |
> @@ -117,3 +148,23 @@ examples:
>          #size-cells = <0>;
>        };
>      };
> +  - |
> +    syscon@2000000 {
> +      compatible = "syscon", "simple-mfd";

This is not allowed and testing your DTS would tell you.

Best regards,
Krzysztof

