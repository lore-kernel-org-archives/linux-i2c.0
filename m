Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210693;
	b=RjohFxskGpRFbPAGccvkFCikr+r+UiGHQOYMYW4BaYhsgDB44CcqelyVQrbJ86N5e4YW
	 d04CTtPOT4wWSbwhbDUDoqR0gxWDTJwbwchHLZunUX44sFuQqx23sOXfH3KeKTF5pCgOl
	 FDfqIgC3ozNzujibvcF9+nmX/mb3QqXoINIA8iGoEBIaE6qkKBqCg9PDg39VBpi9JboOR
	 kRfIGyy+2/FzMOc5ni7lZfKb/f+mZLuvhBJupWzFjhZ5UmIVMYBRa32YWE6HmV8old9oW
	 kokTyswJvcEcs6kJ1Sr4XH1eoQOGZdN2quKcvkUxks7lkYgj+mMwFwxvWBbAhBMzYYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=vwsPQAa5dXv8NDVwWbsvo6jL30bVaDm/6B4sx/1QvHM=;
	b=jxp5v9soux48yjqYfmqa/aGdOuEOkv0jZX/501/lqPbC3TYicebCTnKlRB7kDD6fxf/B
	 Yglm5U9ggVG+RD2McuCDDICa3mV5GEgEnBJ8UjqDMkQAtro2ka9WrlCKvKWPxg0NnNRHq
	 vRCAYiuMnPsdaTACCXFC7selWyzQBjH4QR4eS7Po4yuQPoOeAM/n9DHQBz2BPLKPXuUxp
	 TVA+fs5jOZ/+At+1IHHiqXsNRvJ+lXnORXW0VyGSKEsLta1P3jWHhTtNU3tHuFiFSprua
	 dH07O8wTcwW/0ioiM61VE3i1nZ2oGr3hh6StNVmr4RClAVv0o5hfM/667yrR/dWlc4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Nzcl0aPe;
	arc=none smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58265606A327
	for <linux-i2c@vger.kernel.org>; Wed,  2 Dec 2026 11:24:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58265606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Nzcl0aPe
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3adfb744fa6so10664971fa.2
        for <linux-i2c@vger.kernel.org>; Wed, 02 Dec 2026 03:24:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796210691; x=1796815491; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vwsPQAa5dXv8NDVwWbsvo6jL30bVaDm/6B4sx/1QvHM=;
        b=Nzcl0aPejFcetyfsHCBwufITEHhgRF0zl8FrsEymInjLM1PO2Octm/42XYPR5uOWND
         FpLUVO4+PeyAkZFosccoqxP93iyKtIy5l4O3eV7uOikCOacAYirkEXCAH0HAVzG9ozdn
         ie61JjTqPusozq/rirgC6bJKXtFxTIP2GDrJ5Fp2dltPmcaHr0lt9mEAm3S+TV43LwH0
         2rk9bYttSkgrBsNF0m5NqlzUiyh3TCXvfW6raj3xBmPfjUp7niWFG0j9jCjj8W/B5TaD
         DjI7SaWJFqcaGkNtFtxVEM2L7l4rLZ3wTH3QjGPTmyCebrOViJRNoF16eLaIDY6Q57Ad
         uVIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796210691; x=1796815491;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vwsPQAa5dXv8NDVwWbsvo6jL30bVaDm/6B4sx/1QvHM=;
        b=qMevCTM1U/HdgCz794ELAtOJcFL2XPVWsCAbN3RPzPuDTfMp8pfuEa28GOgzRRn2cs
         6pRi5qE5Yc6B8xPPP0cH5L0EOBcgmC3IQSlvGYqZBlSza7L6qEhbg+qz1P88IL4a5fs7
         NzAtM6TwwzzKljawRlWECv0Z8MHoeptguD+dJE9yZ1+RMEYtlBTkEL1ht4QSjcqCWL6e
         eIuJcgypQzRmLPcdLjEwN6JONR5rBYQx9YP2iKNz2xZcuttMxdDwgFXU/VlHKPdDP8Ds
         DvsDIrUyZAAb3AgooLDXhwBRuD47jABYI2Ki+B5ulPVYpgQJZxD2b9p/ICGzi2AgtCxb
         HxHw==
