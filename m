Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205717;
	b=rQtTJ6DEEuFUDL7HmzRh4Gd4Ck9SfvJ10jgq+GHycAPaeeYdLf6SaYousfkdRMO3KkJg
	 0UMzrTWIVEg0zWRGg8K0+sFuP4aeWxmRtGxjNZZrvgWQqWWBhtXQMFtMC3hyH4Gyebq99
	 99OnteVWrDSWmEYXMJ7f76VzBRqqKqoJpgk9n82uuxy5hOX7ezPS5AARxr7R1XpnQRJ49
	 N9mfQTL3Ro+iUZVYRfeE5gnSVfEQo62MqY2y9bMNMMFoIPR2qtbhUzQLjHW0VRzFIfftO
	 v8Jti7u8I7Kv0Dfs1hkuwwv2uLRz7bu1M8QyGJIIgauD0uTx4KuCVYw3D5Sdnt9bUcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205717;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TG/g5D3WKd1t1OsZdnOKJH4Iko1nvoR7i3wnrpHSCNg=;
	b=GzAkaXMW51TzykCHcU356XVs654lpPV/JIuPEGfIjzG2409RdVzEZ4YsZgni/mmRVrVX
	 oxtz1vbY3XX6rrGDDun4Rvbejd2XWhdsRS7ybbuz02cuhqX2eLcl/+iJ3jTcrETfH5upm
	 r2LtzIrhMpEN5j0AHCVmPFkMPa2Ez9CFRYZiGTr2kv4Fu3A7cVNPkuk+YEET1B40vJxJk
	 UPcBnfY0G8uLViMODtS4K4lz3On10VjeAiUBBaiV8cklqrPc/OnaEa3O7z4tj7a+rYSSz
	 MhL0NjCjYr81wq2xp8eIodIu0NJSz1ENM7/xLCZgof9b1h/6kT8obFF5DAE2LrMkp3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="m2/bymdp";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RAcxn9IN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 705D1606A680
	for <linux-i2c@vger.kernel.org>; Wed,  2 Dec 2026 10:01:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 705D1606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m2/bymdp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RAcxn9IN
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p0FQ267783
	for <linux-i2c@vger.kernel.org>; Wed, 2 Dec 2026 10:01:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TG/g5D3WKd1t1OsZdnOKJH4Iko1nvoR7i3wnrpHSCNg=; b=m2/bymdpo+l7mf1Q
	Z8FZs5ERpWKtysvKXer2lY3wTq4/1l1oaTMJtIbsL0pdAiloFgAZVd6A0ZjQKDj8
	hmwcP5sHrXF82Mh+jcEjQo4JRITlhEn9WosJOh/BEin3ANj7XpHSKCDfQNkbF5PW
	3v2w/qGiNSrkfNXI5uI9n3UbiEfi7yXQVIy2JbzDmxmSmA5TNVlmVc5CXxDiKqYg
	bqvljbQcXLZM6org5rJf+1gi4Qvfj6xhKW5wDZwphn19FVEaGYSDkfHSyY4/prLe
	tBZXcVcbLhFz6mrHAfkU2PCjrYeYSS9mGecuKkhdjG2u4oq6GzENf7shXvAD8G/6
	ASzy8Q==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3ax3cqc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Wed, 02 Dec 2026 10:01:55 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5eabb3a1bd8so10435529e0c.0
        for <linux-i2c@vger.kernel.org>; Wed, 02 Dec 2026 02:01:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205715; x=1796810515; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TG/g5D3WKd1t1OsZdnOKJH4Iko1nvoR7i3wnrpHSCNg=;
        b=RAcxn9INUL5rZr4ZQl2vJWcW7Cwag+QnUCGsTANdO2EB12272cazloZgkawbszUiqw
         scGZ3vJc8kWQn7aW5s23biI9F+8VTzLJFOxlPHoXoL4636A/OU6rXlu1jnfiHAou5Zse
         eGhAW58Q3qqEoTd2OQ3H7svrFaqpdPpjaTamtWxAPAvwforqq+UC6fwWFfSNgsj3R26O
         q54B/mxITcurHqMiHNs7fHxkfJpgxR5SKmwnRvp5EWkCe2AhfXH8kxA5305Q4kHZB3hY
         VGMnkpcOJUs0KjXAwrmOv+AKCwdoZ1WTFN5kUU6Oa7Z9Q5z2iQs+1fwtj311zy6UGCAG
         Lh9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205715; x=1796810515;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TG/g5D3WKd1t1OsZdnOKJH4Iko1nvoR7i3wnrpHSCNg=;
        b=SaHN1PuDctygT92Zwui8qKFR0gBu2KRm9SEM9SXRBVNlYSR6/5PVJovXaoEl7qKld/
         rbTliezeGZ48P/zF7HaUmkHE1EksGcq5gEDlq6nZxZKe0IpPm7OHMl0MLkZ6C2BtVIAK
         Ucyrxqc01/oEQcYx1ix/B+f1CZGdnDkuWTOHZu0l8l14Pi3RVZ9qq5OEgZw19Yk1gZmN
         vzIUQLZq950dMcEypy9hHqU0ddQL2WeCcMtCll9yLYK1CTSQsU3opy8u49JIJ8aQ/sCg
         jHbrYMVYUKogxP6Te+x9O9CfYUaoRYTwBJ8PZijLk3SCLFRyadMD92KnC3MEoEby5Lei
         2gCw==
