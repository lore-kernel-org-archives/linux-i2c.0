Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205764;
	b=u3mviArHvAq7FyMwnO088GzEmh+0RHt1wyJZGk01LbLlfNC+Wm7T3uAIla2Xohz0ijYe
	 jpXdRL638u/ZxgDoSdsYHnuBY18nNH85lxHyrbe5wH/YjMpqtE4UDnQNCvf2gnC961Duj
	 PfqrzjhI+xi+HET70PQWFGlr7bTvU5BwwavIQ3sZwRN9k1ZRISAIvVrEQbA2RqDmjFgsU
	 BAKZF7pOaf/2+SEJuzJwyJH3U8n+dOnK2bY2Caxvsi3aytTYt/Kf9NA7Wuq+b+4pZwRYK
	 PtF1mjBfppJz9xrS99APEccD2GXazEssuDIXUEUoX0HWn4W/xU1Wl/2IbvScvWo9LOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205764;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZmeoehTVH9wSbY83Ym0i3V9tXFLEAHBKsEzVt2iekSo=;
	b=ZpaoI6E1UYRAp6v4VtL4H7hkS0v6blEGi2xB05fr+Uk5GA4SeEQh+FJ/rV+BG/t1/R9R
	 clMFqx6g8hWgrO+r8KDIulPc6xPXP6zxvkZjQh4yOHgXIeff5D+mCGnR8Wfe8uHk+gKBY
	 JoCM4KXpEL6hAFGyMUr8UCI7FwrzuDZLV8Xkh00uc7Unwd1Jv8nX0X/yRX2Y2TeNyT+ka
	 wRFotzl49gX9/rCfgCtPzrJvO+/S24V/Yw2M37xuAxEVMm3dRx36MK8TuXgIbjbMFy6r7
	 Q5GYygzc4czpCfdeZ05GS8V9o24fyz6+LnPCt9raMIEPOVTB+gA9yuIdiZUW3meq05g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hj43zCJg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fGuilbbR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B773606A33B
	for <linux-i2c@vger.kernel.org>; Wed,  2 Dec 2026 10:02:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B773606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hj43zCJg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fGuilbbR
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p9O7018881
	for <linux-i2c@vger.kernel.org>; Wed, 2 Dec 2026 10:02:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZmeoehTVH9wSbY83Ym0i3V9tXFLEAHBKsEzVt2iekSo=; b=hj43zCJgHB7kC8tJ
	KrGmQFSRy4tP6B78CKxVdQgbW0DYUF/wHQvG2QRXFfNYEtpS0V0EONGydzmKeVJe
	fSMUmJzGXU6RLoXZEqJTJ1MhDoj8OFIDaEZCPl8Qeb0pfaENfrZcKItVgaqMwFpe
	ity1zFP1xl4ir1FY787zBQOoyVV5fKB3kf1Q13vJoM4IfFjsznbzIjcFJPWsDbxs
	2h1MqntyDuWVEmhinV49BOJ+RjpuC/wzxXITUbKCwRlTHRwQzWTGkbYA4rzu//Ne
	WlqfP9aqVKdsk6240FrVEJYD9VhN5CWJSP7IIuGwrbZN/fzOuqIftkw3Iw8cDkYt
	d8cSQg==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k0axeq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Wed, 02 Dec 2026 10:02:42 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-92114c39cadso234076456d6.2
        for <linux-i2c@vger.kernel.org>; Wed, 02 Dec 2026 02:02:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205761; x=1796810561; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZmeoehTVH9wSbY83Ym0i3V9tXFLEAHBKsEzVt2iekSo=;
        b=fGuilbbRfZxTOCKGhZAd+UqBsFWjEwwbKnU9fLSYa44px8tLUoOc6NolvnZEgjW1Vq
         NNGpm6mPpy3xuuEBocIKubnn+CDGS6afZTfhDGKk1JagcCA2c8LPplgxpJ1kWcTNzaHH
         4qAjy7t4HLSrkB5U6v+87fmmxi+nmrdB2GhqLHIpSSRjlpc/bQnToEU71oR0uhFEt0PU
         /4u2n7KtEP9wbP61+gQs036zQ2AuLFS5bYwEqNNsLJ6QihthTF8geQ0INBA6xHTnBitT
         tgyuTfvD5zuvu/65l/60Y6TPsxlbgeVGgLHe03LvHp1Sg6GLBJCft8aC4FI8xL/J6VXR
         26CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205761; x=1796810561;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZmeoehTVH9wSbY83Ym0i3V9tXFLEAHBKsEzVt2iekSo=;
        b=KSdmp+e76ZTQU6UgnxxB0C25ggtSF72uggvdkkn0uMIKyIuz6BWQaCEN4VrMBnEPOb
         yT2lkXiyUJ4K0hC3J87dgcHvqDYrXDANNlme00+73IpR0MvxQD5sgrjiKAU4aHo22gyM
         1MEcD2mYU33WpLcpKviEWb+wgiWQS5UC0CRFeOKJBmRWX5ixh36UCWq8AVYWLy00LLIY
         1dzGu8IFO90H8Uumrc3PDXSesUXcKQnOJMunmyaV3rlNi4pw83yqehShhwHDPY/4Qq65
         HGSNGD5+BKVN5A44wPqO7Wq3SL3ULB1eDDP1OAyxqAfcs5seMxFCCN6iftI+QRMxbbes
         hjOQ==
