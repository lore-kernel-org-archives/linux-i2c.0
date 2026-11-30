Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035044;
	b=YDj/VrWtTck5g9RmhUb+FdYJxALIYIizC7OcUpjiA8ebbParxuy0ZEvdlrlyI96s4A4e
	 uC16mWGMg6H26jAXupe8x84hxwxcnD9xTov/zUdPIXzPV5D7iWhKW46LPVgYsvrLlNy+z
	 rOb0XUyNUFiti9NYbeJt+IWup96UcX73xYsX/2xMlgM1nY1XV1uk6dwUh8+gWlI3vmTNo
	 GByZrv+ePk2QuYp80Vep8WQlul80hr664n+dN2vN8e/x+8KPtRx5hkPf6qn+BWSIWUqo+
	 3nZNU8LtetnIwdBMbDu9m/BMfmzan3ym+NjxXsI5d1CqDibT9yKmMTJqni9DdRNDIew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035044;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=z33a8ywlWjMgM7wbnvJxTRt4ji4wl9cy6bBXMhjrrNI=;
	b=vz/d4HrXx2cL5SaDt637IUCzx6hsDQdoU63OZw6nWY8XiTBAK1sCzZKxy4ZqkXRO4Ctr
	 njcwRqRpaUYK9qZV2zkLiZ6V2oSgaRd+cgbtACkE2S4UMKnIgeOza0f00BYAEmO8ptmR+
	 YhZ4wcL6wFH8D/krClq9KuhVZEIpnkfqhvRGs/btdzU7EftAdkqh6rDrU8+6ftq0ULS0H
	 7sOsAniWurLlh8h0erkUgvCAQpeA9ifG4H/EO05Y3GkwDFtu0mKxk3eaPgKNu+KohQ+QX
	 BjvMa9gtMogz10ZwoP2bnmHg/Q4EBeYR+gTfr0sgYMpHkU9W4lc58UlnNeZuqRedzug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rm85dVeT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FlrQimYf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21428606A696
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 10:37:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21428606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rm85dVeT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FlrQimYf
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UvQ62375820
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 10:37:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	z33a8ywlWjMgM7wbnvJxTRt4ji4wl9cy6bBXMhjrrNI=; b=Rm85dVeTRJtjomFI
	iIgq4Qk4RPIt77B7HYCnwLwccXzUMBB+LkVEf97ZU+QWGSZOQx59/e+Pntg3hfPi
	LyubA0PvYruwVsFpYW3hNY0O/+YqYYxfUb5oLjIwXQU4E+x2CFLLnnuoSz13O4Re
	Q8/VrFoXdHtbVvGe88GLlKm/3GnyqKledl4IaoZ8KuHfZwjuDkp3AvsL2xJ8KatT
	W+lCl6ip+5r41jx1O6IKXOEZOtykKP8sAsUnUD2Db5hWuxEBOct1ACQpg9b+20N2
	bHpmD0drq+2tqg44f9t0vFEn1PHE4peS8s/0QP8cXqPdj7cPyvukLA7kQPi8/02n
	1jiQ5A==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0ramv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 10:37:22 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f37c94ceeso1757211885a.1
        for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 02:37:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796035042; x=1796639842; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z33a8ywlWjMgM7wbnvJxTRt4ji4wl9cy6bBXMhjrrNI=;
        b=FlrQimYf+jSog/njTDoYv12b9U6bJGgMCCc40jsExaFj1/GWfFUEqHf/glENA82Kr9
         pvDbh7ZDUV419AM60YUbiIX4zeYU7atoIVBKyAM9vnbrraxDpHuWUgd5+Ufm2FNzXy91
         N0uI9x6LNO3PTPnnv6N6AK6caNjITNQxjhRzPW08mPkuqiMWtg2uardoWnKp4zhu2KyG
         tvrcc9nbug4cw3fvDBe9ZhSxIziO6osiZd9dp2fxf4bf0J29Ome8qE3/M8T8FzU/QmSo
         SfTyIlctitCPEmwPQbc9enrEZA6p/Iv4ODg1yn80nn0s1GIozu7rHCdtMgcwey4hDzOM
         PqRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035042; x=1796639842;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z33a8ywlWjMgM7wbnvJxTRt4ji4wl9cy6bBXMhjrrNI=;
        b=n0LMCpmIK7PwNq5FGf/uPrnYqjk7YoNKUIz6XtVFDnkrBp4T1g3tKfPCUIFxzqEg1K
         Y9h4DzjHBKpfHUvaBVNNWL0GOkicyh1c+DnURenlpKbY69KuidB3CjhWE8M+aDhCnGlv
         SMEOzzbt5A+17Hqe+Xt3dJr+/aEr5WzdbM8FUHZgBC6y/cW3mBzq2i0JAFYNjcArkrLj
         pwok5u7xncr+pTq5Iqfb6xx7cPaRBIE6Y+mQTz8V2LIpeCgDl8RulhvqHgZLyA4RrxHl
         e+1bvOSmTc9pYttYP+sf1g6g5L3sDBfANEPVWn1mKdrtHrbhgWGD+4qYMudn1JHxOV5U
         10VQ==
