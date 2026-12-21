Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797867585;
	b=d1eOOtHyrrjcYBNxLoJupmYx1MKSXUvY3zpAOQD2EsO/DSHX1SN7zKgw/QAYTeVdlnpu
	 pj2YXd3DWQ2PdZc6oMPk1wJ4icUt8pQ5qWu9L4A9QOMJduNBRthaIj9vUbKbpaqtuJDwp
	 Nnlq9UseOMtuZxMWPW3tXXU17rRFFIDDuQop62g4tNi36U3PjRfkvvj8P5IYd5J/9WDYR
	 Z3HrAONIrLiDAa64GfVLddzlvEuVswl+ZHtJ9jp2oK8NDs92/9/w2dzVRDYsFtrT0gtFh
	 92D7sMdhG8P80M/HqGrAh2FSFSeKG1RfVNaB939RKUPYrn6SlOVTF38gPoAimIE3LOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797867585;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Oij83Scaav4aq7zfGqqiGc26dR3Gn92YmCe/r3tuRfM=;
	b=mKipTNA+mprqSjGuBlwCLeuk+QTKhNT+9c/lX2FVrzHv2Oc7N2AMM7OBppP052HdoOBh
	 S6FaAK2gfik6KYB/z79yiYN5ER4vphPGo7hNZt3xKDT41ZOSER3Kf3/pseV0w9HG8/eLb
	 Uqn72JIksFcaZlasp/mXEC03n0z/dt5ZizPRJIUqpptjauos/qFMjEEtWwyi3N86dWoOs
	 XoTVUIlV+e5cegAoExxGjHSbaAJs45aFk27YWcEllFuGzmKx7vZTik7Obxwc5jT6uriZ0
	 3HMQ9D7X+aUs2TQvwxWL17HUcAexOwFRcLjSTTuxUQYy5iu2xdO3zcbjk79JOoSqwuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TcbkSux8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7996606A31A;
	Mon, 21 Dec 2026 15:39:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TcbkSux8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8A961F000E8;
	Mon, 21 Dec 2026 15:39:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797867585;
	bh=Oij83Scaav4aq7zfGqqiGc26dR3Gn92YmCe/r3tuRfM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=TcbkSux8vVbgwcKa6x+znYSZ2teQKNTcYbeI6ij2NO7F5yKFXaOMs6rqSH0fjsxjI
	 tx8HhF/Wh852o1LIsk61vsYYcGE6hcA35xj5aVNOmgCwXWrKi7ccRfieoGTBU7XHP4
	 Hnl+jCQviYaPveNsbT6JRxGH1cFg+3qxHHVIxL9mFT5wNqTs3KSfkPfTKZXQkg99qt
	 9H3BSVeL4k5OEv/UpuuU//Tmt+Jx8Ez0oDMMQ7aIcGVjbeU3DT0ZicT9/qFuxD7sze
	 4wsLx8773pDWyitM7YlXdMFDmO1pw/eH/xzQYOMN7T2IbSigqPktMzJq+syFaNG8nM
	 tOK4H2sl8OmVg==
Message-ID: <b1aa99ea-9f6c-40a2-bdea-b841c3976567@kernel.org>
Date: Mon, 21 Dec 2026 16:39:40 +0100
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
Subject: Re: [PATCH v2 5/6] dt-bindings: i2c: add support for Realtek RTL9330
 family
To: Jonas Jelonek <jonas@jonasjelonek.de>
Cc: Chris Packham <chris.packham@alliedtelesis.co.nz>,
 Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-i2c@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261220232305.2548219-1-jonas@jonasjelonek.de>
 <20261220232305.2548219-6-jonas@jonasjelonek.de>
 <20261221-swan-of-inspiring-karma-5feaa7@quoll>
 <200b1ac7-4f83-4b47-ba72-69cb586a1f3a@jonasjelonek.de>
From: Krzysztof Kozlowski <krzk@kernel.org>
Content-Language: en-US
Autocrypt: addr=krzk@kernel.org; keydata=
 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
In-Reply-To: <200b1ac7-4f83-4b47-ba72-69cb586a1f3a@jonasjelonek.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 21/12/2026 13:23, Jonas Jelonek wrote:
> Hi Krzysztof,
> 
> On 21.12.26 11:13, Krzysztof Kozlowski wrote:
>> On Sun, Dec 20, 2026 at 11:23:04PM +0000, Jonas Jelonek wrote:
>>> +properties:
>>> +  compatible:
>>> +    oneOf:
>>> +      - items:
>>> +          - enum:
>>> +              - realtek,rtl9332-i2c
>>> +              - realtek,rtl9335-i2c
>>> +          - const: realtek,rtl9330-i2c
>>> +      - const: realtek,rtl9330-i2c
>>> +
>>> +  reg:
>>> +    description:
>>> +      The four ranges must describe the control registers, memory-address
>>> +      register and data buffer of the same hardware master.
>>> +    items:
>>> +      - description: MST_CTRL_0 register.
>>> +        $ref: '#/$defs/register-resource'
>>> +      - description: MST_CTRL_1 register.
>>> +        $ref: '#/$defs/register-resource'
>>> +      - description: Master memory-address register.
>>> +        $ref: '#/$defs/register-resource'
>>> +      - description: Master data buffer.
>>> +        $ref: '#/$defs/data-resource'
>> Individual registers are not an address space. If you pick up pieces of
>> an address space, it means it is not a separate device.
> 
> Do you suggest to just drop (and hide) this, or invent kind of a master-master

I suggest to represent the device better way, e.g. consolidate
half-represented devices into one, but I have no clue about memory
map/address space of RTL9330.

> node which (just for the sake of having one device in a contiguous address
> space) wraps these otherwise independent I2C controllers? Realtek and their
> SDK suggest there are 4 distinct controllers without shared parts like RTL930x
> and RTL931x. I don't know how that looks like on the silicon level but for
> whatever reason they decided to interleave these addresses of the controllers.

If registers are interleaved, then likely it is just one device.


Best regards,
Krzysztof
