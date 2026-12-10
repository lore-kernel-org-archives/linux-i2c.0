Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906032;
	b=sXCJgx2pJL+lULaSvYDmtjBcskbvOfP0AeF3cU8fXnwYX31IojLQCDIf9cssWyvvuwBT
	 uSuH73gGGihUNmsjB/n4bL73cmqX4veuYqczsRt0SfGemQwYSu3iuNRlV6xpcL5vZJG3h
	 EXjNQ7JlMUf6d9LED9pjuzEDAel3byjS8CHbm1i+Wy+f9pXmg53Z37K3SsD2qNQhFE6Ql
	 fiQxAuDG/1yO+q8iPBDMwEYiLT6Y4Lcvy132rg/p3w6uVUZAKEd2K1DQTImrso2ywYMzs
	 ZWRyN+dgOHQOjUUZ1xslUB5jZaPWUSR6ha1yTQKRlO41gbVAJWzXuorWV75PLZEvuMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906032;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PNE7UeFD3CZT2HYsECuluNDjft8DjsFlTkIlEltoOEg=;
	b=BtE+FVBlwGmf5eCKhkoqBdhuUVTWgNkZRco62cFXmGx3sWRZ7dV5nX/jfAn1OxFBDP0I
	 /0o0T1p+5M9dAqCymSMAIwmu3dDaAUi+l7R9DAB6d0iUp6uli8meTn1P+Op3cyrEemoN1
	 LH8OcZ3ypJwvCPryXwvjRjUrBKpWkf5tm0UvKPxIT+Xmy7JjzlZ1rLSbq5eh/P69AEyrU
	 wxXYktvb/yzxM1sQe0LSNPMrb/FXHUYx8xgKxCbvTYyyLu2o1hIH9VweDc7XjaI5LmDYX
	 Zn/p50OfQ7IbfIVurGxJw/CAShO0bOYvVLqXQdKK85WObmtZmnhv9NUZtOlRCI4+Odg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="NI/X1rbk";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hzCtPTKq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8775606A32E
	for <linux-i2c@vger.kernel.org>; Thu, 10 Dec 2026 12:33:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8775606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NI/X1rbk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hzCtPTKq
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA8weYG008457
	for <linux-i2c@vger.kernel.org>; Thu, 10 Dec 2026 12:33:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PNE7UeFD3CZT2HYsECuluNDjft8DjsFlTkIlEltoOEg=; b=NI/X1rbk2apWdChh
	eKXudKq7Sucie9F8wm9gwF52bveGVGUbBBSK/aKuE6s+LGSAb74CpjzpUDlrWn4Y
	L5jJso7l2SvdBAsup+EH0zQytaHhijdtmYBHuWb2oBaGYpxwVQkWRjjVbYP02cPN
	fouSVl9fyaXULF6m/XYTBuf3Ew25s1SC6LyKyBMtNmCeRncmg1SVHwDrGtyghpJy
	+0DwwI2l08Z0lXkTuGJdSOvE6TB7PpVJYfhHrjofowSXtTvGGQDHOL1Rt8aA+PfP
	iaitRVK192KgYh/bkM1w9OJ/afAT92YD6ax7RCuYBxvvt5xjiVKbD/9Kwz2Kuq00
	xsyCvA==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfcg03jd2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Thu, 10 Dec 2026 12:33:49 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7db3623d63cso455230137.1
        for <linux-i2c@vger.kernel.org>; Thu, 10 Dec 2026 04:33:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796906029; x=1797510829; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PNE7UeFD3CZT2HYsECuluNDjft8DjsFlTkIlEltoOEg=;
        b=hzCtPTKqlRavlQeGf54O0tgVqb3KGEtMXztmeDe9Tu1cm7UBbf3cN9hmd51NJ8rQAy
         KoJMlH+zXnA39UDTSEaYyKeqQrkRvu8NF3BF97NppmpXloFDKC8EUA+LqHjC/GbRP2C9
         zEsSComQwgPxqmyxWR4MeGtmnuw6HnAVIWl9gjBZR5MOwF2VrnspX0ak1yB2JY4Ayzxm
         lMNRjp7JYfRXKPOQrTA3XbC5WTQtbDvzh8Ny5Nypj/Wqrn4e5Gj6k4YRsSpKdRL0OhMi
         ixW7VDJarAP1n74F7ZVbEGWLCHK3AOBpYLdJDvZi92MP/J8q0FgnFKtj7l4DB0R6tSRf
         XpWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906029; x=1797510829;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PNE7UeFD3CZT2HYsECuluNDjft8DjsFlTkIlEltoOEg=;
        b=WBgRIzJiBMC97A+jy/3UawF4ILVcfJypPWyij97qByyocn7K7V9pTvvtxkyYevuynh
         2IUFfcLWu8kXOP5pSCJYWaMm3RdCxADHzC+amzvBQn5LjGKRhm/W2ChFSvNS7OglW7aJ
         wtKXgXH/kVbTR1DLaTb7307JKG7qot45EbJSNIm9Hbzl7pY8lBFlnzQGmAS64FcbCith
         RTwErHnWx5A2e5HzRBRPyEHGMkdcoGvoWsqAgxIDq0gsXAIqrSjycgQ7f+w0p2SU2/8b
         HPVdFljDN36ww37pAy30xU0pGKmmlMsqOIbCOFHI5OLLrXqri33MY4mN+MyV40IT6JBL
         Yj8g==
