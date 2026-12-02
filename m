Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209658;
	b=gUHEKevYBw4Vw12A8MypDYkmk+QapkoRBoRPxCaxQ7boo9Xk6qs4bk1h5+nhlGmeQcYe
	 4x7AnjU0fNvl8EsxgnkZJo31mVXubjQabnrY3w2/0VeRt8QbXFo3RQ16x4zaYEZbU5xY2
	 +UqV7Na1lFCPQjXMA8eorUc2Q/izqBc+7gfwhgWoiR204XLISyPTinjzcMFNda1mzH1TZ
	 DTX4+Mfepwr+0uUBmtBjYZca336HX+8Ho/dSPSSlvRWDyRlLHm1RQC23FMSIuZQoNTpvs
	 pBi2Y+JUqUSfQOStWXSNecVPNIElk4JJTtqe42aubovRKIK3ZPeNFalXlMVJN16JepQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209658;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TpTr/jOu+Q43uolkJdVs3OZqh0iBW77i0XzYlEiWFiE=;
	b=mp4Pyu2XWFktycMSI4d7yyYFfmvK+v++ZDGLafm/2/Q3GDv7Yq8gQAvf/hYVMlHVCAkT
	 NVMLX0s1JegWeMgr+jxgOJpidTURslNnPnIp44CKLH9P8Emlszobk6LBzXOePpcyWEwQx
	 F75o66S9fk7fKNAnCG0oZMXdoTi5VlRdtKPJh80xjM2eQKDXvarrj0WW4020IDyM5zRsL
	 ZDK5QOGblQxkRx4opFOLVuR6DL3AUPZVmrx51vaMRLECw8jOW3ghJEtFS8TlenZRp2DZI
	 sut1RsidIzjYpjynKv3q7uYZTjUY63NodwG1refmFKY64gWFF0B/TA7zn1mbz3IO7XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oBx15SaW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qu3KUzjA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 381C2606A327
	for <linux-i2c@vger.kernel.org>; Wed,  2 Dec 2026 11:07:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 381C2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oBx15SaW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qu3KUzjA
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p9c9018885
	for <linux-i2c@vger.kernel.org>; Wed, 2 Dec 2026 11:07:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TpTr/jOu+Q43uolkJdVs3OZqh0iBW77i0XzYlEiWFiE=; b=oBx15SaWDdABfNZJ
	HO9sWzXk2nC0PQNGBzDpM1n0r0UWl4lkMHwRDeLdOCNcOoL1cAeOTRWfTBmi3He+
	Kht3WQGqOrIFg1enrXWkOM16P4JDLlaAEYwpkGlB5040dk0+ZAY+A0k+kv1rfhIG
	mwGy38KP49E/MS0D6VGCfZ+y9GLZC1+NGiSOZJoZsfLaoesAIF1U/TqyOFYHbrXN
	fYwCcF+is3/LoLBGC+7QNi30I9jOukPOVHYyEvLM2Fjp1Z/+zyJHeWqz38eLTvki
	zj98eNut0r8Uh/lMLY3QkYqhAxMZxjHh+GcB6mxyO1W5PeSQOVSHR0bhxqJ9weAJ
	FpaIuw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k0b7e8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Wed, 02 Dec 2026 11:07:36 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d414ff1e9so230446801cf.3
        for <linux-i2c@vger.kernel.org>; Wed, 02 Dec 2026 03:07:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796209656; x=1796814456; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TpTr/jOu+Q43uolkJdVs3OZqh0iBW77i0XzYlEiWFiE=;
        b=Qu3KUzjAcMYc8Hlz8drwQa3/yzqO7gLFqiBXUC3Mk9+7Euij/6i/hjHdOr2Nye4PZ8
         MZKflZay+m9mr9eoQablqxeneTaksSkb2rDAb38PgmeMOBIpLFLEtTjEf2ItM+AgRNO3
         xsSDmbnjymEc2BKmnOxIkiL5C5HyVIKfOOYlKP55SxTI2fDMHHFWRXrl0IC44KaqDAti
         iQODDHcY0GpANNUjWUq38V9ytENx9S7yjHgpOfsQiYoEqZEFfweHTrXTqcyf3UPjc7De
         F0UT5YAuGhJhV+Pod9lpAkEsJeZmIPmcZYAfOmNGroSmvdv343j52tLYf6xkJPeUeaDp
         eyhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796209656; x=1796814456;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TpTr/jOu+Q43uolkJdVs3OZqh0iBW77i0XzYlEiWFiE=;
        b=gmyk+Yvm4KolOuyA0gXZh2iFl+gr2zpnBxaf4M5iZSNhs0qKESynq4g2smOjxoNKEC
         NUiS36HbPJSH0yLRFKtsyAw2Na7HdNl3Z2Mj199Ijpz/mnLtXSi/7MGjAY23d6eFxvyj
         4WO33DrPdSsMR0J1fRIb2nt1zy3E7/utvVhMxJj+i++n3+appEhOOVyNrDYhnKKhEJRX
         Kv/fHhVvGdHo1O/gbt0z7BaYyYl1ba8lF1Iv35jyPFW0QuXaTtoBoPIsc8BFNzQBRkOp
         Lx0UoJ5xoq53pYyKZY317vGDFKM+qed39ff4cQhX5/OfdMVOlrMQ5f8ywV55wNmL9jyp
         mymA==
