Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657536;
	b=bUHTWPG/hasqKjUe9cBT7sPEkhx9qUXvfa2WndgPmaj69kWKgh7tYoCDFwDOcMwVstnc
	 D0+2Lc89eIVFpK9c2qOXyd6okg3iAiNMTVfp2q1zmsE8w1UZ5XfK8XnURPCZSakp5fZnJ
	 /bIw9w3XvyE8VKP5/FPE55ZQKPI9eH2cZ0VTRniS+s2R0dCNxWF9qUEy/cGzHXpl5Juzq
	 2GIRhUZ+SdrqanHwuh9EZ0yvgAFWl6F5gxLi+kOA4ghPyJr1hzag0oW55u1EMVkhvGCSs
	 NWrJ1Z5TKzHOCLPbWK8jjAO/+Kw034z4+Gg0sYGOH+zEDxI+Cnke4IXpNyIwbGpbnhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657536;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3prOwnoCXqfSJqyqUxF1LmCTvkd8wYD0ukmHqB2uvWg=;
	b=Nlr5XLvBiyxdtuh1anPxJ1vS5oE64bqrV99hV7cTlrwXpe3QD3lKVKv4oFimumPKaMWH
	 J6qYCRivrfFGKtBIYJNVNqRQNpJozFbDj1Dqri4lT7c2J8qJEssNFEwwEqi//jgTA3MSg
	 cghtwnNQjL3uRtYUlAh3nPWMyUUp+O4uTR6FMymSLIA2o0RZZdP6Zf7lqoTcV3EvknMMK
	 AshEKJ14CAC4emBGj01cm3aGfNiTFQyn9FOCYx+MsceU6PQ7ni5fWU4HsLoMrZ+jkWdSv
	 qKoCIrBPxpzEXGP47KeAVsGGPkCFOIPAXz8YzuN66AzkBxfcuHpJRrtnHBpJAzthdYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="fV8cKL/n";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WHVbw3mr;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 550C4606A699
	for <linux-i2c@vger.kernel.org>; Mon,  7 Dec 2026 15:32:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 550C4606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fV8cKL/n;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WHVbw3mr
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FUxHl4028441
	for <linux-i2c@vger.kernel.org>; Mon, 7 Dec 2026 15:32:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3prOwnoCXqfSJqyqUxF1LmCTvkd8wYD0ukmHqB2uvWg=; b=fV8cKL/n3Rlf0z/n
	HtK+uYU47nkPEw0oZU9dxGflmDU+kboOZh4IHeS0cUANunb/OzSfySrUQ5LUTkQe
	aioB2iYZ3bzpN62oOiADypEaRMv3ktwh4scPA5+bXAU0GWsAGK/duK4LGlaP1Kc/
	06w/axmQQWtDojGUNNNVstS3S3MYDnDLidOV7Kr45npWgbciX3Kk4UhUlPX7zAwF
	wEpNc2Z7GvRTSF/cBxFdtT5E/HdSWNfpUbVcNz9V8wumbW75c3RdgfZnvUFvLj8R
	3p0pUg5VS4K+eBKA7dCLs6lZP+VtWAM2uS96jC0tngqvjhOfLbbU0cHpeO2REmlV
	2+IY8A==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw0e8p2f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Mon, 07 Dec 2026 15:32:14 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94a934be4c7so198240985a.2
        for <linux-i2c@vger.kernel.org>; Mon, 07 Dec 2026 07:32:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796657533; x=1797262333; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3prOwnoCXqfSJqyqUxF1LmCTvkd8wYD0ukmHqB2uvWg=;
        b=WHVbw3mrgpCIdKmRSXNXxjdANl2IG9LfCDuz9YtXDbv2KsJDGMoPgfcZq9OUvixoIV
         y7YjsanRzhP4u/WQOFA43dd4xbJqBTf+JHU1xemO7ry6NfpzyuCPTrH4AYkVA5O0CwOy
         y4cPxIs0OqLjoGaK6DEgwRfoIOIrPEwAf7oaGpJBjlgMd9qb+Xby074TEQ2is07yd5Cm
         0CZkS8o8hRDoFdZd+a6BhhLQGFegopwiQ1Y1mWk+x//f0Iu6H6yf5kbySB8v4Fitk3Ff
         ImONe9K6mEC6egUSjg3AyL+Mw6TK0g0G9ML4mlQdz7XSaVx230W+9wqWKTN35HrA1cWH
         kz3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657533; x=1797262333;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3prOwnoCXqfSJqyqUxF1LmCTvkd8wYD0ukmHqB2uvWg=;
        b=qdpUqHx3Hj8UoZVgDlTUN5kaiVICEljrx1wTnW/NrT0Q4OR0LDrXmcg0Hlv+y5nsRt
         mi3/1cuRjVbymp6483IiUKy3k4pi42+TPl5AzKwxFjUNz5U2Dho892F1nTj0iw19RDyT
         sXWSqTz0+7RUb8qcFLZRndFDl4vuUXfETgrBgd1/AFva+Sa8ieDoqL8fgMszxk5va7cO
         ILTa7jITAiHq7oUVcU7Uba504dFSQ+6N4xfxzCUvr1MRiikuLsNKrpUUBh3vXYyu0yk+
         8hrOEnldL/LTqC8l5pRKOWiVQ0lVfxEJhbdLyjRS8giEvy1nH0NwCUrzqPDU0Gsgbe0W
         rPqg==
