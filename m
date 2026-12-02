Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205739;
	b=BG8BljvfzFqzIQ5MlwSt5UCe5jMoafLmMYt6dd/RBzwgl+XgnbBxlcF4RfCTNoQM9vWG
	 marZIF0gYHSiw/q8vg4O3iTwIWyYVkmN9hSrITYc+aszvCJmTVbC+VEd3YsPgOAOnDVeT
	 q/+z0Wf9hL0Phu2my0eO0J3/BSn+m7r6t1u5RB9rsozQUKLrgiel0Vq1IAP+m2M7LYPAL
	 UgxS2UCX0uPW32sm/MWCZ5yHWwGo7WRWI3J0lZO5YVic7BF3zVMwxELxluwKAK3K1AEMP
	 pfkMuAOi0L/psBzcNeapdHEqX9cq+UUl/KZfXenRliURNvSwSMgptvX1d0foO/ksUVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205739;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pcq/kMJROlh9gJT2mT/rWA+q5uT3WgcffAd4N8JnEOU=;
	b=DM695h4HL8X7tmNQrIeS6DnK8tRf8u1Q2m1PkiPD8/6cb8ShjrEjC656mzI1DB+08OY6
	 TaaJbWZoSQRMJHLMGI6F7H8HSnDkaemqFI9C+fZPHPvXueLj5sSe41zIg9+mZBvOyIJD/
	 yWtjn8mJiv/TAFoPQQRQnIQ5ptiqP8wIBOodUhL+OFew/d/CVna6gGrnxq/E2JI+qTTTo
	 W6SRa/0ARMtxPeD8X+k5gJGNLr5EE33ZigBSp3JE4yDbKAzHbfIDCOcbG5YIxEtloDbK5
	 Y+hpGclax0JtnBd92DKXGmEkIAnbdaRi2WN0c4bVkvkBzqjA86tuXu2fCifsc9LjHQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YTxSPn79;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y3045LBe;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C9EE606A6A6
	for <linux-i2c@vger.kernel.org>; Wed,  2 Dec 2026 10:02:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C9EE606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YTxSPn79;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y3045LBe
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26qCvj1566422
	for <linux-i2c@vger.kernel.org>; Wed, 2 Dec 2026 10:02:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pcq/kMJROlh9gJT2mT/rWA+q5uT3WgcffAd4N8JnEOU=; b=YTxSPn79CArjX/9e
	RnGjB5qiMLVkkgsFfDxrww5GeLGczu7D/G8w7SZs39CZKcizizCmEhShrivB1Dae
	nYVGRu4ogXTxsvx8J2Sot5vg1cGagAeCDiDZVGqURGnRZycsZLOd12hoqXRyRvYk
	2FV1a9DTowGSkKHc9udLQiJoMpEVyoxP1pJrRRBijukZuFnxDeAaYYrGLheNWHk7
	7jfYTtQClyZ3eBqL2EsP1fCW7kIjhIAfnxzizGflXkJ+b+09k3SxR0/M3+3nZws6
	ccW1+yew+ZJNNSmZ8j9lD/n/iHVg7wfEWTL2aYTWnPxc8B2RaSCCxSTaZNFOR6vX
	9wQPKQ==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m8axcq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Wed, 02 Dec 2026 10:02:18 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-92134f1eb00so171835506d6.0
        for <linux-i2c@vger.kernel.org>; Wed, 02 Dec 2026 02:02:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205737; x=1796810537; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pcq/kMJROlh9gJT2mT/rWA+q5uT3WgcffAd4N8JnEOU=;
        b=Y3045LBemxnfqLvJcfL31+Ja1naSkhPPNBHRiLe0sOEjrp3T9EDCmeDi3AzJycC6Kd
         3gKFxWFvN9XstJfEiRR9eRIUQjk/r16dmyZsv3NNY87RN5rjUYzGhZahXK57EYAElcXn
         pCggKJFWZmRnk9gNuDCb1WmBtJCEmtPhLRXe9xaRVcwO3Xy3qsQwEgEJmW3bzTXXI+F2
         7aFJnR8BzZN2ihQxYislE+IGgEY+GZ4ZIdlZgfY+30vU+KyXHkPlacGX5LnO+ZOhBVEU
         9U+t5QBVwmg3Dfy1kVeWH7l5QgrUVAGn5zMc7SAXM7m66GJKy+bjT5Fw7VwIKmKSDPsf
         YpMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205737; x=1796810537;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pcq/kMJROlh9gJT2mT/rWA+q5uT3WgcffAd4N8JnEOU=;
        b=vKE5oUwhL/IwGDnLoiRF164FUI22+ihoRq3Lq8DXGM0OMIf8P8TjHUiCOg4AuDvQ31
         VJPA4nIXKnKTnDAseQRwBZIxqeEey8GU9CP1dYOFKg96w+7Q0UBxXoieaQLJR951jqzB
         PINP3swqgqBKnfYXexSsrl4vD2bRDak0Ab2DC7TTEzsz5OhfFVvsYsoF8P/51hFdOOq4
         hqyqee2S5i5NEZn4RG9QHq8gsIQ9b1AB54HIrTeO5I20kCMnIQioIwtYbr4KN6MImS3k
         J43+gnllhyjg/qzvPl2sfCbSqOD+82s7fD68Ad1ZVPeCbxVOH9h88ewvFckdVhuyU2Lh
         aUiQ==
