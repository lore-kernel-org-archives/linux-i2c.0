Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323993;
	b=IvxGhSnf8I7I2ZVL6+Re3N/jfGQT2kUP6Nm45ioqpPrXp+SOUBnpp6r37kjo++a7luF4
	 96xwpTJvlqqe6x1gDqCUe6pD8OiBx4Zz63kowtM0oLVRrc2m/ajRbfxjhcn+U2SwyMSRD
	 jE26jW+2ISaH/ifvf0PlcFy0ZyFBUBM7lFuW4N9jOd5lVjPd/4EhgJuaiHZplfcm9tRF2
	 wgDPqdEP7SEhFNdAQf5id7ExIW+2LrdVcokgN6eNRsa78cqbAlDdPTykEWvfCivIV87gO
	 iLoNM12ozk4lpTdAkDtr/qIxUtPS/965Iv6xchH224BUFuzgAL9yMgYhTYH6PuaHOog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323993;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=rrenY+IfXOlnJ9WAw+oowAxM+LmKsV3S7oFqNlPVA1o=;
	b=waLorCbX9Fhm1uQEEKBhL0izXYqlEU9xTwGGY3jqCDmEzBHAF6O4OTS2g24Eky0NOkKH
	 L0FpApZ/9JBG9V+kZEPvIR6ag2lzA+RoNoejF3zjDhQCDIntIjPFRTqd8EkgEs5LC7kow
	 XWQeqWDGk5hNUzTITI9dloRWZPTAC6qyRHu4tHV0qoPitPm50PcLvYUNbgMFQyR2HFBYk
	 e8Udb3v9EeOMOD8Sgu8x7ifdJabHheHil1PbiSmMRWqvwh8zEqdkgbkdsAZdGpyL0yKIH
	 +Eq+rsvks/YM+whlZdMylsXznAJUdNM1oBtxNLcAHkM1OH/At4/Lv9dK3j+xPLI4LTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jonasjelonek.de;
	spf=pass smtp.mailfrom=jonasjelonek.de;
	dkim=pass header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=QWhKbngi;
	arc=none smtp.remote-ip=212.227.126.133
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A743F606A31D
	for <linux-i2c@vger.kernel.org>; Tue, 15 Dec 2026 08:39:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A743F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=QWhKbngi
DKIM2-Signature:  i=1; m=1; t=1797323990;
 mf=PGpvbmFzQGpvbmFzamVsb25lay5kZT4=;
 rt=PGxpbnV4LWkyY0B2Z2VyLmtlcm5lbC5vcmc+;
 d=jonasjelonek.de;
 s=s1-ionos:rsa-sha256:R+iWWfECngVENNDZ0pUSlhGtSV8K
   yW7z9hIbcqL/mtuwWHwH6HlV2bRjkU2+/VnE7tJ+QxePAZrCp4SFHWPJdX5f2x+aSrs7lvX3J2p
   /sPyoYRoZFS+rFCo1XgX85ycou/nEjlKKwegw8I/7kpIq5hQVNFPal7JsBU2S+JRs5zVHMtMN77
   NuLX6nEF/u5KYYiDmWGXRIXRkjUjWAq8PZQJcFm2hrjdzCUkdkv1or4i/QvabJaNNtSPJ5rN7jN
   2aK7tkx2z2WJPwlfSvcl757UpEsYalmmjQ1+LZuqS0s6k8gTUac1zpaUnwCqhAg44kyWBJ3qxLZ
   lIi3zr/kGN3oXw==;
Message-Instance:  m=1;
 h=sha256:
   S6/Wu+WHDGl9kDK6ar31oZnLSiAadvL+jv2XZs1iMFs=:
   /bJ+NG437uDfnr4J8kH9q6ITrLAXfV1P6KUGIiV8OxM=,
  sha512:
   CRgZwei2NB9WT1Jl8ZqjQ2Ga22Y/Insllk7xQN6ILG+HDThq2yCnnwjV8J7E3VmV70+DOHjfH2lSAyI/KVcLOg==:
   57VML8t8JYS/6lCBd1dlB9xLwt5/carqOsxjR5/Qpk7TnBc4vZ89tapN8A7QVVMMPiJ+HTBOOkRtitEJvP5rqw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jonasjelonek.de;
	s=s1-ionos; t=1797323980; x=1797928780; i=jonas@jonasjelonek.de;
	bh=rrenY+IfXOlnJ9WAw+oowAxM+LmKsV3S7oFqNlPVA1o=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=QWhKbngiX6ZtyM5tl5bU6TS/HULzNosNjRYG6sZ4snUJs2VqLBUMZIayRO0tlVAM
	 4v69LcHdhIupR9F4wLV0uLfaShHaCWqiMAl9K9XG7L+NBn3+UgLrVs6F4DI9NLMlI
	 TmaCd/DECtRRXYCL328uHNwaTuBEoxrR7RbgZuykGJR3u8Frd3lK+xqa10PngmbVq
	 ja2Eqy7VFtlcwLBmytuYaRgsQxA3WSjRFAb2LJgsyQhYA9bKueJQlUOSSZEQpPSTj
	 DkoQqcplPSngiQ8bqjnVsZGRVX8Ur1v7mEPigLnz1EPvY2yUt3UzDqRB6xZFPbqFm
	 KW2LUlx0IxcHjpu2Dw==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue011
 [213.165.67.97]) with ESMTPSA (Nemesis) id 1MkpKR-1y7jDX38hz-00mITl; Tue, 15
 Dec 2026 09:39:40 +0100
