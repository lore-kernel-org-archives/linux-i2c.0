Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828013;
	b=suruUxd91DDLdvudWmois1oCf3TjHouOotdrAvOxau5fbPULqso2kS85Ml3vb6BjS/L6
	 MAUZPQQ0MyOurjn5wokdT+su6brHLx0u/AFA2Gl3Q2CBKrF0KD1sUAOEWh5YpKEhaOl9Y
	 WuzejnxWUr4r8Lwhy56VrAyw9ysxr6vycl3LejnKoznihdMU/9xbmEJImzsTXdBoTnrEX
	 Vet3tGNjKUGUTuI1N8j6Tp5NnycXaYAxi9ani2emB1HixUskn3xGXLVXJnUBjukwmeqLV
	 nFNYth5BBIyTf4ZT66jQ0hszYWQCf5imQ3rR/wWozFvyHqggZ42jYdL73MDQiFijdWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828013;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nlPPU9Lsk5G+yiS4EaxA3KhysKkpUcGc0WlnnZnjIU8=;
	b=EMWFG7+37MB9kNpqJfKLR+EzpuAKEFY+81yCg1YOScsomvhCCRcBc1jchCvYrCrxYFYA
	 2PSxAL1XyH/ZiHL4ZLt1c4W3D5P+SAfQ8ksiotolR99zFWU4TDZvzKeQHfszMtP7VEZa1
	 jNdkwwCiuibySBINkTGcNX9j4J4jpQcqk0Bmyoca5OfSpY1O5V1TgYi1telF9+jl5us+K
	 AyvXRnGyQvPr7SG6E2waY2Jc+JABtt/N97p9Y7AhCwX8rFWw/qzQjB9AZlf8/AfhF/pJI
	 XQ17EdMcKqxHRVS5DuIWyN3d6Iy3rvyf71dTpeJ08H+OlInqMLyy//oLevgqVE9T5GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DTzWZRGe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Q0/vUxzZ";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9354D606D09F
	for <linux-i2c@vger.kernel.org>; Wed,  9 Dec 2026 14:53:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9354D606D09F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DTzWZRGe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q0/vUxzZ
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASTIr3665855
	for <linux-i2c@vger.kernel.org>; Wed, 9 Dec 2026 14:53:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nlPPU9Lsk5G+yiS4EaxA3KhysKkpUcGc0WlnnZnjIU8=; b=DTzWZRGeiWpfFgG2
	Dv7MpBgjCy7K7T3drI/BYzyzTUI/0B34YMTqKJndFu2lRl1FGDDr6l/QiXLJ/5wB
	UjBGRaV+yuX7BZj85hm0x7Lx2CWluxGfotqbqQsRGRFU1OeM0zZsMFadeLnFbxHk
	hhy4DcKVC30khEjsMZ1MrMR6Mo4Ooi9O3Llq+c8nMKfRMd8almMSXWVHUnp5/iN8
	1hrEyMPrkenL0cmo6p07Mg7IyGNkT1bWDc4d/n8yRDojwlyCGIpFSd9up132s8H6
	X6X1PTg/37F5TOdHiC2dLzGe4RqZiaAEU7RiQEVp1suWPzBTrdkoiE33eb17iCmO
	1nH4Ow==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9ab56g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Wed, 09 Dec 2026 14:53:31 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d2f5f1e1dso14865301cf.3
        for <linux-i2c@vger.kernel.org>; Wed, 09 Dec 2026 06:53:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828011; x=1797432811; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nlPPU9Lsk5G+yiS4EaxA3KhysKkpUcGc0WlnnZnjIU8=;
        b=Q0/vUxzZ1XTIIz058WvlNRhfPRFPByMhdJbvSWkGlmt80sHozdJy0YVGFdLefqNJlo
         Z6wvDNENKieZsEn5Xd+xgcFrH68dHCWL62mOzzhSFTwkiNgCdHvk3wKdb1WbJm1L7nM3
         uH5U0uScZLAAML6AFBn+yPZ4W5kuZq7VTlj0zosjPcUzcW2Q2AohMtjzrgCpNAH1w8f5
         xrqS7pQt1Xs2dERA+Mgg/ZhvVOJZjivnDVpmwbTT8cGLvksQ6RBaOeAjW22rCUOYCwFo
         kMpFFdyGdz5AAYGxOeUt+3t3/apX/BC6Bl1Hd6/RoGDittnOEklR+rd5PMrus/+NG1Z6
         qcpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828011; x=1797432811;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nlPPU9Lsk5G+yiS4EaxA3KhysKkpUcGc0WlnnZnjIU8=;
        b=j3EiF4Joq8tdwyFTKc+WLGZ5GSWecafy/zNpz15IRNsmacD7yPIFP1IwFvAbRok/Os
         gIsHxqfl75FM97czt+5dPX4G/8t8rKGjhnk3U26ZXA93f/qesJh012InYmbYhXZ/gBux
         5SXOrkkfi8AS23RegEZgryiWQVtJL2CTNvhEAtjbRg6Boyd4r/NOK9whRFVM8RFi3wy1
         nWZSj/+gA/K97qSq/A/Pk8MbP1P54JxhtG8OEgfjZ7zD7bkvdapNaDC95W7kK84WgYsR
         CeTajgsEMSr3xnwUUDH4ZTHbobPYQSSbMpMr+jnYAcioRB9j2vLL6RskpLZUessWCvVK
         YLvw==
