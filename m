Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588681;
	b=EYnQv7MoNk0wPEefrmhGHdL16ceK7FgRL66obxabym6yU0DKL+Mun2h7gplc7Lous9SY
	 NEE0wgk2YNLfOAkY2M2plbfsB3CYVH/gELjNjxDfxT9xdJ2KaH8moO5ko1gGEWPLh9EzM
	 l8G/OBw1K8W9f73KKoGImKVoeX4T5+wkGhPxztIbBZ4A00ROdTL2v0ifxxUSjE/CHW/qc
	 9ab5RxlGWNwlRBU94+QO8f9ZcSS8dXeYVRTslAkXUjdlYVW5kSp91LV5svl6/fbgVBiFI
	 M2eatpaPb2M/DVLvoU+tB6GyyWmKVantsK23I9VdhtDauxDJU6U5pMgv5Nkao3oqidQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588681;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=e9d3OPycWMdHdxzdGNQjfrnC4yYm6B4upRqIBXf87qw=;
	b=QIzQwDchK22Q88w2Iqfj7cxnCdVlFKXZPFqsFsV8oh8p7+oDJzGLx3b0XieCsk0NDGr+
	 qRd4a7oIZ0wHJ+/bdQ+er+NYdS0/2HwgnTp+xLDtdtacLR31bJgZfe82kLhh//BQU64IQ
	 jrx7LGOLUXKDIA4A3xZBUUKfkVArOeAZ9uLzXeJTfIncKUsEd7IyMWEabdiUzGFYuOCDi
	 aKeZ8w+1SEEgKRlrh83ZTcWXcDkhXD29Y2/BbWD+C3rTzW2z3gIeuXFeqFhDlsuPkoB9H
	 dYpjTI0peXEcCzmqcFgT8PZp5FBCWq4g/2/jaQ+gqNbcCCv18OvgLqz7BbF6Wd7ogeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aJhIXD4u;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W5PejCpu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A138360A2613
	for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 10:11:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A138360A2613
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aJhIXD4u;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W5PejCpu
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QKLx2017169
	for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 10:11:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	e9d3OPycWMdHdxzdGNQjfrnC4yYm6B4upRqIBXf87qw=; b=aJhIXD4uJdxd/lqH
	Y2oLpRYhHtaiuZMP2U499qtX3txFqaB5HBPPmNpKYTj52wkpWSCUpI6kSMJhxZYo
	3NF0VnmDrkvPRqHBYaxckCnhBmdi4JaXe3QqciCFzfoltSv9OgB9snnCIOOsrhzW
	tG4TsKidb/K8IUJVxeeX6HZmbaQXKOA60oYp+CzetOnww5EXZtIgbppvQ1caOb2i
	GI+Vup7WVleQzBcn805GCJYLcf/BwNVdi/mzMaDH1lg5borXkCLMfByGheptGKG5
	MxikQCZmjdABblGry1Wk+KGi/aWg38rabp5dg8sHXeEaDd5DaStJUnLlQ4i8196M
	iqFcVA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7ab4n9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 10:11:18 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-934963b2bc0so380085785a.3
        for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 02:11:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588678; x=1798193478; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e9d3OPycWMdHdxzdGNQjfrnC4yYm6B4upRqIBXf87qw=;
        b=W5PejCpuHqnIz7F4mjzgmFt2HYc4aujBawvUVOlz3o6VVrRftwEQ99L3ADER5StmaM
         ZoukQonyJN8s5JWMyJONLse2gd5zqu4qeWaca0WhXbG4W/lwPNtKNyLiVNJbd1ru2XqU
         pYsa8F4j9jZSaCpNRZfmZlG4AXIvB0JjPVZgq4WYBuqAf2eREjb/lwd8IGPqxmDq+Ubq
         jQ0WIDiobOOtOVl2s69Vm+9dqQE7r7imYFC99rCjpqoCU/i14An4TPl1p1BzoMOr43cs
         PF8BchK7hATIT6co8BJ58E0GQdxkZ/SH4RniwMInsgMwOIITlQtqxMDRFujXvi2xds51
         txsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588678; x=1798193478;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e9d3OPycWMdHdxzdGNQjfrnC4yYm6B4upRqIBXf87qw=;
        b=ytKa2umPEG0hsoVSN5PykyNBQAFTMB9WT0HwMOSegiOutygiXG2/uOqvNL3ciiBGof
         3Nae3SS8g3gkFkTSJdCaNd0qKzk8WrF1dCHMFimaEoD1HBzb0P47zB/YgH4SbhInlnM9
         Djb0RGhnDhW65NhHf/qFdQsY57ZlQcl6FGOYU0+C60FtzNup3kaR8g29bhm1L2fuGi5o
         Xq0yQzwTahXx53v9Fb62OnxMHvqfyLfNxRorp9LWaBhDXYyR77xGyxZNLi3ZBDwrVAZL
         pTeQMWqVN5r7RCCmGySb5S0gibZ2cFc3pNho31ybaX3jeciYjwbYkbddc247NmS49qGt
         0+bw==
