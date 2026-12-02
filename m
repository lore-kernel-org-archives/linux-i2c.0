Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209277;
	b=wqbmozxxT2A1VD7oWRHc2DWBKb9/Cv0vtP8Ob4+e2eQ6cqizFFdXVC1kJuXzOpoJoXQ9
	 Ajj3uaVkfEyhu60l4FgG9mqPjH53h5an+DMlAMlFxNb9dbmwsI44+MRKApI+Vo0kqptlq
	 dfpylED8L+XZrRRujHDMm7W4aG9ZKu9kIz8eaqABGNPoPHpQUkSgK5HE++EnBcrlJnTLV
	 pDu8AVikNA3GLoWrAD51MNAEF/IT3V8Nf8PI0Kt3r5bqMZUGf+GxBJ9AsfUO2weI+NsRW
	 N5z9LzO2N+uC8rNDLjUVrZ1kUZkpCEuwmo9oTAS6zS9qgmev4W/DWJ7ZLfCueEpW/dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=WHSa7+OEATiomfqjRjNtAhCKi9NkLoE0McgoXDXSaPk=;
	b=4cIwrk2q61tTAT05IZJgp9A7xKdpk1ABD1yZEdd676X+bLCZ6SR4pKafr+hetp6n/pUN
	 NqyWYAyk1tRvoh9CByxGR2DB9p68kgmXXgAd0DCNha5uLWqrlqMrHRtHhIErjV+EOS1+T
	 RHhGUMIeZbsGVajl/VLmuniyS8Nd4h5dxMdmsjOuPYYlE4mc8+OzrVIM7ufwOK9Rx056q
	 A7hVX93qjFNcSoLZdek387Ot6y4I9IwBRNrV7FioMoW1srdG7DkXWZVuCBvXjrYND5lLD
	 Nmvc+3oTrfWIpEbeiVrlWpqEfoI5Hk7wV3fr9jcoGbAJinRJRo+rRBitEWvSmBJX8zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="s+1bgj/Y";
	arc=none smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E752606A323
	for <linux-i2c@vger.kernel.org>; Wed,  2 Dec 2026 11:01:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E752606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=s+1bgj/Y
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c3596f18a8so319551e87.3
        for <linux-i2c@vger.kernel.org>; Wed, 02 Dec 2026 03:01:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796209275; x=1796814075; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WHSa7+OEATiomfqjRjNtAhCKi9NkLoE0McgoXDXSaPk=;
        b=s+1bgj/YuhUeU5UfKYAcsVv8hFOcEy0lPclcHqTJKJPo4BxYTqHz/op24/75XSSet5
         wItOl68X2fGBt6biVEXxhDIZSwWSav4lCfX48Baw/m6HF+f8ePLFEETHbM3Gf+TtWOFj
         JesgS7waLqVKy8FzhfrxD2M12oNlZquB0RudZbbW11kEpPBix8inAn/29H1qnvViRInZ
         xcFaGLpRhBN9vwWrv69k9zQ03qOpAOkocM0U+9YhgGrxbuVHfv8S3dNRnOWKvUMtGy+F
         GRiHm1rlXyYYTbuK55LQ+A+61Vfw+wP1g2/HKzlOkyfIT29faCuFzJbYyfz6Qwp7RymI
         KYNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796209275; x=1796814075;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WHSa7+OEATiomfqjRjNtAhCKi9NkLoE0McgoXDXSaPk=;
        b=Ar5JL8HextDcXC9SFQ3vFIsmf2xUph39b55tr7verdCydJflc++VcPfXZBTIJ2Lhvs
         5muldt1xGZriNLtFGsvXielsxQp6oyQYnuHKLxmYgEsdojpzgrm1wm2sMSA3bHq/iw87
         7ZZm/8OK8HEiWfCm3tUz4YQdO9oFF8pFMqkH3YHoQ7ZXwFiHAzbO6G95KiYexRGHrXcT
         JJlZWoTBpUOTQY00+u+0AZCvwz5R3qdAC4V94uV3/1tMY1UA1ZNHVqTT8Kzqagps7HK5
         4DqCOCbqqBKTy9uApFPwt+9O1rpkeN5te1ftzepq6coGG66Pdlm1g5gUIeOSCphxDHy8
         BnTw==