X-Gm-Message-State: APuU4Z93VIfOg2SDUcvdtXQXTSKiIQclvRgMWKxZm/UJegmUjhyjl+/n
	QEyOGqyuEprE7PgEfW23B531lW1B00dfSrcgmzv47ba+oMSefMf3Go3IoyC6R8cok9ugaL1DT6J
	6DqdnQKmIhVhVL3LzHH772TBn9lIokRYQII/FPIRD77IPe/AMdEjUpxve5ntO5cpA++WUwZDXPQ
	==
X-Gm-Gg: AZFdTZczNAuBXlmzPVva33jQh2WXGYsRfmMqrmSIpYKw134brTmTrlOmPuBCuGWdEfO
	mff737/TQCnEFBActu8/g3nTRUDHvBPHFpIVSxOd7M7ngNHqY1UF4KSIpG9dyQ2IggY38vdiLZw
	3P8zcsjhWwk7/nzP3vkXc49TqoslFzY5jN6mUMQAxVtep75gvtwkFRg7Eyhzvcuhim5+xJVCKgW
	hapqKxdb+xFwKmuVEvnEYoDEtEsa8dx6XDJUasYfWE089tP5Z4KpBh9L5hoV81bnLOtmGNVfeAu
	nDfaz6sEWZUaM5JAJkvZhveDYG3IZ+CrTMiX1Qd6HXWBPjIs3ATKhmqcoQDDBHvGIaEiL9/5o9P
	9uJeqpb8Nj6gQo3uAJXA7JLmx6xw5q6xXI7uugtsc/71tNN5XUmIWw+X3jo+f7XGEkeGP2H2qca
	FGY5VhmwV0JLkE2uwh53+qTPientvKvSLodS8tkAj5iJweRRkDfa6ezdIa6NcfPEfHwjNLtGwdo
	ic3HoGesMQtP+pbwdUtGmvuxbkH
X-Received: by 2002:a05:622a:2609:b0:536:9743:791d with SMTP id d75a77b69052e-55e7da7728amr38622441cf.44.1796828010402;
        Wed, 09 Dec 2026 06:53:30 -0800 (PST)
X-Received: by 2002:a05:622a:2609:b0:536:9743:791d with SMTP id d75a77b69052e-55e7da7728amr38621861cf.44.1796828009611;
        Wed, 09 Dec 2026 06:53:29 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:34e1:94a5:f7e3:6faa])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d10704sm39616375e9.15.2026.12.09.06.53.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:53:28 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 15:53:21 +0100