X-Gm-Message-State: APuU4Z+xjdS/Cn5B991Sq+4f6MaDBziNBJ0rquoB1iKBUF74qR4eRVFl
	ZjuwAHpsCda2t4V8bIZRc4sMrMMk4nmgI1t4TjKICXdyDoo51Y2h7FDnLz1rHaWHJGIt8p2B2tc
	Kfa4fxGKlzOHu0D796bStEhwuQ3Pp0XLe4Xp2tmHCJH96jJRBYGqqHUk8GpTTjgk=
X-Gm-Gg: AZFdTZerwyG6J20cHeOVjVADu1bq6V8P8+b+GQxFaJAFsLmiE0v/ZkODr4kgy4AIWqw
	pS/m+EgaUsmrXn3zH/+Y7gXbxGO2FstafHDN5ruCh8kOEM2WCjXrdcxtN41Bn9E41slzUyUad62
	vE3P59+6aCrAc/rd1KuVvG5BcPqXzQGF0c+I8KjEfZFsLpNExSxP+J922Okf32gyn88Hy6bxuOa
	eeOUD51BpSUYCGXJFBvGZOS6rJ22Xgh5IZ1pFOiIDlsb0F2OoO9A5mYXjh0MReLpV7t5h+8njOw
	a7p7x5nWlkumc68G5UPhBNPWVY9m54OKnsS0m5rscrStKFheVIcgoCcKq+XMYM8zCdZA5vJbaZU
	kPNrzYV6ODN/pXZukvgfk2+KfHSrqyukjRXqto8TTCZkTlYqmf7g0j3SBkbDWk/hSYgAZS94jKt
	DIYUloYGX0SycaAayuhEwDT6I8mVu59YtNHdJ8wEGmlzb253yd7rPrt1IrlAVvP1CqwKsADzrkQ
	G2Czr8t1LXk3LFjUeDh91kUGTV8
X-Received: by 2002:a05:620a:2986:b0:949:aceb:b799 with SMTP id af79cd13be357-949b357272amr5979331285a.13.1796035042243;
        Mon, 30 Nov 2026 02:37:22 -0800 (PST)
X-Received: by 2002:a05:620a:2986:b0:949:aceb:b799 with SMTP id af79cd13be357-949b357272amr5979328185a.13.1796035041724;
        Mon, 30 Nov 2026 02:37:21 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:6046:9c83:ea4b:ae9c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbab390cf5sm486441005e9.7.2026.11.30.02.37.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:37:20 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 11:37:01 +0100
Subject: [PATCH v5 5/7] i2c: qcom-cci: Extend i2c read limits based on CCI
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
Message-Id: <20261130-cci-imp-v5-5-d2ac891f2bc6@oss.qualcomm.com>
References: <20261130-cci-imp-v5-0-d2ac891f2bc6@oss.qualcomm.com>
In-Reply-To: <20261130-cci-imp-v5-0-d2ac891f2bc6@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: M_qwW8NFQDVMZp9Fp17whoKuSbT23TA4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX33bhimEf63XJ
 1vHKiBPA5W8IQPFJdGjOHqR3bnTUe3yXM+nFH5I01lja62UfbGviMf3eldlmA2VEpGUFYUGzIns
 mYDm4eC+uiokZjbIZObXt+1O3Ijgp2w=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0d51e2 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=Q-BVT9UuQ3EDAlpGIL8A:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX0Yh6BWdc37HU
 tA1nyFdfJOcL6F5dII2V6TKmHC7Ljcc39RRud3tvKzGAAMHEpfcld7dd8obBaFzByNIIssj2+pf
 WcV/VUPmWzWkduR9NfiuN5jLn2ZG9hhp2wloEEnwHMLpItA2YiBMLlHAQxiEsSDF/0m3kG772FA
 2RzQafV0m0gZ3WVgyEia7LosB/SF1FvYEPeK+e0BV2sN6gEotoDcuS3A1cFJGgw2vpIvBWKBo11
 iLrOcwudizkvujgMLRRPngVLf697SMgFgdDrGqqlBNeS7S92vcGns4TriUTnoosdXWGV01UD/EM
 XwtCPfsm1qBSVAgZsPvbHGPT45W2+VFW5Aie0rGrap7SYFEMXV3FXbSHIKQdHIKV9Okgnrj7wvs
 5eiFLdbquTOrrYTYmdMj3tMlYJzYQMIOPDzSDnn6n4AHFAA2cII35HtALeqZSwRg9aBwxIbjgAD
 b+wB/hq6Dwu2hABEK6w==
X-Proofpoint-ORIG-GUID: M_qwW8NFQDVMZp9Fp17whoKuSbT23TA4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300042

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
index 5bb39534578e8887a7bf54e9fe219a58433c91cc..1bbaf628bea97273a97c263f67ead3ffc86f6148 100644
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

