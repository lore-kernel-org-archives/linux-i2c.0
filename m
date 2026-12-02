Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209366;
	b=S7nh76iwv5CLQxvLoaOVLJxZCWCfe308weRb3ETkYyH+eMT7EZo5m4ici6RPH7Q3N27h
	 i95tcaddv/5xt3FYqaz7TQnmMaBRYF6IMiHRYg2C/X3M8ji/JDNk1CbDMcHBmF6Q+9Qox
	 Y5fkFBlDdUTeMwmyXviE9SsRMB9hEEE/vruWjQW6I2oodJVmlEY6CAFdsp0ucUONCGjIH
	 TbMkYdOA5bt1ZVqcVAosF2/yNdzcaLR/ImWvRCCZWZqpFE0qiEq8QhF5JK4LPszm6+D4p
	 NnXqzS58aucKCqmLOEJqe1Exv+M4bgW3Roh8Bkwse50ZC2qIG9ONbwcgeOJOShIEZYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=siI+8s6Y0dYuwq1mczwrcSBMvpjCP1ReJV/UBQSdEcQ=;
	b=3aVQ8D4gE566VD/qt4hbc6Koxq88bLKEJo1vCYMqNVh9yOfST8GfJrDgbieXrS51W7Vd
	 Li7zl/u9Ed75F78G98QcEYYzYo5YRXPSnsoBDQl5QD5dF1OLWU/JZf7LjuUaVR83TVmAh
	 SkRR9Thq+PRIn9yg19hfpf+V6/4eFdaS3dgMBVLKkj4oTwvlS2DoBIuT/dJHiQsAHxhEE
	 0hsGYWhQyXizazuKDgnfvkNPuJ9h+rhn8vS2UE9remmdEiqDPsteZvOcqnG4M7cs+GGQo
	 KNypLiqPUPrquAMntz26TdFXj/3bfg7mvgV+7+Zd7u79Ie5MzrXzG0kUoJey6p/mRtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mShQlvNY;
	arc=none smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C6E1606A322
	for <linux-i2c@vger.kernel.org>; Wed,  2 Dec 2026 11:02:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C6E1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mShQlvNY
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c0f0e04628so1146755e87.1
        for <linux-i2c@vger.kernel.org>; Wed, 02 Dec 2026 03:02:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796209364; x=1796814164; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=siI+8s6Y0dYuwq1mczwrcSBMvpjCP1ReJV/UBQSdEcQ=;
        b=mShQlvNYinOK3DXfB/u5nTxtcyVUY+eDE80sEL7oo5f+3JeowuGwZqebN1+QxqlKP3
         RsMs69gp9F211+xazJElmqMsHILebYDBlLvGPNIhUFwn8UPe7azJkFM+MB1YY5TCajpz
         OXhzYlsWf4JKKNYQWbTiuPmKxtFynLkWTeFs/YX6HgUI21lXhsnSxyNhvUyMcFnMa62m
         rNALvSkE7ckKbQEytjtj/sxlPXYl5suy3/vGohxVrGzOJfImMH7blryo5qwS/4TvIvWl
         PKYS7iZQCpbnicfmgKMTZ/1XE0uDxGcSDhecF7S8MC/mfW6DW8qUEgeqam4Qle+c8zNZ
         SI3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796209364; x=1796814164;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=siI+8s6Y0dYuwq1mczwrcSBMvpjCP1ReJV/UBQSdEcQ=;
        b=bSCSNWjmUG44HL9FdPc0cRZStFRqISORQd9bjjaA3V8MsVKMx5bIwno6HxZkj5aSGB
         gb/5XhszlHKFMR+5d/7g38BAvY08XuozAzBGcNuwCcBnHJ0NHsnk9LRA/c6Tuph89Sd4
         yUnLhlvJLY0KuBoxai/t1AGXNingqC3KkNUNqtWoIpIZXcZMZLFFC01x7Dbk+3ZkLitl
         Ac2FWWNbtfjuvgGKqw95BJNz0rs0cdQRMxlwVRu7MwMzXwEMLx9AG7oDFhUUILSg58JC
         lWGdi75LMk+zX9d2uYXeqBU5DKz2vMxOYNNFl/rymrx00uFaWl0zv0IMYPLflEsqRxOg
         kmTw==