X-Forwarded-Encrypted: i=1; AL+hErHXZl8WIVEMXfjr29kPQ5OcOUlfcSjZKk+f3h5Uri+4pRIHYnq1otgGqnodhev9Y49CluA4G4Yxx6g=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ADDGL0HXODE9GoF/+u1rXD9QHeeYYgWHWtKw2+IgNaSgleDP1
	MxwA08UzIQUzYVL63UZtDDluYqb2WQK40kbcbVQxNiBF0QJDR4HJNp+Oit4UZ5FERBfjBDROWd5
	ZhUZfJP0WOQIxnnthrrEeTmR77a5Zq5VCYjqLSdf/1pzS6JOTD87x0UdIT8yEjCusMLtttfF8Xw
	==
X-Gm-Gg: AZFdTZd235YbaJjoOb7+Kc3f1/HnnhqipKHV/ihPGhHoHxR59+B9r15fwHbJw1CcyfT
	Wk6n2LhKx9eNswLNDV2vPNUp5ah0lh8hmyvVS1w3CVSIZ6WHsdJK0jn6JyqbU6n1FJd+KtD9FZt
	ODXfsd5eorY4L7LL1aOPP09YRE6bX/aKwdWn+9+8KMvLGCqEDnsv0zUMV2v+fTgnlF3hW8pXF0q
	GTeJzpFy16sqVWv5l9aZ9/e59UpIogQgj2+i4o+VZYen6iH1S5qtltHkwu0CCqFh0y/OqMzvYuW
	NEibjTQjVEIXjhA4IAK90vwX1OWhIJwQEC8u6mlDMtIj2rZoU492cKthYIMGgRnm1TEqlGr7csq
	i92JKrKRgLd4eFNfbZxtndeBTyDSF0tj6z+yGD2jyI5hntqmBuqpJTZQoFdsEkGoaIIfEVs3IFS
	1F27+ELB/RrVHzzT/wr8VfrVSQrdHa/P6v70rKREfQyg==
X-Received: by 2002:a05:6214:5904:b0:921:a41c:8c5c with SMTP id 6a1803df08f44-921a41ca2eamr251451656d6.38.1796205760733;
        Wed, 02 Dec 2026 02:02:40 -0800 (PST)
