Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379595;
	b=Pg0Rkucxjvwb+C+stn3a0ZdDJ0wdZml5emGF36AZnonF9YH178BamxCpMyJ+I1Dmtzzi
	 mtsbH90j940PknsaNXArSTQkr//aeSXaSTA0+63BWfor4wk4A+atqWjoik+Rrjyx+Smox
	 BdA6V5kXFCj0z6AMqKFs1mepoKXNL+9ad2rtQTbX8+WjVF2mtbARR9IKxJDqit3kV4CSg
	 ROyXAbbwZJnPpyTGgeTntsu2VJAdsE6RFqrufrKM2YvsOZopQ5dxbiPPMwJPH6m9LZtln
	 XPDu+39ljaFb9jgLNXA3nmzbyP3Rb+0SEJ3a5TuGW4e99MoNiB6VEK/HdO/laOU1dZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379595;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TDM3fT+XjDmtZ0DKJnJQb9i39qqUFy86PiwlNNlBLPc=;
	b=EUndLUnuy4TC74OWZ2p1IjcNqNT5eGv9jD/4KAgp2iYP6ubsYJpwz4nqXJU12ac+6VTa
	 lRq36YUvTHBf/2KhD7pzZXh5vrxX8BPIL7vbyvwMY+4Lef3C3WwSKhq/Eg6hxAx7WEgLv
	 IppKmERS+m23YljjpVuGdvSnWmiEo/xn3jOhMfrrZZZUYwaFT6Zy7OJ/s02+uex/Ju3Zw
	 GNOiGdbXwkT2KCTV7ixBTa6k0TisJkUPTkwcSCwwZUsCf7sgsG9LuMcrQo6Dxrevq2tyV
	 rx+29TjD1MbRpOhymRqUL8srepjglBxt2bjJpKdXdIHhuQ4rJeAkjTmEN2nnUthQh9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OYPD6PFL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jPZYBtd8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36DBF606A334
	for <linux-i2c@vger.kernel.org>; Fri,  4 Dec 2026 10:19:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36DBF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OYPD6PFL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jPZYBtd8
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45H36I2076824
	for <linux-i2c@vger.kernel.org>; Fri, 4 Dec 2026 10:19:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TDM3fT+XjDmtZ0DKJnJQb9i39qqUFy86PiwlNNlBLPc=; b=OYPD6PFLXfVViakR
	9vTnPHRaIG3Yx8QO3yFTQrOg3wgKakoQj0zQSVBqGMFBdQPBpaGsW5vzNhq6n5DM
	bD3YvisQADRpbEx7EbPHfRYQyDkbNxYB3dlDylb0qdFt7zkj4Y++jPpJRfM3avOC
	v9cr3p7E++q9/HKeCfE9qXnfZ5gsO5lp7hkyxBbdJ6IuDneBUWCsJrmKnk72BvrG
	hrhHpLKrLVX48b8Al7AewMX1S/mPEJxWF4Vu3/rIGsq9x/p1luB2GZ1LAFP7m6rl
	JHwYAk4EvUyMpw4oJ/p6VWK1pbwZwqg9AOyEldfplJYC1vyVBBG1akVB4T3zxids
	D6pOqg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7qgws3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Fri, 04 Dec 2026 10:19:54 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53661e036a2so9605011cf.1
        for <linux-i2c@vger.kernel.org>; Fri, 04 Dec 2026 02:19:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796379594; x=1796984394; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TDM3fT+XjDmtZ0DKJnJQb9i39qqUFy86PiwlNNlBLPc=;
        b=jPZYBtd8k29LRhb5M9TV4ts7pVUHVPDaD1MbmwCrSOHI/Es5lYlARERlMo+zb6uSSF
         k6LePNnMnFj8vKO07hbIkus033FFMXpob+lqgzRCDyfTZeprFF+qAPGxl8sJrk/OPFfM
         miyLwNtwT4NEWyAMRkjuxT+77ztDRDw9f0Z+w9NpqMhr1trrIHpYdijG8jEZZyz31LbV
         mr30joAF41Uvlx1DxI4fQdJWRqnFVQ3sKEadm51N2cLVHpPZjeBVExlgtEtPDcviiWqD
         cgfUHU886yiUVI5mhTZHeA+RC8zg9nhTAyN2VxPqWBSEE6crR+jw9b4zKDgcG0GDZ6Mb
         S9+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796379594; x=1796984394;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TDM3fT+XjDmtZ0DKJnJQb9i39qqUFy86PiwlNNlBLPc=;
        b=tNS/C+o50W8NFo8l83C6TCt3QnB4EwylSVzqPCgPmA7pqBHMdd8ut8C4ZWBvwinBo+
         wlhKoYrK8m3ss3G/8Vw+nQeT3oqjlCYNXL7GNRCaR7YaT4X3nPPoXgR+EAhWSEYJDARd
         Qg8JWqd8sMGWVzk9K2DM4eXcVKaBLzo5647auq9Y1v6N5WDV9F7ZV1Anh5HN/9VZTbe+
         aiII7dxzknuchav/Wnoyr/WuyN2OvyLl9DLe08qbhL5dZPcPOv63Zp5q1mVzOgTI1f/u
         LLEypK/Jg2YghP/7rW2AF6svn4i3Us94r+EMEQszf+/891ME88rCzN2d7PVkinNk6soL
         D94w==