Subject: [PATCH v8 7/8] i2c: qcom-cci: Add burst read support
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
Message-Id: <20261209-cci-imp-v8-7-4f8457a4e6d3@oss.qualcomm.com>
References: <20261209-cci-imp-v8-0-4f8457a4e6d3@oss.qualcomm.com>
In-Reply-To: <20261209-cci-imp-v8-0-4f8457a4e6d3@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b196b6b cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=QwyFC0zxxgIETuKWNr4A:9 a=2EmZvc4mTCMxENTJ:21 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: yYVxROhmvAw9KsRKH7-ETtt9zhwgEg78
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX95J/AFtP9lzu
 9d2qbhJuH+B431dAvEOOY+av4DeR6vRRvzBdTJ+5NcJXZMGf6HTZc+8wstANjdstGaQdelR+W3x
 CIB4fbE6znpGtTcCEsxDAUmJKlYRxtiw785c1LJuIOYV+rCVZToOVof+JSweYwqjtQGI4+YYzVG
 blCXBOhm8ti+MEWk5pyl+y9jTGx1iOAt09Z5jEAh8DJq7ZI/lHLpWhaNsN/j7YbKgfUBAvOYaoQ
 xjJYqo+9D2QODQummPNYRNhDGHw0ddn8pFkR9vqdZ3T3SJKGfURVuUY/Bzl2SxeqhPADzHBvsyt
 0QEjB6ZfVBcsjHUMLvAHhc7xNhKfLyKPgFqBErg35R8e2M7D1dMOiVOBrywWkemCJD5cgeKBPjS
 PexTvalGDHZ5lSDX7S2EjTnHGuQIPPbCaXkHSht5NAQX85QYParPJr+OXIn+sBLk2G7SXQwyXtL
 CGACYdP5gQlNlPA67YQ==
X-Proofpoint-GUID: yYVxROhmvAw9KsRKH7-ETtt9zhwgEg78
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfXylU9EqBqwQhv
 Pe6HSXxzL58iBe6Tagbs538AfqVgVZK8eLaLMf1zLCrjaJGqsBv2vWffdmPK/YkuItVCgXikJDQ
 ocQAqNM+alvhXUOnfdI9+hfHW1xRWMc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090056

CCI_I2C_READ transfers are currently limited by max_read_len to the
amount of data that fits in the read FIFO, as the driver only drains
the FIFO once after receiving RD_DONE. On current hardware this limits
reads to at most 255 bytes.

CCI v1.7 and later support reads larger than the FIFO depth by
generating RD_THRESHOLD interrupts as the FIFO fills, allowing software
to drain data while the transfer is still in progress. When the FIFO
becomes full, the hardware can also apply backpressure by stretching
SCL and reports this condition through RD_PAUSE_IRQ.

Program CCI_I2C_Mm_RD_THRESHOLD to half the FIFO depth on hardware that
supports RD_THRESHOLD and update the read path to drain the FIFO on
each threshold interrupt until the final RD_DONE event is received.

Since the read now spans several interrupts, the master state shared
with the interrupt handler is serialized by a new irq_lock, and the
read only returns once the hardware is known to be idle: on error, the
handler halts and resets the master and the read waits for RST_DONE_ACK,
which is reported as a read-done event so the loop terminates.

Older hardware revisions do not support RD_THRESHOLD, keep their read
size limited to the FIFO depth and continue relying solely on RD_DONE
for completion.

Also emit a warning when RD_PAUSE_IRQ is observed, as FIFO backpressure
is unexpected under normal conditions and may indicate that software is
not draining the FIFO quickly enough.

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 271 ++++++++++++++++++++++++++++++++++----
 1 file changed, 244 insertions(+), 27 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 966a888e6daa084d05dd8dd2b5236edf90e57037..64dc676298ccebf2f62a1451f5633c139d89f20c 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -13,6 +13,7 @@
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 #include <linux/pm_opp.h>
+#include <linux/spinlock.h>
 
 #define CCI_HW_VERSION				0x0
 #define CCI_HW_VERSION_MAJOR_MASK		GENMASK(31, 28)
@@ -37,6 +38,7 @@
 
 #define CCI_I2C_Mm_READ_DATA(m)			(0x118 + 0x100 * (m))
 #define CCI_I2C_Mm_READ_BUF_LEVEL(m)		(0x11c + 0x100 * (m))
