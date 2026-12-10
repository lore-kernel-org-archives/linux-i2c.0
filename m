Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906036;
	b=hy373hpBM/POORolGflkL4kdhWhwKG2QoYN17euqdnaWmwSRUp1wP5bZ0+wsOKLS8wvq
	 Q1OrcH1lxbMfb0Rm6hd4Gno0d9Lvresfrqi3z/WXa60b5ZpVFhJgC2B4epQk4G3C7/q2q
	 vxwYwmY7aNeVqcR+w7FWJm8sKyQ9FB0jN3JPgfjCp7fSxMGqLwn6zCZSwdHi+fXK6ZbH5
	 rKaKtC6yctGTP8JILAtlnCqCWAVd6C5MEX/IqNwzd9l7dciCsJYtUXgxmZpmf7SIwmYzv
	 JRXFe0ha7LAh8zEY9Ptv7yPc1p4I36+sh3tp1+aNBCgDc1QPtUrUFdFmzV0LSG1ZZNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906036;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FOMZXPZ3DW53OiK9HiCMGxcgavStpyZIskiIyOdXiGo=;
	b=K6RE/g9Y+TmupawQsy5V9lx+hik7vraLa1chayZUzsxQbmlmvrXtxFQp316D/EkXgS38
	 MLnkTdDkeeDM2mZJOH+bj60OXUTAdTlzbahdIDY2iNP5X5hOtMNq94Q2A30ty23H8bNg5
	 VxZ9vDQH6nRAP8ohTkOH82xQzkRF2OiWMb09EuHZNtAdQa7JQbIqwQT4CfhcIQPIYlBus
	 8ZPQM4Dw5Mi4kwUnpB+oXeeJUXCFuyi15seREDSM5fNF7Lzu0Jn8nIrwftoZTJP9cUgNa
	 igNLHKO08nnJl+QUR0UgAoNLjZuBeTIBqhU+GPWehVPdLQ0e+6jJ7LS6SF7YKSbAJ1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JZ7qZeqV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F6B9p3HX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96F37606A32E
	for <linux-i2c@vger.kernel.org>; Thu, 10 Dec 2026 12:33:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96F37606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JZ7qZeqV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F6B9p3HX
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA9lwJT3562842
	for <linux-i2c@vger.kernel.org>; Thu, 10 Dec 2026 12:33:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FOMZXPZ3DW53OiK9HiCMGxcgavStpyZIskiIyOdXiGo=; b=JZ7qZeqVC2PVT4C9
	Kii44BS7va4ZSkNcgAoWBn+JDZxs+H3xV+4IkToJG1JEER68eyIMMjc9QWjh0luo
	jSaCa8XdbEQj1HgPK/BIo3zMP+qiDeNFC0qElswlNIoEheeauw4uYng+8oBTU/gb
	HBiHSonNrMEfPrPM0E4pkjC6SISwedYknEdDj0bW3Xg2SkIlECvDPNURbcRylYEh
	dc9SkdhT3bYQONCkpfwJ3hB1YGUOPnc4/P6cmMvZNrfHVvWFTfMfkBLXmMCjbtZz
	UTsLYDhXFGRlLDqI12YnvGV2E29DAdcXk/cEtcfa+pmsmx5P5V62dLBJ/LdBjlvq
	OyAX+w==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfdbpub4y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Thu, 10 Dec 2026 12:33:54 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-54af6c38092so7064551cf.0
        for <linux-i2c@vger.kernel.org>; Thu, 10 Dec 2026 04:33:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796906034; x=1797510834; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FOMZXPZ3DW53OiK9HiCMGxcgavStpyZIskiIyOdXiGo=;
        b=F6B9p3HXi1/Q50uTqtnJQMSlJzKOYNmRRfUgl2A89dh9A+APE9nicPfnW6atfkUQk+
         ctOL/fe+6GDwmMezp/kQkyKYZuMbhMswLrr1ud3cCy8UM0+1Ewlvws8CpQh68SXjC0Oc
         h8pak+JyMzgFutaCn4QMPYI9RY055bkRo/pFx1zsjuuKlVRiVPGNO1YccdjaHlwi2yRw
         ma8d5AyADu5V7B717UMSLIdzPxH290bI4xJue1Gaj+pgbD9vs6NpQhrHqN7qKdf2kjpa
         iInU9+8Dr5hn7BHMU8IZbOJy3wtEw++WsQb88tnnSI1g+gaSsTgyE7NcT6CvLa6zN+lk
         bUJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906034; x=1797510834;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FOMZXPZ3DW53OiK9HiCMGxcgavStpyZIskiIyOdXiGo=;
        b=zl+Vm5zm4eof3Mgx1WRkV6BVe3KZdc+Ko5mgnLSgs46uOfkZqsCokKAC2JHstSQT5D
         h8S4cpylWBQ0EmcoNtv3rqV9l1jLEK2n2dqNxsFMP7h1M3Dq5Ff/CPSsiTiD6CD6pO31
         QqT77XZcxMET9DNnCk43CaKcDpXM2Kb6CBZLGcjCFYZLJrSCkW4VerjHpx+Uh+B7uu1t
         nG2Wv+MV3pVAQ8+RhonIpfYV8A7l8dzG+QZR3NidvplIbqkN8ox59N3XBKNhhtAFyMyV
         H2n+WzMtdRzj8kLe4u44sM57uu89yhnEFqQGnGaKUrxXEPMPEH3HecXlU5K9UydwJBkt
         +iBA==
