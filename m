Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205778;
	b=PScoTHcgJobC+d+L/CKITJGuLlcqq74YSyD6WJuVbkADd9x3c88TAU4zrGnGMAH1ykYI
	 KTIjnygGRNZzDZhKETtGcqxlJSWoCe8RtIhbOWnU6HqS6iGzKUPkcrtOzhNAnIQtp7NDC
	 AVxlVG5wjVZaMMUTtM3Yh7gWk4Pg98QRsX7SR3dvckr3/n4AhgXS8x+eqovT2FWyI4VMD
	 3DtuFy98fDm71L+0SE/PxSQyAXkqr06H7EjbADZF54uUiENfz7KNt/AHJ94A7yxwWewSM
	 Y+gyCl4JT8b66DSvK/G5LkuNcOBr9vdE9FLwhT1Q4w7F5akuqqbN+Zv65lWweijrsXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205778;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mC/AJY8vhXIytRvbpqLTjmUc4zWCQsXQ8k4kdgGEMjE=;
	b=KKOfiQ4IdFWHvYR5TE7eOfHoZKpmw1RdVccW3dmIfsLPlGf2C5z+mf+Q9R1xaC+oJBdR
	 66v0TN8T56OMesTkYmZxnzbLpWsksDAVr645p6TNsCBMkBzhoTNAiC/VTM05HfQk5P3td
	 CuzPIhLM/RCTDDeGMMf3xGox82x9Osg51Imc9n1DH7V7CBdPUw+b4VtKUR+qOUqWO0myG
	 IX7XqWkUxTVQYLkTwL/VMA5IUqF6PhnuVgqKxXSe69QAXyCv0XomRwUt7XFa2KTbGhxkY
	 pjkrnxo/rVAGgFpVQ0vOKr8zRoQ+QBI7b/lj6TLtMAPdr4EmMB97Nz+d+Fbf36JKUcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cld+nF9R;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I5NSJCs+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFE4A606A32A
	for <linux-i2c@vger.kernel.org>; Wed,  2 Dec 2026 10:02:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFE4A606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cld+nF9R;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I5NSJCs+
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pBeg018973
	for <linux-i2c@vger.kernel.org>; Wed, 2 Dec 2026 10:02:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mC/AJY8vhXIytRvbpqLTjmUc4zWCQsXQ8k4kdgGEMjE=; b=Cld+nF9RiP+V2yGY
	WTohoLFeljf0hl1qePqgsJ3tjM7WcZq/9Isp987G6bFymakpfjjg3Mao46hK4eQC
	0tyFEznrrk/Na4IZ/zlTvYFknG1FD2YVjblmSdhEJooKHogkaIIT/U3m7xudmIl+
	GnsAk55jXgOg1Z3JZLpvmOt4McKEgEbB+9XK72cP9UF7b2EMR/OT9mu6R8zhnawQ
	i1e3p47/7oQA9znySWVB+3jo7wgmVxpaMbfDLHPUsWZfcArLu8Cjpfgj652JxbJV
	HTkPu+vu6wvgsKWWewnWuAfzAEvn3PNeF6284DK3VFlEKabGr9BuM0MOeEeVeIY+
	u09xpg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k0axgh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Wed, 02 Dec 2026 10:02:56 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5364f562140so236530121cf.0
        for <linux-i2c@vger.kernel.org>; Wed, 02 Dec 2026 02:02:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205776; x=1796810576; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mC/AJY8vhXIytRvbpqLTjmUc4zWCQsXQ8k4kdgGEMjE=;
        b=I5NSJCs+nW3n3eXCVp5kHzZA8Jldtsv8Smmm7Alby9PWOsOkhhIFxPNIbFcpueVxRP
         BUDTNbWxTcX1+i+69ZqosPhPnFD5kcwMl6wh/2xjd5LE8u8f1XnDpEdBnff77lxPogSS
         V5klomfqw6la70k7WSQa+zA61Wymmg4IAnT7D2RW1K5kaQbVTz+sWrie2WDi5+ebXpJy
         PV1DcwPKHZueO9ItGHUei1pgkvUXkuDPbQxVAyqdOAIFN66VTPKn55BnF/Bh/3JfTNmb
         gbqrbXqMAhBh4roQt84c48gt9qT09Mglpe4pArEZzxtr+neMMtvGjzc6HZpp+vX42la2
         +F4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205776; x=1796810576;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mC/AJY8vhXIytRvbpqLTjmUc4zWCQsXQ8k4kdgGEMjE=;
        b=OIB+CdomZZu8gQG17DpxAuVWFRmwyRYR3jsvRzXFqZctIFItecGhtBA1fmy5r7Qt0K
         rSHkX1c+lSk6Qw/4uP/wuWm8qdX+iGbXjzytkYZiB7LlDBZQy006Tz2AzGzGMH6QmUum
         HcxWljV8h74tcYiQIx8t1G9WnFD4+pnw5wIBEYJtY5Ly+dYJ+FV1ersJlgjnmAA3TlRT
         qUp8Q//cF2cJt1w6w1N7va1Z/F8Aj0SnTTb5KARwORqN1jKv7yzeBEuqmdbSfuOL4AxR
         xJ0Zo1YnIblSeTKRtGukD5ouKZoucdmJ5LYYPVweAwcLLQn8qWp8QBHMMW53X17GQnxk
         svlQ==
