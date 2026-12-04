Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379588;
	b=gwR+nSbYaIR1kDYiDl6kzhEbXh5HJsCdfFPxHHfkEuoHAuz/JDaQmQOXl6jI510G0LMA
	 LUfMOjJAtDS1i7zb+LuuqulwOFF8RQ412AYoZXYkdhXQajrfflVcEMQfQyb4fdNAkz8zH
	 ivh+YSfXxNhGAVxrrtDcoigugJa3djZK6zVh7+feXln1JSe/wmhPlIzeZf0gWh9+l9RP+
	 a/yq7hAbutOdxadJpiKyjqJMtlOT9mLZqI1JihzP7p74YtHtWGmm36tjsh8zyWe1dcs2K
	 HkhoRwZq0Axog88d6rO1eM4EbFE2XnT1+mDlc4acJM+kGbpSQ/4zfZaEeQqB/tG37RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379588;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=o/4lqmwuGDYpoikrNpuj96kUDxw4rAsGw5KyfbM1Oss=;
	b=znMi2qM7AHWBxxHnEgSCNjoc4y8zjyZhS5cbN5BnSfU0Z+qnJbcpR63GrNopw8dbbIbK
	 6ws58SyaYiXP2UZ0lrut5t43x+GpULF22y9UMajv8eRwVXL3L8ObGbHVHxATzNMQTBx0A
	 Gn+BSSeZFzubfp/zxkCxuQHelnRcwfr9149S0prizrXrHKEysW0MgslP2cd+nfyP5f+eL
	 +9pKRorwik8jkmaeXWmnmoIuslV+afC9k/e6s3skXiiSFxdigXmZMauBp9xF/BoTDi6Wu
	 3GLUyYmN30LCkcHnbVdcagOMRJwwZ8ifHHDVX/6IKLT2HHiNPc2eW8nl+NgM6MFFUhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mmBMZpF+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d0HCzCK1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10C9C606A336
	for <linux-i2c@vger.kernel.org>; Fri,  4 Dec 2026 10:19:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10C9C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mmBMZpF+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d0HCzCK1
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45ItHf2774553
	for <linux-i2c@vger.kernel.org>; Fri, 4 Dec 2026 10:19:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	o/4lqmwuGDYpoikrNpuj96kUDxw4rAsGw5KyfbM1Oss=; b=mmBMZpF+0GFKkOpI
	7gM6szMjw7PkG1yUfSQE6dYehhckV26S4LYXZJ2UiA9JxQL5Yrjai5341lfPwAPZ
	TYM8leMmcywnmotLKUxV6F3ZOSytOEN7gKgIxrzBKXAlX31J/CFc7o15vHHljXPd
	7Ay4H5AUKlLl4arf3vO3Lm1qYzvYZhQkDgV4IZ215O3VGvHcwASzJ3J0QVs280Dq
	ttlvEt8fv9nOk7S71/i2OUSFce7gdZnL7mw0ngypXXo7IU4m3g9RcUHKsSVszme1
	RqPWjW4/4lG20HosPYVh5h5Qm+LuuWoklmd4BEroho8tYspcwVZnC9JVjIfmBA1p
	yMt3Vw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7s0w4e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Fri, 04 Dec 2026 10:19:46 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f37c94ceeso358997185a.1
        for <linux-i2c@vger.kernel.org>; Fri, 04 Dec 2026 02:19:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796379586; x=1796984386; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o/4lqmwuGDYpoikrNpuj96kUDxw4rAsGw5KyfbM1Oss=;
        b=d0HCzCK1LorMrf/knSEXZzH1YJHhU+7ezA9khMSO1Tszq93vlp6mmNhZYDI1/hQV57
         9cF5m43al1V1UrEZUPxqLNpZbTGWZj/TGi16GCUGqY/PsXCtzfYDodceukD9Xz1w5Nj3
         gbZyDSlYJjXangc0ut4lxf5tLc6iL+NsZcQpO2q+r908yxOSPx+CfChH952CKP7ZJv5U
         MVGmIBIT/DlsT05DTU8VrvQiKRsLN0Ud5poAuu0lply1b3FQ6vvbjQ1kLJXzvfXd3qph
         fry9/XYAkDjq767oiPgN14R2MYA5aRqaZvffc7ItZaOq4k1o5yuu53RaxoIaR/JtAmt2
         R71A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796379586; x=1796984386;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o/4lqmwuGDYpoikrNpuj96kUDxw4rAsGw5KyfbM1Oss=;
        b=WNkVt27mU65TBsJF3OkuLdpGtMONoHVcKrgVW5VOuYE0BHoBmxV0W3i1RV66szoWxj
         OHSe15/zKEo0B1jO0uT+pIlaNvhb3+O2pX4YVir8cZUeXibWwERofDBqarivSVAXwbdN
         4ccO37nfUcM07i5DJaeTbh0ltBFh2KTli1HYtoYxXAnZsoGLEWotzwYtJIO6QqS0csa9
         UDJjHEGIBIZ+l2JPBQrcEWkcw9ZJZZYidavOw24k+vWfDW+9WNOAPYJsGPCFmj7BPVoN
         2AP6LL8Vg/18x+qNsKbkZBLOzSEdLhlQN4prJeT/3VXDbsY3iq0vQ6IxUd9rJLV/oU38
         SawQ==