X-Gm-Message-State: AB4q+uHavsmJHP7vDMDqysBbw/gWgCdR9Cn5F8tQkc1Jvs3PiAWmHGw/
	uvrw/XX6dEdw5338Co7BxAVnGj+MsVmRwEEMrOy6Ce3ONTWUfkT5qmQNKU1lgTVoKVmQYaemRmU
	laP1kJ75fU0fg5/8e7JUNRbFiUFjU8Yf4gPIqhk7ODYdbMLpTPyZpZEe8pVAoXWw=
X-Gm-Gg: AZFdTZf+3RyhJl32iCzqVclHEd6J/sU2yh9YXzcq3zMoXT19Zfz487WH7cnHT6n2wJI
	/XZ6V+DT95sCNQd+aHMt+Onl5HpI10CO7q6ZdyE7QGTdFk30Pv2TkkH9FbNJ8geyCTcMv0nP/GG
	zjZmG4JqrN+HH1LGYcw6wEiVgE3I5gqoDahGsWmDmGBxDCaKw86VukGBKPhNe/achLKOSpjU5fa
	9+xQAP/I+X+ov+nJm6S3OYrCva2UCt+gdl5pjtGS5pzK0O+oSklpF6VphTYX+b9rmVw7bR6HCJW
	u995pJmFo++QBCIyPriKUWA6uDy7IsL+4vtTKfszPxcjIQhC6rmu/T54r08ZBu0pAvSgNGpGyM5
	k6gBI2A+qrDk6Fxulo7H3cuATDWGLRRC+iQokwfvyffD3k5p/KDf/JoPwLpZbfwFbGdw1VdAUfZ
	4zkMQla1VzhMh/MIEghzHIdYmOlRwxBQFIIJe/4bU+AekTFuHKpRWgB+CpUJtxraA/nORc24Zl+
	gafjD0B3s4y4/BbOe2rz4/SgEl4
X-Received: by 2002:a05:6102:1610:b0:7d2:cddd:935a with SMTP id ada2fe7eead31-7db48f2b86fmr3080014137.16.1796906029004;
        Thu, 10 Dec 2026 04:33:49 -0800 (PST)
X-Received: by 2002:a05:6102:1610:b0:7d2:cddd:935a with SMTP id ada2fe7eead31-7db48f2b86fmr3079985137.16.1796906028457;
        Thu, 10 Dec 2026 04:33:48 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:34e1:94a5:f7e3:6faa])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1be4dd2esm53704295e9.10.2026.12.10.04.33.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:33:47 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 13:33:43 +0100
Subject: [PATCH v9 3/7] i2c: qcom-cci: Handle and report queue
 overflow/underflow interrupts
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
Message-Id: <20261210-cci-imp-v9-3-2c876d45ebe9@oss.qualcomm.com>
References: <20261210-cci-imp-v9-0-2c876d45ebe9@oss.qualcomm.com>
In-Reply-To: <20261210-cci-imp-v9-0-2c876d45ebe9@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: fV57RzC4leNR51KFL6coTCvsGBbJyazN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfXzVh+lro/wgC+
 EnvLKYmSOH5SifG4BMmfBla2ynKKU2AoK0VdB0FNzI0d2i6BHKAFMQJF+KQ853T0CzIJ5CuINqT
 K4rZ0Zy9qIJDtQvBGXbWtDsdgo8ifToRnwjdVSZg+WTgMddTCE4d/xDeEvUp47MJgXrvpdklaW6
 sjvr7qlWSvkFW296yVGSdbzeg7G3lsa8rXjuxB5gKjWVX9wkJjPhHvzthmmMIcy03LZqYaClism
 kNn/I+kLj/VNWeVsRdVkRU7VB4fUHAEcBqD94tQ1hucASBe04iL0dQ8nkqUsd9Q2v8I4NIAVKM0
 8Ws1Cg9FyMxZEuPSXUELxRIYQBFc2Zg00PuRgzcarHYgur61YhBbTgZ8Q2aQAWapf7N6VRNE6Lx
 w7rrg3hkJuK7XWRPx5VxaRyjr91Sq5yslF09lE0FFmSYsCNj2el/jNCJSfSq0D2w3b2/96OmgQO
 goQrMXCjFI8q2g/0u3Q==
