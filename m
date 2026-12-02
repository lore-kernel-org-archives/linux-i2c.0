Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209017;
	b=t86/aLoQLJWAfpB2pX8Wsd+w4SrUwawrGHasQF4YwcupVT+nd3ddx5dC5xK9SBTlZ/ZA
	 OacN2DZNKk/Azy9KlXHuz0oMG4PBFUkdIc2Lk+B6zX/1+qATZn5/lqZld+VJI3zvuzS2L
	 Dj4hAzTeGbfCZLDHD+kMJpEjTS6yYwdm1JULsxCvAvTLUq47TREM1DP7ae1/qc7xrByq0
	 xsF2q58Cvf79pgFjXj6nNb7B6LFaOPz9of9FiDh/AU5IxozWfQmZ65iYoDx9+vX/p2iqO
	 jid2FPQTYMIEE8JvkPanlCOK5zKxVYHNVH4s1DRiF33TUA++KWyLs2QHjWx9ctttu4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=3/ONLzxLqOA+G8XRo0ttoTODXFsuOM6iAdK3TAV6+4c=;
	b=jtjQGp0BMocfHryfwnFWlgN2ZaZNHEyE6UcMENuoIINdXjeXqNnTs35Al/yCjjnY4F5q
	 jTEA7jmORnTW/ak9/BRi0mD92ArmR7zZlREFqyZDKdPC0ldpInwlfyT0RPO5z4a0uARyl
	 6CR1kP3Jim/s2U36nWtkX+HzOkO1eiTIO9Yj699+qbkrxRSoajsS97NTmAi6lQb075Kkx
	 xatghd8Q+DyBTqU59/+aPaTQSjKYT9FoSGn44PzEpgmUu7FTOwv055N30NdDmoed40kM9
	 aXsEZjS+9uztfKIFenA6EwBckyD+RPclGLhQzcfZb61PAx7kc6cfPHw/wVk8sOubgGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qeNDdCX+;
	arc=none smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04B47606A31A
	for <linux-i2c@vger.kernel.org>; Wed,  2 Dec 2026 10:56:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04B47606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qeNDdCX+
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c33b89ddd8so489448e87.3
        for <linux-i2c@vger.kernel.org>; Wed, 02 Dec 2026 02:56:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796209015; x=1796813815; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3/ONLzxLqOA+G8XRo0ttoTODXFsuOM6iAdK3TAV6+4c=;
        b=qeNDdCX+4DSiQSbTtbOlFjMxS+QTNk5jFyvahqoUqjzKwmnBS7TCsvOdwmUwAhdhfn
         H5DZvJOWWWWadfpf9D3cnwhjvZvz/hhQw9ql6lgY+jOz56BGIOnvqvc/vNoQykDtwwap
         FLYK37eikr8dgG+K36gsnyZ5WSsHt+l/1rsrj7tLt5xyiIZeQcL03L49CCEuei5bJnOF
         mkg4XneY4nk3mHWE2FOiSmoXcQrfP93hjRuleKFbIYOPQeFCnZt7LKXBfWY2Ez5kekwr
         LID+5RnJNfCXCrwqqB5Zsrm5QQgBnW1c8Jz0jZE4FkIEl4wLyL1l3fbINf2jPOFuRNBs
         rSdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796209015; x=1796813815;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3/ONLzxLqOA+G8XRo0ttoTODXFsuOM6iAdK3TAV6+4c=;
        b=sx5MlklFuryfzLOwPA5mQvgi4GrXP0v4CgTFl0Yq2a1EnAZ+HPZzubh3dmouuB6YKH
         NrYy71oJlEgn7R04Nice9tyovkKJV359F/SsksocLdnVP+4s7EFbv7ZGgGV82crpEnwl
         5dsTqMYGO/l2aZfzhEIJBXUhb/fyY4zbLNtdhrepGmMgYU8i7FtCrbXNOGg2s0ftf9y8
         joCvNxb6J1jlkuyMM2b/fZDyixUAKs+wB+VJ3hpWnmwSvpPgH1I7I6s/p5MZkLnmzwJD
         UAU1p2m8oOlvvAL8uXPQBlLiUhXyGGBeQeaUeXnaxeeWq4wWQbNOlg31BC0KOyUUhVTW
         esIg==
X-Forwarded-Encrypted: i=1; AL+hErHXhiDv0D+gY16CwDwvLIf36XuhVd1BDr5UGUIbgYgZXSDBW+sDoEwtrif/i5h3sr8RNKA7uWtJSfs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/WyDbbyDS/mpTprNr5XDSm6rr5pBdXDyRVUkzFMi9hPlGGdyS6
	N+HbUJQsLGAHKT3RWfYjZuEcQ2g4cvsFmTCdoabvGTzqPxpz6zZz8MSpMyQZ46pWiXE=
X-Gm-Gg: AZFdTZff9eST22ZLzP9n8c4NapJPTnkwFFvLEiydv3yoei7J/xwPR/mWGeOZF0snWKh
	FX2e/harBhRNic9N/4bCnlx3wc2kyGuklOcAwXXCmK+YmfJ+MfkoZ9YrK9p0DAU7dT9U3Z3Gf6r
	WJh27LmFGljg63Tbn9KxXnxYbzeFlso6NVnRv+xBcgdaj4jlTzcWoWKpg9rkaN0m4rRnpdv2i1U
	c+gp4OtI97zU3shjcTsPdFAg/A9cBOKgTO45ed1sOrwW4i4jx2r/79bgR4Dvvmu8CvrHPHKCC16
	HbwFUHc84Sh4Ylypl/vRI48w4viJ10wkXfjyC7gudy1ae2oSgaKYXTJTX8/NS38xcMfgqrnXuNo
	X019Y/XQiLWL6Nw2YN7uLahoFzVKbq1RueGFT0wz/sX7nIKwp7yCFtY4UuWm3AROYrVSs3qhYYY
	y1GvKjNpQIM/Gig8DZOmjEWIhRJdifFuNY5w5JaothsWnHEyUDjNdj/kFEyJKLproR8GRDqqM54
	bEUbuYuC/EgSbwHxTHGNtyzHicvmqUg1pQAVcgYLguEMu0VbPmaM0Vw3aUEPTNggxEGROdIv9Oq
	5UimFkK/Q0P0hJfnBjtHjXNbPqE8Qb/r2rEWs5Ur//lbTQeKEE9jC+OJR6uVy4HnfXF4Ku5NcYJ
	SVa/Cn9cvOMuyL1WLysaJh9a6no0=