X-Gm-Message-State: APuU4Z+6UoHSdU+Cj9wNz17kUrabzWNPgYsKMFKGFwTigvHgco0iyKyf
	5M6IA6jIRNBYyS8WIQYGzuf2vQNKWgW7wYfPLD5wTtqXjGF3aAu1duDZpIFkuWm2Zd1DOQ0B5lW
	wdNp2u/WZ7qPgN22oTo0iwnUuVnW139Frgagd9YXS4AAEBGqPg88v8kWc9MF79VcUOdLFrs7p7g
	==
X-Gm-Gg: AZFdTZfcw3PL8kP2TjuxdTxpNSWnot8z5lVYSwGGhRm9fn9QRwVsk1DR+m2blWHh5TH
	RSmq/2GNa9A2baWDC/G2N96lXQj3Hg1x4XzNRE3tvJkUdnHO71VBnzSgVmy89ChR7ZETeWERpM3
	jpL0joIaAU8RctvgTn3expLSHMnNcfftFAlKThgifVNyXicBnS+Fp2PHxPDBDASg5LVQRD7gQ9P
	N3ntWze9zlgiLYNTXQBFRkLj5Yxg3+Pw/Op6eRHdNpsaL8r8BJ5y3TP4DvXx3jcAztMKmVeHUw2
	o0o4juEimqZmGL5v1DG/7O7csO0e5Ap9pEstUIJfDjxjhjY0BlDlm3WB0EYVWiq7l9cqy8zITlj
	Sl6SCwh5YUHPgoKsDpG26d021BIh6vcAn8+QJ/3M2UqX0uThsm7tx0eW4+VI3BFKHBVgKLLmOX3
	9fOcd0htGtnEYuwFl91t368jRcU/kiCE6IQjHyy7iZeg6Y8Js34Dh/3yu4T3QZ/ID0xIau1r4h9
	/tN6eS/PIkmm/p9lmV2POsfrMjk
X-Received: by 2002:a05:620a:1721:b0:949:6f45:8244 with SMTP id af79cd13be357-94a72353fbbmr761869485a.40.1796379586331;
        Fri, 04 Dec 2026 02:19:46 -0800 (PST)
X-Received: by 2002:a05:620a:1721:b0:949:6f45:8244 with SMTP id af79cd13be357-94a72353fbbmr761868185a.40.1796379585851;
        Fri, 04 Dec 2026 02:19:45 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2886f6sm48049005e9.8.2026.12.04.02.19.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:19:45 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 11:19:41 +0100
Subject: [PATCH v6 2/7] i2c: qcom-cci: Handle and report queue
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
Message-Id: <20261204-cci-imp-v6-2-bed67559c66a@oss.qualcomm.com>
References: <20261204-cci-imp-v6-0-bed67559c66a@oss.qualcomm.com>
In-Reply-To: <20261204-cci-imp-v6-0-bed67559c66a@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0MCBTYWx0ZWRfX7RKmDLcTloou
 5Wm+d8NvkXLJfuqi3JlCi0Fe4CuViJ3JcbTsIvPVr9GKm3Qqlqy9NqPRLAwSIU9NPeNmOGVmc5+
 OHdyeuRvu50vUI5Ck6gX5B1xDOLI+sbhzsX5758Hcmh1oJvEnDuyg8XOwPXK5srdZUVjm05yWJU
 LKUTqEFRaZQXD25GMBHKy0MIV73mj++IjUz7Kdohhlzm8rntNhtr2PnNU9Jug0kmfjWeUV/YbkD
 LhGT5Ron5gIkKkh+r+dor9d4yMi9ITbDEn4EIeFyhgo6QeYAbSIcWPkOhZ4J/SFlL0Q9lSnvzoc
 caM2Y36N6Yv5zc/Vk8c94suXfeUqirHSWqcBN2i1Qi4QVD+fif7TjFc6xkPT9bsCDOO4YxDuknB
 1uRpBjVnwzJgnWaSTeo8xWsbnfYZaj10h3fYorktkVdJMKJkFk9gkp//4yuC9Of/n6qInIQHlMa
 19SG693JriETLvXUYOw==
