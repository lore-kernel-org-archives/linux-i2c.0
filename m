Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035046;
	b=PpU/kwseT1+lZ28+QkNKIpYaB4o5NypE86Scd3UP2+2RLO3HNG6bfBv940pbsif91fRL
	 xX+t83akpwZkf2Vbg3HjHqzN8bSpkqvwakLzuyX458X9qTWNlF7c3RWdJyUlxiiTkr5Jn
	 6F9nAggj0fdY+stehLXKICC/dhhqOfhPw9p7UdvNPq3ap1dSkgBz1XfY5bkRk+OG181Ca
	 H5Mm3xyshcsIUpY75I6EOhPEWkauNMy7pIZDtG7fVtaPML38my3906w/wqk3lNT+qTKAx
	 quzKkcI6qNbfEsEdIVEl25Kqbn7FNoVexrGKp99rTZWAXjbvHNonCTnbxQauAaE964Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035046;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Ri44HsBDOmM5Z59jHo/rDzgWKrWO8jnQUD8ymkDJO/o=;
	b=cHwypXjjaGtfFcXDsVjX0SsqYXYIdyNqcOnp303sMpedwNlN2IBYFABorXziRZjKDOqX
	 Xg2xW6XSnz9PYWquZ342/rXeVO0tzJmA8vnipUh6BT3qQSjsYFIAqbSsh/k+9+TF92C9q
	 0uI2oslFbWv9IA+PmRTy9ec4WhvmIdutzbESl9AwVtlySIYkwPjgv962G3Kxp/IpqvXFR
	 EpqVl3ulqBIPp70HDbrfgN0Ippv6CuugvaCXGKjLvbIwTuaPQPfu41vP0FvD251yvKWiq
	 fqfmf/EBDAhJoS4O3A0649qVllCn0IRFXoh6Q5DWzDxGKkNIb0omIqtr/AQNvszqsMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OU8U2lvm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YrkTVDAz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98037606A332
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 10:37:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98037606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OU8U2lvm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YrkTVDAz
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUAHrZF1969775
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 10:37:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ri44HsBDOmM5Z59jHo/rDzgWKrWO8jnQUD8ymkDJO/o=; b=OU8U2lvmEPiAFRY3
	fCqbMRXD5RwSR0Wf3nHXUg7XtVb4DN24aR3wQ2B5DebvXJihtAGYbpPSt2XWRmSG
	rt+dqZh+BoOUpDnSwWEt62+XyZQdZ5XBYvQhBbNDJfC0eeW5kFgpE0PkLyAUAdXk
	hjpV29OOW9XYlVDo+dY74V64eO+r1V8DeQVFjy6Y8tNLpvZiCzVMmH6ZfQZIhgel
	O9Cg4mAvLHT9nGKFiqIoIJls5wyVAT6fx/pE81DvwlX2oif5Xus2y011Oev2y5To
	B981pw+SR4+KyuKSmnO8238gKIOdXhHV/CUVP89maw/LrEQ73BERX11M2q2ul1mF
	QJJrYw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793g297-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 10:37:24 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a1db3cd3cso441835685a.0
        for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 02:37:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796035044; x=1796639844; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ri44HsBDOmM5Z59jHo/rDzgWKrWO8jnQUD8ymkDJO/o=;
        b=YrkTVDAzapoOdabYGuXyr58LmN7lpol+sZe78jHLTzeXKQ0fbUyc8KTv4v+ta4tBUr
         g2WgO7ciJtItcvmWPDme96g8V96oygvM8KbMopcqFnBMSr+fl7wpx+S1cXyxWo5Ld9D8
         EvAJH4Btu7XF5nGe6RgO7/XoMsC1G8QTO5wCYZx7vN9M9rtK15ObyrOHaTkyzPylEGe2
         Bx/7dnI6AtZ3tH3ba6qvPxRu5uIKgRDelruOCyAM5Spms03eK+EHYD5mTpzQa9qR78yP
         ntr/yMJo8zX8tZ7HuEqDyerMpeR7PBXOrwSPT4RZK17tRmc5KImevhRVtcmuHyayZysu
         720w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035044; x=1796639844;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ri44HsBDOmM5Z59jHo/rDzgWKrWO8jnQUD8ymkDJO/o=;
        b=sLn2KOw4MDcfPZkT5cGoKdViVF/E94GHWmVd8PdiEJBYNiLJ2sYvM8akd/YCfQapwy
         rUEs5lR50VGRhVbbH6216YrP1L7hmPtAsi0C4KP+7oe4bO2I7SBmQVW79HhX1Prpl/bb
         2cFTfruquLVv1J5DZG0rK098gFVYjWDRnSqlopg/1R5mcJV7pnyyFjxQvINU8zx9wWgI
         XeuMmCvfpCfa4fjcSSTB3TYM35wDuLl8frlr7Zkbcoz2q2LuVBl68ugYHO8mt2CJVvs4
         2yq1qe7ApplgoMWnFs1HDMSN/DNU0kL1TJ+oXEp/HDsJWrv2s6xjufDJldIbDpLMeEp2
         bCCw==