X-Forwarded-Encrypted: i=1; AL+hErF1L31dSFW7QmtggIbtjkVdGEmPZKxY2Ktc5CChtzG0OXjrXMeByTuQrX/wENyRMe5cfgyvdjAnPlo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8zAb14dn6/OoqJbg+Fac5x8FZ8ucP0kvKM8cksR7WQ4rX5amGL
	m6GIEhdR3j9TkK02UHJHW0ocPSEMNKJemNGOJi+HYmpdICf4nPvQSBbwR4mDpPyBTPGF7Ve5X9E
	qjRUs1XWy0R2acTEbiGnJyY63+bo+SzSD/Rcr2+TxhuFuNN1jp8jKLDiFcwq9Rp2YAh1WG+hyOg
	==
X-Gm-Gg: AZFdTZey/lZQl7/f4mzsRXESkp78z/BHPUUd/m17bWsAsH7NyWB6MHByKzr50OkH0PN
	nY1YVcHjhB8wAxWAXt7L0l4BNrLzQyEQWSHMAnBEKBsbO8JrPVqPXl4sm5nOInX0e2UmwRmBk3E
	1Bl9BDFda24Ks9bjTh8MWRvRPruQ3GLcwp9pQdIEFdaW1wujS+QuNAepXCJibI5glS4vjFEH2W0
	W1bweWT1sRCljCl5uU9oCZv+BaERHzqdr9LzHotxyqEGQHyxW8gOtM6ThoYfLKxBTiASaW5HJSM
	Nn62HNvNg8+ng9G7bl0M1Q/eTM+kDnwfBdFTGHsdmP7M9msx+Gv/dNVrtQ4g9E4/r8wNlv0/i9S
	qKhT4oncUx99k6J/ysjLk0j56+ZdaO/TS6Wpj48KUypxbxBDfE1bxAhOU7gdGQxlOMl2ExRTCmk
	MpWXlRaSOJ8SkLPOWuHkpJdrZpxrA6P9l52BPjdoGRRg==
X-Received: by 2002:a05:6122:4307:b0:5c9:a60b:e5a2 with SMTP id 71dfb90a1353d-5ee8af4fbdfmr24936650e0c.13.1796205714115;
        Wed, 02 Dec 2026 02:01:54 -0800 (PST)
X-Received: by 2002:a05:6122:4307:b0:5c9:a60b:e5a2 with SMTP id 71dfb90a1353d-5ee8af4fbdfmr24936574e0c.13.1796205713333;
        Wed, 02 Dec 2026 02:01:53 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.01.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:01:52 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:46 +0800
