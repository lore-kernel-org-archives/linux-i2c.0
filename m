Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205661;
	b=4N9YUeg/tdQP6H2xIhrzBOy0EpvLEkWARSKvlmGfOTbFvXehsKB/0xKm8dkWNVn+V5/g
	 p6rOAhBrZMi3b2s03TEUgc0y+RIwqOmXCl3Z59lroBNh6Ed1XTh0Y5fHf25R+2cM5t+v5
	 Y3UCAXYaQ9tCwGQdpTpJiDdzExVhBndgXPW1LGCbTgX2PwQfOnO5fnFKmcIgNPO49n0hh
	 Njq2FiLrAGeyzTyAZ8l2np/WD4XavxgV0hE9mXU3CsXmu76bMF8We0fZrm3j+S7CEI+R8
	 xboEBsnOaUKECpWIokW5tTT+rhRld8UAJJxIOZedp7CDitnmL63UpQc/Hhd6Ot378Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205661;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZllkyOWKCyYhQpElM8yhNhKnRAGexcUoyxNMmbmGUCM=;
	b=Fygtb6lQdUwxVnwbbUBqgMeLBi3cyJ2TFHrYKo+q+vqpG0leFcE7GqJIbO0IK2qVnL7q
	 2iyVRJNiq9yk3pGqKtRP5tFuMZmeBbXhjmaB7KX0N4WFvrnDPmFOy0Jjuh2RlaUDbcTL4
	 pqsu8EWc+qqAV1eF2TnuNCn07Y0pXv9mv/d3tEI49cx2o9rg4gPMoYO8SuZfW2pjScNo1
	 ZbEssESrpae0PzietxeA10xW2esm7uUf4YxcNM/fUOfSUpsQiVLFNgDFNJeeSF2owM6l2
	 GrwVGVtLUtZNoI8tslDawNjTAOCT4dMEergkS2IrCqp/NfixABYOkhzKJst+65p+VGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AhTD+9FD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JyEDLCde;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBB8A606A336
	for <linux-i2c@vger.kernel.org>; Wed,  2 Dec 2026 10:01:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBB8A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AhTD+9FD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JyEDLCde
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26qFSh1566908
	for <linux-i2c@vger.kernel.org>; Wed, 2 Dec 2026 10:01:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZllkyOWKCyYhQpElM8yhNhKnRAGexcUoyxNMmbmGUCM=; b=AhTD+9FD7SjNvFln
	tsZ6jR3dokCloYNCqb1wy4OKdTfEL2Ptsc4poaBsGv4Fz4iM8b+oANZ2jP88/2wJ
	6IAuPPRCQBpV6idAZqOR2/XOcWTCuwfhvQmmCUTRvkJChcrAkjJb5uVipw6EpVw7
	GmwzLh4ikR2Np4HKSyhq3gH+PqHB4g/xReEmMIKyIIq69bPP71X2bCbG6g5pzU7U
	T0CpmYPBRO5sTfjjvKkBfV0WjnjOQNukP+51X004XyCW7B8YoTN4nlwLmTvTf2f0
	8JNdj6EerH59Ac0cLxt3o+qLiAihaYKl6tHLNUWpN2bmsfTBYbJnf+hD+CHDVXV9
	P57qAQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m8ax35-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Wed, 02 Dec 2026 10:00:59 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5363b06bcb2so243655761cf.2
        for <linux-i2c@vger.kernel.org>; Wed, 02 Dec 2026 02:00:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205659; x=1796810459; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZllkyOWKCyYhQpElM8yhNhKnRAGexcUoyxNMmbmGUCM=;
        b=JyEDLCde7pJtHek6xHUU3Z+Hp7SgT7EAWHArxUSJTtlQxyNqB9GzR6Wu7hV3vigPov
         moH2hFN84VnKPgErdNqmu1rKddRyGbitRX1Wv2Sx3eem1JnkEwS5YHl7NKa1SwtUtBfg
         4uIGXW5AKqTaAGrP77J8lw8sZAT5l1r4+gecSMJ1bZFnVisxsDS4nvs+D2eQR7Mq7kgh
         z8qgXcidMOOFRqN51mSMGap5UteTzQKQy0zPJxN1+9uozqCn5TfedHtlwR5xBA4PBp+i
         dhws2V1NEVrEQ9y2vcdbl/M9hOerx8unWvCCg5au6e3QGdtLyOlSfGCYoluLz7gW7UA7
         cexA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205659; x=1796810459;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZllkyOWKCyYhQpElM8yhNhKnRAGexcUoyxNMmbmGUCM=;
        b=jQwk0Gw/Z2KKQEMId4AWsl3Clo0x4Q6hPzF+reKp5JRMo8iGpaNwYy8yXMOY4HHytW
         jdQJLT8wmjL3Stae/qPfUhblW7W/OHczA6p/WTZhBe+4gWeHbUQuUaD63c8jHgGCCS3o
         LCt09lVQHip9tCdlTMT7R2gcVNwc0UyF8eSxZ48UmBRMYRt0hbep32UQWTAe71eqiiY3
         MAHTSgYYtIGFGEK7iT27iapsUj8Z6obiN+Gr1VGVHJbpMmQY0rxsiLBwECcCkdFWQLg0
         c2NfxQ9lNv74oY94DWjtC+lvz6hOviL+ddGeqksbUxHt1704lFA1GgfQ4LjPehCPm1vA
         g/eA==