X-Gm-Message-State: APuU4Z+KhjzC++1tTmLiqspZmXgyd7O0+ubjFgjS4Uq5tezXDkz9B8ge
	979QIQexuo3SnXddrfpLe22mZIuD+ETHFjKvMxbVpqnmUChSpWAivo5BNoy1ABnE3os8ayRYxN8
	9D63/wbwR05VXfwOSlOxKQZgdMa6awMBXPmg3SMvn7wEn6+C6wSSguRjKb1n5zdA=
X-Gm-Gg: AZFdTZd1E3oOL0Bn/9R1PNOVw1ZLOYUM3j00D3t5Hmevz1BqSqUmtwhO38lx8m2ZqFh
	l91FhrPTIMYicEMkl1DxAKMim4RR+OfybwILQs8OmDv6SNg0nqURjAUBC2kh0awUzdsL1iY6BFg
	E4haw9091tfUIOQlaFqlT/gvb9OyZMh6hfm5r6G1FNIXjSmjiJSHHcNWDQy2wyOdG000xG5OyVR
	FbkDqKMEmnnPjPMREo2Zy/ThAozZ6wcc5HCs7GDRXDy+6OqG5ehO3Q2XVSmcVrywwbaWCpdKO+D
	FNmxTrWyBX1VIv/YGuRYe8hRUhzrpDRsdPIoQqMmlfCUKMDyS2GXmEaHFiv59t4MqAkSn5dbtlk
	vqmMuIJXOZ6eyA2vsaQo5RDAWA/GnzV36V4ZtaNH6G1rKoO6glMpBcBt+h14iMaxn1NU/JBncM/
	QYvH0ATzd9F0Jx98pCdjWYvIDt7TViwElAWPheDoAy1TmuQU8b6ZIey7Ra65nEgrKH5hEh/uJI7
	iQW7w0+gE39tb9dJAu/B9xg+sm4
X-Received: by 2002:a05:620a:4608:b0:949:710e:2cdb with SMTP id af79cd13be357-949bab27025mr6182634885a.69.1796035043655;
        Mon, 30 Nov 2026 02:37:23 -0800 (PST)
X-Received: by 2002:a05:620a:4608:b0:949:710e:2cdb with SMTP id af79cd13be357-949bab27025mr6182632685a.69.1796035043129;
        Mon, 30 Nov 2026 02:37:23 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:6046:9c83:ea4b:ae9c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbab390cf5sm486441005e9.7.2026.11.30.02.37.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:37:22 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 11:37:02 +0100
Subject: [PATCH v5 6/7] i2c: qcom-cci: Add burst read support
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
Message-Id: <20261130-cci-imp-v5-6-d2ac891f2bc6@oss.qualcomm.com>
References: <20261130-cci-imp-v5-0-d2ac891f2bc6@oss.qualcomm.com>
In-Reply-To: <20261130-cci-imp-v5-0-d2ac891f2bc6@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfXz4bFM6GbBXGA
 KFtBH0i62gBtgxDy7PPX62haUtlaAcworJ/uZtr7wJUHJUlaG8QGZrSacxRZiMHJ+T/C3wK8F1O
 7baYPgJX8f9UHkxNL5758LivSZPDPjE=
X-Proofpoint-ORIG-GUID: sBpqIWA2RqksBJmM1tSev499NY_Tbgr4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfXyytF1ioTKboY
 yiDJ4lbIAewLj263nR9Agy63L3PefSkzaQGxWm/EUJyEcs05xupZX/04oul02kkNij2VyvSA5Q5
 4RFALSaq7WYIrq+VNvYwgluSPqMO3q5rpVhqFz/ftIxy9jUlavnb27hWo3kNgZeqh0NkY/XneOp
 +4BKWQMBv4d7uAtZhmO6EcTFQ/GSXujupd1SL+XoMZz7W1BMfVNirNx91b+8vm+8kuETybiax8f
 nwiiqA01J416PunngwNGsS46DPl1SHfVqjdtNT7XgJKmHOFuldB6g0R/HCOIFNbwUP2WmYFIySP
 7PWe93FcV/curKza5qnvgQoo5lfimExW5QL/X5SSnfOgF6qX50ZPSCW4V8zbUM/SIeF29F7ML37
 +UuU6O3n1G/cSqDNUStaOGftdW44F3pUNTbzzxQWMBXrvNb620CdRHfIotoB2uFpZYb2/kpfi1y
 zeSZ6ggmx7/dtPI5dlQ==