X-Proofpoint-ORIG-GUID: fV57RzC4leNR51KFL6coTCvsGBbJyazN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfX2qOW4rLAEm2E
 VLae5N+c9Hydo/YJOa2lItQp1dUqXSV6Pb0NNg+ExnSmbDebC4GYmNMAeSVMNXBEbcZk/RzIPHs
 DMDlmACgVK9JTF5vrVGvD70cxex2jGE=
X-Authority-Analysis: v=2.4 cv=FoiQbGrq c=1 sm=1 tr=0 ts=6b1a9c2d cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=KKAkSRfTAAAA:8
 a=EUspDBNiAAAA:8 a=evMMxQzpuMoYWPS4nqgA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100049

CCI_IRQ_STATUS_0_I2C_Mx_ERROR aggregates the per-queue overflow and
underflow bits together with NACK_ERR. Only NACK_ERR was decoded, the
remaining bits were reported as a generic -EIO and halted the queue,
with no way to tell a FIFO overflow from an underflow in the logs.

Decode the individual overflow/underflow bits for each queue and
report them with dev_warn_ratelimited() as such errors are not
expected in normal operation.

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index fa328143459f1b80678001e06f6b6d6239877581..75d8c0dc2f4136127a32a9cb73bda8cdf7dc9cc5 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -55,10 +55,18 @@
 #define CCI_IRQ_STATUS_0			0xc0c
 #define CCI_IRQ_STATUS_0_I2C_M0_RD_DONE		BIT(0)
 #define CCI_IRQ_STATUS_0_I2C_M0_Q0_REPORT	BIT(4)
+#define CCI_IRQ_STATUS_0_I2C_M0_Q0_UNDERFLOW	BIT(5)
+#define CCI_IRQ_STATUS_0_I2C_M0_Q0_OVERFLOW	BIT(6)
 #define CCI_IRQ_STATUS_0_I2C_M0_Q1_REPORT	BIT(8)
+#define CCI_IRQ_STATUS_0_I2C_M0_Q1_UNDERFLOW	BIT(9)
+#define CCI_IRQ_STATUS_0_I2C_M0_Q1_OVERFLOW	BIT(10)
 #define CCI_IRQ_STATUS_0_I2C_M1_RD_DONE		BIT(12)
 #define CCI_IRQ_STATUS_0_I2C_M1_Q0_REPORT	BIT(16)
+#define CCI_IRQ_STATUS_0_I2C_M1_Q0_UNDERFLOW	BIT(17)
+#define CCI_IRQ_STATUS_0_I2C_M1_Q0_OVERFLOW	BIT(18)
 #define CCI_IRQ_STATUS_0_I2C_M1_Q1_REPORT	BIT(20)
+#define CCI_IRQ_STATUS_0_I2C_M1_Q1_UNDERFLOW	BIT(21)
+#define CCI_IRQ_STATUS_0_I2C_M1_Q1_OVERFLOW	BIT(22)
 #define CCI_IRQ_STATUS_0_RST_DONE_ACK		BIT(24)
 #define CCI_IRQ_STATUS_0_I2C_M0_Q0Q1_HALT_ACK	BIT(25)
 #define CCI_IRQ_STATUS_0_I2C_M1_Q0Q1_HALT_ACK	BIT(26)
@@ -196,6 +204,15 @@ static irqreturn_t cci_isr(int irq, void *dev)
 		else
 			cci->master[0].status = -EIO;
 
+		if (val & CCI_IRQ_STATUS_0_I2C_M0_Q0_OVERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 0 queue 0 overflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M0_Q0_UNDERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 0 queue 0 underflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M0_Q1_OVERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 0 queue 1 overflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M0_Q1_UNDERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 0 queue 1 underflow\n");
+
 		writel(CCI_HALT_REQ_I2C_M0_Q0Q1, cci->base + CCI_HALT_REQ);
 		ret = IRQ_HANDLED;
 	}
@@ -207,6 +224,15 @@ static irqreturn_t cci_isr(int irq, void *dev)
 		else
 			cci->master[1].status = -EIO;
 
+		if (val & CCI_IRQ_STATUS_0_I2C_M1_Q0_OVERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 1 queue 0 overflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M1_Q0_UNDERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 1 queue 0 underflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M1_Q1_OVERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 1 queue 1 overflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M1_Q1_UNDERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 1 queue 1 underflow\n");
+
 		writel(CCI_HALT_REQ_I2C_M1_Q0Q1, cci->base + CCI_HALT_REQ);
 		ret = IRQ_HANDLED;
 	}

-- 
2.34.1