Subject: [PATCH v8 14/23] arm64: dts: qcom: sm8750: Add CCI definitions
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
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-14-a07210023c55@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=7737;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=u2qOSW/HlokMmjimTqLkLdjUGEQyiJIrEHfuzMCubsc=;
 b=1GOhVfP0bY5Y6K92Nt8w2Tb4OMD91EQ6Hy8jG/dkDwKOJZMSJDEttmCQO1sQCDDAjC7kWK+UM
 FwdUcSn3J47CTyMJ8eZZJaW6MueBfufxQFdmkuQRj9d02NwTiMADQgK
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX4+rWitII0BzK
 UQzF7kDybhGYttSEZEY1//STh1bXAMKx447+uXo3IiFafjFiEiG4VwlM11j8A5pV/Q4oPorrQkN
 1UunRq2NEnJhwkT94T6fch77uqiQrGk=
X-Authority-Analysis: v=2.4 cv=J5s/fwnS c=1 sm=1 tr=0 ts=6b0fec93 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=mNor4viNe7XhxCYyJL4A:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-GUID: 3lmqAqk7F0-TI5eBKFp1UnYC_wLsWqz2
X-Proofpoint-ORIG-GUID: 3lmqAqk7F0-TI5eBKFp1UnYC_wLsWqz2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfXwIMtxrKsViKS
 MfyMYdyOrvdyutxlbMzO85Rg7Pcpx6z5Vq7iqZX/7S5EVI/uN4+7EiXeZ8Fnr2AeYr+6faR+wc2
 tYhHPX8UjRTiryBALbO6K0u97rCqamjDdZpxF5mE3dJYsobyx+rIGQeR5G4bp9qNLFszb6NkDCI
 4n96w8UbXr8MbOIS8G5vbUHgL6nHqfZ1JWfPfbhEbNFP1ikD3EbOZWeHyGed5wAXjaqosdkiyMy
 8vitmKjjsjIDL+8c6gNBMW6noenluug0Es6X6zwetD/OOPKx/vvP1RJFOxsIfNBfqwFFqJvpvLa
 m4RHXsNts2cMKZ4Zy97mv8JV4Xftv+G/RP4ygQasv4RzZMkAy8Q62Yf/v2pSTWsnQPEzV/04VwB
 hVf7ymzG7WqU+2ivdynaV2zwNFfDRKQo+V7dQiSE1wCUB2vm4mIJ23RcbJHWQ16E+8BueOT4jno
 1oFBNoQXHbQ5EhD/N9Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 spamscore=0 clxscore=1015 bulkscore=0
 malwarescore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039

From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>

SM8750 has three Camera Control Interface (CCI) controllers, each with two
I2C hosts. Add the CCI nodes and their pinctrl states.

Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Co-developed-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8750.dtsi | 303 +++++++++++++++++++++++++++++++++++
 1 file changed, 303 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8750.dtsi b/arch/arm64/boot/dts/qcom/sm8750.dtsi
index c89407efa814afb4516ce352a34752ee46249c0b..91358e5d1406144b762176e584d14ab56bddc8a4 100644
--- a/arch/arm64/boot/dts/qcom/sm8750.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8750.dtsi
@@ -3517,6 +3517,117 @@ camss_csiphy5_in_port: port@5 {
 			};
 		};
 
