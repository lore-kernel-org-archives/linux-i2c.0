Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809119;
	b=5EOTshpLc2EgtIBosiYn5uwRsM71jSxzfiIGYAVAjceIihbJiEIiH1VHY2lUXjdEyy6V
	 E49XtH7/NVeUtbmqQVdRWGIGNCXUpLQjXbL1WvVzqY8hCE//DfTnH2DzTaPHZrVc62ELg
	 kGph0mHbz4P4UelTKsCDHiPP/Nqia/FGc9065CamzVsVpYDdo5HW27evJiBo2Ik9k6uiI
	 6mBjkmOW8hR1wiuX4HR+mXj3NzdrTcbNbjJmBCTJqj8i3FYV+pL3fdsuo6jaBIL772x4V
	 wps2ssuV+2jzQPT7l0Qxbu66Sh3BrBI2QNjtNRpFSKbYcoHSolIFI5CYFMeDq5WLPpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809119;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=WGSp/Rs7/uFOQX8wnMqLmANdt33Y7N35MmzoF/XwMOg=;
	b=rN99DdkiOu6Sxr9mubzLELhFAOvuM9wAu67lVMT9K+UCWZdX4waZkYO1E853yFIT9+oz
	 WXXfvHja7oNK60gF16SlNyW4X+f7yPUfywceZ/0T/NNui9iTYV2Zv3OFNe70jHSIDTM7i
	 hXH12tpxlZQYFHVVizNG34wB2hT+iKBH7XBfPoogLbLyrM4vAq44hh2xJcpwkwZVFjC0n
	 H6zCI6PCXEaAK7niIZATWC937uDYCpwZa414xqNYCoKKUnf2pAzVGVCkLlvxOaiOM8fmR
	 PDWI+H2zGRBVSJa7nuDPvCyIHyQXf3ILR6QqnBI88/HSWnv+YWrkBvTQY9YjVpOwG+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V3Cp76q7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 579A4606A32D;
	Wed,  9 Dec 2026 09:38:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V3Cp76q7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 099CB1F0092B;
	Wed,  9 Dec 2026 09:38:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796809119;
	bh=WGSp/Rs7/uFOQX8wnMqLmANdt33Y7N35MmzoF/XwMOg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=V3Cp76q7hVrz7m3YbEfDK69e+1K3tEBABRRirdW01zlVqGw7LowaLJcpe1gjLMjFo
	 OsCYn4GvgnZjs+kACHqrxel0++8UAbE0opmN2YutOLnG4AX2S7W7/nuaSggvZXIFVn
	 5tU/kHIWhhc/7/6wlrJOZCRyHo4FUTX9EG/DhTdzRUYZcHIiJAydgpg+c6bnJovQjl
	 FL6OeQ5OAF2udXqVsDn9Bo5uCklasPbka/RmgOW7SxWvgznAVgRBhQ0ekgDrRdbhjn
	 04XRETlXLgdNYWgpEr9P6YLeN5XiXF2zhuU5BaERoC2JaI/AcMfPiPU+GnYtgX9rs8
	 7Cioq2u3fW+kA==
Date: Wed, 9 Dec 2026 10:38:35 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Robert Ijtsma <robertijtsma@gmail.com>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>, 
	Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Wolfram Sang <wsa+renesas@sang-engineering.com>, Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
	linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: i2c: qcom-cci: document
 qcom,sc8180x-cci
Message-ID: <20261209-aboriginal-olive-gerbil-fbc29d@quoll>
References: <20261207-sc8180x-cci-v2-0-8f9cb9e33cba@gmail.com>
 <20261207-sc8180x-cci-v2-1-8f9cb9e33cba@gmail.com>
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
In-Reply-To: <20261207-sc8180x-cci-v2-1-8f9cb9e33cba@gmail.com>

On Mon, Dec 07, 2026 at 02:18:30PM +0100, Robert Ijtsma wrote:
> Document the Qualcomm SC8180X Camera Control Interface (CCI) v2
> compatible with qcom,msm8996-cci as fallback.
> 
> Like SM6150 and SM8550, camcc-sc8180x wires the internal RCG parents of
> the CPAS AHB and CCI branch clocks in the clock controller driver, so
> the node consumes the three leaf clocks (camnoc_axi, cpas_ahb, and cci).
> 
> Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> ---
>  Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml | 2 ++
>  1 file changed, 2 insertions(+)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

