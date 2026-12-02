Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205732;
	b=GUDvfp9o4n4C17cFcdy60dXOTxLzoq7cjJF54OEcxzDOOLTYSjVptKmUjLA1sj2a5209
	 JV8jhIk561p7AOpNFZz55IkXsTBrOxm05GzQBguepex18AVPySVq3q7iYiLkt/yySbGqn
	 w3estPiUsGrt8b4dvWfThh5tmtjFPK34ZD3cSgpm8dU1DbCyw77WFYPO5HCkqKRCK3jUI
	 n6DImCt+BgWXRYMXaiGyvS4+8I7E/2z/EPmlPhgBYTfVKoY5w15bzzo7UcDbk05cwCsIM
	 3b7QG9QPP8XFz3eXM6JNcR7fHIzNIB4S/g7NucwPTlZ/34QSGrE6SM+0xKtFKlGsFWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205732;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=D3jZBhafC3XSx0rQTeGdPidU6vE9igzbvZFWqTQrj78=;
	b=wNJeSg3JNL8+nkYBJvjIPIOAm+4F/WupGxXtSMaIof+97NLrt5SRZJrXnSOhknAiYvWE
	 OrPj1pXhRtOCFklyqvNdjexUnaM6rQl6JlYp7cQOXM8ttyHl/GDSX1euIlca3T7e3pdyG
	 9mJAYh4UzRLT00q8EshMm80ksTZ1B3v1DTDE4VDRpulh9HgAaCW5NKNHSENFZwQnKnFxp
	 0W23PlmaRumNUwuqsbg697Ls41TfPbe43OjUfkyjSzMRUjORsjUcdpt2wtVFVWV7qFQFl
	 EXgkyYMKz8boAfzfCyf76wqVW/sL+OW5SiC7ZD3e+TR2K7fjZnRLXbiJCcX/dtduttw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YOrCtULK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YyFdswOJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90EDB606A32C
	for <linux-i2c@vger.kernel.org>; Wed,  2 Dec 2026 10:02:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90EDB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YOrCtULK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YyFdswOJ
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p7df2382969
	for <linux-i2c@vger.kernel.org>; Wed, 2 Dec 2026 10:02:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	D3jZBhafC3XSx0rQTeGdPidU6vE9igzbvZFWqTQrj78=; b=YOrCtULK+oTkaWvH
	8VIvrobSAY4/hyYzuZire7dZunSdC4GnexVAQqx5lfYgjvXq0Ok6yBU4aSvD62b/
	PHymg0RW6EHctdncwlDkaZbJFSeWSvEVi9EULTjrqq0jjjpbNcv73cO2ZpzdNfRl
	uxbkw7AsI9VjohajoewpA774gBYn//FInJyutOsqlJvpOpataUKHguBK8276B1Zl
	27qSYT81S61RMmUr5E2cVf6Pq99F+eA3gyRiMK6wBn9hFU2mb3qHnhgTuOFoO7Xx
	bdKZy/QxFFgw6b5nXnltiLwLjN+NCy5AF6ljjSHzmUI4FFT8TzUBORaRpt3Ekiuz
	8AyDDQ==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja5p9jr70-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Wed, 02 Dec 2026 10:02:10 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9210357af78so190422556d6.1
        for <linux-i2c@vger.kernel.org>; Wed, 02 Dec 2026 02:02:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205730; x=1796810530; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D3jZBhafC3XSx0rQTeGdPidU6vE9igzbvZFWqTQrj78=;
        b=YyFdswOJIoyrUhazBRUz0RfNnX4XcO4il5M6UUoLhHW+q27daOQ3D0x2GNEFuxQWJq
         Fl+Vv2/ih/Q8Ob3gLCh/EfwLESsj8Ar8lObR/Lr39dXiizxhVckF7AwYvObp2mQAK9Wt
         1eSN0XpbESqKwWV3NeMnVZENpXkp/b9XpPI179xF9s+kZzJhTpjEuR8Qnge8Kfb2XyuN
         SGOCp5FFXP9Oh3X19plgkkrDmR0xvKJWPkCgfgG1+4Tb6+aAvF1cnrC/zFlIKDEvHVc+
         kH0ogpGRssOjBToDFFp6lzc/K009Z+035Qi00zEM9MACjn4defadd0x/yE7/0G+768wI
         VTYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205730; x=1796810530;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D3jZBhafC3XSx0rQTeGdPidU6vE9igzbvZFWqTQrj78=;
        b=Lq6uoSg6BnxGBUrayHHeypqBwOfM1cNBIr/V5dcK1yagTPvgJCY7dPu8YH9Zsfc7wC
         ccj7sieMYjd/vnok2zCREQpSvdmC+pWc3DQ4r1G4QC8Lei5MfJYX6eRHrAgG3gd3wA5W
         +GdpKEO/QMgsQMBV/eNV6DIxzBLRHQIWn8/O6q7Rg2yFGIdE5agMxO7vEv0gwOAN08M2
         T0IkjrSDBPAVsphDrz3uanGDslFU0OvJlsfWQcKs4XKeOXbT7FzFiTMeVKoINMG6cKB0
         B27Kgnwmg7ebSGFrkeFNmA5QZXnr8BrZnVV21rpjrFb5KsVVr3V5EJeZCFRbmN6lLnj0
         wiag==