X-Forwarded-Encrypted: i=1; AL+hErHl2StI/Ynu1fK5x/HhK4enj/2Nun7UXk5stmbxUIJQrE7b5dmLHEOGRo47oiCFXV4VAw+uW2wal88=@vger.kernel.org
X-Gm-Message-State: APuU4Z9YvSZbFkSJEsPbz1jhYMtdv4ifPwJkKAK55Web9GtyBF/oUDvG
	1LUyvaq3hRtDDc+hF/EkNRfy+3PE+W9alJRHzXL8vfXg3zeqoJmMLMlpe8USfCAMCMc=
X-Gm-Gg: AZFdTZfBs+QPOqL2r/aYgy3h7oCU7ELu5X01vtUyF5iGQ+LW7DsBkpWl/E+mqBqc6aL
	wMcd8r/2BG7lVyKeZWWi5/8X4BiUV9O88z0+drvDl31rhcw//PAQ9g8O87YsFbTvTuvnVaMcmEm
	bQVoy69auscjNHRWtl5PCqSj/nWz5k2pOauY0fJYbRCndNn7oDgWuccV2n5uNWe0Oct2h608dYX
	VUbjbpXJFxPF8tkj1atxLrVTe464ptvNCOyK/XGIEU/CeNWQ3KC4Qo+BjAqhuxxJ0lLdMJ/d09R
	1BrV1zxrVUvDwXA9tMKZzvekKUd3Pgqjt74nffaWxZiPpSzhDT/geM+52Zb/gKU4VwHBz3++lH9
	syN0/PBQ4mcL6J0mixTd1/xwz9TNF3gqQp5UZk1aa/CfBUfl1JpBde1P/STMv/H5kjh34kzEjfV
	aaJ3LN6qBb6wQFyxCJgx8rpxJ2FWkFZOG3z92osF7ad4lGcR7QYcvhzCA+EMb66od0pUZjOYPMB
	E7SHuTPYK7sj2RKwV0SRmWhjmKMxU7MMEq0HncEE8W7/M0nnpuPoQPI385H0wHhdHdZuU6SKXO6
	VLKElNxi1lhN23vbmyGLt5rQ5c/3+J/hO1NE97Is+gehO/wS1iIAHrtF64bI8QkiolHfJ7DZ+mb
	OTWpKpw==
X-Received: by 2002:a05:6512:4481:b0:5c0:ca1:46d3 with SMTP id 2adb3069b0e04-5c1bc7c5ee5mr12051349e87.5.1796209364198;
        Wed, 02 Dec 2026 03:02:44 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd080528sm9539954e87.83.2026.12.02.03.02.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:02:43 -0800 (PST)
Message-ID: <3bfe318b-2222-4bae-8358-057565f06fb8@linaro.org>
Date: Wed, 2 Dec 2026 13:02:42 +0200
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
Subject: Re: [PATCH v8 20/23] arm64: dts: qcom: eliza: Add camera MCLK pinctrl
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
 <20261202-add-support-for-camss-on-sm8750-v8-20-a07210023c55@oss.qualcomm.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-20-a07210023c55@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 11:59, Wenmeng Liu wrote:
> Add TLMM pinctrl states for the camera master clocks MCLK0 to MCLK4 on
> Eliza so camera sensor nodes can select the MCLK pin functions when
> enabled.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
>   arch/arm64/boot/dts/qcom/eliza.dtsi | 35 +++++++++++++++++++++++++++++++++++
>   1 file changed, 35 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
> index 3bc3c9413f57546c981622f139cc533d83a030e5..5fe04303647055138c8619c745607b12f314dc21 100644
> --- a/arch/arm64/boot/dts/qcom/eliza.dtsi
> +++ b/arch/arm64/boot/dts/qcom/eliza.dtsi
> @@ -4027,6 +4027,41 @@ tlmm: pinctrl@f100000 {
>   			gpio-ranges = <&tlmm 0 0 186>;
>   			wakeup-parent = <&pdc>;
>   
> +			cam_mclk0_default: cam-mclk0-default-state {
> +				pins = "gpio65";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk1_default: cam-mclk1-default-state {
> +				pins = "gpio66";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk2_default: cam-mclk2-default-state {
> +				pins = "gpio67";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk3_default: cam-mclk3-default-state {
> +				pins = "gpio68";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk4_default: cam-mclk4-default-state {
> +				pins = "gpio69";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
>   			cci0_0_default: cci0-0-default-state {
>   				sda-pins {
>   					pins = "gpio70";
> 

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>

-- 
Best wishes,
Vladimir