X-Forwarded-Encrypted: i=1; AL+hErFJgkNBmngMYRkf62WamVHN+SJocklH17z42hjpvQdwuJS+xDI1sB91GN3jaIDhu0HR/hN0Pn4udtU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9HglzNWuSW4Ac56e+KpITwrjlUaqppbU9blFBjqj3LCAaikyHr
	1b5Wzd4JKNRovfmC2SgBmKesZsdateR7bbDFyFaT/1cY/YZuLIdMBeAeWZ2yPMuWBSTQcmsiOP8
	ZpLSD4EMeM1+R/pKHAQVYtVE5sVGwbesyW8Sj6IKWIfVyoVMe3KMW1HJnezgRvduACdV9Rkr6kQ
	==
X-Gm-Gg: AZFdTZd6N1l+wp2uwbJlb/3ve+t7Yqn4r2vKw5MdPH5y06ASpNgXEl/zBy9TF98zjzB
	p6515vicryimQRZLAjK2zHnS9ynBRMxaUeu1R00SUcr7HOlRFZ+NKjr9bM7xkaNG/pPw/Dn7cZK
	uuQcbN6WiiOHqZaRDpyLB86SQWi88MJpNiIMKPWl/1U1yKDZeuSNgrVnaUHfgA4RWnvqLvk5/5f
	0EZWJI57Z/DAXoo8viEdG9LWPbtgGnxHdNjMdqj7uggMT5162+NWk2KSLX3Gm2nhSHZVE6dL+mv
	NMtT6UhgQdK66tHKce4jw1EJk0CE0NaxUYhg8YsOEtzYKbRLWZnpFar7B/lz46gFowRl8+B8F5t
	lTomkwKlNisH9HuvlQnn+xBIxO46+FLVSVJ60v6s445qeDLrmMr1MfsQNcU9VKExqyLuXK5yMzC
	yKwHOTvc65hLMoNdDV1Cz+zQg3z+3tfms+TvZVytUUXA==
X-Received: by 2002:a05:6214:1c0c:b0:921:21c4:1d53 with SMTP id 6a1803df08f44-92134b9cd13mr768868366d6.50.1796205737452;
        Wed, 02 Dec 2026 02:02:17 -0800 (PST)
X-Received: by 2002:a05:6214:1c0c:b0:921:21c4:1d53 with SMTP id 6a1803df08f44-92134b9cd13mr768867566d6.50.1796205736878;
        Wed, 02 Dec 2026 02:02:16 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.02.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:02:16 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:49 +0800
Subject: [PATCH v8 17/23] arm64: dts: qcom: sm8750-mtp: Enable S5KJN1
 camera sensor
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-17-a07210023c55@oss.qualcomm.com>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=2630;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=ydDbbVc2OcV3d79MHnzt/4TrRY/6XS54que98UReiFM=;
 b=4uPs46QF9+8W4LsmOIrRmQoCYM9uy1JifIBh+o2/I3lkGVaA+xPh2ItRNHB/xjgtwy9PEiDyS
 rSrUcl1UXANBMzlB62LsMhZC62RuxVsd0r7MqmG/858FXUnvAXNr3TQ
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfXxqbt6iRfhC0x
 RvIJO5y+aDxyL1ht60Pe4GRoa8DCo49efdBWb4CNJbZSjONwAwlYLA3seP+zBB48bWa7h2Yu1Q+
 LPw/nx9rgmW/64sp9M7hginFyv8KQ9w=