X-Gm-Message-State: APuU4Z+ZWVstjazhRqZ9Yj8/al6nlL5cLEECoyD8T57gobI0h3U7gFDH
	B3Elm4GZfGPMptumJ28kiVIMGZswOMXkWIuxZWz1IsfJOWSpVV/xi6HXFjTTLSUDyf3sjQbI5m+
	A12mkjR3llUbqfF+oA8k1yIF2i3s+CFZXMX/TfJyjdOSgqerT1dPH1RSw5W6maugJmeVK3N+06Q
	==
X-Gm-Gg: AZFdTZeh4HysPbUopj7V3/a/KfxZtpbQPXIrYgwlAGqbypmo9a5LFygNmmFuojpBphY
	FOL+uudlUC/5MDuhX4RGZCMBn04GhSFOZu/OkSaLPmSpiK3IKuqqBhAr1TauXT3liyzsCMgJoYp
	eXEpgVaXzRu3VLDsV+a4XCmFvmZ63l2Np3xVF4plz37C0GEheQbs/AOegYAC3+epRygQh+xUtEr
	xUCEsYyphO1AoJrDAWt2RWhSCRYSvf4lGCmTDY9oURSeATmKpRPMOKBsKGZF5HtdN8YbMxW5s+g
	9pRJvhoRJUWz5i4K/BfMXmGQLZ6TBvzFpPj+oGml/0drwejQCswIIYBbK0wqW9TO14NQSBYik5x
	dtccpBPGlcsrrEmtiHzd5cfnSeHtX3SfxtWLg0+ZBwhaoJlfOmUF4eItx2qiiLMqfO9JZ4I42mA
	6zdtkQT+uQIBumHH2eCNmDLj7siLfpBxuCLK9BTEDTuZQioJ+an3vpHaBw8FxNRMKtZYDoLBu97
	jzPYrUtrtb9Id6qEZqrGxmilAq/
X-Received: by 2002:a05:620a:4385:b0:93f:2236:a61 with SMTP id af79cd13be357-94a82ddc571mr1632982185a.61.1796657533408;
        Mon, 07 Dec 2026 07:32:13 -0800 (PST)
X-Received: by 2002:a05:620a:4385:b0:93f:2236:a61 with SMTP id af79cd13be357-94a82ddc571mr1632971685a.61.1796657532682;
        Mon, 07 Dec 2026 07:32:12 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:44f0:75fc:4e29:8379])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00890f4sm407962345e9.8.2026.12.07.07.32.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:32:11 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 16:32:07 +0100
