Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205611;
	b=ollk89T4rC/SptYvAszED/G8fPnuHBtiSVNSToYqjQDQgduExV2rcSlBqNTxxPg4+/4z
	 5sc5DEkZJ7FCPxn7dqn/ndVLB7szmMNxs7zpTZQT/o283hfTv19PDgJvflKPJpA2Mvr3g
	 elt531C626D9y2RAhZetnW8fjkr64RUrOAxP/IMQLlkK7IDE1LZnMBhj+5syscoTnUUyw
	 /IHET0khcmQ6iKqRor5+n6ZG87z6vgRPGDsibiauL0WKwqAMxG2mDsq+7OEYFFtcyaorS
	 gn68iMC8ZioEXfFWHdHtixFl1I+qPllKfPf043ht6aNHPVX0lmGJGyXfvjwoEjveV/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205611;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kLsJkTQKs6WjpEV2Loo8YxyRNoAILI/60o07uVeHZ28=;
	b=TfxT1eg8G1dLPZ13JhIgxN8AIEBDcNAOs78ZyR7tFrfIkaaJUiKD7pB9Td3pTZ4rBGC5
	 mfpdv3uMd5ug6Vr5mNwn4JisR3mlqtP4bE3FWBZogpcJXYvCPc98KpUu1cd9QO9KXiTAT
	 5kvB1N0sDb2o9a/JIU2Ey6GhN0E211DmGRleeWz3qElBq9uBx4B1UDniuRLiipgI3uYEG
	 JL2qQBrqFoebjguykE9O4vBVCSZnBh3wWwyWc+NF3wz2mPTSWwXTpCi7ZBMj9K4dDJ80E
	 bo0ykpDBjGn/ekd+GAjaTOG5wnUE5dC1mZCq2723LNJ4Ne8ovOmTyOlWsmK+e60dpEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i5BQUtC3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MtzcTMNN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9771606A33F
	for <linux-i2c@vger.kernel.org>; Wed,  2 Dec 2026 10:00:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9771606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i5BQUtC3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MtzcTMNN
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26qCxI1566376
	for <linux-i2c@vger.kernel.org>; Wed, 2 Dec 2026 10:00:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kLsJkTQKs6WjpEV2Loo8YxyRNoAILI/60o07uVeHZ28=; b=i5BQUtC3bqlHPcMR
	nj9HwO1Y55AyXhZcotXdAgGDwyOpYkvkSksxZIn/eS0M+cXQE+k74n3iq0feAiOM
	hFa50VVBh4LQPzetqzLi2KVVvxk5ZR7bRdsxGpMSlEGVQMjXej1UnQsqtTnsMTEq
	odYHY6T/AvvOtSgR23NfclwufIzGrbaAmI2vSGr5CbxcnoHixQC/s8xPSgaRcF3S
	NyiyPG/Ke6HS+zgVm2ydmwdwJQISSsXL1XUzDL4VNt5wnpbfFYzAXhZ7gy5Og+uh
	RoxMztT/LkJYU0fiRV5l5RHGzq6W69oGBDqgkFF46VJGLYlLexYpxC7AMQ74tPHt
	+b7Uvg==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m8aww2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Wed, 02 Dec 2026 10:00:09 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-92109408212so55064926d6.1
        for <linux-i2c@vger.kernel.org>; Wed, 02 Dec 2026 02:00:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205609; x=1796810409; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kLsJkTQKs6WjpEV2Loo8YxyRNoAILI/60o07uVeHZ28=;
        b=MtzcTMNNrTgvZcAQ73rG4C331CGKKJ6Vic+gDAoGPY+d+HCZw9Az3bHGAfgoBWqOF0
         05q/Toz0YIlCgc6EYuca7ff9/WUh/f9mGI9lUfuZfWPc++wkAIufuXNmMcXEhe6C8JvN
         hyLdJFUf4aWLLSAV2rdcT9/eZbhRUuPEPC7IiK4X8YDeDWGZluhXahhtD4n+2aeULpll
         DIceEvm2vyEXCye9e7RbILG9xh5u///S+ky2f5vUwd9lhin8w0mvBH2LNEOGN+DqGpjG
         mHxX9JLqWVvrai29LCVlvetLVHntwvHF/J9A/eAK1YRkfPmfyno6kNtyZgexlFTnUI8Z
         1njQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205609; x=1796810409;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kLsJkTQKs6WjpEV2Loo8YxyRNoAILI/60o07uVeHZ28=;
        b=LySEJumhE9zJNENqfNzWcFOWVt/Bi0HN3vj7ZVmmiXuugdiPK+GvEi/RcJK6TGjcMN
         1Ha+UY/xayuFA5j+IvI5BC2rNnnPFn3NCfLzZURHRXNpKmRsNwCRyCsJH+yeHRLvnMMO
         mcmfR6gmiJbwZgS0YRZjzuNp7eQHSKQqGJvAcp3V0siC4vrGpfj9pfSKI4b9QKwNdsyA
         TWxcjJzSIQoAWyW50UHwnkmW6BtxMOOzBZO2OS/IedOvoliLu84JZrafCIm0cMEoxhSV
         daIz3V1DzIcRSjRTT8tE171o9QK3r5i831C/f4OnnEQYjzWkBhB9j1dZLKTmupU+1P0F
         UhSg==