X-Authority-Analysis: v=2.4 cv=P6CvFSAu c=1 sm=1 tr=0 ts=6b0fecaa cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=2P3Xd4wR9g5NvcxdGpwA:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-ORIG-GUID: YZlPz_IgwGJJN66KhZfUxFaTj_HksRVW
X-Proofpoint-GUID: YZlPz_IgwGJJN66KhZfUxFaTj_HksRVW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfXxGXhI4e77vQj
 tcYiIm/jIPovKzBETk+ML4aO8gbiRAJSNIryJ+LMSG4ofKzTHSLLKbc0nxjK+hAUhl7pdOkiSqg
 6KRsZKnWtYyd+/W1UaIyEdsSF3a0tBFhMxyB9B5oL3ibd5puCuSmbUZp5wGea8RcIYRxY0mjMaw
 KLJFQ+AOuf2iiXwdHDNVao8STQgwkNt3nNDMjfXAS7R7XKoyrmJ8uL1oeTHOc+HBU/n50XLdZga
 VD4BM5+dkFjxvVmvhlYrw/7LB4jdtyQlo/S4KuvY+IsLylH69oESMewmxseqS4Eo6r9yIB4QLQ7
 05AfGYjQOd5zj+NlkXHEPlY3Mogzdest65EjCFPLEyi2DuvUz5csJdJ4xqnQ1UZDwMan3iXED+V
 J5CCoyHMwFz1W37XJvklr8XRcssAXglfzWQv2IOmXS8xUj3kRUo2suTKFAMsI2mfGQrohKo3XNY
 aqPn2oYXfZydhVx6dcw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020039

Enable CAMSS, CCI1 and CSIPHY3 on the SM8750 MTP board. The S5KJN1
camera sensor is connected to CCI1 I2C bus 0, uses MCLK3 at 24 MHz and
connects to CSIPHY3 over a 4-lane D-PHY link.

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8750-mtp.dts | 71 +++++++++++++++++++++++++++++++++
 1 file changed, 71 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8750-mtp.dts b/arch/arm64/boot/dts/qcom/sm8750-mtp.dts
index 64bc1cec612efaef39ae1f567cc92fae12217233..9934c6510eb217417663600fe1862ba755b0800a 100644
--- a/arch/arm64/boot/dts/qcom/sm8750-mtp.dts
+++ b/arch/arm64/boot/dts/qcom/sm8750-mtp.dts
@@ -7,6 +7,7 @@
 
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/leds/common.h>
+#include <dt-bindings/media/video-interfaces.h>
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 #include "sm8750.dtsi"
 #include "pm8010.dtsi"
@@ -935,6 +936,69 @@ vreg_l7n_3p3: ldo7 {
 	};
 };
 
+&camss {
+	status = "okay";
+};
+
+&camss_csiphy3_in_port {
+	camss_csiphy3_in_ep: endpoint {
+		data-lanes = <1 2 3 4>;
+		remote-endpoint = <&csiphy3_out_ep>;
+	};
+};
+
+&cci1 {
+	status = "okay";
+};
+
+&cci1_i2c0 {
+	camera@56 {
+		compatible = "samsung,s5kjn1";
+		reg = <0x56>;
+
+		reset-gpios = <&tlmm 109 GPIO_ACTIVE_LOW>;
+		pinctrl-0 = <&cam_mclk3_default &cam3_reset_default>;
+		pinctrl-names = "default";
+
+		clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK3_CLK>;
+		assigned-clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK3_CLK>;
+		assigned-clock-rates = <24000000>;
+
+		vdda-supply = <&vreg_l4m_2p8>;
+		vddd-supply = <&vreg_l2m_1p056>;
+		vddio-supply = <&vreg_l5m_1p8>;
+
+		port {
+			s5kjn1_out_ep: endpoint {
+				data-lanes = <1 2 3 4>;
+				link-frequencies = /bits/ 64 <700000000>;
+				remote-endpoint = <&csiphy3_in_ep>;
+			};
+		};
+	};
+};
+
+&csiphy3 {
+	vdda-0p9-supply = <&vreg_l1f_0p88>;
+	vdda-1p2-supply = <&vreg_l3g_1p2>;
+
+	status = "okay";
+};
+
+&csiphy3_in_port {
+	csiphy3_in_ep: endpoint {
+		bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
+		data-lanes = <1 2 3 4>;
+		remote-endpoint = <&s5kjn1_out_ep>;
+	};
+};
+
+&csiphy3_out_port {
+	csiphy3_out_ep: endpoint {
+		remote-endpoint = <&camss_csiphy3_in_ep>;
+	};
+};
+
 &gpu {
 	status = "okay";
 };
@@ -1327,6 +1391,13 @@ sw-ctrl-pins {
 		};
 	};
 
+	cam3_reset_default: cam3-reset-default-state {
+		pins = "gpio109";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	sdc2_card_det_n: sd-card-det-n-state {
 		pins = "gpio55";
 		function = "gpio";

-- 
2.34.1