X-Gm-Message-State: AB4q+uG6IE5sA4yBbQS31Qj1OGslz/Ccc+DsC2f/b9sbppFFFJADVMwP
	C451izIAlnEsO0n2kZJ48Di226VIw5geXm0ALUPQynb9UKchkW7Jcy3bvp8FceZB4TSGIurQ0Bg
	FT8LpbLlv2rzecKqheDgyciEgeC6P20+ISYgwMIqUi63l8r1gtDSWiHbvbzIitxM=
X-Gm-Gg: AZFdTZdOrPzXGjq/hitZ6B9oFJGHyrOaVOpsKF87XByvdbvUgKmEoDNpLPAu9j1nds9
	09SH6UQrz4da6TustQXw9ZO2fFDV5RTyxGEZoCEpRJ4ad9Q92qjBeL+xy3uTTOOVA7uoZN2ARfd
	PLv63GBLPs7FtDFuFKMw90yzPeJCmpEcUPvKlaMADFJwDntHDbp9Z+wa914i1Mmo85gkatlMeFF
	gUv/tYbBq9rcFZ6BRq6BO/ZhWsxSpsuLeht/8oX2NEWMpqayDuXyi3z2nQdA11suh7kOJxTX7Rm
	OxzjFj3EhFeY9GPH6aGO/OSIFlVovyuisd3adllPTpl+pc2KyTbT6/g/i90zGYdghK91PEIfMRj
	GcyM6SUNGsMFKv7TvKYlaVl/RakhQF0Q56lgHk4RGnvWTi72jGniDUJuiRslpd8Q0956m5mt8aE
	SsuDYLe4kzC/LngKSiyoPjYgdrCP/iJLJcyENaEwFoDhNnRklGVisiknZRw/nOkGAiw3ZxxegWG
	XFdU8fSmte35JcV/H9kJI2763tBoFwCFTYyZwM=
X-Received: by 2002:a05:620a:288b:b0:94b:4841:66b5 with SMTP id af79cd13be357-94f0e97a3f5mr953322985a.3.1797588677946;
        Fri, 18 Dec 2026 02:11:17 -0800 (PST)
X-Received: by 2002:a05:620a:288b:b0:94b:4841:66b5 with SMTP id af79cd13be357-94f0e97a3f5mr953320185a.3.1797588677456;
        Fri, 18 Dec 2026 02:11:17 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8a17sm240636425e9.5.2026.12.18.02.11.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:11:16 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:11:11 +0100
Subject: [PATCH v10 8/9] i2c: qcom-cci: Extend i2c read limits based on CCI
 revision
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
Message-Id: <20261218-cci-imp-v10-8-a84394fc76ee@oss.qualcomm.com>
References: <20261218-cci-imp-v10-0-a84394fc76ee@oss.qualcomm.com>
In-Reply-To: <20261218-cci-imp-v10-0-a84394fc76ee@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Wolfram Sang <wsa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Todor Tomov <todor.too@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b2506c6 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=tDstToJNDBJT-mDNIQYA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX2MSOYgR+AX+k
 RqdXgEmjKdkD1oMREK445vV92ySyNEWujdeOqzYws4+ZRtGP0l2FtxjW9pvgv6Grl5HlW0KkYXM
 RY6PBxk71SO3if0D4pPCzBrLPgfAwQo=