X-Forwarded-Encrypted: i=1; AL+hErFGXaUt5/X4SRppUEl1aabSETwto6YSjGpoPKQe4yxEMkq9feKl+JA5+IONxW6P7L+G9kKACwEF8Uk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/1ZENQ7eo6YJujsfTQ5ogAczE7s2qenYtaQvKNF74+QVdZIfqT
	4yuCTNYQEJU+HqxADcK1PvqLPbBM3QzH6ylwid6HrfD1lk3dUjmfM9Mt+oEdUqZWJTMbSZ2Ll4o
	UgXGVLNerNQdZa/Ed6oxEWpqE8LxAQJNBxN48GPed+DVHfTOKjJWptRQDdpPZFTmHYDAFNZkPng
	==
X-Gm-Gg: AZFdTZdzAWzvnDhb2DaVfJMhIP+XYlrDKHem3N2ilpt1tCr2GV2ExCmid9vuyeZ51/9
	alVzPcOAQKNrdxCwUa7yH+xdBpEchqNcrMzONT2WNtGINSWMCcboqt8ifgUIM0MEDvdNXHjyl3s
	Jh6TgnRrwClMfQGWIbwdMjEtD8VKzzD5wTfJ/R06ydtHZqH+XqXgfZC3AOBiT8kzAKUI7tkjrYw
	whmjCp1ip+L7OLmhyfYymMHJEjiNPIZqDr98R+l4E5/dH5HzxKowPk+a2VrzitXMKPt3z9DxDg6
	pFBcsfSG8h+eOXkzsYVEmF2Va3pn6MIZUA0N50zs2/g6jEeOzajLkmyIheehmXirVwS1oQUucT/
	+ogLKBcSzwD+G6v0l98N2VFqaxswoHJph2pOLMr9B0JiCCpKSRCx8k0CWQTMphiFqn5oEHQAd6b
	uj9Xg8FRDpK1S8ptCwN+8xEh88IlEcsFX+em+5bGpGzw==
X-Received: by 2002:a05:6214:2683:b0:921:9ff4:40e3 with SMTP id 6a1803df08f44-9219ff443c8mr238134936d6.0.1796205729783;
        Wed, 02 Dec 2026 02:02:09 -0800 (PST)
X-Received: by 2002:a05:6214:2683:b0:921:9ff4:40e3 with SMTP id 6a1803df08f44-9219ff443c8mr238134336d6.0.1796205729134;
        Wed, 02 Dec 2026 02:02:09 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.02.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:02:08 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:48 +0800
