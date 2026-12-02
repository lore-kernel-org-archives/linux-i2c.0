Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217838;
	b=bYX8qDRP5usU9wOuC6QLWyUbeATKpDJrHjiWWtWtZL1vpguqdWEWCQgO65PU2Dg7G3AJ
	 nYoQt0y98ZTE4jWegqQc/LSnBC9JEo5p95Y2A0uIu8HmuupCqWrWkQ1n0SFigWoDGP8sH
	 sA1aM94f1y9JMLg32jzhde610ZrlwlDK1ErwppRtE/7HEHDv1UJIckz6Zb35EkRSq4boH
	 Ngk9kRbteV6nThhs/1PBkeC0j4dN6K8iWgc7Eg6Zi21J/lwpdiAkaMjQfWYojwjRmOj+V
	 Kgg2EFRlrKu861KUmGOqL8ilUWNy5eRilMfStHiOMJ7VynpMvDYKZnnM5eRXCDVQHZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217838;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5x/89/qxNYcxNI++Qwxc3rKlP3Iat468QnQPMLvPdaQ=;
	b=OTXRi/6jCJHsFNYAVzvqAseuRnWF8eqf11BlF2JWm1sWksQpPC7p68AkfU6RIzoPOGS6
	 5/XIr0CCczLuBgpbD5uQwGbQNgck1EgTagrMsQzFKgaDjp5Xh56mJW7wxuwGC09PY+5rz
	 iuQZ8DCjtFCNyyrKYbo/59+ClFi/F02yofWK/lgdDAbxn8OWdcrYczVZ7zak7v3ZTqxTN
	 if3OxaCmdXI1efnM0UfRPMeu376ItEzT+yk4BE7lmZ8Hb6GF6w7bLp/QX+ga4f8l3HKrP
	 5KIWmRZ8ejkzDSthzdPaao7ZFP2mtkV8jHKWxbqBy5ASV86J2emPIxiLDW9+viXlxtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=awgqjdfy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58084606A31A;
	Wed,  2 Dec 2026 13:23:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=awgqjdfy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 754C11F0089A;
	Wed,  2 Dec 2026 13:23:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796217837;
	bh=5x/89/qxNYcxNI++Qwxc3rKlP3Iat468QnQPMLvPdaQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=awgqjdfy1CwGbdF9aRjfQb9/RXoTXkDk8sLs5yiJOz1eIBMhQtJzdBjI5BBh1lO79
	 uNVPT7a2kogFqKoSsMhA4YlGI51Szna+2wVyRD6XlGiBQd3se5YQHF4+kDAS8iDrWV
	 cTnjpcrPjgd11flqpQyP1QtfC9kVTmDZAFqXnB8g6q9TdGTyH+SeEeRBSDF+He9088
	 s3Vw/3btzfYzldsiNcMwXtJR/RjEdZW7dj+DMXfnFt8LcE2mzkxYPi3VBKV6t3t/Mg
	 7fUvUtPdtsU0M9g8HjtiFut5WN8Pt9ObnbDHxsZeO3z4rJ9R7AlQyl4FOQXxezNGkz
	 nnYVJl/CQkamA==
Date: Wed, 2 Dec 2026 14:23:53 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
	Loic Poulain <loic.poulain@oss.qualcomm.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>, Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
	Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>, linux-phy@lists.infradead.org, 
	linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org
Subject: Re: [PATCH v8 01/23] dt-bindings: phy: qcom,x1e80100-csi2-phy: Add
 SM8750 CSI2 PHY
Message-ID: <20261202-hissing-dodo-of-ampleness-bedfa9@quoll>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-1-a07210023c55@oss.qualcomm.com>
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
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-1-a07210023c55@oss.qualcomm.com>

On Wed, Dec 02, 2026 at 05:59:33PM +0800, Wenmeng Liu wrote:
> From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
> 
> SM8750 integrates the same CSI2 PHY IP as Kaanapali. Add
> qcom,sm8750-csi2-phy falling back to qcom,kaanapali-csi2-phy.
> 
> Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
> Co-developed-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml | 4 ++++
>  1 file changed, 4 insertions(+)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

