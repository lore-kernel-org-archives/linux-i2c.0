Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.215
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635112;
	b=E4/8jMGbQK/3LeInMXzSfoZufny6ANEVjHdptp8ehMavhaLsasbENZveB6omEj73DOft
	 7FsAEYpuQiV9Q1kSfgXskHIpjjNGKXiCytwp47C2XK/Z9dBKaeq78pe+kOQgELY8nDoS6
	 ImWYMEvOW7Dph0B7aYNxuprKzTsRb3Gp9QL6VYzbxzkHhzhbuw/LMSjfW46vn8d9eUoH7
	 3h5xxg2AD9ZWoD5ztGQW3+xWxpEMLGsp7BetnKgUUnHeL+heI6QHDXp3wK1RdbGRhElK9
	 Ojgh7om58Izf8DC3WfEzR04xpwTG4ERSL+YeRetAtXeZojftCeanjsdBmZYiMRUhX8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635112;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=jX0RVk4p8YFyFC7QU9v1bWDlavd6URtQHDpXvBZLcs0=;
	b=FnjMNyWsv5SoLnJ2LFoalShmmpqzOc4VTZX4dZaff81hCeYbdyG5ngCE5V0GrHr6EbZa
	 2hLlQ8Sm/79TAKLiUTDWOFr9CMzfWFOYB1qfJN8qjHRu5+kFROPNR+yr/TUTQniBAvYjg
	 Xdtjx7Lk/EQUYRHzFMpqxfw4VrGFQ53NXo3A3iR1zd7raLq7GCCNo2qD1bopNUgk0u/qY
	 7Jadj+Qg6BGghFvkTYCVvIwbA3AV5/Ly4UbP1XrExUh++D+ow8Lsf40KvcTt+iwBL6YPD
	 2DrsWTzlmE4ARmSOR5RDLLBIKjoN6+rsWQ2VOoxEIu5+x/SrgsdXOU5s+Tuo6F5I/Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=packett.cool;
	spf=pass smtp.mailfrom=packett.cool;
	dkim=pass header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=MtwfS4I8;
	arc=none smtp.remote-ip=95.215.58.215
Received: from mta1.migadu.com (out-215.mta1.migadu.com [95.215.58.215])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 949DE606A321
	for <linux-i2c@vger.kernel.org>; Mon,  7 Dec 2026 09:18:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 949DE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=packett.cool
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=packett.cool
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=MtwfS4I8
X-Envelope-To: linux-i2c@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=s+KX6pelsNf12Ht8wII83U4tdPdIqyS21mrzv3zLaB8=;
 c=simple/simple; d=packett.cool;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796635109; v=1; x=1797239909;
 b=MtwfS4I84h0m6LPlOBhCB0Nnw5jzOufA+VSSWeKMHCSyxNQuJhWCPbHiUvpNnIyfgz94p8hn
 rR0uBwPPO7CQIAC2PCpHmJo+rw29y9dhEi5nVa2wssDtjs0aWMoKcXZXd09BFTcwvJ7TfeyY0AH
 kDmQA9SnmsFy3X7CbJymeW1Bm+CksJFmUjLuSQ3fdVFPSSHWx/OdIOgcL6talYJhlDKunr9TBo8
 1P3Krsf0FbpGoVK3H0apwLmRU+O549++EYnnci6iWHN2Kceju7fUCK/On4GkcZozGi6HyqAojJv
 ypwFnWbVAhgMppXo0djUBZqQU176RJaXqaCQ/DBccPzNQ==
X-Envelope-To: linux-i2c@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 35d8ce7544b0399e;
	Mon, 07 Dec 2026 09:18:29 +0000
X-Mizu-Trace-ID: 35d8ce7544b0399e
X-Migadu-Flow: FLOW_OUT
Message-ID: <a22cb762-3898-46a4-ad70-d7545a74ea6f@packett.cool>
Date: Mon, 7 Dec 2026 06:18:19 -0300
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sc8180x: add CCI nodes
To: robertijtsma@gmail.com, Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
 Wolfram Sang <wsa+renesas@sang-engineering.com>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261207-sc8180x-cci-v1-0-ecab520a9597@gmail.com>
 <20261207-sc8180x-cci-v1-2-ecab520a9597@gmail.com>
Content-Language: en-US
From: Val Packett <val@packett.cool>
In-Reply-To: <20261207-sc8180x-cci-v1-2-ecab520a9597@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