X-Proofpoint-GUID: 3B0Qohg4vFGR9q7XuJt_orOsc4neld0P
X-Proofpoint-ORIG-GUID: 3B0Qohg4vFGR9q7XuJt_orOsc4neld0P
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX+HyGe0V7PI6I
 3Gyf9QBXLIKuPXMEsX6oe7G7D1SCS6sY6GmYxpQafxBzV2yYihBqtSaJqIFlKbdXY/D0SoEPIKb
 Ly+/HZD4bSIpZ/a0SGKopwR3jHjwXsjVbLstIMIkuC1ZQ1PFaX3QFBWf7PZAQBk+MVpHCn+qOAK
 65uhJ8GJf1xghISrXFKSG7IDi4mhEnKmszYIDMsGUKeMh2CF1hpJzUsNjLdVN3Dqhh30wzPow7l
 sv7+i4H6u+k3HEo+WqD3/PwlycQ32bmNguXpjfg/2BxWMwe6rYVIIEDJCYHWk0ya45UJ26MbgYO
 qmt9/6r8bNh0R5tT7GRjN+gy82x+v695LWOPBX55uRHmFBBhH5hyTpO2aO1TyBmwTAGDuk3j9FL
 SFpVfm0dYn9tN1jOdmhMoiVnKO816ojnBw/icW9NbDxnww0sCeBC/vWaoGzvdU37QeFTP7I5cHX
 Yck7kUj9T7Yca6sgJYg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180040

max_read_len was hardcoded to 12 bytes for all CCI revisions, which
is far below what the newer revisions can do. Starting with v1.7.0,
the read FIFO is 64 words deep (256 bytes), as confirmed by the reset
value of CCI_I2C_Mm_RD_THRESHOLD. A read occupies that FIFO with one
extra byte, the slave ID echoed back by the hardware ahead of the
payload, so up to 255 bytes can be read in one transfer.

Add a CCI_I2C_READ_MAX_LEN macro to derive max_read_len from the FIFO
size and raise the limit for the revisions whose FIFO depth is known.
The older revisions keep their current conservative limit.

Improve the FIFO read procedure, read the first word, discard
its ID-echo byte, then drain the remaining words in a plain loop.
Switch to readl_relaxed() for the FIFO reads, since the preceding
wait_for_completion_timeout() already orders them against the
hardware's completion interrupt.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 31 ++++++++++++++-----------------
 1 file changed, 14 insertions(+), 17 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 96c8d86467c99674b39030f3efde2235dce83d11..f3b84d022047eaec0bd05efbcdbed5b1f6156d33 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -108,6 +108,9 @@
 	(((qsize) - CCI_I2C_BURST_OVERHEAD) / CCI_I2C_WRITE_WC *	\
 	 CCI_I2C_WRITE_MAX_LEN)
 
+/* A read occupies the FIFO with one extra byte, the slave ID echo */
+#define CCI_I2C_READ_MAX_LEN(fsize) ((fsize) - 1)
+
 enum {
 	I2C_MODE_STANDARD,
 	I2C_MODE_FAST,
@@ -481,7 +484,6 @@ static int cci_i2c_read(struct cci *cci, u16 master,
 	u32 val, words_read, words_exp;
 	u8 queue = QUEUE_1;
 	int i, index = 0, ret;
-	bool first = true;
 
 	/*
 	 * Call validate queue to make sure queue is empty before starting.
@@ -509,21 +511,16 @@ static int cci_i2c_read(struct cci *cci, u16 master,
 		return -EIO;
 	}
 
-	do {
-		val = readl(cci->base + CCI_I2C_Mm_READ_DATA(master));
-
-		for (i = 0; i < 4 && index < len; i++) {
-			if (first) {
-				/* The LS byte of this register represents the
-				 * first byte read from the slave during a read
-				 * access.
-				 */
-				first = false;
-				continue;
-			}
+	/* The first byte of the read is the slave ID echo, not payload */
+	val = readl_relaxed(cci->base + CCI_I2C_Mm_READ_DATA(master));
+	for (i = 1; i < 4 && index < len; i++)
+		buf[index++] = (val >> (i * 8)) & 0xff;
+
+	while (--words_read) {
+		val = readl_relaxed(cci->base + CCI_I2C_Mm_READ_DATA(master));
+		for (i = 0; i < 4 && index < len; i++)
 			buf[index++] = (val >> (i * 8)) & 0xff;
-		}
-	} while (--words_read);
+	}
 
 	return 0;
 }
@@ -763,7 +760,7 @@ static const struct cci_data cci_hw_catalog[] = {
 		.queue_size = { 128, 32 },
 		.quirks = {
 			.max_write_len = CCI_I2C_BURST_MAX_LEN(128),
-			.max_read_len = 12,
+			.max_read_len = CCI_I2C_READ_MAX_LEN(256),
 		},
 	},
 	{
@@ -772,7 +769,7 @@ static const struct cci_data cci_hw_catalog[] = {
 		.queue_size = { 1024, 32 },
 		.quirks = {
 			.max_write_len = CCI_I2C_BURST_MAX_LEN(1024),
-			.max_read_len = 12,
+			.max_read_len = CCI_I2C_READ_MAX_LEN(256),
 		},
 	},
 };

-- 
2.34.1