X-Received: by 2002:a05:6512:1318:b0:5c0:465:3fc6 with SMTP id 2adb3069b0e04-5c1bc8601a5mr14023727e87.4.1796209015137;
        Wed, 02 Dec 2026 02:56:55 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3ae8056f133sm96221291fa.38.2026.12.02.02.56.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 02:56:54 -0800 (PST)
Message-ID: <bdcb6846-bda9-4993-ae2a-a70da669ffff@linaro.org>
Date: Wed, 2 Dec 2026 12:56:53 +0200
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
Subject: Re: [PATCH v8 16/23] arm64: dts: qcom: sm8750-qrd: Enable S5KJN1
 camera sensor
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
 linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-16-a07210023c55@oss.qualcomm.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-16-a07210023c55@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 11:59, Wenmeng Liu wrote:
> Enable CAMSS, CCI1 and CSIPHY3 on the SM8750 QRD board. The S5KJN1
> camera sensor is connected to CCI1 I2C bus 0, uses MCLK3 at 24 MHz and
> connects to CSIPHY3 over a 4-lane D-PHY link.
> 
> Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
> Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
>   arch/arm64/boot/dts/qcom/sm8750-qrd.dts | 71 +++++++++++++++++++++++++++++++++
>   1 file changed, 71 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sm8750-qrd.dts b/arch/arm64/boot/dts/qcom/sm8750-qrd.dts
> index 75927e1f7b9ab0316781c64dbcc82d3394c414f6..020652e2b892e5dffaf79bffa139c1f997256f7d 100644
> --- a/arch/arm64/boot/dts/qcom/sm8750-qrd.dts
> +++ b/arch/arm64/boot/dts/qcom/sm8750-qrd.dts
> @@ -7,6 +7,7 @@
>   
>   #include <dt-bindings/gpio/gpio.h>
>   #include <dt-bindings/leds/common.h>
> +#include <dt-bindings/media/video-interfaces.h>
>   #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
>   #include "sm8750.dtsi"
>   #include "pm8010.dtsi"
> @@ -858,6 +859,69 @@ vreg_l7n_3p3: ldo7 {
>   	};
>   };
>   
> +&camss {
> +	status = "okay";
> +};
> +
> +&camss_csiphy3_in_port {
> +	camss_csiphy3_in_ep: endpoint {
> +		data-lanes = <1 2 3 4>;
> +		remote-endpoint = <&csiphy3_out_ep>;
> +	};
> +};
> +
> +&cci1 {
> +	status = "okay";
> +};
> +
> +&cci1_i2c0 {
> +	camera@56 {
> +		compatible = "samsung,s5kjn1";
> +		reg = <0x56>;
> +
> +		reset-gpios = <&tlmm 109 GPIO_ACTIVE_LOW>;
> +		pinctrl-0 = <&cam_mclk3_default &cam3_reset_default>;
> +		pinctrl-names = "default";
> +
> +		clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK3_CLK>;
> +		assigned-clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK3_CLK>;
> +		assigned-clock-rates = <24000000>;
> +
> +		vdda-supply = <&vreg_l4m_2p8>;
> +		vddd-supply = <&vreg_l2m_1p056>;
> +		vddio-supply = <&vreg_l5m_1p8>;
> +
> +		port {
> +			s5kjn1_out_ep: endpoint {
> +				data-lanes = <1 2 3 4>;

Drop 'data-lanes' property, the sensor does not support any other configuration.

> +				link-frequencies = /bits/ 64 <700000000>;
> +				remote-endpoint = <&csiphy3_in_ep>;
> +			};
> +		};
> +	};
> +};
> +
> +&csiphy3 {
> +	vdda-0p9-supply = <&vreg_l1f_0p88>;
> +	vdda-1p2-supply = <&vreg_l3g_1p2>;
> +
> +	status = "okay";
> +};
> +
> +&csiphy3_in_port {
> +	csiphy3_in_ep: endpoint {
> +		bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
> +		data-lanes = <1 2 3 4>;
> +		remote-endpoint = <&s5kjn1_out_ep>;
> +	};
> +};
> +
> +&csiphy3_out_port {
> +	csiphy3_out_ep: endpoint {
> +		remote-endpoint = <&camss_csiphy3_in_ep>;
> +	};
> +};
> +
>   &gpu {
>   	status = "okay";
>   };
> @@ -1081,6 +1145,13 @@ &tlmm {
>   	/* reserved for secure world */
>   	gpio-reserved-ranges = <36 4>, <74 1>;
>   
> +	cam3_reset_default: cam3-reset-default-state {
> +		pins = "gpio109";
> +		function = "gpio";
> +		drive-strength = <2>;
> +		bias-disable;
> +	};
> +
>   	sdc2_card_det_n: sd-card-det-n-state {
>   		pins = "gpio55";
>   		function = "gpio";
> 

-- 
Best wishes,
Vladimir