X-Forwarded-Encrypted: i=1; AL+hErH1snPmQ/n9oIQt48wQrXYSKiRJiTdXUSvMsIXvELFZE73qvNdQCIWAgv1d+eBejcb9eO32jUHYQDU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9jtypiDKCtnxekVaeAB1LuMBblVGBh0L++jBHAUYevhh8bqbaG
	8koczeruw7/spwXyxMh3eLsfFWRMTciL1ZWq+E2jTZApI7vVdT3tf+q13rOQ27zSLsA=
X-Gm-Gg: AZFdTZe046rzZYszrfywSMm6zdB24sz93Jn7mDVKFAKTv2VZgE/xqM1F9tEr4X8YPI8
	nNmARq8lEgnruw2Y/WdKLemDiuAxhuuDMxYfsOyRQINulCJ6qnAf7PLR88oz747KC94hQOYpbMf
	+4CAW7hi2o1PV6x0YT2xrcNqNA3qZX2nbq28Cp0h/FbBP39hqVTbmay3QhgS3sArGvpl8Sn+l/c
	K8SQkvaqLp3H3Np4nnQM9Sw+kFNUM8nFEzQplf1laAwan/UdV3uXSZ0rZhgqz04Up1UV17oqSOV
	Cyk/8tqUSd6KCb1EZR9tsNWNHiotHbG13cVkdXcaDF/MgOBFW+xXnGhstzJVB7e9bU1XBlwaJnR
	9O//Gglt+PruRz+8rbYNejo5p+XtGxv1TK7SvPLGTU5i8r9cj3G5xXFh6aBC1MZTCZRCNmOndoG
	x1KnC+n6hl2AlY0ll7ALhGEpnOkOTQXeT+ZF1WC93GIKxc13FqXzjLe+WXrzh0OlHg39T0wxvLr
	A9EiEtn+ew7WSoX2NRLGd2Cv3ywntAC6i7KKWMkvxNjvHfJ6bmvKyK3EYS8krCTnhKcMymUx1ek
	tpffrw14Japa7QBAnk3D5VW8YsTztXyBLEoa5e2RenJqxLCnZ8aaakko6xKgLGcZwabewKMDl4G
	RJxGTI2oLTE4b3v+cGwomXiobAZR7
X-Received: by 2002:a05:6512:2514:b0:5bf:a66f:e5e with SMTP id 2adb3069b0e04-5c1bc57989bmr14842979e87.0.1796209274517;
        Wed, 02 Dec 2026 03:01:14 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd06432asm10027783e87.69.2026.12.02.03.01.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:01:14 -0800 (PST)
Message-ID: <a623c7d1-cd5e-4eec-9bbb-9752cc896e06@linaro.org>
Date: Wed, 2 Dec 2026 13:01:13 +0200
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
Subject: Re: [PATCH v8 15/23] arm64: dts: qcom: sm8750: Add camera MCLK
 pinctrl
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
 Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, Robert Foss
 <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-15-a07210023c55@oss.qualcomm.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-15-a07210023c55@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 11:59, Wenmeng Liu wrote:
> From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
> 
> Define pinctrl definitions to enable camera master clocks on SM8750.
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
>   arch/arm64/boot/dts/qcom/sm8750.dtsi | 56 ++++++++++++++++++++++++++++++++++++
>   1 file changed, 56 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sm8750.dtsi b/arch/arm64/boot/dts/qcom/sm8750.dtsi
> index 91358e5d1406144b762176e584d14ab56bddc8a4..46622f392c7f4cbb5d4b28f673167218c42e45ce 100644
> --- a/arch/arm64/boot/dts/qcom/sm8750.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm8750.dtsi
> @@ -4428,6 +4428,62 @@ tlmm: pinctrl@f100000 {
>   			gpio-ranges = <&tlmm 0 0 216>;
>   			wakeup-parent = <&pdc>;
>   
> +			cam_mclk0_default: cam-mclk0-default-state {
> +				pins = "gpio89";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk1_default: cam-mclk1-default-state {
> +				pins = "gpio90";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk2_default: cam-mclk2-default-state {
> +				pins = "gpio91";
> +				function = "cam_aon_mclk2";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk3_default: cam-mclk3-default-state {
> +				pins = "gpio92";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk4_default: cam-mclk4-default-state {
> +				pins = "gpio93";
> +				function = "cam_aon_mclk4";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk5_default: cam-mclk5-default-state {
> +				pins = "gpio94";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk6_default: cam-mclk6-default-state {
> +				pins = "gpio95";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk7_default: cam-mclk7-default-state {
> +				pins = "gpio96";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
>   			cci0_0_default: cci0-0-default-state {
>   				sda-pins {
>   					pins = "gpio113";
> 

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>

-- 
Best wishes,
Vladimir