+#define CCI_I2C_Mm_RD_THRESHOLD(m)		(0x120 + 0x100 * (m))
 #define CCI_I2C_Mm_Qn_EXEC_WORD_CNT(m, n)	(0x300 + 0x200 * (m) + 0x100 * (n))
 #define CCI_I2C_Mm_Qn_CUR_WORD_CNT(m, n)	(0x304 + 0x200 * (m) + 0x100 * (n))
 #define CCI_I2C_Mm_Qn_CUR_CMD(m, n)		(0x308 + 0x200 * (m) + 0x100 * (n))
@@ -59,6 +61,7 @@
 #define CCI_IRQ_CLEAR_0				0xc08
 #define CCI_IRQ_STATUS_0			0xc0c
 #define CCI_IRQ_STATUS_0_I2C_M0_RD_DONE		BIT(0)
+#define CCI_IRQ_STATUS_0_I2C_M0_RD_UNDERFLOW	BIT(1)
 #define CCI_IRQ_STATUS_0_I2C_M0_Q0_REPORT	BIT(4)
 #define CCI_IRQ_STATUS_0_I2C_M0_Q0_UNDERFLOW	BIT(5)
 #define CCI_IRQ_STATUS_0_I2C_M0_Q0_OVERFLOW	BIT(6)
@@ -66,6 +69,7 @@
 #define CCI_IRQ_STATUS_0_I2C_M0_Q1_UNDERFLOW	BIT(9)
 #define CCI_IRQ_STATUS_0_I2C_M0_Q1_OVERFLOW	BIT(10)
 #define CCI_IRQ_STATUS_0_I2C_M1_RD_DONE		BIT(12)
+#define CCI_IRQ_STATUS_0_I2C_M1_RD_UNDERFLOW	BIT(13)
 #define CCI_IRQ_STATUS_0_I2C_M1_Q0_REPORT	BIT(16)
 #define CCI_IRQ_STATUS_0_I2C_M1_Q0_UNDERFLOW	BIT(17)
 #define CCI_IRQ_STATUS_0_I2C_M1_Q0_OVERFLOW	BIT(18)
@@ -82,12 +86,27 @@
 #define CCI_IRQ_STATUS_0_I2C_M0_ERROR		0x18000ee6
 #define CCI_IRQ_STATUS_0_I2C_M1_ERROR		0x60ee6000
 
+#define CCI_IRQ_MASK_1				0xc10
+#define CCI_IRQ_MASK_1_I2C_M0_RD_THRESHOLD	BIT(16)
+#define CCI_IRQ_MASK_1_I2C_M0_RD_PAUSE		BIT(17)
+#define CCI_IRQ_MASK_1_I2C_M1_RD_THRESHOLD	BIT(20)
+#define CCI_IRQ_MASK_1_I2C_M1_RD_PAUSE		BIT(21)
+#define CCI_IRQ_CLEAR_1				0xc14
+#define CCI_IRQ_STATUS_1			0xc18
+#define CCI_IRQ_STATUS_1_I2C_M0_RD_THRESHOLD	BIT(16)
+#define CCI_IRQ_STATUS_1_I2C_M0_RD_PAUSE	BIT(17)
+#define CCI_IRQ_STATUS_1_I2C_M1_RD_THRESHOLD	BIT(20)
+#define CCI_IRQ_STATUS_1_I2C_M1_RD_PAUSE	BIT(21)
+
 #define CCI_TIMEOUT	(msecs_to_jiffies(100))
 #define CCI_XFER_TIMEOUT (msecs_to_jiffies(500)) /* Sized for the worst case */
 
 #define NUM_MASTERS	2
 #define NUM_QUEUES	2
 
+/* Masters whose waiter the interrupt handler has to wake up */
+#define CCI_WAKEUP_MASTER(m)	BIT(m)
+
 #define CCI_I2C_SET_PARAM	1
 #define CCI_I2C_LOCK		6
 #define CCI_I2C_UNLOCK		7
@@ -111,6 +130,9 @@
 /* A read occupies the FIFO with one extra byte, the slave ID echo */
 #define CCI_I2C_READ_MAX_LEN(fsize) ((fsize) - 1)
 