X-Forwarded-Encrypted: i=1; AL+hErEa0VHMNvr/U8iYqIdrPrsHthRAb8JVM9qr/dztRd1+57RzdEwdV+DNJZiazPX2bafK0oZvudTNxBE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+tddvLwXFRfzBY1GfwWvU8EslywrmAejWGsmfZQDDHEJo/qsOI
	uzKqxcvHDAIjFetQENmQLXEpYeo4fWgvWovdPNVDBSjfm9w/J/PA7YnQys2pgE5Gt7WYcdjiLYh
	NueIyLo89a2rPL8zZAe0oD1CAFwwt1bVHiL1m9Grk/Mre1tAsG8a47WtoJxooYmu8x+vvRPUHzQ
	==
X-Gm-Gg: AZFdTZeXIU5EqfCy3fkqar3EvO204TKoaZbRhECijF70sVbZIO5C7OdR2QE3GYqCGwv
	Na7sa8ubNekWOXpA7NRrYbVIL4Jvhyh81YGHU+7qjvP3vkQ9xIlQVkAgtysaJS9b/C3QawjUwcQ
	3fadCdq9snGy3Ov3POyK1uASnwBi5UmIzKP//yLBzMk91EUMdoHcLhKJm51E74fDKXAC5k/fb17
	tpLYljhTIrEf7K6t6KgO0NxRTUqcSGY47axGgOnXmzHNoYA71fLPCkO0dNeC7daz47USbomQHCc
	JR5/+Tr1SK0oODwg6H5fZ2sKM4GRbauU6z6H5ykaL7b5WzKEPxg3YFjMKN6COEhGRcS92AArTV7
	30DFvaWwR8YQVJnln5WQXKJyIaZK01ndjIzHldavYzgo9ZsNlIWJ93IaE6GCOwvx9lVBUJu9/UD
	fR6LRATwe8sMaDokPF1DU79Knb8Gqjvq3UW3vNhmRDXA==
X-Received: by 2002:a05:622a:2517:b0:536:723f:5de7 with SMTP id d75a77b69052e-55d6fbfd50emr732179691cf.4.1796205776204;
        Wed, 02 Dec 2026 02:02:56 -0800 (PST)
X-Received: by 2002:a05:622a:2517:b0:536:723f:5de7 with SMTP id d75a77b69052e-55d6fbfd50emr732179011cf.4.1796205775728;
        Wed, 02 Dec 2026 02:02:55 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.02.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:02:55 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:54 +0800
Subject: [PATCH v8 22/23] arm64: dts: qcom: eliza-mtp: Enable rear camera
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
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-22-a07210023c55@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=2839;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=v0r4w79UTrWWZ3URSgJ94qWQwvSxzLTnBL5gAJl9zu4=;
 b=Pm9r3iVjLcVs92+LVRyuWZ12ox6E1eHL4BZMC6bvcqCesMKSYmWcN6Nzgsf1X7uXMnyb46dkJ
 OIA8XB3rGgLD9/UVxJYTlWJo6Ou3jNoevel5OwFkGla5OoMdoet0cF9
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX+rhsOuEVwQjD
 hF5VU2wa8MbHsGMsUs59D5nPENpqxGooTdRwQRlYJPP4U+se4zsMxXIONw1jeCkM3e8RVdZqY0+
 GoSRezsAXOjY2/TcOSZNGKEeoI3Ydi60jFjDr9BNfWUjgsBhUnRVqhpBV+bpRMkBmrqHckXwZ8g
 0WUmH50X7UelLAJia6jFCfm//l6ZJO9gxMD6O5zlHUX1vlpLskL+DfSw0rHJrKc1iX2bpxc2UR6
 dp6tYPzQ0szJ/NqbuyLfO0hK5SZi9FBUAk5tOo8cfJZIASm/RCik0Z6U1xX583GrdaAr2nOaJwA
 8FludCTgm5qoCYVQYJz2d195m/UZW+AwaPa+KyfXZtRqG0NkmVR0dh4CYxtkz1sWF9SoXkpv7Dq
 OnaFthzAz/H9+Yl0FeAzp4xnKe0duhjC8k8/yJyQAwyCxKKWHkJ1rl9EtkIOB1obtVwvrZttTTX
 VeKvQ4wTAxLBJYwONQA==