X-Gm-Message-State: APuU4Z/0ipER5AUbZDelNe9SY2++IyYeu8GooY/SefeeI4PUXC58YHpu
	YkNSTDAJZS//h+vo1FXozjtKEfjWyykbvupXiEoFOpAIJ238U8G835AaUhYiL4V8fAAD14WZ2sc
	OoN+hNDGu/AFCN2q2Z9tjwPYyEGQt+KUZ0uFSmZlmKLC5BFXYbC8O+HPzAOl5R6s=
X-Gm-Gg: AZFdTZefyUhsAxngY78O63uzdFSA4fOHRge2AozWkFEbD0wupWNB+Pemr3dHzjAr2GB
	CobId3Ri6sy019kxvmTuOHyRwSC1COYOezpdq5ZLw0NN+lt7L7HloG6b1WfQSi0Vs9WfiMjsKge
	lav536KF4BSz1ik4pWZrmSU/8YN4h2bnqWtEfc3tz0w6Y5cFQ5r8aVBtkwLE3BF39SlMSFHTKhJ
	xvckMfbO6ZSzbIuU+k8vOanCgfkFfEd7hrEWiy3XeG6MWSF6lBdx3Bw9LHU3pJcYc6FA/pgSfLE
	95VULNsWxTImjLuSvAA+HmdIcEAT3rvglw4ANZdqEZ4Pnc4EegcztEWLh9le1CDUJthqziETvo4
	30SsXk2jCwzTQ9G4cFvB2/bAGoX210luyiEkxVifR5XnFQDb91MaUd4uGBsgj+tAU9i6JLDgGxA
	CEMIX0AplJSM48TPkW+JEI5fyajBkYi+DALHsZM7z0NsYFC7qj+zFnH3DocGKcxx2GrtxJWDv0t
	d/ZPR07QJ1R4+B8Vl8lE2H044XL
X-Received: by 2002:a05:622a:348:b0:533:3af3:43b9 with SMTP id d75a77b69052e-55e7da3d565mr85249951cf.44.1796906033625;
        Thu, 10 Dec 2026 04:33:53 -0800 (PST)
X-Received: by 2002:a05:622a:348:b0:533:3af3:43b9 with SMTP id d75a77b69052e-55e7da3d565mr85249491cf.44.1796906032849;
        Thu, 10 Dec 2026 04:33:52 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:34e1:94a5:f7e3:6faa])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1be4dd2esm53704295e9.10.2026.12.10.04.33.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:33:52 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 13:33:46 +0100
Subject: [PATCH v9 6/7] i2c: qcom-cci: Extend i2c read limits based on CCI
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
Message-Id: <20261210-cci-imp-v9-6-2c876d45ebe9@oss.qualcomm.com>
References: <20261210-cci-imp-v9-0-2c876d45ebe9@oss.qualcomm.com>
In-Reply-To: <20261210-cci-imp-v9-0-2c876d45ebe9@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfX00tXlOSev9yt
 pb2XjrDGX8bP0wjclLtKh5bcElRo71aKtTFbdKVuGPFj6Cup7+SaUaJ9oVd5alMIhexexdP4Cma
 3sDQNmsmmJAjsSx8m6XgTs9diRMzhT0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfX1A2GccRICJ9W
 eidvcn64einNF6fJa8eIuI2WWUW3HIkjbam75Sfj741dsb2+EQ3CtFTlPDJ+8kczpGMYHnPOzYh
 wMMjyUKmYQKNllpCTMAEQ+xCGV7aqMifpqR95B88wp0aHsnUJSh6Lh6J8C6wsM3msjAWPsYG5BR
 wbk8ByMUSsPgmkbaiyl/ra2zH4tCWTUNfEUO9n87uEYPaOAae712vCjKM4ty4zJ2a7/PMieGKHx
 cbuZPELAZUDVXI3hd5dWqV3onaPdTW3g2y9Wkzxghkm+SM/zc4ORguWBI/BNHOYKlq9wRHek1kS
 OG1M36yJGSkfwGNYZNGR8bnubOHwSccbCNIdAVDGMJYRA3Py7YvxVZm64ez2r8kjTby6pCdVwjS
 /RTE1T0TUA4s0bA8wykELfMr9w186gjyVfrytFuVZm9lCa2L2TRSREEGfFB+q1KnrnMkfdTpTlT
 8NQncevQJ74bTuCQKQg==
X-Proofpoint-ORIG-GUID: cfS3WtC_OZdDtbKsS_lJ6YQaPiydsxH9
X-Authority-Analysis: v=2.4 cv=ZYKIpcVA c=1 sm=1 tr=0 ts=6b1a9c32 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=aws9h2sAfGIhmysyGwIA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: cfS3WtC_OZdDtbKsS_lJ6YQaPiydsxH9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0
 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100049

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
index 188847b853c42674c662f07b3822ae7fb2781cfb..966a888e6daa084d05dd8dd2b5236edf90e57037 100644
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