X-Proofpoint-ORIG-GUID: PhKHQd-In4TClNhTZQ07w5zdjBcqWrtP
X-Proofpoint-GUID: PhKHQd-In4TClNhTZQ07w5zdjBcqWrtP
X-Authority-Analysis: v=2.4 cv=AOKPfg2Y c=1 sm=1 tr=0 ts=6b1293c2 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=KKAkSRfTAAAA:8
 a=EUspDBNiAAAA:8 a=L19FZshse16xndK5FkAA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0MCBTYWx0ZWRfXyway0OSuxr56
 Z+29wNwjagVWzdaMl7HY86qVgRcBOM8fvrU+nZpb/0E3NM7eP1faWP5lr7f6dpraB8EkmJ0brBU
 +uXZv+6vUqW1HPV/xN5V1GluS1qSPVU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 malwarescore=0 phishscore=0 bulkscore=0
 suspectscore=0 priorityscore=1501 spamscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040040

CCI_IRQ_STATUS_0_I2C_Mx_ERROR aggregates the per-queue overflow and
underflow bits together with NACK_ERR, and all of them were
handled the same way: report -EIO and halt the queue. There was no
way to tell a NACK apart from a FIFO overflow/underflow in the logs.

Decode the individual overflow/underflow bits for each queue and
report them with dev_warn_ratelimited() as such errors are not
expected in normal operation.

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 34 ++++++++++++++++++++++++++++++----
 1 file changed, 30 insertions(+), 4 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 991744ab5ae766f8a311979c2dee07698c3f6451..f138ddb91e4d9e8f863865e7ad551e8e3c45d1b0 100644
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
@@ -190,22 +198,40 @@ static irqreturn_t cci_isr(int irq, void *dev)
 		writel(reset, cci->base + CCI_RESET_CMD);
 
 	if (unlikely(val & CCI_IRQ_STATUS_0_I2C_M0_ERROR)) {
+		cci->master[0].status = -EIO;
+
 		if (val & CCI_IRQ_STATUS_0_I2C_M0_Q0_NACK_ERR ||
 			val & CCI_IRQ_STATUS_0_I2C_M0_Q1_NACK_ERR)
 			cci->master[0].status = -ENXIO;
-		else
-			cci->master[0].status = -EIO;
+
+		if (val & CCI_IRQ_STATUS_0_I2C_M0_Q0_OVERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 0 queue 0 overflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M0_Q0_UNDERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 0 queue 0 underflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M0_Q1_OVERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 0 queue 1 overflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M0_Q1_UNDERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 0 queue 1 underflow\n");
 
 		writel(CCI_HALT_REQ_I2C_M0_Q0Q1, cci->base + CCI_HALT_REQ);
 		ret = IRQ_HANDLED;
 	}
 
 	if (unlikely(val & CCI_IRQ_STATUS_0_I2C_M1_ERROR)) {
+		cci->master[1].status = -EIO;
+
 		if (val & CCI_IRQ_STATUS_0_I2C_M1_Q0_NACK_ERR ||
 			val & CCI_IRQ_STATUS_0_I2C_M1_Q1_NACK_ERR)
 			cci->master[1].status = -ENXIO;
-		else
-			cci->master[1].status = -EIO;
+
+		if (val & CCI_IRQ_STATUS_0_I2C_M1_Q0_OVERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 1 queue 0 overflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M1_Q0_UNDERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 1 queue 0 underflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M1_Q1_OVERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 1 queue 1 overflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M1_Q1_UNDERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 1 queue 1 underflow\n");
 
 		writel(CCI_HALT_REQ_I2C_M1_Q0Q1, cci->base + CCI_HALT_REQ);
 		ret = IRQ_HANDLED;

-- 
2.34.1