Message-ID: <29c32d55-7d50-4b57-b528-5444584a1baf@jonasjelonek.de>
Date: Tue, 15 Dec 2026 09:39:38 +0100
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
Subject: Re: [PATCH 4/5] dt-bindings: i2c: realtek,rtl9301-i2c: add support
 for RTL9330 family
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Chris Packham <chris.packham@alliedtelesis.co.nz>,
 Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-i2c@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261214103439.870334-1-jonas@jonasjelonek.de>
 <20261214103439.870334-5-jonas@jonasjelonek.de>
 <20261215-hallowed-tactful-basilisk-94d9df@quoll>
Content-Language: en-US
From: Jonas Jelonek <jonas@jonasjelonek.de>
In-Reply-To: <20261215-hallowed-tactful-basilisk-94d9df@quoll>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:9hw4geoBeWY3Kg3W1RTJmNo4H71h4k+YJy5bubT65zu775n7BV7
 cOA769cjFJqaFenTQ4R0D60vNGgqRtRoXU8v4zXtvecAdbSoUCc4wHlxMat55aUnoaGIUD9
 hUCvirugoeD7pGGnMsyOCx5Wvb4OsMV5mz+t/5zPXW0TwlH4E84pGxXEW7ie6BeVWqI1N45
 iwVITzoAtK2SzoYn8cCXQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:6y2X/dOvSjw=;2SWsO3yprGJe8GKOe+3RcHeZbcK
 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

Hi Krzysztof,

On 15.12.26 05:39, Krzysztof Kozlowski wrote:
> On Mon, Dec 14, 2026 at 10:34:38AM +0000, Jonas Jelonek wrote:
>> +            const: realtek,rtl9330-i2c
>> +    then:
>> +      allOf:
>> +        - $ref: /schemas/i2c/i2c-controller.yaml#
>> +      properties:
>> +        reg:
>> +          items:
>> +            - description: Offset of this master's MST_CTRL_0 register=
.
>> +              items:
>> +                - enum: [0x1004, 0x1008, 0x100c, 0x1010]
>> +        clock-frequency:
>> +          enum: [50000, 100000, 400000]
>> +          default: 100000
>> +        realtek,scl: false
>> +      patternProperties:
>> +        '^i2c@[0-9ab]$': false
>> +    else:
>> +      patternProperties:
>> +        '^i2c@[0-9ab]$':
>> +          $ref: /schemas/i2c/i2c-controller.yaml
>> +          unevaluatedProperties: false
> It seems you are stuffing together completely different devices.

At least sufficiently different that having a dedicated binding is better.
It was already on the edge, but I'll move it out.

>> =20
>> -    properties:
>> -      reg:
>> -        description: The SDA line number associated with the I2C bus.
>> -        maxItems: 1
>> +          properties:
>> +            reg:
>> +              description: The SDA line number associated with the I2C=
 bus.
>> +              maxItems: 1
>> =20
>> -    required:
>> -      - reg
>> +          required:
>> +            - reg
>> =20
>> -allOf:
>>    - if:
>>        properties:
>>          compatible:
>> @@ -101,7 +132,7 @@ required:
>>    - compatible
>>    - reg
>> =20
>> -additionalProperties: false
>> +unevaluatedProperties: false
>> =20
>>  examples:
>>    - |
>> @@ -117,3 +148,23 @@ examples:
>>          #size-cells =3D <0>;
>>        };
>>      };
>> +  - |
>> +    syscon@2000000 {
>> +      compatible =3D "syscon", "simple-mfd";
> This is not allowed and testing your DTS would tell you.

I somehow missed the warning from the bindings check, not sure why.
But I'll fix this too.

> Best regards,
> Krzysztof

Best,
Jonas
