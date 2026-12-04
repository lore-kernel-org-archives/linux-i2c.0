Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379587;
	b=x45x8eJxSBdWjS04dlu/ulrq187J7btl+ncYgj7sS/88GZqFfkV5fn1df/vKsFj2hZQC
	 kELwByVD5D27bK2RVEPHotZLqKJB8eoy/MCEgAR3kOQi1iNzgUbvZTAttRBclP/llq4v7
	 UQkG8+QnJjEi/Ta5rwEJsreeC+xgTP/kFGgkx+Gpl7RsVhJIYFyqKmVDy5im5RjxMg5gK
	 cwbyxdknug1ffe1F+y7cQ5S0dAs8Vm+ICRoV5LbK+8d5GFztfdN1We7I7vOo3OoV3naFs
	 j3KBG/kGqHh5HiikGVrp1DOqmX3pr91ttaXO9jU7VOaUthZWjCiBVWmT6xa3QPJPINA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379587;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lh7AlKIwD3KYc7omCChQ7z05x2EMjpOwFhXXrblTJLw=;
	b=nXDDa7zX5Iyhb/sCtU6BcoZ2g5cnTNNecB2FzqI4v1MmsRaqd722Qk3srD7IWKxBRXVs
	 YlzGnFd4f3wUf7cHhVeIhv2D/XRqL5bQ8aVYxsvji+U9tp7wkYwoQaSHmHj2vZFRSulJ5
	 Tpd5RDFoP5nGjjwEC7G3lyJw7NNOCfzjzDHUjAO+KVLnHNn2lugnsFkMt1/t1bwXIPinS
	 DIfRySIDaiEU7FhczHEactXKgH+vjV5MnKycrkdUi+R5zxdAbkO9SgJtP/vgDTCquzHqz
	 Uz5x/AkqXM/2NHoz7UyBIZktVNnETl4dcM+6rvrG95vuz4rd/p8+o340yNrOQRDyR1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EkM8iO1H;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bMgLl0MQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6EF0606A337
	for <linux-i2c@vger.kernel.org>; Fri,  4 Dec 2026 10:19:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6EF0606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EkM8iO1H;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bMgLl0MQ
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GQTk2769303
	for <linux-i2c@vger.kernel.org>; Fri, 4 Dec 2026 10:19:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lh7AlKIwD3KYc7omCChQ7z05x2EMjpOwFhXXrblTJLw=; b=EkM8iO1HP41J5lU9
	GY/PjV3nuvh1er4I6Tv0QqzrUsa7TUvui/Zd78DK4vO1l3lwQ15/HMBIBGHEFmhO
	pYpFpmSNRErD/gXzzdWRqG1nMkyC+9FKvLQNx7CT8Ift20nfg4eqAo0YX4zXi0xE
	fEIVWBaRe1fBUayW1ZKGyAf9x12FG00XLA8C0ZyUw1avY9ZIqn4LLi9ijJ2XjzrL
	VaEdfU4TUPm2XpO4fScEzWloNVRykF7YvT63DSsazViIA9fNzRTA6TSSZEA5DV2M
	dR2QiIYd2n8lXWRc0KESXVRT0sVbDinKkl318S4/b6Ly48+5YlabALPmTr4s9G8X
	h9j71w==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7s0w4c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Fri, 04 Dec 2026 10:19:45 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-92179251e32so14461366d6.1
        for <linux-i2c@vger.kernel.org>; Fri, 04 Dec 2026 02:19:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796379585; x=1796984385; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lh7AlKIwD3KYc7omCChQ7z05x2EMjpOwFhXXrblTJLw=;
        b=bMgLl0MQUNHnm42Mw20l/qO0qVyG5hm/k5dTW7bt6TSGG3rh7XGE05sE4dQGeJfKgq
         IDZ97zAmfd6eES4aHmrtF2Lg5LLnRXJILa291H6Zmgxd47eS4FMEji6EZ8yP9QpXHFA3
         7u5LR932vMYHDoTtFEXp427oaQEHoV67MsG2DTK2uxEGAbVHDDT6oIwgDm6IW4ByvQxc
         8+5zD7b0EvgXjXh0M84YxuUOfVNoSJmkDoqhHADGWO5SRB+WaPBRNuoZyY9T7E2/pnEl
         2e89ElXkXJo2ljqD6tCJjjdbW4VbVgmxKxhi27wkA/yV+jJ18afr3wpM0nsiOuiWMiG0
         pl9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796379585; x=1796984385;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lh7AlKIwD3KYc7omCChQ7z05x2EMjpOwFhXXrblTJLw=;
        b=rKM2nUJMhA2IVwj73hlea3ebZ3yWLXurVI36eMUtigU7dXnJFMBwyE2OxAytrdshPd
         dQtSpFLxtGilq4C3D1DEldvcZJ+DG8IUKJMjStUCandTbIqAeG6BMMowx035/4713cVO
         o4PIAql/yLgACM9q1RJ4G49As+XknWGo3GE2ANjQQbJP6Kfes06mb14115cHizMOfkRU
         fXzGx1z2EF0sEe6l6MKKLelNxQnSNvvT+c4iW65Vm0zkNspmZa/c5SMdHoUdte79jwH+
         Mqcia5r0wxQFQFpg/p4FVv0S7g9grIIcDItrQZpSEjoUPdWjVBdSccZsZa+vyr3wrbYh
         EZNQ==