X-Forwarded-Encrypted: i=1; AL+hErExBlLasi7igN4VneroesulGWg0pr6gxUyYsF8qsDV7D6rS+n4DQOUsGH1Pa1I6b54KFmUlcc6TN+I=@vger.kernel.org
X-Gm-Message-State: APuU4Z8h430NNCwlxv105mRVqmhzejFoYCgdmeH60iOQip3vgFuBnWAn
	nq0K9XSsYabTK3zwbNeo1Cd85Tq6LGf3CYXQAizY+Wpd3OrQktEg9hqizs3wl7Klg6WYsglbx/C
	JZFKx/iPZ8NSSRdUve4Jh/kQJ2CZTvTeeYMxZ6WFIm3xuWx3lBbQxEzG/h34Qyms=
X-Gm-Gg: AZFdTZesKc1FzcyH7+14cyfUFBZgLTt6sasPPH+4a6tsmvqVaeKpepW4tLnKSFlzYH7
	akmt1diewqXiCiyMyxfjXxe0ve57ycMg+deO9K+RwXm+oXrypZ85t2ZFuP6T4CCAK31JOguRzOg
	0suYzdzM02zm5u4/wdNFa41I3Z4vZa0VdpEx4dJUbh5NjZNEZsq+mRXlI8bpRfOgDbA0tCvoI7V
	GvL2AeIP188ryRJ60qOh7chCCrf0jud/1Xg72zTjQvyMYAwd56aW22xHKu1p55lhajiDSUk7vwI
	jtCLw9B4W0yP9KXs52XWS4P93c3vWbr3yP000xaZv/RVcwL7eXuAM/1XfFMSRENtol4vnIrKd2M
	4GyBTagZRxE42TynS2USV00hZw9XcRo8eTGoSfVkB1nCGwmb9vOlkRHacG2XxDzF0OxkGo9uEp5
	CeN6E4yHKAjDb+joZHdf+AqI8UjRkTdN2JtEgf
X-Received: by 2002:a05:622a:4d93:b0:55d:32ed:38c0 with SMTP id d75a77b69052e-55d76ac6dc1mr784256891cf.67.1796209655782;
        Wed, 02 Dec 2026 03:07:35 -0800 (PST)
X-Received: by 2002:a05:622a:4d93:b0:55d:32ed:38c0 with SMTP id d75a77b69052e-55d76ac6dc1mr784256571cf.67.1796209655330;
        Wed, 02 Dec 2026 03:07:35 -0800 (PST)