X-Proofpoint-GUID: sBpqIWA2RqksBJmM1tSev499NY_Tbgr4
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0d51e4 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=3fwRDho2YeW0BLnD1XUA:9 a=k_ovVsrwtlgIBYt1:21 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300042

CCI_I2C_READ transfers are currently limited by max_read_len to the
amount of data that fits in the read FIFO, as the driver only drains
the FIFO once after receiving RD_DONE. On current hardware this limits
reads to at most 254 bytes.

CCI v1.7 and later support reads larger than the FIFO depth by
generating RD_THRESHOLD interrupts as the FIFO fills, allowing software
to drain data while the transfer is still in progress. When the FIFO
becomes full, the hardware can also apply backpressure by stretching
SCL and reports this condition through RD_PAUSE_IRQ.

Program CCI_I2C_Mm_RD_THRESHOLD to half the FIFO depth on hardware that
supports RD_THRESHOLD and update the read path to drain the FIFO on
each threshold interrupt until the final RD_DONE event is received.

Older hardware revisions do not support RD_THRESHOLD, keep their read
size limited to the FIFO depth and continue relying solely on RD_DONE
for completion.

Also emit a warning when RD_PAUSE_IRQ is observed, as FIFO backpressure
is unexpected under normal conditions and may indicate that software is
not draining the FIFO quickly enough.

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 236 +++++++++++++++++++++++++++++++++-----
 1 file changed, 209 insertions(+), 27 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 1bbaf628bea97273a97c263f67ead3ffc86f6148..613156644fa3cf7fe1c8a7f75a5267864fba196a 100644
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
@@ -82,6 +86,18 @@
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
 
@@ -111,6 +127,9 @@
 /* The first and last bytes are reserved - not payload */
 #define CCI_I2C_READ_MAX_LEN(fsize) ((fsize) - 2)
 
+/* Unlimited read via threshold-irq support */
+#define CCI_I2C_READ_BURST_NOLIMIT 0
+
 enum {
 	I2C_MODE_STANDARD,
 	I2C_MODE_FAST,
@@ -148,6 +167,9 @@ struct cci_master {
 	u16 master;
 	u8 mode;
 	int status;
+	bool rd_done;
+	bool rst_done;
+	u32 rd_fifo_size;
 	struct completion irq_complete;
 	struct cci *cci;
 };
@@ -171,22 +193,74 @@ struct cci {
 	int nclocks;
 	struct clk *cci_clk;
 	struct cci_master master[NUM_MASTERS];
+	/* Protects IRQ clearing sequence and IRQ mask read-modify-write. */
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
+	/* Drop any previous threshold event left over */
+	writel(bits, cci->base + CCI_IRQ_CLEAR_1);
+	writel(0x1, cci->base + CCI_IRQ_GLOBAL_CLEAR_CMD);
+
+	val = readl(cci->base + CCI_IRQ_MASK_1);
+	if (enable)
+		val |= bits;
+	else
+		val &= ~bits;
+
+	writel(val, cci->base + CCI_IRQ_MASK_1);
+}
+
 static irqreturn_t cci_isr(int irq, void *dev)
 {
 	struct cci *cci = dev;
-	u32 val, reset = 0;
+	u32 val, val1 = 0, mask1 = 0, reset = 0;
 	int ret = IRQ_NONE;
 
-	val = readl(cci->base + CCI_IRQ_STATUS_0);
-	writel(val, cci->base + CCI_IRQ_CLEAR_0);
-	writel(0x1, cci->base + CCI_IRQ_GLOBAL_CLEAR_CMD);
+	scoped_guard(spinlock_irqsave, &cci->irq_lock) {
+		val = readl(cci->base + CCI_IRQ_STATUS_0);
+		writel(val, cci->base + CCI_IRQ_CLEAR_0);
+
+		if (cci_has_threshold_irq(cci)) {
+			val1 = readl(cci->base + CCI_IRQ_STATUS_1);
+			mask1 = readl(cci->base + CCI_IRQ_MASK_1);
+			writel(val1, cci->base + CCI_IRQ_CLEAR_1);
+
+			/* Ignore masked bits */
+			val1 &= mask1;
+
+			/* Mask the threshold IRQs until the read handler drains the FIFO */
+			mask1 &= ~(val1 & (CCI_IRQ_MASK_1_I2C_M0_RD_THRESHOLD |
+					   CCI_IRQ_MASK_1_I2C_M1_RD_THRESHOLD));
+			writel(mask1, cci->base + CCI_IRQ_MASK_1);
+		}
+
+		writel(0x1, cci->base + CCI_IRQ_GLOBAL_CLEAR_CMD);
+	}
 
 	if (val & CCI_IRQ_STATUS_0_RST_DONE_ACK) {
+		cci->master[0].rst_done = true;
 		complete(&cci->master[0].irq_complete);
-		if (cci->master[1].master)
+		if (cci->master[1].master) {
+			cci->master[1].rst_done = true;
 			complete(&cci->master[1].irq_complete);
+		}
 		ret = IRQ_HANDLED;
 	}
 
@@ -194,6 +268,7 @@ static irqreturn_t cci_isr(int irq, void *dev)
 			val & CCI_IRQ_STATUS_0_I2C_M0_Q0_REPORT ||
 			val & CCI_IRQ_STATUS_0_I2C_M0_Q1_REPORT) {
 		cci->master[0].status = 0;
+		cci->master[0].rd_done = val & CCI_IRQ_STATUS_0_I2C_M0_RD_DONE;
 		complete(&cci->master[0].irq_complete);
 		ret = IRQ_HANDLED;
 	}
@@ -202,10 +277,31 @@ static irqreturn_t cci_isr(int irq, void *dev)
 			val & CCI_IRQ_STATUS_0_I2C_M1_Q0_REPORT ||
 			val & CCI_IRQ_STATUS_0_I2C_M1_Q1_REPORT) {
 		cci->master[1].status = 0;
+		cci->master[1].rd_done = val & CCI_IRQ_STATUS_0_I2C_M1_RD_DONE;
 		complete(&cci->master[1].irq_complete);
 		ret = IRQ_HANDLED;
 	}
 