X-Gm-Message-State: APuU4Z86ioA+7/ieFr4k2/PjrbRBRtqsNIrIFLnL9euXXBF8jMzLovxS
	dGXKiu/FgPS6IBgmLj8829l9lH6MZ/RMMCkFjP8SlDT8GAGVNdh469TxgdDmv4WrT8jaBUQlfk2
	YoUcuW1Eh6qaDYycSBYb/vamadADjGMgpi97JMRQ5iHYwtjzNg/6OZ/ADpFiw2Q8=
X-Gm-Gg: AZFdTZfh9SF6EXXidsxitIeG91B2HTmmxR3Cus3Dxb277NOBDC8ItbFoCcMf0eOm+vs
	65u2cBvgOfkbZNzoxm0+B//8bNuTk8wufz0bAwFkTw+b/B85Nv6Z1nU5Zz6XOTNU+a10YMu8i1J
	nO5VBRC5rrynwLtccUVsd/73KjgTlsIvTFC2C67yGno1soQkkH5np+mSCnB3HPDHkWHpHe9q8Cm
	yKI0XHk4eJnnfcwaei7SBh6gXDjzLDg2mBHsPfoXNZunsLjKZKV7NaUrAYk9HV9y7DJQ9mu08yJ
	kOhk/RvcS6sPOjgKVSEkpxBswHG4Yy4qt90blHBTPeU7YqaSAC1EFScMD7xF8ROuZj0ixJ6m0DC
	vcX3JfAHFQOuCXklU82mSrf7hQeXzW/11K7UO9AmoqDh5wVBU+zy6X1ktb+nef0O+9GrAujFIu0
	LmP42XZxjJo5Pwa6I97iX5ElYwSdnCWCNW0W5IwsNeJFF3KlzSFoYQW20u4Mp2GVHUu3zBEDPBX
	L3jJTBPX5HM+noHg0TOK7byS1Cj
X-Received: by 2002:a05:620a:3190:b0:93e:fc4e:c48d with SMTP id af79cd13be357-94a82de452fmr223823085a.61.1796379584949;
        Fri, 04 Dec 2026 02:19:44 -0800 (PST)
X-Received: by 2002:a05:620a:3190:b0:93e:fc4e:c48d with SMTP id af79cd13be357-94a82de452fmr223820585a.61.1796379584499;
        Fri, 04 Dec 2026 02:19:44 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2886f6sm48049005e9.8.2026.12.04.02.19.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:19:43 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 11:19:40 +0100
Subject: [PATCH v6 1/7] i2c: qcom-cci: Factor out write command queue
 programming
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
Message-Id: <20261204-cci-imp-v6-1-bed67559c66a@oss.qualcomm.com>
References: <20261204-cci-imp-v6-0-bed67559c66a@oss.qualcomm.com>
In-Reply-To: <20261204-cci-imp-v6-0-bed67559c66a@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0MCBTYWx0ZWRfXy/p58keWGgZY
 Qhzswx2snhdgj0gNvc60SWKWqFtoLk3wrC8dPd61uBzDRTH1QJz50J/yewSduYdMh4XTnwP/njh
 udVyN4haKhrOYqiojnt+d/T73fhEhR1ZpgPYWU2T3u5uEx+dR8Myo2D9ZcJVTQyi17HCnOxMPBd
 VuHx+KQlXolTgKVJUAdeBuAr3/YYSB3s+9NyvhwTLVDkcEyH7tCUHNhMZtfuDyA33XyCedESe9J
 sqLM3jP6qjJRekJsaqobAAKnyX3VMjH4+1tqB8F40nVzLwhsQz7Bd3tahf0uYE9lt4CsdQogrOl
 t3mfA9pJmKJnyTOeuVIDhFRCcjGCP9OHyZPuOW0Ctnc1jplqWTpRVh6sMTtBwKfoQX7gMva3u62
 kOdCLBb5DQFO036/MDzRoT6n6xh18xBd1lFOWHzodHLpmXhwLh0QHThBTFitAEVdwDotsbvy/gl
 CuIv3joQtkM86m/KBlg==
