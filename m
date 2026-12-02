Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796218057;
	b=oLyhRFa2U88hF7gFr//KBO/U8rCMkCnZ7Kv/azuzKbRTaNgs4/2P7Fc91+l61Cl8GUEp
	 hCspcYuW1wEnJokIegqQ4WWWjZfLB9Fy9EJzlBTNlF+i/OFiX7OjkFSr1y7fwg3qVAgEx
	 MuGPfcLQoOetRbNR89/rA8/2Q0ClrFH90AdFDVytDsdoFMVnml50nzRcuU+Z+1iZzfOAU
	 T8h6sJuC7PrqgvDqeo7opX84u0Pw8CJwAotk/zXwJsU9g2MFS9sGU+gqEUse993QmrqCG
	 NokPjxXzF1tEs+H4IxyMGV8pQ7S7jYx+fvgcMGjLiYTAVTCEIFZ847UjXf0FQQPVBRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796218057;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vMvOogHkYGS9dfOhH/CkKghbrwG15C+ADoIXWYO0ScI=;
	b=n8D3Tf5+xXAvDRQZQmXES0UWCkh1ZZD4fy3w0EPPqGVPQShl/ifRP49ObJU6QoHnYtEx
	 M1dOKUEvILaEGXe+F0HDL1NX3yeATLCfy6So/QGtLf6Tcg7vlQm0lpz10h6DrBKGi0lIV
	 HzD7YnVUWjJ6dqQPkkOcNE7O9ocu2dro4/VhULl4Uj5n8C3RWAhlDgOViL3EUYwisCSD7
	 UwekILQGoJdn65E1AUfrubEy1P7DCrYYB85NkwGnZPjBop0ZKrOcwWitMmGX5ItnmUXuW
	 cv+6qFPehmfyURG+dGyQrPTVmUEvpr3YUY/aceYIa0ALmLRbpIDZEICG1Ms3Opxn9Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kfX7bXpT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABB1B606A322;
	Wed,  2 Dec 2026 13:27:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kfX7bXpT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 060EF1F0089C;
	Wed,  2 Dec 2026 13:27:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796218056;
	bh=vMvOogHkYGS9dfOhH/CkKghbrwG15C+ADoIXWYO0ScI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kfX7bXpTh2sJKukpxCG5tYNPPKkcjMrv04qo3uhcGVgcF9tBJbtMdQZIm1G8CxFEM
	 hAPkExT5ZrORhx9/uqNe7op34yVPmVnJ4u+1KyptnCzbtR2R8TLjrOaFq8uZBGjAve
	 NSDiEk6YxM7tCnQ7eMu54RcxKB3p9i9gQEDUJGyQhWFNf+WRA0JGjALF6LFMG7tMMQ
	 SoxKltnaKvI/eNoqDHUS/SfWNyVFlXPrmo7/X4hjuX/8qP2of10hTAW7CMxebR2eey
	 y+7ifMZ2Qeah/XNFcuLpaMRhxxru2lKDG1JlMDXOPeoSeJRxPBA4KF/0a9tpionGFB
	 IpYVtmVR0FDvQ==
Date: Wed, 2 Dec 2026 14:27:33 +0100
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
Subject: Re: [PATCH v8 04/23] dt-bindings: media: qcom,eliza-camss: Add Eliza
 CAMSS
Message-ID: <20261202-slick-marten-of-tact-5791bf@quoll>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-4-a07210023c55@oss.qualcomm.com>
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
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-4-a07210023c55@oss.qualcomm.com>

On Wed, Dec 02, 2026 at 05:59:36PM +0800, Wenmeng Liu wrote:
> Add bindings for Camera Subsystem (CAMSS) on the Qualcomm Eliza platform.
> 
> The Eliza platform provides:
> - 3 x CSID (CSI Decoder, version 970)
> - 1 x CSID Lite
> - 3 x VFE (Video Front End, version 970), 4 RDI per VFE
> - 1 x VFE Lite, 4 RDI per VFE Lite
> - 2 x TPG (Test Pattern Generator, version 2.3.0)
> 
> The CSIPHYs are standalone PHY devices connected to CAMSS through the OF
> graph, so they are not described here.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
>  .../bindings/media/qcom,eliza-camss.yaml           | 283 +++++++++++++++++++++
>  1 file changed, 283 insertions(+)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