On 12/7/26 4:50 AM, Robert Ijtsma via B4 Relay wrote:
> From: Robert Ijtsma <robertijtsma@gmail.com>
>
> Add the two Camera Control Interface (CCI0 and CCI1) I2C controllers and
> their TLMM pin states to sc8180x.dtsi, left disabled by default for
> boards to enable.
>
> Verified on a Microsoft Surface Pro X SQ2 (SC8180X), where CCI0 bus 0
> and bus 1 connect the rear OV13858, front IR OV7251, and front RGB
> OV5693 camera sensors.
>
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> ---
>   arch/arm64/boot/dts/qcom/sc8180x.dtsi | 140 ++++++++++++++++++++++++++++++++++
>   1 file changed, 140 insertions(+)
>
> diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> index a85e3211958d..401b4db6a4d5 100644
> --- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> @@ -2417,6 +2417,70 @@ tlmm: pinctrl@3100000 {
>   			#interrupt-cells = <2>;
>   			gpio-ranges = <&tlmm 0 0 191>;
>   			wakeup-parent = <&pdc>;
> +
> +			cci0_0_default: cci0-0-default-state {
> +				/* SDA, SCL */
> +				pins = "gpio17", "gpio18";
> +				function = "cci_i2c";
> +				drive-strength = <2>;
> +				bias-pull-up;
> +			};
> +
> +			cci0_0_sleep: cci0-0-sleep-state {
> +				/* SDA, SCL */
> +				pins = "gpio17", "gpio18";
> +				function = "cci_i2c";
> +				drive-strength = <2>;
> +				bias-pull-down;
> +			};
> +
> +			cci0_1_default: cci0-1-default-state {
> +				/* SDA, SCL */
> +				pins = "gpio19", "gpio20";
> +				function = "cci_i2c";
> +				drive-strength = <2>;
> +				bias-pull-up;
> +			};
> +
> +			cci0_1_sleep: cci0-1-sleep-state {
> +				/* SDA, SCL */
> +				pins = "gpio19", "gpio20";
> +				function = "cci_i2c";
> +				drive-strength = <2>;
> +				bias-pull-down;
> +			};
> +
> +			cci1_0_default: cci1-0-default-state {
> +				/* SDA, SCL */
> +				pins = "gpio31", "gpio32";
> +				function = "cci_i2c";
> +				drive-strength = <2>;
> +				bias-pull-up;
> +			};
> +
> +			cci1_0_sleep: cci1-0-sleep-state {
> +				/* SDA, SCL */
> +				pins = "gpio31", "gpio32";
> +				function = "cci_i2c";
> +				drive-strength = <2>;
> +				bias-pull-down;
> +			};
> +
> +			cci1_1_default: cci1-1-default-state {
> +				/* SDA, SCL */
> +				pins = "gpio33", "gpio34";
> +				function = "cci_i2c";
> +				drive-strength = <2>;
> +				bias-pull-up;
> +			};
> +
> +			cci1_1_sleep: cci1-1-sleep-state {
> +				/* SDA, SCL */
> +				pins = "gpio33", "gpio34";
> +				function = "cci_i2c";
> +				drive-strength = <2>;
> +				bias-pull-down;
> +			};
>   		};
>   
>   		remoteproc_mpss: remoteproc@4080000 {

FWIW, my version of this chunk looks like:

             cci0_default: cci0-default-state {
                 cci0_i2c0_default: cci0-i2c0-default-pins {
                     /* CLK, DATA */
                     pins = "gpio17", "gpio18";
                     function = "cci_i2c";

                     bias-pull-up;
                     drive-strength = <2>; /* 2 mA */
                 };

                 cci0_i2c1_default: cci0-i2c1-default-pins {
                     /* CLK, DATA */
                     pins = "gpio19", "gpio20";
                     function = "cci_i2c";

                     bias-pull-up;
                     drive-strength = <2>; /* 2 mA */
                 };
             };

             cci0_sleep: cci0-sleep-state {
                 cci0_i2c0_sleep: cci0-i2c0-sleep-pins {
                     /* CLK, DATA */
                     pins = "gpio17", "gpio18";
                     function = "cci_i2c";

                     drive-strength = <2>; /* 2 mA */
                     bias-pull-down;
                 };

                 cci0_i2c1_sleep: cci0-i2c1-sleep-pins {
                     /* CLK, DATA */
                     pins = "gpio19", "gpio20";
                     function = "cci_i2c";

                     drive-strength = <2>; /* 2 mA */
                     bias-pull-down;
                 };
             };

             cci1_default: cci1-default-state {
                 cci1_i2c0_default: cci1-i2c0-default-pins {
                     /* CLK, DATA */
                     pins = "gpio31","gpio32";
                     function = "cci_i2c";

                     bias-pull-up;
                     drive-strength = <2>; /* 2 mA */
                 };

                 cci1_i2c1_default: cci1-i2c1-default-pins {
                     /* CLK, DATA */
                     pins = "gpio33","gpio34";
                     function = "cci_i2c";

                     bias-pull-up;
                     drive-strength = <2>; /* 2 mA */
                 };
             };

             cci1_sleep: cci1-sleep-state {
                 cci1_i2c0_sleep: cci1-i2c0-sleep-pins {
                     /* CLK, DATA */
                     pins = "gpio31","gpio32";
                     function = "cci_i2c";

                     bias-pull-down;
                     drive-strength = <2>; /* 2 mA */
                 };

                 cci1_i2c1_sleep: cci1-i2c1-sleep-pins {
                     /* CLK, DATA */
                     pins = "gpio33","gpio34";
                     function = "cci_i2c";

                     bias-pull-down;
                     drive-strength = <2>; /* 2 mA */
                 };
             };
         };

..probably due to copy-pasting from a different source, heh.

> @@ -2957,6 +3021,82 @@ videocc: clock-controller@ab00000 {
>   			#power-domain-cells = <1>;
>   		};
>   
> +		cci0: cci@ac4a000 {
> +			compatible = "qcom,sc8180x-cci", "qcom,msm8996-cci";
> +			reg = <0 0x0ac4a000 0 0x1000>;
> +
> +			interrupts = <GIC_SPI 460 IRQ_TYPE_EDGE_RISING>;
> +			power-domains = <&camcc TITAN_TOP_GDSC>;
> +
> +			clocks = <&camcc CAM_CC_CAMNOC_AXI_CLK>,
> +				 <&camcc CAM_CC_CPAS_AHB_CLK>,
> +				 <&camcc CAM_CC_CCI_0_CLK>;
> +			clock-names = "camnoc_axi",
> +				      "cpas_ahb",
> +				      "cci";
My version also referenced CAM_CC_SLOW_AHB_CLK_SRC and 
CAM_CC_CCI_0_CLK_SRC but that seems unnecessary, SRCs shouldn't 
generally be here..
> [..]


In general, this is correct, but what's the rush? CCI is not very useful 
w/o camcc :)

I've been waiting for SM8150 camcc patches to land first, and then 
submit everything sc8180x camera related as one big series..


Thanks,
~val