Received: from [10.111.164.109] (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a2806dsm342719056d6.45.2026.12.02.03.07.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:07:34 -0800 (PST)
Message-ID: <6b9d0449-102c-4373-81eb-68abc87122d1@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 19:07:25 +0800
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
To: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss
 <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-16-a07210023c55@oss.qualcomm.com>
 <bdcb6846-bda9-4993-ae2a-a70da669ffff@linaro.org>
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
In-Reply-To: <bdcb6846-bda9-4993-ae2a-a70da669ffff@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NCBTYWx0ZWRfX+VpD75PBq/5T
 aSATKMPdXi++HpqvXbJTfm5tS+yq9D2hFbuc7mNlsctjLmeDWBaQyikWnTuw4WMCKrzul0gY7Vv
 W8/jZmPz7xLqsqhmxQfr5svn40Mv4KakgEoehkEP8imZxhau4i040pqQM0jMSwB7mpduX9x9cIL
 3DVo9oyN1b0Uo0cH3SAGLwLqln37vx3YA0p9LUO0/u4OwpjcLBAVhRAIes7HdaIfL7H0mKy9ZZS
 zZk2hQsLyZodVMK0lpq76Cz5jHIHfJ9Yb2WaDUR4VuAWDsMRsAQi6lcrGivGOR71+TeMOaKnToH
 G/8ZnruQ/s6ynkOg+dFQIysUt7qk/CxbWgfnt4zGP6ZMzn4ijwrQ92wBnJNBYt6imUAVEAgfoPJ
 s06JetTOCzgQlo4q+k4eoYL95cT8iHEIh0fj7AZ/l9BWldyD/WrF3tr6S5rVFeMT5K2jwklzAx7
 WNp+akK8tDRrUGYF90A==
X-Proofpoint-GUID: V76dfZYktTqNclsWBKFXLQla1cSMTpUS
X-Proofpoint-ORIG-GUID: V76dfZYktTqNclsWBKFXLQla1cSMTpUS
X-Authority-Analysis: v=2.4 cv=I+Tw19gg c=1 sm=1 tr=0 ts=6b0ffbf8 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=Gt2iTHt2idzIfhRJ4fgA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NCBTYWx0ZWRfX4egFY6brvc1h
 1dwxDy1X8MD3oOHVFR7Ls/2q4WKeNV7qoeKz8CCVmkeRr5nzAROZ39X5pidzun5c+p46dI0llBi
 soOx8wiwDLrKfMpP1AgBynnADTS5Sgo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020044

Hi Vladimir,

On 12/2/2026 6:56 PM, Vladimir Zapolskiy wrote:
> On 12/2/26 11:59, Wenmeng Liu wrote:
>> Enable CAMSS, CCI1 and CSIPHY3 on the SM8750 QRD board. The S5KJN1
>> camera sensor is connected to CCI1 I2C bus 0, uses MCLK3 at 24 MHz and
>> connects to CSIPHY3 over a 4-lane D-PHY link.
>>
>> Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
>> Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
>> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
>> ---
>>   arch/arm64/boot/dts/qcom/sm8750-qrd.dts | 71 +++++++++++++++++++++++ 
>> ++++++++++
>>   1 file changed, 71 insertions(+)
>>
>> diff --git a/arch/arm64/boot/dts/qcom/sm8750-qrd.dts b/arch/arm64/ 
>> boot/dts/qcom/sm8750-qrd.dts
>> index 
>> 75927e1f7b9ab0316781c64dbcc82d3394c414f6..020652e2b892e5dffaf79bffa139c1f997256f7d 100644
>> --- a/arch/arm64/boot/dts/qcom/sm8750-qrd.dts
>> +++ b/arch/arm64/boot/dts/qcom/sm8750-qrd.dts
>> @@ -7,6 +7,7 @@
>>   #include <dt-bindings/gpio/gpio.h>
>>   #include <dt-bindings/leds/common.h>
>> +#include <dt-bindings/media/video-interfaces.h>
>>   #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
>>   #include "sm8750.dtsi"
>>   #include "pm8010.dtsi"
>> @@ -858,6 +859,69 @@ vreg_l7n_3p3: ldo7 {
>>       };
>>   };
>> +&camss {
>> +    status = "okay";
>> +};
>> +
>> +&camss_csiphy3_in_port {
>> +    camss_csiphy3_in_ep: endpoint {
>> +        data-lanes = <1 2 3 4>;
>> +        remote-endpoint = <&csiphy3_out_ep>;
>> +    };
>> +};
>> +
>> +&cci1 {
>> +    status = "okay";
>> +};
>> +
>> +&cci1_i2c0 {
>> +    camera@56 {
>> +        compatible = "samsung,s5kjn1";
>> +        reg = <0x56>;
>> +
>> +        reset-gpios = <&tlmm 109 GPIO_ACTIVE_LOW>;
>> +        pinctrl-0 = <&cam_mclk3_default &cam3_reset_default>;
>> +        pinctrl-names = "default";
>> +
>> +        clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK3_CLK>;
>> +        assigned-clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK3_CLK>;
>> +        assigned-clock-rates = <24000000>;
>> +
>> +        vdda-supply = <&vreg_l4m_2p8>;
>> +        vddd-supply = <&vreg_l2m_1p056>;
>> +        vddio-supply = <&vreg_l5m_1p8>;
>> +
>> +        port {
>> +            s5kjn1_out_ep: endpoint {
>> +                data-lanes = <1 2 3 4>;
> 
> Drop 'data-lanes' property, the sensor does not support any other 
> configuration.
> 
I wanted to keep it for better extensibility, but for now, I think it's 
better to remove it. Will do it.

Thanks,
Wenmeng
>> +                link-frequencies = /bits/ 64 <700000000>;
>> +                remote-endpoint = <&csiphy3_in_ep>;
>> +            };
>> +        };
>> +    };
>> +};
>> +
>> +&csiphy3 {
>> +    vdda-0p9-supply = <&vreg_l1f_0p88>;
>> +    vdda-1p2-supply = <&vreg_l3g_1p2>;
>> +
>> +    status = "okay";
>> +};
>> +
>> +&csiphy3_in_port {
>> +    csiphy3_in_ep: endpoint {
>> +        bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
>> +        data-lanes = <1 2 3 4>;
>> +        remote-endpoint = <&s5kjn1_out_ep>;
>> +    };
>> +};
>> +
>> +&csiphy3_out_port {
>> +    csiphy3_out_ep: endpoint {
>> +        remote-endpoint = <&camss_csiphy3_in_ep>;
>> +    };
>> +};
>> +
>>   &gpu {
>>       status = "okay";
>>   };
>> @@ -1081,6 +1145,13 @@ &tlmm {
>>       /* reserved for secure world */
>>       gpio-reserved-ranges = <36 4>, <74 1>;
>> +    cam3_reset_default: cam3-reset-default-state {
>> +        pins = "gpio109";
>> +        function = "gpio";
>> +        drive-strength = <2>;
>> +        bias-disable;
>> +    };
>> +
>>       sdc2_card_det_n: sd-card-det-n-state {
>>           pins = "gpio55";
>>           function = "gpio";
>>
> 