+/* Unlimited read via threshold-irq support */
+#define CCI_I2C_READ_BURST_NOLIMIT 0
+
 enum {
 	I2C_MODE_STANDARD,
 	I2C_MODE_FAST,
@@ -148,6 +170,8 @@ struct cci_master {
 	u16 master;
 	u8 mode;
 	int status;
+	bool rd_done;
+	u32 rd_fifo_size;
 	struct completion irq_complete;
 	struct cci *cci;
 };
@@ -171,22 +195,86 @@ struct cci {
 	int nclocks;
 	struct clk *cci_clk;
 	struct cci_master master[NUM_MASTERS];
+	/*
+	 * Protects the IRQ clearing sequence, the IRQ mask read-modify-write
+	 * and the master state shared with the interrupt handler.
+	 */
+	spinlock_t irq_lock;
 };
 
+static bool cci_has_threshold_irq(const struct cci *cci)
+{
+	return cci->data->quirks.max_read_len == CCI_I2C_READ_BURST_NOLIMIT;
+}
+
+static void cci_set_rd_threshold_irq(struct cci *cci, u16 master, bool enable)
+{
+	u32 bits, val;
+
+	if (!cci_has_threshold_irq(cci))
+		return;
+
+	bits = master ? CCI_IRQ_MASK_1_I2C_M1_RD_THRESHOLD :
+			CCI_IRQ_MASK_1_I2C_M0_RD_THRESHOLD;
+
+	guard(spinlock_irqsave)(&cci->irq_lock);
+
+	val = readl(cci->base + CCI_IRQ_MASK_1);
+
+	/* Mask before clearing, so no new event gets latched after the clear */
+	if (!enable)
+		writel(val & ~bits, cci->base + CCI_IRQ_MASK_1);
+
+	/*
+	 * Drop any previous threshold event left over. The global clear
+	 * command applies to both clear registers, so zero CCI_IRQ_CLEAR_0
+	 * to make sure no CCI_IRQ_STATUS_0 event is dropped along the way.
+	 */
+	writel(0, cci->base + CCI_IRQ_CLEAR_0);
+	writel(bits, cci->base + CCI_IRQ_CLEAR_1);
+	writel(0x1, cci->base + CCI_IRQ_GLOBAL_CLEAR_CMD);
+
+	if (enable)
+		writel(val | bits, cci->base + CCI_IRQ_MASK_1);
+}
+
 static irqreturn_t cci_isr(int irq, void *dev)
 {
 	struct cci *cci = dev;
-	u32 val, reset = 0;
+	u32 wakeup = 0;
+	u32 val, val1 = 0, mask1 = 0, reset = 0;
 	int ret = IRQ_NONE;
+	unsigned int i;
+
+	guard(spinlock_irqsave)(&cci->irq_lock);
 
 	val = readl(cci->base + CCI_IRQ_STATUS_0);
 	writel(val, cci->base + CCI_IRQ_CLEAR_0);
+
+	if (cci_has_threshold_irq(cci)) {
+		val1 = readl(cci->base + CCI_IRQ_STATUS_1);
+		mask1 = readl(cci->base + CCI_IRQ_MASK_1);
+		writel(val1, cci->base + CCI_IRQ_CLEAR_1);
+
+		/* Ignore masked bits */
+		val1 &= mask1;
+
+		/* Mask the threshold IRQs until the read handler drains the FIFO */
+		mask1 &= ~(val1 & (CCI_IRQ_MASK_1_I2C_M0_RD_THRESHOLD |
+				   CCI_IRQ_MASK_1_I2C_M1_RD_THRESHOLD));
+		writel(mask1, cci->base + CCI_IRQ_MASK_1);
+	}
+
 	writel(0x1, cci->base + CCI_IRQ_GLOBAL_CLEAR_CMD);
 
 	if (val & CCI_IRQ_STATUS_0_RST_DONE_ACK) {
-		complete(&cci->master[0].irq_complete);
+		/* Ends the transfer of a master recovering from an error */
+		for (i = 0; i < NUM_MASTERS; i++)
+			if (cci->master[i].status)
+				cci->master[i].rd_done = true;
+		wakeup |= CCI_WAKEUP_MASTER(0);
 		if (cci->master[1].master)
-			complete(&cci->master[1].irq_complete);
+			wakeup |= CCI_WAKEUP_MASTER(1);
 		ret = IRQ_HANDLED;
 	}
 
@@ -194,7 +282,9 @@ static irqreturn_t cci_isr(int irq, void *dev)
 			val & CCI_IRQ_STATUS_0_I2C_M0_Q0_REPORT ||
 			val & CCI_IRQ_STATUS_0_I2C_M0_Q1_REPORT) {
 		cci->master[0].status = 0;
-		complete(&cci->master[0].irq_complete);
+		if (val & CCI_IRQ_STATUS_0_I2C_M0_RD_DONE)
+			cci->master[0].rd_done = true;
+		wakeup |= CCI_WAKEUP_MASTER(0);
 		ret = IRQ_HANDLED;
 	}
 
@@ -202,7 +292,29 @@ static irqreturn_t cci_isr(int irq, void *dev)
 			val & CCI_IRQ_STATUS_0_I2C_M1_Q0_REPORT ||
 			val & CCI_IRQ_STATUS_0_I2C_M1_Q1_REPORT) {
 		cci->master[1].status = 0;
-		complete(&cci->master[1].irq_complete);
+		if (val & CCI_IRQ_STATUS_0_I2C_M1_RD_DONE)
+			cci->master[1].rd_done = true;
+		wakeup |= CCI_WAKEUP_MASTER(1);
+		ret = IRQ_HANDLED;
+	}
+
+	if (val1 & CCI_IRQ_STATUS_1_I2C_M0_RD_THRESHOLD) {
+		wakeup |= CCI_WAKEUP_MASTER(0);
+		ret = IRQ_HANDLED;
+	}
+
+	if (val1 & CCI_IRQ_STATUS_1_I2C_M1_RD_THRESHOLD) {
+		wakeup |= CCI_WAKEUP_MASTER(1);
+		ret = IRQ_HANDLED;
+	}
+
+	if (val1 & CCI_IRQ_STATUS_1_I2C_M0_RD_PAUSE) {
+		dev_warn_ratelimited(cci->dev, "master 0 read paused (fifo full)\n");
+		ret = IRQ_HANDLED;
+	}
+
+	if (val1 & CCI_IRQ_STATUS_1_I2C_M1_RD_PAUSE) {
+		dev_warn_ratelimited(cci->dev, "master 1 read paused (fifo full)\n");
 		ret = IRQ_HANDLED;
 	}
 