+	if (val1 & CCI_IRQ_STATUS_1_I2C_M0_RD_THRESHOLD) {
+		complete(&cci->master[0].irq_complete);
+		ret = IRQ_HANDLED;
+	}
+
+	if (val1 & CCI_IRQ_STATUS_1_I2C_M1_RD_THRESHOLD) {
+		complete(&cci->master[1].irq_complete);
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
+		ret = IRQ_HANDLED;
+	}
+
 	if (unlikely(val & CCI_IRQ_STATUS_0_I2C_M0_Q0Q1_HALT_ACK)) {
 		reset |= CCI_RESET_CMD_M0_MASK;
 		ret = IRQ_HANDLED;
@@ -234,6 +330,8 @@ static irqreturn_t cci_isr(int irq, void *dev)
 			dev_warn_ratelimited(cci->dev, "master 0 queue 1 overflow\n");
 		if (val & CCI_IRQ_STATUS_0_I2C_M0_Q1_UNDERFLOW)
 			dev_warn_ratelimited(cci->dev, "master 0 queue 1 underflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M0_RD_UNDERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 0 FIFO read underflow\n");
 
 		writel(CCI_HALT_REQ_I2C_M0_Q0Q1, cci->base + CCI_HALT_REQ);
 		ret = IRQ_HANDLED;
@@ -254,6 +352,8 @@ static irqreturn_t cci_isr(int irq, void *dev)
 			dev_warn_ratelimited(cci->dev, "master 1 queue 1 overflow\n");
 		if (val & CCI_IRQ_STATUS_0_I2C_M1_Q1_UNDERFLOW)
 			dev_warn_ratelimited(cci->dev, "master 1 queue 1 underflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M1_RD_UNDERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 1 FIFO read underflow\n");
 
 		writel(CCI_HALT_REQ_I2C_M1_Q0Q1, cci->base + CCI_HALT_REQ);
 		ret = IRQ_HANDLED;
@@ -388,6 +488,14 @@ static int cci_init(struct cci *cci)
 
 	writel(val, cci->base + CCI_IRQ_MASK_0);
 
+	val = 0;
+
+	if (cci_has_threshold_irq(cci))
+		val |= CCI_IRQ_MASK_1_I2C_M0_RD_PAUSE | CCI_IRQ_MASK_1_I2C_M1_RD_PAUSE;
+
+	if (val)
+		writel(val, cci->base + CCI_IRQ_MASK_1);
+
 	for (i = 0; i < cci->num_masters; i++) {
 		int mode = cci->master[i].mode;
 		const struct hw_params *hw;
@@ -416,6 +524,21 @@ static int cci_init(struct cci *cci)
 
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
@@ -478,12 +601,25 @@ static int cci_validate_queue(struct cci *cci, u8 master, u8 queue)
 	return cci_run_queue(cci, master, queue);
 }
 
+static void cci_clear_status(struct cci *cci, u16 master)
+{
+	cci->master[master].status = 0;
+	cci->master[master].rd_done = false;
+	cci->master[master].rst_done = false;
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
+
+	cci_clear_status(cci, master);
 
 	/*
 	 * Call validate queue to make sure queue is empty before starting.
@@ -499,30 +635,74 @@ static int cci_i2c_read(struct cci *cci, u16 master,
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
+	reinit_completion(&cci->master[master].irq_complete);
+
+	cci_set_rd_threshold_irq(cci, master, true);
+
+	val = BIT(master * 2 + queue);
+	writel(val, cci->base + CCI_QUEUE_START);
+
+	/*
+	 * Hardware supporting RD_THRESHOLD can handle reads larger than the FIFO size.
+	 * The FIFO is drained each time an RD_THRESHOLD interrupt is received, until
+	 * the final RD_DONE interrupt completes the transfer.
+	 * On hardware lacking RD_THRESHOLD support, reads are limited to the FIFO
+	 * size and only one completion (RD_DONE interrupt) is expected.
+	 */
+	do {
+		/* Only wait when the FIFO has nothing to pick up */
+		if (!readl(cci->base + CCI_I2C_Mm_READ_BUF_LEVEL(master)) &&
+		    !wait_for_completion_timeout(&cci->master[master].irq_complete,
+						 CCI_XFER_TIMEOUT)) {
+			dev_err(cci->dev, "master %d queue %d read timeout\n",
+				master, queue);
+			cci_reset(cci);
+			ret = -ETIMEDOUT;
+			goto out;
+		}
 
-	/* The first byte of the read is the slave ID echo, not payload */
-	val = readl_relaxed(cci->base + CCI_I2C_Mm_READ_DATA(master));
-	for (i = 1; i < 4 && index < len; i++)
-		buf[index++] = (val >> (i * 8)) & 0xff;
+		ret = cci->master[master].status;
+		if (ret) {
+			/* A reset is expected on error */
+			if (!cci->master[master].rst_done &&
+			    !wait_for_completion_timeout(&cci->master[master].irq_complete,
+							 CCI_TIMEOUT))
+				cci_reset(cci);
+
+			goto out;
+		}
 
-	while (--words_read) {
-		val = readl_relaxed(cci->base + CCI_I2C_Mm_READ_DATA(master));
-		for (i = 0; i < 4 && index < len; i++)
-			buf[index++] = (val >> (i * 8)) & 0xff;
+		done = cci->master[master].rd_done;
+
+		words_read = readl(cci->base + CCI_I2C_Mm_READ_BUF_LEVEL(master));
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
+		if (!done)
+			cci_set_rd_threshold_irq(cci, master, true);
+	} while (!done && words_left);
+
+	ret = 0;
+	if (index != len) {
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
@@ -760,7 +940,7 @@ static const struct cci_data cci_hw_catalog[] = {
 		.queue_size = { 128, 32 },
 		.quirks = {
 			.max_write_len = CCI_I2C_BURST_MAX_LEN(128),
-			.max_read_len = CCI_I2C_READ_MAX_LEN(256),
+			.max_read_len = CCI_I2C_READ_BURST_NOLIMIT,
 		},
 	},
 	{
@@ -769,7 +949,7 @@ static const struct cci_data cci_hw_catalog[] = {
 		.queue_size = { 1024, 32 },
 		.quirks = {
 			.max_write_len = CCI_I2C_BURST_MAX_LEN(1024),
-			.max_read_len = CCI_I2C_READ_MAX_LEN(256),
+			.max_read_len = CCI_I2C_READ_BURST_NOLIMIT,
 		},
 	},
 };
@@ -815,6 +995,8 @@ static int cci_probe(struct platform_device *pdev)
 	cci->dev = dev;
 	platform_set_drvdata(pdev, cci);
 
+	spin_lock_init(&cci->irq_lock);
+
 	for_each_available_child_of_node_scoped(dev->of_node, child) {
 		struct cci_master *master;
 		u32 idx;

-- 
2.34.1

