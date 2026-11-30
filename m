Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035040;
	b=QhZYURTOs7D5elMqrbQHZr1+RBtZx7+g/pl+AKGVp5Av8WIg9Sj0QhLsjIoSELhI7bxX
	 gixXZnB1fuT0hO6RASsbRfz5ibOym1AkN16FqDvgKQTxLn08N881F8aT7zzrTMX2GlZ1n
	 nTYj3ZozB5/X2PrMaujfCi4TsaWFytzRFgAnKKPGotApGtGvd7XRb46qr2n2v6tnxel5l
	 W3YDNbWoY+Si0m1IxPu+NS8BZtx5WqEIz0asSHgdc56tYFffr6CN/hfceXnYvp9Qf3Fpv
	 mu29Kf5Qjgc/PMoLvNNNtDjQU+xNYt2KeQQRHhDB+fup+mPdYiWoQpkj4ZFKD8S54hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035040;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JyrGnVDurJQHBFbiLz/JNeOuZROJ4mZ7uyHBLGcZTPw=;
	b=UCtwIWYTdkh9b78YflY91kksJ/qttE3CqwAU598p2SW7YjVZTnf25Eu+Vzc3fRdFdwfF
	 q773337UGosJCj4ghDYy4/KU3ld4ZaGDa37EAsjTXxvmjrVrzNtQFLidVvWhPDKmvfSKx
	 jbwnaActc/G2JblScG3yDOXDBZ+ziu2qzpwogiWnIqbOWfDosA5GmYlkgni4foc+7XkFg
	 S79e42XYU98fK4F/GoxG2lnH/MUI0fMG+ZnvvoOaRi4mzCM+7YxbnIi9fBF4yqr/lc1Af
	 O1R46xSVuOwNI0gAisHQaqrFHJBIaNFXxES1o3nka6qhJJjjFa/yzcUN8V8MIVe9NSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=earoUZEL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=el0DTOyQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D988A606A320
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 10:37:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D988A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=earoUZEL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=el0DTOyQ
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9Upuw2375728
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 10:37:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JyrGnVDurJQHBFbiLz/JNeOuZROJ4mZ7uyHBLGcZTPw=; b=earoUZELDscBQNCN
	+AOps+u0sXBgy8mfO1pow1Op56k/5Xc7OTM0jmsOCJ07vJgWk0tyIINtK86a69UY
	hslGnUwuB10YlQkWMFZ1RTfnPug+dZTaycPumLZPcYTTHhsatOB/3nTw8URyZDWz
	sL4dnr+HLUt4MTj7s0X3dPHkQkjCM6IXfWqJ20i1000rIg1uixL8Ima7R6p36rR5
	fxWoar8IoAo2D+qNRfzFSKdjxfK92Eu+yXCRcSjj5R7Zim44/fUAg5KK8wUkzC0d
	DtJK/hMFsJR3MARj0x/hdMKrINvDIAJTYHMhRGnb5CAEYoL5EymR6lCnP4qCIw4S
	zwMcYQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0ram7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 10:37:18 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9495a1f5e47so68167285a.1
        for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 02:37:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796035038; x=1796639838; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JyrGnVDurJQHBFbiLz/JNeOuZROJ4mZ7uyHBLGcZTPw=;
        b=el0DTOyQ9744S/dc8Mbpc+UO+trI/39RiWBligi8wKeBCUutd4Ldi710k81yss96BV
         qaSQEGzP89BgWMQIEhRyWU+aThxLf/pIBA6K+gcGGyTWBUX1DugxmQfGpZGShi+x3q3G
         O+0ik5S8vgAt53IBEz5nU2BiNvq5CoiLfjh9obHjSWlmrl0vnuhE8c11ik+50zHJv2tT
         aUT8hKvVXdfDXqNXrtsxiZfrjhnTK7FYRbHyq4Bq8yLnqWpffruWz5/DW28uNTUiD02t
         XFLCuMH4q7oA6SR6pFa3dXiiuz9YQgikwzgIG1x1zblJbc3zM7NXC7BVw6Ti/f5k8hs/
         m1BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035038; x=1796639838;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JyrGnVDurJQHBFbiLz/JNeOuZROJ4mZ7uyHBLGcZTPw=;
        b=qXaSG6hr1LSt3H3NIxbigl/xClIhO6SBMjDEg9AreOelyHd0f9kszp2iFTA8NyFHEp
         854Hq0yRKvfh0rvM9Kb73IR2PZQeEy64SZsFgK86xCXDla5ghJKsm5RSlvvp592x6Yx5
         z9Jo6SVLC03ydiOjmcRps0mElDLaMo8Xr1ijcDperaCFedYAwjgnSLm6BaqDFTlL8cUK
         PJWths3pV8FA8ImJij0FYB88l1wVx346+hYztZq3aAmHnqXAQEMsIkDO711v0j8W+t+N
         5+plM8VwWJFaX9OkBjp+RkGG1zKRwuz2uI+Ztzy3usVRkD2FZKwh9N2mTnQSPHX9E0N8
         WdLQ==