Subject: [PATCH v7 5/7] i2c: qcom-cci: Extend i2c read limits based on CCI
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
Message-Id: <20261207-cci-imp-v7-5-7a2f2752758f@oss.qualcomm.com>
References: <20261207-cci-imp-v7-0-7a2f2752758f@oss.qualcomm.com>
In-Reply-To: <20261207-cci-imp-v7-0-7a2f2752758f@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-ORIG-GUID: sreIwJtW5o32GRxIEwrtlAC4U-OlVaDq
X-Authority-Analysis: v=2.4 cv=GOSdgeNK c=1 sm=1 tr=0 ts=6b16d17e cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=Q-BVT9UuQ3EDAlpGIL8A:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfX4Q3gAWp7Xiku
 9K5Y+2Zhmdj28mvLdsV4ETEnEltMDBKY3DCn67CxWnGabp6R4+CdbvVg1oPcKQZgASKeI1dir0n
 rctlCuSlVecxbqx9A3/hcgJT84qqiAdnFs7A49jTXKXW4JmMy6M71xaanm1Q3yoVw5F6EGf6unR
 mfg4HBH9fIoJvB6wbWhEJtsUjBJXjP5jHnypHQWAlpAU4VCkpDF0XW/PrV2HmN9N5G5Rklie3vd
 IlTqicJhVNrFWqZ4Mal4ml+0EaHpt679rew7Nd7ZA4EUMoIj2VZYCSSU8vgT6jznYyHNyppWYyF
 1bt6dCzjmrfbZ5M/i6sRdprrl2liDdDQ8phxPjEvf4qAi/Xxklr/jtBhYrA0ISkkcbaMZkvhP/r
 0Mu0Vv3cV1fs5qm+bdBqvhrAl8dx5yRI69MEWOMPFVt8wXHYkVOymozz1AIAviQnXX21LTddfsD
 XPaE9t2ayOm5uAtnN8Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfXwDT49AZ0BmUT
 kc5H6tsc2dhhRMjJVTDSvwoAZRoWrJN22ZE+aNZ6AP8ptYVlYfdNmjFd+1Ex0MdUcqam7igF4Xh
 vwAoPSjIHP4piuS0/ARhJFerdc3UeeI=
X-Proofpoint-GUID: sreIwJtW5o32GRxIEwrtlAC4U-OlVaDq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 suspectscore=0 adultscore=0 phishscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070051

max_read_len was hardcoded to 12 bytes for all CCI revisions, but
this does not reflect the actual hardware limits. Depending on the
CCI version, the maximum read size is either 14 bytes (16 - 2) or
254 bytes (256 - 2), corresponding to FIFO_SIZE - 2. Two FIFO
bytes are reserved by the hardware, with the first and last bytes
used for metadata such as slave ID/address reporting.

Add CCI_I2C_READ_MAX_LEN macro to derive max_read_len from each
revision's FIFO size instead of hardcoding it and adjust the
values according the hardware revisions.

Improve the FIFO read procedure, read the first word, discard
its ID-echo byte, then drain the remaining words in a plain loop.
Switch to readl_relaxed() for the FIFO reads, since the preceding
wait_for_completion_timeout() already orders them against the
hardware's completion interrupt.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 37 +++++++++++++++++--------------------
 1 file changed, 17 insertions(+), 20 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index e7c8a3969319a6df95450074172d33c2ed9358a7..ea5899073e3a276ea00ccad15b38ddc0b511a1b1 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -108,6 +108,9 @@
 	(((qsize) - CCI_I2C_BURST_OVERHEAD) / CCI_I2C_WRITE_WC *	\
 	 CCI_I2C_WRITE_MAX_LEN)
 
+/* The first and last bytes are reserved - not payload */
+#define CCI_I2C_READ_MAX_LEN(fsize) ((fsize) - 2)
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
@@ -736,7 +733,7 @@ static const struct cci_data cci_hw_catalog[] = {
 		.queue_size = { 64, 16 },
 		.quirks = {
 			.max_write_len = 10,
-			.max_read_len = 12,
+			.max_read_len = CCI_I2C_READ_MAX_LEN(16),
 		},
 	},
 	{
@@ -745,7 +742,7 @@ static const struct cci_data cci_hw_catalog[] = {
 		.queue_size = { 64, 16 },
 		.quirks = {
 			.max_write_len = CCI_I2C_BURST_MAX_LEN(64),
-			.max_read_len = 12,
+			.max_read_len = CCI_I2C_READ_MAX_LEN(16),
 		},
 	},
 	{
@@ -754,7 +751,7 @@ static const struct cci_data cci_hw_catalog[] = {
 		.queue_size = { 128, 32 },
 		.quirks = {
 			.max_write_len = CCI_I2C_BURST_MAX_LEN(128),
-			.max_read_len = 12,
+			.max_read_len = CCI_I2C_READ_MAX_LEN(16),
 		},
 	},
 	{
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