@@ -234,6 +346,8 @@ static irqreturn_t cci_isr(int irq, void *dev)
 			dev_warn_ratelimited(cci->dev, "master 0 queue 1 overflow\n");
 		if (val & CCI_IRQ_STATUS_0_I2C_M0_Q1_UNDERFLOW)
 			dev_warn_ratelimited(cci->dev, "master 0 queue 1 underflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M0_RD_UNDERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 0 FIFO read underflow\n");
 
 		writel(CCI_HALT_REQ_I2C_M0_Q0Q1, cci->base + CCI_HALT_REQ);
 		ret = IRQ_HANDLED;
@@ -254,11 +368,18 @@ static irqreturn_t cci_isr(int irq, void *dev)
 			dev_warn_ratelimited(cci->dev, "master 1 queue 1 overflow\n");
 		if (val & CCI_IRQ_STATUS_0_I2C_M1_Q1_UNDERFLOW)
 			dev_warn_ratelimited(cci->dev, "master 1 queue 1 underflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M1_RD_UNDERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 1 FIFO read underflow\n");
 
 		writel(CCI_HALT_REQ_I2C_M1_Q0Q1, cci->base + CCI_HALT_REQ);
 		ret = IRQ_HANDLED;
 	}
 
+	/* Signal the waiters last, once master states have been fully updated */
+	for (i = 0; i < NUM_MASTERS; i++)
+		if (wakeup & CCI_WAKEUP_MASTER(i))
+			complete(&cci->master[i].irq_complete);
+
 	return ret;
 }
 
@@ -388,6 +509,17 @@ static int cci_init(struct cci *cci)
 
 	writel(val, cci->base + CCI_IRQ_MASK_0);
 