X-Forwarded-Encrypted: i=1; AL+hErE6RIjd7i/MU1cX7uOilYfC7fE6AT55MSSzxlYbG3GTd7NWDdUsqO+BA9o6frPkrQtrKMbZ84u3Dt8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+RrrIKSOHNbpY3p9aloAdE4FkeVtHU7ZvUrDLDaQ09nl8nYtin
	lnpx+WIgtnt2tAICXib/sn5yKGE+4Iz4esEnGulHt8WDLJ4HRFgipwC8xNZkqf472I4=
X-Gm-Gg: AZFdTZeLitJz+D8tY5ECI6CSih9EyFF/pJ4seL+bgg5+Xh9Y2zlhwLFd8AoDF3yDbxn
	XXZmh3ieNuaeCmxjrY+WoEPNZe3LrSYdj1tZ9m5bhXPQS9OzSg3S78Rpl7fxCikcuukCP4yZ8Qs
	CDJ8DzH+dsICfl/uD7t2eBvAc0W6KHC8MBjuvB1PbS9BWSKujygXHlhpZE8nP9Ze0oBSCraEr6F
	pSEbdJ1uLJqmnCvtHkkUTzoNXn2zMO2TUKXkupgyAQSVxNFOxRcQju2B+jf8fcl/pKojVNcjRLT
	g2MyEF4o9fdEopQbnrlHZe++KEpLSXOM86obKQYjDiokwsN2S+ljzPSYFSVNmIT10lLmDkX3gtW
	XyHxyQES/Suc3hmrVm/l5dW1PFEhj7TGXVDiqPm8hT3oK1SuTbldfP1j0Da4wEMaxIh9n4Z6GdC
	tl4o9NM0N2wbi7US7zOeURQrJ6OIX+gx6w0fECZbOvTl2h95QYcYEuH6+/OWgMQnI3mUsPQn4Lu
	MqRCUrWRIaDEvc1ssKWA/r0rrXUUJpDJG6pD4Fo8txpHmLjmI7FxnsVesclvMhoTu7FCFc7KEYd
	ETxM8v1STRyWPKAcMqYyY3Vs2sKG5LemgeeUlrIFsNDWRe0KugrfzjtV0WZmce/xtuL7/8mO8BI
	ViMo+Ltnb/E7IalX9ckMrh2TPCN0=
X-Received: by 2002:a05:6512:65c9:20b0:5c3:17a6:7bb6 with SMTP id 2adb3069b0e04-5c317a67d6emr6805767e87.5.1796210690485;
        Wed, 02 Dec 2026 03:24:50 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd06d1efsm10026438e87.72.2026.12.02.03.24.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:24:50 -0800 (PST)
Message-ID: <c1c0664f-b917-4c7c-9aa4-7e5b19f93c0b@linaro.org>
Date: Wed, 2 Dec 2026 13:24:49 +0200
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
Subject: Re: [PATCH v8 23/23] arm64: dts: qcom: eliza-evk-imx577-camera: Add
 DT overlay
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
 Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Loic Poulain <loic.poulain@oss.qualcomm.com>,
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
 <20261202-add-support-for-camss-on-sm8750-v8-23-a07210023c55@oss.qualcomm.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-23-a07210023c55@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 11:59, Wenmeng Liu wrote:
> Add an overlay for optional IMX577 integration on the Eliza CQS EVK,
> shared by the eMMC and UFS variants. The sensor is on CCI0 I2C bus 0,
> uses MCLK0 with its reset on GPIO8 and connects to CSIPHY0 over CSI-2.
> The overlay enables CAMSS, CSIPHY0 and CCI0.
> 
> Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
>   arch/arm64/boot/dts/qcom/Makefile                  |  4 ++
>   .../boot/dts/qcom/eliza-evk-imx577-camera.dtso     | 84 ++++++++++++++++++++++
>   2 files changed, 88 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
> index 19310879349d0d9292bd48e5da54d9938ec92deb..e50c01c66e5864ba633f34ccfe6a941282b55a32 100644
> --- a/arch/arm64/boot/dts/qcom/Makefile
> +++ b/arch/arm64/boot/dts/qcom/Makefile
> @@ -16,6 +16,10 @@ dtb-$(CONFIG_ARCH_QCOM)	+= apq8096sg-db820c.dtb
>   dtb-$(CONFIG_ARCH_QCOM)	+= apq8096-ifc6640.dtb
>   dtb-$(CONFIG_ARCH_QCOM)	+= eliza-cqs-evk-emmc.dtb
>   dtb-$(CONFIG_ARCH_QCOM)	+= eliza-cqs-evk-ufs.dtb
> +eliza-cqs-evk-emmc-imx577-camera-dtbs := eliza-cqs-evk-emmc.dtb eliza-evk-imx577-camera.dtbo
> +eliza-cqs-evk-ufs-imx577-camera-dtbs := eliza-cqs-evk-ufs.dtb eliza-evk-imx577-camera.dtbo
> +dtb-$(CONFIG_ARCH_QCOM)	+= eliza-cqs-evk-emmc-imx577-camera.dtb
> +dtb-$(CONFIG_ARCH_QCOM)	+= eliza-cqs-evk-ufs-imx577-camera.dtb
>   dtb-$(CONFIG_ARCH_QCOM)	+= eliza-mtp.dtb
>   dtb-$(CONFIG_ARCH_QCOM)	+= eliza-nothing-froggerpro.dtb
>   dtb-$(CONFIG_ARCH_QCOM)	+= glymur-asus-ascent-qn10.dtb
> diff --git a/arch/arm64/boot/dts/qcom/eliza-evk-imx577-camera.dtso b/arch/arm64/boot/dts/qcom/eliza-evk-imx577-camera.dtso
> new file mode 100644
> index 0000000000000000000000000000000000000000..6f66fd0b68414548e4b2a9a4bcaf97257368d7c2
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/eliza-evk-imx577-camera.dtso
> @@ -0,0 +1,84 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +/dts-v1/;
> +/plugin/;
> +
> +#include <dt-bindings/clock/qcom,eliza-cambistmclkcc.h>
> +#include <dt-bindings/gpio/gpio.h>
> +#include <dt-bindings/media/video-interfaces.h>
> +
> +&camss {
> +	status = "okay";
> +};
> +
> +&camss_csiphy0_in_port {
> +	camss_csiphy0_in_ep: endpoint {
> +		data-lanes = <1 2 3 4>;
> +		remote-endpoint = <&csiphy0_out_ep>;
> +	};
> +};
> +
> +&cci0 {
> +	status = "okay";
> +};
> +
> +&cci0_i2c0 {
> +	#address-cells = <1>;
> +	#size-cells = <0>;
> +
> +	camera@1a {
> +		compatible = "sony,imx577";
> +		reg = <0x1a>;
> +
> +		reset-gpios = <&tlmm 8 GPIO_ACTIVE_LOW>;
> +		pinctrl-0 = <&cam_mclk0_default &cam0_reset_default>;
> +		pinctrl-names = "default";
> +
> +		clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK0_CLK>;
> +		assigned-clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK0_CLK>;
> +		assigned-clock-rates = <24000000>;
> +
> +		dovdd-supply = <&vreg_l7b>;
> +
> +		port {
> +			imx577_out_ep: endpoint {
> +				data-lanes = <1 2 3 4>;

For instance note the difference, here the 'data-lanes' property is
justified, because the sensor supports another option of 2-lane interface.

And even here it may be removed, if there is a match with a selected
"default" hardware configuration, though I didn't check the .yaml,
if it is the case or not.

> +				link-frequencies = /bits/ 64 <600000000>;
> +				remote-endpoint = <&csiphy0_in_ep>;
> +			};
> +		};
> +	};
> +};

-- 
Best wishes,
Vladimir