X-Forwarded-Encrypted: i=1; AL+hErHlbkZtPz5XmkrPKDgSU/2SPoVQSKkiocUrW6T860+diiVtp1BEp2JWCvMNNoOeVML43fWp3ZnI6Eg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9VkGqFaG+gT8rILhgrbz0MtG43PFmapMY0+aGD3m84dyt1qHp0
	9yqcu3gXx2CofMfibTCu0rQn2EAM3AaDw/PyvAydFFXxww0jaqW7jaD4PPI4QQJ+UDtNn2bRZVJ
	7wKvMyDAbJfl7iVkSXpGa2lKuV8bUIXTFA7LzDeiZb6LB0ilOMWN3x1d21omkzgPf06p7iw8IAw
	==
X-Gm-Gg: AZFdTZf5rm6IW96SUksVv5gj3ZK8/HObO+cZxtvulm69DKva0D4Ok41Gye6v1cvfC3H
	tMFOBiURUscYLXA+HRadNSeLSXbmoIzOn1cLgLR5aj5hQDp5rvQl3zdfADv88DsLv1/oOGW/X4m
	gwMbH9neZZ1hYK3EfYzWILw0U8z3y0Az0YBf2gNrz0i5V91btln/TLXtb0IDbpjCz2YedoZuCX3
	521cDjXweMMwlTdWnW5pALraHj+ZfMqUrbA1zGVAI9HZjovVuqjQ0B4nf8+9DaAznnlZqHccjDn
	z8gPoJCHRJLJ1hpKTJAgE2EBQnT36MSOb0Ym5dbB44+QXuQ4bjIzmjJk4Nl511XiDnH8ZJ+5FVb
	5lQgrDTTRt4n9VateovgSCCVjpCArq6q2grFcqsMroyH8/88Z2DK2Unx7h6LT5/7Tfz803k5QOA
	NVSw6BZecSaOcawLDcyUQ1C4Ko2QxmPPY1jkfP3StlCg==
X-Received: by 2002:a05:622a:1f89:b0:55b:8a74:cfc4 with SMTP id d75a77b69052e-55d76b5e88cmr698200321cf.76.1796205658675;
        Wed, 02 Dec 2026 02:00:58 -0800 (PST)
X-Received: by 2002:a05:622a:1f89:b0:55b:8a74:cfc4 with SMTP id d75a77b69052e-55d76b5e88cmr698199231cf.76.1796205657636;
        Wed, 02 Dec 2026 02:00:57 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.00.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:00:57 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:39 +0800
Subject: [PATCH v8 07/23] media: qcom: camss: Add PM clock definitions for
 SM8750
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
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-7-a07210023c55@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=1035;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=oA5Bz2G+ir7WnE5jUFAf06YCARFuUjSFArGC8yoDOeo=;
 b=P7JZbPpnoNmUv/pjAvfccpkop1EQYONzwMrRke8svz73JdcG6oGZjodsVRzVlHX/qA+LumCMt
 cG2m3ZKxaOIB6ZHpJupzxJ10qh3ZUhru/3HxSDsoXJPPTX/5lSosaCB
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX8Qmj2B8ckr2+
 Ycnrf2VuD5m15N72V69jT/m6UuSeK4/h0gS/R0/pETuS18+J6E9nl5FEcyA9U3lKhQaRmq3LWvL
 6sUnXMbfwFtf+GyffeJsHG6DdLXOe6s=
X-Authority-Analysis: v=2.4 cv=P6CvFSAu c=1 sm=1 tr=0 ts=6b0fec5b cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=nHBY7SwiCRnozFZ71QIA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: LLRJhG1yxZ8sVi5dLiB1CRlV6K4T59Hz
X-Proofpoint-GUID: LLRJhG1yxZ8sVi5dLiB1CRlV6K4T59Hz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfXxQ6tRsbewIvY
 5n8r+eP2WzK3z9Y83HOqMtmLUvUGYZ3mID1le6z1qnwjtStWaHZYw90IVTJXgI20o15NFEdjcDz
 GmnfSuo2IyjomunBKuPbCkbh3rrEmq1maz0nCFW8dwc6gsLNLC7ucXBySsWBgWh0ZPKafWUupBz
 prn/pdhA1+qhCSvNrMtfcNaYBnhAVWCqFN/+qEBFxwdsx0hKoBT4U/U/7Por7SlCd/cjBseIaFj
 oAyhehtPhzvMWM8GsXinGAvo+rwhSQAX6N8VCUWPDV2nTYRZkDekgh3RAKUtyp2aNpePoNwC2Hw
 zYuhWxcdC7SeInNT1ZioUGz3viY96CeQk3Z/tdMLGg1Vkq6r9tin868H+9OBMGdRwgC8mIok523
 9QnUPGu+kQ1LAtvvHP07mPdMuZcfyQs7p53xKA8L2zRximAjR3on+MTyVIfadDPJfE3K27DPj5O
 6D3N6KFzNuurClbIqIA==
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

Add cpas_fast_ahb, cpas_ahb and gcc_axi_hf to the PM clock list for
SM8750. The CAMSS core enables them through the shared PM clock helper
when the device is probed.

Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/platform/qcom/camss/camss.c
index b0a1ff5ec1f913a5af447855633e5dd46a39de9c..18a20a80e4261ed94ef0ca452e657dfbf50d3f5d 100644
--- a/drivers/media/platform/qcom/camss/camss.c
+++ b/drivers/media/platform/qcom/camss/camss.c
@@ -6420,6 +6420,7 @@ static const struct camss_resources sm8650_resources = {
 static const struct camss_resources sm8750_resources = {
 	.version = CAMSS_8750,
 	.pd_name = "top",
+	.pm_clks = { "cpas_fast_ahb", "cpas_ahb", "gcc_axi_hf" },
 	.icc_res = icc_res_sm8750,
 	.icc_path_num = ARRAY_SIZE(icc_res_sm8750),
 	.csiphy_num = 6,

-- 
2.34.1