+	val = 0;
+
+	if (cci_has_threshold_irq(cci))
+		val |= CCI_IRQ_MASK_1_I2C_M0_RD_PAUSE | CCI_IRQ_MASK_1_I2C_M1_RD_PAUSE;
+
+	if (val) {
+		/* Serialize against the read-modify-write users of the mask */
+		scoped_guard(spinlock_irqsave, &cci->irq_lock)
+			writel(val, cci->base + CCI_IRQ_MASK_1);
+	}
+
 	for (i = 0; i < cci->num_masters; i++) {
 		int mode = cci->master[i].mode;
 		const struct hw_params *hw;
@@ -416,6 +548,21 @@ static int cci_init(struct cci *cci)
 
 		val = CCI_I2C_MISC_CTL_SCL_STRETCH_EN | hw->trdhld << 4 | hw->tsp;
 		writel(val, cci->base + CCI_I2C_Mm_MISC_CTL(i));
+
+		if (cci_has_threshold_irq(cci)) {
+			/* Hardware supporting the RD_THRESHOLD interrupt provides a minimum FIFO
+			 * depth of 64 words, with the threshold reset to the full FIFO size by
+			 * default.
+			 */
+			if (!cci->master[i].rd_fifo_size) {
+				val = readl(cci->base + CCI_I2C_Mm_RD_THRESHOLD(i));
+				cci->master[i].rd_fifo_size = max_t(u32, val, 64);
+			}
+
+			/* Configure the threshold to half the FIFO depth */
+			writel(cci->master[i].rd_fifo_size / 2,
+			       cci->base + CCI_I2C_Mm_RD_THRESHOLD(i));
+		}
 	}
 
 	return 0;
@@ -478,12 +625,30 @@ static int cci_validate_queue(struct cci *cci, u8 master, u8 queue)
 	return cci_run_queue(cci, master, queue);
 }
 
