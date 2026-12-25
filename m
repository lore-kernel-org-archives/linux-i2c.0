Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798236429;
	b=VEK+qevgbQCL2sZdrMbLTV/f0JuAPS3+2cILWPurnvkgj1/m3h4NRcGaJ6odcMZgBVMa
	 EhGFl0+Y6trIStg7aVJn7Wb9HeNIqFJrgdNzsJUrfjTSsv1zCzt/8dKHYMs2ummugnSwG
	 iJpyDS5wIql8ZXLzXqOIsnlJTHiTP92BpBdTD8bql0PKiaPGyBmM23shQ1tgZ77UfI1BY
	 BXW+eW/Npz1xkjQsClL5sme2blVjTEgClhrHBXGKkU2xXwgA88gXKM1ZHX9SzglHTlK/6
	 udGJ2n8xFhqVGvrafPW7eXMaYL1mnFzKbpxGy9leU7lRetnwIDN5ZvdSxMD6ejww3gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798236429;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=POCypkGynRwRCkTs4VYpkXYqQfUb+YLdCokogMO6u74=;
	b=KI6s/P9akhLJBBrAIkSL2j29OnUVTbjTzS6wY16Mw00Ij44QKpA6vCz0aSVcKB30FgON
	 tpA6/JMzgLYqH3nrlgqnoFLrtmwwb9aSJLiknLoUjdjatffTv9UYn0YKSMJA/3Fkd07gN
	 I/qbJ0NOBlxPgUvOFrQ93kSGucygyaRzutVtQ2GS1u17sWTYE0vjOgZiFKK5XbEfksGYx
	 7EOqnkdFh7BJ38S8+pt3gWmV3F+oBi9j/bHR+kefac4AqW7NHWDaQ9m0sk9lUVXZLv017
	 r+yu+rVvwsgeaTJo6Wrt5uV0rrpfVHjfnRwWud46+HPHAOw4IT03w1OnrM3uOIu2hJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U9siYDAs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FFAF606A31A;
	Fri, 25 Dec 2026 22:07:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U9siYDAs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD76A1F000D9;
	Fri, 25 Dec 2026 22:07:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798236429;
	bh=POCypkGynRwRCkTs4VYpkXYqQfUb+YLdCokogMO6u74=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=U9siYDAse476d2tDlxA3ivAdsb7+DAwc2pjirOQL8bjWtkmLfhTeN1yBD672L/qxs
	 U9k3KvT44pdJRKKg3rdEXrSTiOjZ50ApVVJCOM49wua6sfIs4ySsV1pQXIp+jaL9QR
	 4+3cVZvBUXU6/A4lnR3ZsviOAWZK2iy0/HDIebozjvvEpxTkrX5c9xWvYd9Nbip2Rh
	 ueJh/L8LlfISfRvZJRV4UkPRM6jhg5eaU9zfeVsSv1Zmgq6O0dobnCuzGvmqOldwxl
	 Psm16PrTe3i7p51lhcBsiRGcHlKH8feO9XCv/XJpybJZMyReMTA0UBjnApHSpGSqcm
	 1CdGT3CBFfIqQ==
Date: Fri, 25 Dec 2026 23:07:05 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
	Loic Poulain <loic.poulain@oss.qualcomm.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>, Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
	Robert Foss <rfoss@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
	linux-phy@lists.infradead.org, linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v8 05/23] dt-bindings: i2c: qcom-cci: Document Eliza
 compatible
Message-ID: <ay7o8l5j6OMycqSV@zenone.zhora.eu>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-5-a07210023c55@oss.qualcomm.com>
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
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-5-a07210023c55@oss.qualcomm.com>

Hi Wenmeng,

On Wed, Dec 02, 2026 at 05:59:37PM +0800, Wenmeng Liu wrote:
> Add Eliza compatible consistent with CAMSS CCI interfaces, falling back
> to "qcom,msm8996-cci".
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

Acked-by: Andi Shyti <andi.shyti@kernel.org>

Andi