X-Proofpoint-GUID: 9nOv1u2EqpiUhMemgiZljDXi-jQp1IVA
X-Proofpoint-ORIG-GUID: 9nOv1u2EqpiUhMemgiZljDXi-jQp1IVA
X-Authority-Analysis: v=2.4 cv=I+Tw19gg c=1 sm=1 tr=0 ts=6b0fecd0 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=BJzQFPqsjXKbumD06ycA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfXy12eeu5N4NGT
 uP64siWPwpqkEcO+s0dhfSqWMFm9pwAUNcIZ3yyeqeroODY+UPFDhrGpf+e9PEfg7f/iEmVdkML
 un8f3Yqk7QpOmZUTHgcqbA9fugFL+t0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039

Enable the rear camera on the Eliza MTP: a Samsung S5KJN1 on CCI1 I2C
bus 0, connected to CSIPHY2 over four data lanes. The sensor takes MCLK2
at 24 MHz, is powered from the PM8010 regulators added in the previous
patch and is reset through GPIO125.

Also enable CAMSS, CSIPHY2 and CCI1.

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/eliza-mtp.dts | 71 ++++++++++++++++++++++++++++++++++
 1 file changed, 71 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/eliza-mtp.dts b/arch/arm64/boot/dts/qcom/eliza-mtp.dts
index af7450fa2020d29a4ce98eb958dabd0cd8c61860..c0d3e67b66a75200b7b390fe7a2457a42573d3a6 100644
--- a/arch/arm64/boot/dts/qcom/eliza-mtp.dts
+++ b/arch/arm64/boot/dts/qcom/eliza-mtp.dts
@@ -6,6 +6,7 @@
 /dts-v1/;
 
 #include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/media/video-interfaces.h>
 #include <dt-bindings/pinctrl/qcom,pmic-gpio.h>
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 #include "eliza.dtsi"
@@ -538,6 +539,69 @@ vreg_l7n: ldo7 {
 	};
 };
 
+&camss {
+	status = "okay";
+};
+
+&camss_csiphy2_in_port {
+	camss_csiphy2_in_ep: endpoint {
+		data-lanes = <1 2 3 4>;
+		remote-endpoint = <&csiphy2_out_ep>;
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
+		reset-gpios = <&tlmm 125 GPIO_ACTIVE_LOW>;
+		pinctrl-0 = <&cam_mclk2_default &cam2_reset_default>;
+		pinctrl-names = "default";
+
+		clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK2_CLK>;
+		assigned-clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK2_CLK>;
+		assigned-clock-rates = <24000000>;
+
+		vdda-supply = <&vreg_l4m>;
+		vddd-supply = <&vreg_l2m>;
+		vddio-supply = <&vreg_l5n>;
+
+		port {
+			s5kjn1_out_ep: endpoint {
+				data-lanes = <1 2 3 4>;
+				link-frequencies = /bits/ 64 <700000000>;
+				remote-endpoint = <&csiphy2_in_ep>;
+			};
+		};
+	};
+};
+
+&csiphy2 {
+	vdda-0p9-supply = <&vreg_l2b>;
+	vdda-1p2-supply = <&vreg_l4b>;
+
+	status = "okay";
+};
+
+&csiphy2_in_port {
+	csiphy2_in_ep: endpoint {
+		bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
+		data-lanes = <1 2 3 4>;
+		remote-endpoint = <&s5kjn1_out_ep>;
+	};
+};
+
+&csiphy2_out_port {
+	csiphy2_out_ep: endpoint {
+		remote-endpoint = <&camss_csiphy2_in_ep>;
+	};
+};
+
 &gpu {
 	status = "okay";
 };
@@ -657,6 +721,13 @@ &tlmm {
 			       <111 2>,  /* WCN UART1 */
 			       <118 1>;  /* NFC Secure I/O */
 
+	cam2_reset_default: cam2-reset-default-state {
+		pins = "gpio125";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	disp0_reset_n_active: disp0-reset-n-active-state {
 		pins = "gpio12";
 		function = "gpio";

-- 
2.34.1