X-Received: by 2002:a05:6214:5904:b0:921:a41c:8c5c with SMTP id 6a1803df08f44-921a41ca2eamr251450976d6.38.1796205760165;
        Wed, 02 Dec 2026 02:02:40 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.02.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:02:39 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:52 +0800
Subject: [PATCH v8 20/23] arm64: dts: qcom: eliza: Add camera MCLK pinctrl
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
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-20-a07210023c55@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=1625;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=3UIIdmKQBGhTdqlb32xA/DtXGU+muInw96xmbhDFEKE=;
 b=AjyDNuGkcKTQBniZBIW565JFOVG5Fn0o+mAaDrm9mWeey939uxDQGFHXrfRgvsgk84t89I46/
 x/mi9e3p9hvAFkV3pQwnqFMzSZLYJKjqxth0V85pUqdPj/5+tIXMYA3
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfXydgeCPiZV0YL
 pebAFaMCM54aatpNqVP0ilxB7/3PKSbT8TuZVsbSUnRFvWymfApHV6buy7FxtTDKmjQCno/KGze
 7NDg3/1S8WAE6dYwcEvlCrq6Xw3nah0oPSmygEJIXyqVuwALXA4cfVe9MnX30IACStppkr+idjj
 mb+t6iFpyCFKa5DKWgsXE1KGHsldGH5z+d3Q4s52xxvRCMM2m8Cm1JLY0/eq34Hi5uOrq9n/j7H
 W4alJxrL4bGUIzboBkL5BRJd+JGIjPeqUUGAr2VWl/VFjtC4No00qkVlXSmUvu6TC4aIZNqB5Xf
 4QVAZszR3cQmpFK8FxtnzfDx6nNUXkniMQfSPP2u4IY8sUycIeXSDUFJsm+eY/XpDa+z5YGrSyA
 gUm6sodtP8xUdjZ2xgtGnqYJ4C4TRX9Jqe3IOvWqs0S3MtsJAUh9og/uIJXsCUptfcWRo3wrgKN
 JpDlJ85qiYSPIdZqfRQ==
X-Proofpoint-GUID: gDBCFCCfMXedvazpe0uG6eu8sYmdrC7K
X-Proofpoint-ORIG-GUID: gDBCFCCfMXedvazpe0uG6eu8sYmdrC7K
X-Authority-Analysis: v=2.4 cv=I+Tw19gg c=1 sm=1 tr=0 ts=6b0fecc2 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=LM6Kg1mColL0LhShjW8A:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX/OhvHMvk4PFR
 o/4scXaj4ykobZpCBQyGIllAX0RFYY6oDjFBjJDggus4zD4Rjgel13eR85jPm5oPmDpVaw/A8xQ
 nz7oaIW4ohaF8tsfuAg0+jjDtU3bE6w=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039

Add TLMM pinctrl states for the camera master clocks MCLK0 to MCLK4 on
Eliza so camera sensor nodes can select the MCLK pin functions when
enabled.

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/eliza.dtsi | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
index 3bc3c9413f57546c981622f139cc533d83a030e5..5fe04303647055138c8619c745607b12f314dc21 100644
--- a/arch/arm64/boot/dts/qcom/eliza.dtsi
+++ b/arch/arm64/boot/dts/qcom/eliza.dtsi
@@ -4027,6 +4027,41 @@ tlmm: pinctrl@f100000 {
 			gpio-ranges = <&tlmm 0 0 186>;
 			wakeup-parent = <&pdc>;
 
+			cam_mclk0_default: cam-mclk0-default-state {
+				pins = "gpio65";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk1_default: cam-mclk1-default-state {
+				pins = "gpio66";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk2_default: cam-mclk2-default-state {
+				pins = "gpio67";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk3_default: cam-mclk3-default-state {
+				pins = "gpio68";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk4_default: cam-mclk4-default-state {
+				pins = "gpio69";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
 			cci0_0_default: cci0-0-default-state {
 				sda-pins {
 					pins = "gpio70";

-- 
2.34.1