X-Gm-Message-State: APuU4Z+iXuH6jSNLw1yBCGjSV8PN1Y3WZ3gvhDAn1D9044vhEsr2oFHZ
	ARf5eipy0t47ADjYNfcxvRCfdct/soPnTJnN9W9IfZU0P4lxA+rFH3kwMa2FACq58Vopdcy9GOH
	AfQeOaX8bQhfXlqds/z24rON69zBZT0IkBc5E6OasS8ebS8zc/zSx8RkLwj64+7qufAhmWJBcNg
	==
X-Gm-Gg: AZFdTZfFbKai6CyUzOtQtYLI/sY0MSmtUWcD7WXmWvmjqoFZtRZCuqJbefNxDc1M6wb
	MkRUuray4/3KVqLuw+8I9UQ4hebNrpt5xGWHMSIX1tDISWwnTqyuf1z9paBFSkPXlqhjVHxdbPd
	ci6A/2dZk9B8DqDabd1RvsqsDX6lVZ94mABhKNetRnvsvBc/1jh8gIZiQjLxQOnR986bvqtAb/E
	Ozd/boqG7vnb60UpoRz35RZ8RXwRsWL7KaqxhD36hYHD6r7iRPjd6OC1tpec++WbBniG5JgxQfm
	ZnjZxtEgQmYlj6DK881fNQf/bxV34gow3dkWEQAcYvGGgCUX96WfvAZUFGBj9ecWOfNHKG1SiAN
	46LIhmTOC9752ogweSd64IqxTUCMpHDphDHRe42JjFbCf5AWLbh9N1nxXXUoLHXn/UsU+sloVtW
	YVf61osTW2umHM9lM6MmaDkS4ZkzamOqZAct/5+/tl8i7wen800F2O3Voo8x5n4vbw6C0NHoJj/
	NSVYw3gVtmnb9a6tluhKb626wNf
X-Received: by 2002:a05:620a:4688:b0:949:74d8:4706 with SMTP id af79cd13be357-94a82f27744mr213280385a.72.1796379593602;
        Fri, 04 Dec 2026 02:19:53 -0800 (PST)
X-Received: by 2002:a05:620a:4688:b0:949:74d8:4706 with SMTP id af79cd13be357-94a82f27744mr213277585a.72.1796379593129;
        Fri, 04 Dec 2026 02:19:53 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2886f6sm48049005e9.8.2026.12.04.02.19.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:19:52 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 11:19:46 +0100
Subject: [PATCH v6 7/7] i2c: qcom-cci: Build command words with
 FIELD_PREP()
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
Message-Id: <20261204-cci-imp-v6-7-bed67559c66a@oss.qualcomm.com>
References: <20261204-cci-imp-v6-0-bed67559c66a@oss.qualcomm.com>
In-Reply-To: <20261204-cci-imp-v6-0-bed67559c66a@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Authority-Analysis: v=2.4 cv=Cpsq4X4D c=1 sm=1 tr=0 ts=6b1293ca cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=aws9h2sAfGIhmysyGwIA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0MCBTYWx0ZWRfXyyTv7KyAtXpR
 /SQPHmohNNUYHZ+8KE2cx5sNvIByCUXCQ9Wgb+Vbj9QIaVGA9dOQO5i8+1CMbIj/4G7g2LQucLZ
 tbDVZejT126Ug6e70bZHiehyHvISWTM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0MCBTYWx0ZWRfXw9gsMVezPJFC
 UnDxcNnu5PcXFKlfLvaPqsIGIHG/4OmObIYm+1iQpRapCCp/mT1NhG6XpeQCxHGZQYTHYfvW3e5
 96U3K3DASyDwFGNm07nKQqExo6178QFNDpeKH4LuNzgiASXhm0nGYmaDNFHOyeo55Mt/XjPIwDJ
 kj7+VqIEbqQIQKS3rpGbIUshyTO0K564JIs8tmTMYvGbmHJBUnX00hz1Ot3TQp8x9xqnKoaprOE
 6/NKmG32JUlj/0I7n62qPRcm4n6dvjanIBPT5E7HvNUvEJ5Ln7UuGDRBouXB34jvNS4Vo73bvSo
 aWxMfoRHuSvs/tYZn+f+DnAZCMVQYyQS2XbvlGap2uEIisycW88l9+1YVjLdt/qNTRZMp3EH7J0
 QjKY5+UBtl3NMJz8K1GUlXSqXG6QeG/cF2tLmlcyha31e1oM4X/sUYRRS7qzVTDJicTQjLkLVrR
 xTSYYRTpteUTCdW4FBA==