+static void cci_clear_status(struct cci *cci, u16 master)
+{
+	guard(spinlock_irqsave)(&cci->irq_lock);
+
+	cci->master[master].status = 0;
+	cci->master[master].rd_done = false;
+}
+
+/* Number of words available in the read FIFO */
+static u32 cci_rd_fifo_level(struct cci *cci, u16 master)
+{
+	return readl(cci->base + CCI_I2C_Mm_READ_BUF_LEVEL(master));
+}
+
 static int cci_i2c_read(struct cci *cci, u16 master,
 			u16 addr, u8 *buf, u16 len)
 {
-	u32 val, words_read, words_exp;
+	u32 val, words_read, words_left;
 	u8 queue = QUEUE_1;
 	int i, index = 0, ret;
+	bool done;
+
+	/* The payload is prefixed by the slave ID echo byte */
+	words_left = len / 4 + 1;
 
 	/*
 	 * Call validate queue to make sure queue is empty before starting.
@@ -499,30 +664,80 @@ static int cci_i2c_read(struct cci *cci, u16 master,
 	val = CCI_I2C_READ | len << 4;
 	writel(val, cci->base + CCI_I2C_Mm_Qn_LOAD_DATA(master, queue));
 
-	ret = cci_run_queue(cci, master, queue);
-	if (ret < 0)
-		return ret;
+	val = readl(cci->base + CCI_I2C_Mm_Qn_CUR_WORD_CNT(master, queue));
+	writel(val, cci->base + CCI_I2C_Mm_Qn_EXEC_WORD_CNT(master, queue));
 
-	words_read = readl(cci->base + CCI_I2C_Mm_READ_BUF_LEVEL(master));
-	words_exp = len / 4 + 1;
-	if (words_read != words_exp) {
-		dev_err(cci->dev, "words read = %d, words expected = %d\n",
-			words_read, words_exp);
-		return -EIO;
-	}
+	/* Clear the state left by the queue validation before arming the read */
+	cci_clear_status(cci, master);
+	reinit_completion(&cci->master[master].irq_complete);
+
+	cci_set_rd_threshold_irq(cci, master, true);
 
-	/* The first byte of the read is the slave ID echo, not payload */
-	val = readl_relaxed(cci->base + CCI_I2C_Mm_READ_DATA(master));
-	for (i = 1; i < 4 && index < len; i++)
-		buf[index++] = (val >> (i * 8)) & 0xff;
+	val = BIT(master * 2 + queue);
+	writel(val, cci->base + CCI_QUEUE_START);
 
-	while (--words_read) {
-		val = readl_relaxed(cci->base + CCI_I2C_Mm_READ_DATA(master));
-		for (i = 0; i < 4 && index < len; i++)
-			buf[index++] = (val >> (i * 8)) & 0xff;
+	/*
+	 * Hardware supporting RD_THRESHOLD can handle reads larger than the FIFO size.
+	 * The FIFO is drained each time an RD_THRESHOLD interrupt is received, until
+	 * the final RD_DONE interrupt completes the transfer.
+	 * On hardware lacking RD_THRESHOLD support, reads are limited to the FIFO
+	 * size and only one completion (RD_DONE interrupt) is expected.
+	 */
+	do {
+		/*
+		 * Don't wait if the FIFO already has data to pick up. Once the
+		 * expected payload has been drained, or on error, wait for the
+		 * terminal event anyway, so the transfer is never left in flight.
+		 */
+		if (!ret && words_left && cci_rd_fifo_level(cci, master))
+			complete(&cci->master[master].irq_complete);
+
+		if (!wait_for_completion_timeout(&cci->master[master].irq_complete,
+						 CCI_XFER_TIMEOUT)) {
+			dev_err(cci->dev, "master %d queue %d read timeout\n",
+				master, queue);
+			cci_reset(cci);
+			ret = -ETIMEDOUT;
+			goto out;
+		}
+
+		scoped_guard(spinlock_irqsave, &cci->irq_lock) {
+			ret = cci->master[master].status;
+			done = cci->master[master].rd_done;
+		}
+
+		/* Leave the FIFO alone, the recovery flushes it */
+		if (ret)
+			continue;
+
+		/* Ensure read-done is retrieved before we read the FIFO.*/
+		rmb();
+
+		words_read = cci_rd_fifo_level(cci, master);
+		words_read = min(words_read, words_left);
+		words_left -= words_read;
+
+		while (words_read--) {
+			val = readl_relaxed(cci->base + CCI_I2C_Mm_READ_DATA(master));
+			/* The first byte of the read is the slave ID echo, not payload */
+			for (i = (index == 0) ? 1 : 0; i < 4 && index < len; i++)
+				buf[index++] = (val >> (i * 8)) & 0xff;
+		}
+
+		if (!done && words_left)
+			cci_set_rd_threshold_irq(cci, master, true);
+	} while (!done);
+
+	if (!ret && index != len) {
+		dev_err(cci->dev, "bytes read = %d, bytes expected = %d\n",
+			index, len);
+		ret = -EIO;
 	}
 
-	return 0;
+out:
+	cci_set_rd_threshold_irq(cci, master, false);
+
+	return ret;
 }
 
 static void cci_i2c_load_write(void __iomem *loadq, u8 *buf, u16 len, bool burst)
@@ -760,7 +975,7 @@ static const struct cci_data cci_hw_catalog[] = {
 		.queue_size = { 128, 32 },
 		.quirks = {
 			.max_write_len = CCI_I2C_BURST_MAX_LEN(128),
-			.max_read_len = CCI_I2C_READ_MAX_LEN(256),
+			.max_read_len = CCI_I2C_READ_BURST_NOLIMIT,
 		},
 	},
 	{
@@ -769,7 +984,7 @@ static const struct cci_data cci_hw_catalog[] = {
 		.queue_size = { 1024, 32 },
 		.quirks = {
 			.max_write_len = CCI_I2C_BURST_MAX_LEN(1024),
-			.max_read_len = CCI_I2C_READ_MAX_LEN(256),
+			.max_read_len = CCI_I2C_READ_BURST_NOLIMIT,
 		},
 	},
 };
@@ -815,6 +1030,8 @@ static int cci_probe(struct platform_device *pdev)
 	cci->dev = dev;
 	platform_set_drvdata(pdev, cci);
 
+	spin_lock_init(&cci->irq_lock);
+
 	for_each_available_child_of_node_scoped(dev->of_node, child) {
 		struct cci_master *master;
 		u32 idx;

-- 
2.34.1