X-Proofpoint-ORIG-GUID: 6a-8xR-HYGZ7HF39985urk65rr-n_Qbg
X-Proofpoint-GUID: 6a-8xR-HYGZ7HF39985urk65rr-n_Qbg
X-Authority-Analysis: v=2.4 cv=AOKPfg2Y c=1 sm=1 tr=0 ts=6b1293c1 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=EKMQ_w68-2WzcSmJptwA:9 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0MCBTYWx0ZWRfX5e6gOOvTRHXf
 QnpePMN6k4mJrOpop1KppUpfxrRvpfp0Y4Nz7C0KwOTLES5O8752IZkz2hi9B19QKHFzYDVRBFH
 PlSO5z7RfLNtgFvQVvscS8gBpyJJasA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 malwarescore=0 phishscore=0 bulkscore=0
 suspectscore=0 priorityscore=1501 spamscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040040

Factor out write-command queueing into a dedicated helper and replace
the manual byte-to-word packing code with iowrite32_rep().

The resulting code is easier to follow and will be reused by
upcoming burst-write support.

A command can only carry as many data bytes as fit in its words, so
validate the length before building one, and do so where an error can
still be returned. The I2C core already rejects a transfer longer than
the limit advertised through the adapter quirks, so this is only a
guard against building a command that would corrupt the queue.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 44 ++++++++++++++++++++++-----------------
 1 file changed, 25 insertions(+), 19 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 476526b099c3504243fb5c9ee2031a68b8acc02c..991744ab5ae766f8a311979c2dee07698c3f6451 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -78,6 +78,9 @@
 #define CCI_I2C_WRITE		9
 #define CCI_I2C_READ		10
 
+#define CCI_I2C_WRITE_WC	3
+#define CCI_I2C_WRITE_NWORDS(len) DIV_ROUND_UP((len) + 1, sizeof(u32))
+
 #define CCI_I2C_REPORT_IRQ_EN	BIT(8)
 
 enum {
@@ -480,42 +483,45 @@ static int cci_i2c_read(struct cci *cci, u16 master,
 	return 0;
 }
 
+static void cci_i2c_load_write(u8 *buf, u16 len, void __iomem *loadq)
+{
+	u32 cmd[CCI_I2C_WRITE_WC] = { };
+
+	cmd[0] = CCI_I2C_WRITE | len << 4;
+	memcpy((u8 *)cmd + 1, buf, len);
+	iowrite32_rep(loadq, cmd, CCI_I2C_WRITE_NWORDS(len));
+}
+
 static int cci_i2c_write(struct cci *cci, u16 master,
 			 u16 addr, u8 *buf, u16 len)
 {
-	u8 queue = QUEUE_0;
-	u8 load[12] = { 0 };
-	int i = 0, j, ret;
+	void __iomem *loadq = cci->base + CCI_I2C_Mm_Qn_LOAD_DATA(master, QUEUE_0);
+	int ret;
 	u32 val;
 
+	dev_dbg(cci->dev, "master %d write: len=%u\n", master, len);
+
+	/* This condition should be guaranteed by the caller (i2c core) */
+	if (WARN_ON(len > cci->data->quirks.max_write_len))
+		return -EINVAL;
+
 	/*
 	 * Call validate queue to make sure queue is empty before starting.
 	 * This is to avoid overflow / underflow of queue.
 	 */
-	ret = cci_validate_queue(cci, master, queue);
+	ret = cci_validate_queue(cci, master, QUEUE_0);
 	if (ret < 0)
 		return ret;
 
 	val = CCI_I2C_SET_PARAM | (addr & 0x7f) << 4;
-	writel(val, cci->base + CCI_I2C_Mm_Qn_LOAD_DATA(master, queue));
-
-	load[i++] = CCI_I2C_WRITE | len << 4;
+	writel(val, loadq);
 
-	for (j = 0; j < len; j++)
-		load[i++] = buf[j];
-
-	for (j = 0; j < i; j += 4) {
-		val = load[j];
-		val |= load[j + 1] << 8;
-		val |= load[j + 2] << 16;
-		val |= load[j + 3] << 24;
-		writel(val, cci->base + CCI_I2C_Mm_Qn_LOAD_DATA(master, queue));
-	}
+	cci_i2c_load_write(buf, len, loadq);
 
 	val = CCI_I2C_REPORT | CCI_I2C_REPORT_IRQ_EN;
-	writel(val, cci->base + CCI_I2C_Mm_Qn_LOAD_DATA(master, queue));
+	writel(val, loadq);
 
-	return cci_run_queue(cci, master, queue);
+	return cci_run_queue(cci, master, QUEUE_0);
 }
 
 static int cci_xfer(struct i2c_adapter *adap, struct i2c_msg msgs[], int num)

-- 
2.34.1