X-Proofpoint-GUID: Q79agdj6MjHs2kWTG4jvJg0UL2yqI3vP
X-Proofpoint-ORIG-GUID: Q79agdj6MjHs2kWTG4jvJg0UL2yqI3vP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 spamscore=0 phishscore=0
 malwarescore=0 adultscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040040

Every command loaded into the CCI command queue has the same shape: a
4-bit opcode in the low nibble followed by an opcode specific payload.
That payload was open-coded as a bare shift at each site, which hides
how wide the fields actually are.

Describe the fields and use FIELD_PREP() instead. No functional change.

Suggested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 3314ba8462d060c655533d41538817a95b3fcf1c..3829a3b10311bcce07ba8a687b4bf826c4656683 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -104,6 +104,11 @@
 #define NUM_MASTERS	2
 #define NUM_QUEUES	2
 
+#define CCI_I2C_CMD_OP		GENMASK(3, 0)
+#define CCI_I2C_PARAM_ADDR	GENMASK(10, 4)
+#define CCI_I2C_WRITE_LEN	GENMASK(7, 4)
+#define CCI_I2C_READ_LEN	GENMASK(19, 4)
+
 #define CCI_I2C_SET_PARAM	1
 #define CCI_I2C_LOCK		6
 #define CCI_I2C_UNLOCK		7
@@ -595,7 +600,7 @@ static int cci_validate_queue(struct cci *cci, u8 master, u8 queue)
 	if (!val)
 		return 0;
 
-	val = CCI_I2C_REPORT | CCI_I2C_REPORT_IRQ_EN;
+	val = FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_REPORT) | CCI_I2C_REPORT_IRQ_EN;
 	writel(val, cci->base + CCI_I2C_Mm_Qn_LOAD_DATA(master, queue));
 
 	return cci_run_queue(cci, master, queue);
@@ -629,10 +634,12 @@ static int cci_i2c_read(struct cci *cci, u16 master,
 	if (ret < 0)
 		return ret;
 
-	val = CCI_I2C_SET_PARAM | (addr & 0x7f) << 4;
+	val = FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_SET_PARAM) |
+	      FIELD_PREP(CCI_I2C_PARAM_ADDR, addr);
 	writel(val, cci->base + CCI_I2C_Mm_Qn_LOAD_DATA(master, queue));
 
-	val = CCI_I2C_READ | len << 4;
+	val = FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_READ) |
+	      FIELD_PREP(CCI_I2C_READ_LEN, len);
 	writel(val, cci->base + CCI_I2C_Mm_Qn_LOAD_DATA(master, queue));
 
 	val = readl(cci->base + CCI_I2C_Mm_Qn_CUR_WORD_CNT(master, queue));
@@ -709,7 +716,8 @@ static void cci_i2c_load_write(void __iomem *loadq, u8 *buf, u16 len, bool burst
 {
 	u32 cmd[CCI_I2C_WRITE_WC] = { };
 
-	cmd[0] = CCI_I2C_WRITE | (burst ? CCI_I2C_WRITE_BURST : len) << 4;
+	cmd[0] = FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_WRITE) |
+		 FIELD_PREP(CCI_I2C_WRITE_LEN, burst ? CCI_I2C_WRITE_BURST : len);
 	memcpy((u8 *)cmd + 1, buf, len);
 	iowrite32_rep(loadq, cmd, CCI_I2C_WRITE_NWORDS(len));
 }
@@ -737,9 +745,10 @@ static int cci_i2c_write(struct cci *cci, u16 master,
 		return ret;
 
 	if (burst)
-		writel(CCI_I2C_LOCK, loadq);
+		writel(FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_LOCK), loadq);
 
-	val = CCI_I2C_SET_PARAM | (addr & 0x7f) << 4;
+	val = FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_SET_PARAM) |
+	      FIELD_PREP(CCI_I2C_PARAM_ADDR, addr);
 	writel(val, loadq);
 
 	do {
@@ -751,9 +760,9 @@ static int cci_i2c_write(struct cci *cci, u16 master,
 	} while (len);
 
 	if (burst)
-		writel(CCI_I2C_UNLOCK, loadq);
+		writel(FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_UNLOCK), loadq);
 
-	val = CCI_I2C_REPORT | CCI_I2C_REPORT_IRQ_EN;
+	val = FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_REPORT) | CCI_I2C_REPORT_IRQ_EN;
 	writel(val, loadq);
 
 	return cci_run_queue(cci, master, QUEUE_0);

-- 
2.34.1