+		cci0: cci@ac7b000 {
+			compatible = "qcom,sm8750-cci", "qcom,msm8996-cci";
+			reg = <0x0 0x0ac7b000 0x0 0x1000>;
+
+			interrupts = <GIC_SPI 426 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&camcc CAM_CC_CAM_TOP_AHB_CLK>,
+				 <&camcc CAM_CC_CCI_0_CLK>;
+			clock-names = "ahb",
+				      "cci";
+
+			power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>;
+
+			pinctrl-0 = <&cci0_0_default &cci0_1_default>;
+			pinctrl-1 = <&cci0_0_sleep &cci0_1_sleep>;
+			pinctrl-names = "default", "sleep";
+
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			status = "disabled";
+
+			cci0_i2c0: i2c-bus@0 {
+				reg = <0>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+
+			cci0_i2c1: i2c-bus@1 {
+				reg = <1>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+		};
+
+		cci1: cci@ac7c000 {
+			compatible = "qcom,sm8750-cci", "qcom,msm8996-cci";
+			reg = <0x0 0x0ac7c000 0x0 0x1000>;
+
+			interrupts = <GIC_SPI 427 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&camcc CAM_CC_CAM_TOP_AHB_CLK>,
+				 <&camcc CAM_CC_CCI_1_CLK>;
+			clock-names = "ahb",
+				      "cci";
+
+			power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>;
+
+			pinctrl-0 = <&cci1_0_default &cci1_1_default>;
+			pinctrl-1 = <&cci1_0_sleep &cci1_1_sleep>;
+			pinctrl-names = "default", "sleep";
+
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			status = "disabled";
+
+			cci1_i2c0: i2c-bus@0 {
+				reg = <0>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+
+			cci1_i2c1: i2c-bus@1 {
+				reg = <1>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+		};
+
+		cci2: cci@ac7d000 {
+			compatible = "qcom,sm8750-cci", "qcom,msm8996-cci";
+			reg = <0x0 0x0ac7d000 0x0 0x1000>;
+
+			interrupts = <GIC_SPI 428 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&camcc CAM_CC_CAM_TOP_AHB_CLK>,
+				 <&camcc CAM_CC_CCI_2_CLK>;
+			clock-names = "ahb",
+				      "cci";
+
+			power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>;
+
+			pinctrl-0 = <&cci2_0_default &cci2_1_default>;
+			pinctrl-1 = <&cci2_0_sleep &cci2_1_sleep>;
+			pinctrl-names = "default", "sleep";
+
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			status = "disabled";
+
+			cci2_i2c0: i2c-bus@0 {
+				reg = <0>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+
+			cci2_i2c1: i2c-bus@1 {
+				reg = <1>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+		};
+
 		csiphy0: phy@ada9000 {
 			compatible = "qcom,sm8750-csi2-phy", "qcom,kaanapali-csi2-phy";
 			reg = <0x0 0x0ada9000 0x0 0x2000>;
@@ -4317,6 +4428,198 @@ tlmm: pinctrl@f100000 {
 			gpio-ranges = <&tlmm 0 0 216>;
 			wakeup-parent = <&pdc>;
 
+			cci0_0_default: cci0-0-default-state {
+				sda-pins {
+					pins = "gpio113";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+
+				scl-pins {
+					pins = "gpio114";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+			};
+
+			cci0_0_sleep: cci0-0-sleep-state {
+				sda-pins {
+					pins = "gpio113";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+
+				scl-pins {
+					pins = "gpio114";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+			};
+
+			cci0_1_default: cci0-1-default-state {
+				sda-pins {
+					pins = "gpio115";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+
+				scl-pins {
+					pins = "gpio116";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+			};
+
+			cci0_1_sleep: cci0-1-sleep-state {
+				sda-pins {
+					pins = "gpio115";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+
+				scl-pins {
+					pins = "gpio116";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+			};
+
+			cci1_0_default: cci1-0-default-state {
+				sda-pins {
+					pins = "gpio117";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+
+				scl-pins {
+					pins = "gpio118";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+			};
+
+			cci1_0_sleep: cci1-0-sleep-state {
+				sda-pins {
+					pins = "gpio117";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+
+				scl-pins {
+					pins = "gpio118";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+			};
+
+			cci1_1_default: cci1-1-default-state {
+				sda-pins {
+					pins = "gpio111";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+
+				scl-pins {
+					pins = "gpio164";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+			};
+
+			cci1_1_sleep: cci1-1-sleep-state {
+				sda-pins {
+					pins = "gpio111";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+
+				scl-pins {
+					pins = "gpio164";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+			};
+
+			cci2_0_default: cci2-0-default-state {
+				sda-pins {
+					pins = "gpio112";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+
+				scl-pins {
+					pins = "gpio153";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+			};
+
+			cci2_0_sleep: cci2-0-sleep-state {
+				sda-pins {
+					pins = "gpio112";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+
+				scl-pins {
+					pins = "gpio153";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+			};
+
+			cci2_1_default: cci2-1-default-state {
+				sda-pins {
+					pins = "gpio119";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+
+				scl-pins {
+					pins = "gpio120";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+			};
+
+			cci2_1_sleep: cci2-1-sleep-state {
+				sda-pins {
+					pins = "gpio119";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+
+				scl-pins {
+					pins = "gpio120";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+			};
+
 			hub_i2c0_data_clk: hub-i2c0-data-clk-state {
 				/* SDA, SCL */
 				pins = "gpio64", "gpio65";

-- 
2.34.1