Subject: [PATCH v8 16/23] arm64: dts: qcom: sm8750-qrd: Enable S5KJN1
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
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-16-a07210023c55@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=2812;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=xOC56NRl1swihc22jIPckbzKy4vcXt7Gt8FEmMC2R54=;
 b=cPoY/bBNOmzEBaV/T3Miz+bzydrHZGfnOphrJE9a2Ljh71/lBsN4t1EU3geRwnfRd5OTqRdIH
 lwnQARdr1PPAJmct8k4QeCUnvvwyrnS2K6ZqfO2eIBx0h4E45fVVGt5
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Authority-Analysis: v=2.4 cv=Ft6QbGrq c=1 sm=1 tr=0 ts=6b0feca2 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=PZ7K5mRLkSf_sBiQP3sA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX3aBOguipfi/r
 c3s1N1O0lbXpIUxppV5SKhSKQsc1S4TCc61St4mcHoM8WS7Y8wLyPP7H/4+o6CtjeYBSiPYtgHE
 Bt8HSJXvLDwMRqlQzDiIx8ngVZm/b4E=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX6MzZK98VfN4i
 7uubjWWMTGjLVxbunv82lEllCfcQaLKBFCcvDxXFbPOHU0cHGiDwI06QjYQ0Ac0Zxq/56RQ3+aC
 KSuazBdKz/D5yQ54CKNZ2rPc/xrKzo0QAPHYl9CaSkXH/+PwyqvbN4WUVKDVJWrDMskLQvDXF3l
 /B4sWfhRt16Nc+vHL17QYAAy/Yn5TNOsuOxvlHGf1+SxuUPECfVLFEsjcMec5i+2aQQdgu8HmV/
 nFpPick9+bhPghuK25R6yOxaRSBwPXUqzB5zYe5GStCqCKbkPpGJ2PNgp9WcPSS/na0uSoPDsMR
 y4NZGT1ivmiqE8gI4XdrvlDv7XBF7+P6boBYN6CmydRIDOoYF+0uWNXhUUT7D0w5CS6hNf4LAq4
 22CM1+TkFpumWFmjgolDtuds8AWPCQYVYkvpHHr48pOOBQ2kCQvVbXm7fL/F6ltV9/Ot4AMRZ5R
 oPHaT0DXSVKMkemkObw==
X-Proofpoint-ORIG-GUID: KsZUWK23Zd3retRfIlaBWMpbZGi8v3A6
X-Proofpoint-GUID: KsZUWK23Zd3retRfIlaBWMpbZGi8v3A6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 suspectscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020039

Enable CAMSS, CCI1 and CSIPHY3 on the SM8750 QRD board. The S5KJN1
camera sensor is connected to CCI1 I2C bus 0, uses MCLK3 at 24 MHz and
connects to CSIPHY3 over a 4-lane D-PHY link.

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8750-qrd.dts | 71 +++++++++++++++++++++++++++++++++
 1 file changed, 71 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8750-qrd.dts b/arch/arm64/boot/dts/qcom/sm8750-qrd.dts
index 75927e1f7b9ab0316781c64dbcc82d3394c414f6..020652e2b892e5dffaf79bffa139c1f997256f7d 100644
--- a/arch/arm64/boot/dts/qcom/sm8750-qrd.dts
+++ b/arch/arm64/boot/dts/qcom/sm8750-qrd.dts
@@ -7,6 +7,7 @@
 
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/leds/common.h>
+#include <dt-bindings/media/video-interfaces.h>
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 #include "sm8750.dtsi"
 #include "pm8010.dtsi"
@@ -858,6 +859,69 @@ vreg_l7n_3p3: ldo7 {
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
@@ -1081,6 +1145,13 @@ &tlmm {
 	/* reserved for secure world */
 	gpio-reserved-ranges = <36 4>, <74 1>;
 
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