X-Forwarded-Encrypted: i=1; AL+hErEkbUEnFB0eepPQAogERwQ3m75OqktJPH1w6HKDsq3ntf5TgISUCfEIj8DmfKA8o+y1DEl/PG+p9Q8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8TM1Tf9oZQ9KoKEIqFeytIfOhsebwMhF6A60zzqjzv64UpIlR7
	yOmY0CGwlEE53n3X6ZWsO/nD3MgPCNleinD+F1nyE5KhP/MV/aFDfLrVPEEhs3mDkuY5QhVFR2m
	t2CQUviDmmdC3VSDTzbiAGEErq6KvOdih1uggSlRpklyO1tXjTwh5mTXTzmxC5N/oZp97ntAVOA
	==
X-Gm-Gg: AZFdTZdhe9qTWhTDrNuOjj7yWJqYZZS+0O2Oyt4qW3ClYI3EyGWpFnPmRtP/MMMkh3G
	wZoRf297ldUjCOPYG0qWC1uNHgozE5CWgJF+eFIJv59Mm4ZhQZfQj234IGl4JTVBn0XwEaJyzvG
	a9a+bM2iCZsamow+TNSCrc50t+Ysay4+8Z424+ku3wVTpfh9ChzMUlFoGYOF3gumIk3V3a8JaPb
	ND8qOghADql1fcDWkI6QcElqPdBf54034GFNatdZwAGsKJsGwT9pbV7AIwrNz07J7eoWnQPQw9e
	kXCDNlkyiYgJcbQth1HjBd+73rTaFkJKJo0SEGFn257QV9LsiB/oCsoHnJghsfT9ioCCVnSg0lU
	NLlU6rmdwK0RilMxXzlrbLtcrNksekASDWfKNuDhQWhw9pfTtzflsrV4jVn2gHhc636cCYSvsON
	jjmMzgyXOL2tz7rD1CWqX5QdRpMbIcus3Rxj6f/klbSQ==
X-Received: by 2002:ad4:5767:0:b0:921:230a:b0cc with SMTP id 6a1803df08f44-92134b73f8emr724558726d6.44.1796205608600;
        Wed, 02 Dec 2026 02:00:08 -0800 (PST)
X-Received: by 2002:ad4:5767:0:b0:921:230a:b0cc with SMTP id 6a1803df08f44-92134b73f8emr724558036d6.44.1796205608090;
        Wed, 02 Dec 2026 02:00:08 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.00.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:00:07 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:33 +0800
Subject: [PATCH v8 01/23] dt-bindings: phy: qcom,x1e80100-csi2-phy: Add
 SM8750 CSI2 PHY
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
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-1-a07210023c55@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=1148;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=UtqWZfvD4Lv17tWYfe1DiiYXNAEKktUYhuyrhZqO0Xc=;
 b=YHDC3i1F37vNk12xu8UatDGhOuxECl5VVoHEZGWTtF5AIDwPhvigb8g9mU79ZxGKSVUl57fJG
 Semfbbv1YDyA33Bze4h5FxlRQDpCNBjcVmL2ZzoPB4jvbVC/w/DWDTh
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX5iiVhDmpAa7c
 waZBvQMdrRebJzevInouqWWtdoSjsKNLXwsd5ZT3nRDh0Y7sohsVZeznQEr5L89wze8DHeBerlc
 Dlq/R/T+7zCdCWl88UDo/frsD327zo4=
X-Authority-Analysis: v=2.4 cv=P6CvFSAu c=1 sm=1 tr=0 ts=6b0fec29 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=oK1T7mypn_F_1zYgOEoA:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-ORIG-GUID: nna-Q3-19RtkE3KD40OSZBZ6bxEKStcV
X-Proofpoint-GUID: nna-Q3-19RtkE3KD40OSZBZ6bxEKStcV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX+0iVvoYwjk8Q
 +jjqnvDgJEAXchGNNTDJHteckZYyHAowjmgG59X1gr/jyII9eQIU22nfAFOIXE0aq70v2zo+NPv
 VtheIbykKmn4rtDowtYLuPZIbA7kLjc5vrxb7ptGJvZa87MlVIzJj72yQn8ryqV7jlJ95zVs3CG
 IhuHhij5wfF4XyAVCwFkxi7zho0IABRcXouOptxXj2ei2fulXGsqWntZgbSnvTwq1BO6pRpt0Za
 2KtAqd6dG9xQi96AEArmXC8NRGjxxFv0oZpe+nZuyFhfeMcTjVbkssusFBLD6gBtOZF/+iTI2ot
 uBQJitTqsOOeFbNGNGd2nQcoFwcLiuyIlLFux6Zi4X/xxCrAqz8jdNFXmJyReAzCen2C2NzBLrL
 EPqcw/Zzvh7SegLbS67PMcaph/mn2fLFyqkG8FbomDXOe77WMKfz9dBPASPjlxV9Q+xELEiheWP
 b5LwGqKtP5UigFq29Uw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020039

From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>

SM8750 integrates the same CSI2 PHY IP as Kaanapali. Add
qcom,sm8750-csi2-phy falling back to qcom,kaanapali-csi2-phy.

Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Co-developed-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml
index 0dc8b7859447f378282732813aa6886bdb1ea4b5..d410b8fb9a13ca26ddb99ffd22ffe08e0288140b 100644
--- a/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml
@@ -20,6 +20,10 @@ properties:
       - enum:
           - qcom,kaanapali-csi2-phy
           - qcom,x1e80100-csi2-phy
+      - items:
+          - enum:
+              - qcom,sm8750-csi2-phy
+          - const: qcom,kaanapali-csi2-phy
       - items:
           - enum:
               - qcom,glymur-csi2-phy

-- 
2.34.1

