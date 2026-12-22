Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797954036;
	b=ElJYA+qn6msLR0e7Z0fAuenhpSHkKhB0G0sV0WAV2w+3BSJp0l7Y56Rolcfzx+Zikm7u
	 CHs5Hn4SMlUlftGUNy+S4SAsA6qffQVpT3EJcrBVl9m1rpQqnKMoHLpgmdK/fbX5hhQ3G
	 zvCFTnY6HhYlOYrlLTekxICia+M0zD3ea56x/vZYq1wxAIl1S1yPOYvkEblZHZyNJg27R
	 HbZo8p7qVYG0SgmvOI2lY690FuAihZnloOM5Yr1eNkSm9z5nYnOiLfKzNVC50u86FU/5E
	 U9+oSC1EkZkGMSyIhZlgM+kxps9U/bInGA9HT1dPQwMxpdr82ra1tlfn9VT2TQ0+Zyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954036;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=RDsgmDLWdf+v80FL4fjz4IBJsHFjA3LdXwZlMF/V/Vk=;
	b=zwHsEahtusXSnu9Dt39Ec14P8EtgqJNxXb9dIHOJD5efIYrU2pkvCkChImeeleAlj6Pd
	 mm+cOlYNovP4ztlB8HbOssMZGO8jATBn6HSM7gGcBnApjg2L2Yd3w1AJ5ruiP5u7moiuP
	 1B7M5zh3jkcPilXB8HoDyh9e4VjM5Kemqw9IEd6qNndsuUXy4s+RcDWbgbLO3VXx5Lfn0
	 xwqB6NXY14FNEnfo/gToQJdGZ05xydYZPoe8nyclw3qQ5LHbK+gncvjG5MBHho5hmUv3P
	 BSljmtNqdMbc9u7WoPaW4LwOQEdUIKPBLRI8HB6tfOFRtg6vzECG6U5pwR9ZkNwse4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yho5mKc8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 465FB606A31A;
	Tue, 22 Dec 2026 15:40:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yho5mKc8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FB2E1F000D9;
	Tue, 22 Dec 2026 15:40:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797954036;
	bh=RDsgmDLWdf+v80FL4fjz4IBJsHFjA3LdXwZlMF/V/Vk=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Yho5mKc8G87GD5cSPpdwgaew5WYCCjp8K3JuezmxB/cfrEJ9C4AV10FCtLfTCdmOt
	 +TKb7y7Hz7ZTSobOUg9yQwpyGP1meOoTq7Fi+ESJOyiRzk2HhlYlnibg/rBFkKqo5H
	 HpkDyl3LZaudQlW7O97JjcCzaJfZmItTNT4mf4DujrIRyah1GsRU8xN8/s7RYU+hvJ
	 FRrvqh8mi669o9mtsCQP4a07Pv5MSBz4LuNc7FZzeEO/nbOm3Twyu9D6u+Y8fwmkRZ
	 kqVU/Al/709Q4WxM239xUQ2IXOPsEN3YR5Z02RrHuBnm8HAxhPVhkJhmAvYgjT4ClS
	 Ej6BOYKwMl16Q==
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 3/9] dt-bindings: i2c: qcom-cci: Document MSM8952
 compatible
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Muzaffer Kadir <muzafferkadir@mainlining.org>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Bryan O'Donoghue <bod@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-i2c@vger.kernel.org, phone-devel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-media@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261222-msm8952-camss-support-v1-3-a709c141d393@mainlining.org>
References: <20261222-msm8952-camss-support-v1-0-a709c141d393@mainlining.org>
 <20261222-msm8952-camss-support-v1-3-a709c141d393@mainlining.org>
Date: Tue, 22 Dec 2026 16:40:33 +0100
Message-Id: <179795403328.221401.8609675583791434887.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-22 11:16 +0300, Muzaffer Kadir wrote:
> Add Qualcomm MSM8952 SoC compatible to the CCI device tree bindings,
> MSM8952 CCI is compatible with CCI v2 found on MSM8996 and MSM8953.
> 
> Signed-off-by: Muzaffer Kadir <muzafferkadir@mainlining.org>
> ---
>  Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml | 2 ++
>  1 file changed, 2 insertions(+)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