X-Gm-Message-State: APuU4Z/5WW1PaN87DSWZlAUMUWbquciJwF9CqP15aWZnVshsE9hkBf11
	tvR2NKb92FQ2Uwsj5RclYL/SlG2GOsdGmYQX8Y9+L61iTkK/H0ndGwrHj5v5fdIzI+SR9RCEsPW
	9HmF/h6x4N3IJYY7ZOZpgHfXTCobSn0NxZxJZZT3LU2eJz/b3fKazRkcxzQAj52M=
X-Gm-Gg: AZFdTZetBPTannVdOp5UhjP3MpI98svoaWVWtvplco8F6HpNTJ7Q1pMby7oSeMY+MRS
	ProBGUHLEVdxOF9Zgzi9gDlmPFgCFalVyedW5Q5QseT8ZYhaiDb+DvawBgzvq/XoTjkTls7SngY
	/GWN+xHcXImAybSV9SWUrBeXlfupha2vdk5cqXXLg/wtmRDCEI2+h7YMlHh5lVWq/vSthb8ewtb
	2XGFK1WkSIzO+Ra/GdQheoa8F/yA8QsTx5YLBOK2FQzHPFFtpdIalyudq8ZtZXFuWi5GxPVYwYE
	F5xd1LlYM1tavlFsW2fsZio51Ue/+K52yV/nUW0Ngvka3iuRRjHbBYpP107Q9fii6OVMZo+/sF5
	F6c74kxP1rgRnMczsm7TqL+GO53CmiZ0IsJ0uzZtiWdiAkj3Ni/8I5x2jHmiQh5jlN73gSg9OlR
	cV7VJbpxLVhU91XZOK8jLVCJaICWnWIX9SYTQDGVFFT32k/cmVWjTdj3WvnsdW3Iyx9Kr7dQ6DO
	CHXqyR/FSpPM+UaTPJqyv6NSSob
X-Received: by 2002:a05:620a:a28b:10b0:93c:8544:6ad8 with SMTP id af79cd13be357-94a03274957mr2455499385a.28.1796035038069;
        Mon, 30 Nov 2026 02:37:18 -0800 (PST)
X-Received: by 2002:a05:620a:a28b:10b0:93c:8544:6ad8 with SMTP id af79cd13be357-94a03274957mr2455495885a.28.1796035037536;
        Mon, 30 Nov 2026 02:37:17 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:6046:9c83:ea4b:ae9c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbab390cf5sm486441005e9.7.2026.11.30.02.37.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:37:16 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 11:36:58 +0100
Subject: [PATCH v5 2/7] i2c: qcom-cci: Handle and report queue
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
Message-Id: <20261130-cci-imp-v5-2-d2ac891f2bc6@oss.qualcomm.com>
References: <20261130-cci-imp-v5-0-d2ac891f2bc6@oss.qualcomm.com>
In-Reply-To: <20261130-cci-imp-v5-0-d2ac891f2bc6@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: Ol0RqU71waROsyRiEFaYA4DU_tTNbdeN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX6zTd+Gyg9Rer
 6AzqkUcWMP9ewg2bsrSgMNgtDxNYNNwVbfC1E/R3xINw3qZvPqsSerTidB4vWqCRombtfOLo2/2
 cQrSQ14+oEgARl9gyv7/GJcP85PDjII=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0d51de cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=KKAkSRfTAAAA:8
 a=EUspDBNiAAAA:8 a=L19FZshse16xndK5FkAA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX4f8P+BIWdFAv
 lGm3AGP1mWqMo6CHBIMcuy3tq0GpkO51KSav8BMTKhj+326iIT2Kx5D3J5pmiVw4FSNI26htYSk
 0X7fJ7IIMO9S7DIhcsP8+Tbb3eApiXw56vZ8M7Y68Bzjj7a3CGkeliWkigQRW2srlinSVQ9CETW
 yj8Yu7Qm1SZg1iVQEHMPpKS6/t9PA7wbel8oZnyzOYlh23hr9U+sO2cmh3vKoe9XxDAGf8T7tfM
 XCDxP4Aar7xzEU6O6hNKZZ/LLtgSJQL2HQLoOVYFOVQV4GwMCoG0NUPl0dkHeMk4lnMi+/e5l7F
 NCqBBgF3bdxOo5LrtHQJNQJ9GhZZBiXjGpa77AK5C3p8NhajF14PNuUL49UpZcNzXNPVejD2fvc
 3VSlQYfjKtl3FFjTX/GHlPNpAJb/stDHi3f5i3XwcF0mbPwlsvFTZGwG2F/uzScjs3G0SKwQX5A
 H8rbsgnP12Lc+xmN2aA==
X-Proofpoint-ORIG-GUID: Ol0RqU71waROsyRiEFaYA4DU_tTNbdeN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300042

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
index baad17d8ec358535da9710c656facb3b28a087a2..fff71c5e4ea544f5d4c57916f25eaced74fc3aa1 100644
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

