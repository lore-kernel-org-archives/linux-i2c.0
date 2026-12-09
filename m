Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828009;
	b=fdD4ZVB3ocNXUyKmsqgR2fpHPkTh0p55GKBoc8GLNH4cPf2p5rlsNrN39MlGGN9f8eoT
	 JuMnKqjiXuJ+pwu0G42Vel5E1HBAjNjK50y6RJYq0iQSBohmsDZmTk+LXGKR+n6i2gaC6
	 fC2R0/fX5ED0ljDVHF647CLM50ZYcu7m7VoAQ9yobkSv/Wmo1THO0pPuvpRRVZ8uQ8oFH
	 aqxdOIhdpsZ9mVeEuTgP5/kVjnkZFLAUAwtrAXRXbiAz+l/tLpmaqZHm6wlQWnNHDX+kY
	 cicidZSKM9xSUQdgZU67lS/zoXcxZU98ZaBjTnEIwYYHBfcwfIwKP+n5c2+h2wpLD4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828009;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nFEtk9zpXAoLov8Ao0+2z1sIePNryUcXJ4NBEPPld3o=;
	b=K+rgSL/KiTDeD4enpWwdjJ6+ruw5L1PdhGDAByCEDyCeln5sxgGM/+SaAMOOqXgLzyPK
	 qPb2YcAHNsz9ewgsOIvqvL8g4wMGdZvslbHDdP+1mo4v9+clb1kxC43zSSyj4g1DEsY5M
	 s1UKGNaXanJCzSlT2f3/C6n+FFk71uRKnxBHnhupa15Ou0da1fjkVyUMM5qUNT573x8H3
	 nEB2aCC4kiW9c6F5qQyWT7iT7h+TIwjTVzqvdTEP6W7yg+RcB4z9EANihfjDPv2s/U/7U
	 HWAnBvb97GBHMs+DZn+rwK+BS040twulE3CDxnKN93FJkFD4xQfgfN9zPtAaL5aJ09w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FGscfWiL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AVkfk0Rx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40BBF606A6BC
	for <linux-i2c@vger.kernel.org>; Wed,  9 Dec 2026 14:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40BBF606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FGscfWiL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AVkfk0Rx
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASRZY3665740
	for <linux-i2c@vger.kernel.org>; Wed, 9 Dec 2026 14:53:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nFEtk9zpXAoLov8Ao0+2z1sIePNryUcXJ4NBEPPld3o=; b=FGscfWiLG2vrJfJH
	Nemnm4iJwdASKA+FF/gm2eDufWM6musXbdf12Je4SL5SqDAg+JwAM4ZMfQNsBIfT
	NZ4L9ffzcBYbfY18bY4GwNOQw3TB2TFr47UhUCU4bZoTBDdDXB0T+XLOCCWn+4BZ
	Yh+XDhQp0966GqC1kJnFYoW/M3mPffjH2youX1K/59JahvCvd2Mp8YxEacgnSRO1
	A8zkzMe9SEbLhnAtI12FPDrkV3YpM17POqE/vnE0GG8mhe327kX1W4guSBihVm1H
	dbvYWhNFKaF4KLpoBvT4jDqtZUSo0uqPKK1qLrXw8K1J28cWcfzOCPIvxjDekIYG
	O8CYyg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9ab565-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Wed, 09 Dec 2026 14:53:28 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55c5caceee8so16430831cf.1
        for <linux-i2c@vger.kernel.org>; Wed, 09 Dec 2026 06:53:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828008; x=1797432808; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nFEtk9zpXAoLov8Ao0+2z1sIePNryUcXJ4NBEPPld3o=;
        b=AVkfk0RxppiNUww8JFb2lELJcqRUP3BZoSpqBiSkWthLDFFxZYHUSiOrXvxOGrBfxi
         3SeGhPwSocI0zlv+SaKmkoQS9j2khfDT7tPOjlWPMjevs22x8MMJ1XWTHxbKdQ4m4O3i
         Dk3Hvfn80avNl6tSua1dBzsvH7JoHymhZt+hpwSBDP7neDNKjTd+d7t1i6pgFOej8dzt
         ISY4l2Hw7+Yymlpb6ypi+YJ5RNszBcnY+wwN9kVpLtVqmU2umbWTcWxCfcqs+sedmml8
         AtfWFFwVRKFUx8bojqUzGr14BWCTATZ4BPel74cH/7mwmghr916PYgcf+uiPI/OnA6Tj
         EiHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828008; x=1797432808;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nFEtk9zpXAoLov8Ao0+2z1sIePNryUcXJ4NBEPPld3o=;
        b=z2PJpHplak73MDFBxeqEwrGxS2XQtt0/rRbqZ/uUnZlaorGFSf2w+HeIBIzXnr71Cv
         l+IaI5TeOQwz8qsD/WQYNIq59FcjemHntzEPSZD8SjTsSDFU4qh4QtBB75bHt1GCGtbp
         WYXkHHvV8PtxGFIpd812u/4JPOB7/sIRzIyK/yJ29QF/jDhobD5Zqrw4/GXDDhWYkh3L
         xKEv20skHhgcufHoaRaguwoisDpEvLrkwhskivtkq+N4eeAHLzTvnKQuhTy1DTNDSSML
         +Uki4gZWuGrLoEE88EHSNXMKpmOiZTWsZ47jU8DGKfJ5tVvjk7zH3Bse+j+BSBf4kxBK
         YkGQ==
X-Gm-Message-State: AB4q+uHnVtvzzN2dZN+ooXJ+38ZmbhVLnex64gXUHFwIQn3j2P3HAoVU
	TdRrE/eN7YwXV3nlq3hKvmUnXQk/6P+lbEHIe5aP1VEjNkC3ER7IJ3AYr1fM4rxSlQqa0J4u9Nh
	2yJwuzugFBDOwJUOtDIAj0bCJqvjq4X6y6cg4iDuZzwwrU6Jn2hZIOZ3SvCMlH0t/ZFRf3jf+jQ
	==
X-Gm-Gg: AZFdTZccMkKsg3ofppWugTwEmyJHiPWFxO4Xemaz8mAdxzthDXq2UCX5eE3IxIi790Y
	3vhj2tJXJfdcHJ1Q1skCQogaynp4cMbnwPQ6CT/7pMU+etw8lFPw9MnGF/LgWvvUAhokYD1wrRK
	iRmq2N6ydstr3U66WE6B5P1vJYS5HO9ZyYTadU4q2l1Mt5oG2MCZM1OSc0Vv+GoIJ17ClUn4ko7
	vQPXZjjoYZmJaJMj9PnSBG2SSh4ZyMivgl15jWbvFaPycUgI8myLC585M20HsqOs9kjytGXaLIL
	cFI5u1OQHVzirBipfVRRr4KeBwBwQ67syM//6cWogFKOAuit7eowaO59yKX8m/qE8IOJOdFfnfH
	wkNofZxtSD/jLhmt1zvmbBMkTQGDgq8LfuAe1WSdOP5FRWEyVjsFWakL/sNOqYcLlQ/Ibs0/TlV
	ljCeHWlKFo06WWTSwuyhAR1plv7R0OBck2lP+VU4acJ4AAFkJrm7YHJ7vfnWGCxghR0QQho2nU6
	UwXPzdOX1vm43fwkgUQhymOrxEM
X-Received: by 2002:a05:622a:598f:b0:533:8c7e:c6ec with SMTP id d75a77b69052e-55e7da59fb2mr39360531cf.36.1796828007524;
        Wed, 09 Dec 2026 06:53:27 -0800 (PST)
X-Received: by 2002:a05:622a:598f:b0:533:8c7e:c6ec with SMTP id d75a77b69052e-55e7da59fb2mr39359811cf.36.1796828006783;
        Wed, 09 Dec 2026 06:53:26 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:34e1:94a5:f7e3:6faa])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d10704sm39616375e9.15.2026.12.09.06.53.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:53:25 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 15:53:19 +0100
Subject: [PATCH v8 5/8] i2c: qcom-cci: Add burst write support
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
Message-Id: <20261209-cci-imp-v8-5-4f8457a4e6d3@oss.qualcomm.com>
References: <20261209-cci-imp-v8-0-4f8457a4e6d3@oss.qualcomm.com>
In-Reply-To: <20261209-cci-imp-v8-0-4f8457a4e6d3@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b196b68 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=Yp3SuMTfTe4RQKdpiVsA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: Br2d5la9AWnlqBZHkMkLgwbOVJOGwyXF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX983YhczAP10o
 1qYH6OxX8iT3ZqSU0VnyMAz0COcA5BgCrXHY+hHq1u8tB8Xp/yYOlT+U4RDK61VDFy0Z8DR8ui7
 Q6RiuNoQqrAGaB9Fy1OsmGJczM4APUxlaT2QnBdDBckHnHPmw5prhC5u8HSuDbeBsC7h2f3a35X
 3zQ6dD/UNLkovflVBZ7Bfst3Grb/U9ZV6eq/DklytmLcH8+Je8oZKLlMqm4tpdFc7PSvVU3xiBy
 cYlL0q2SdoSUksPLSAnrnFieX5prvJt+U1RpGJsq3xoz6H86TNr+Dd96FrSTdmyOIF9cnckBAzm
 pxuQkPf1It6OgVfwOpY0HMy+vIxZ1SF8vLR1dRVuj+BZD51BgIR+g42F1GzjdG9E1oMMl7pqjXW
 arr2HVwMsO22NyZ9/NEC5GliF0VgQiXLTx+uUEo2bogw97qFraNH5F3LvH/t+ivCEKDBpAJhBAY
 dV7JirtdYmxGHJipQzw==
X-Proofpoint-GUID: Br2d5la9AWnlqBZHkMkLgwbOVJOGwyXF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfXzrRsR/cSrZJj
 TFmXGTQAWvzS3NS7LgQfH5HfAM6tErjp/u6IyWuxBVq2wkeDjrFV2CMG34f1wUlEjxhhJHbl0+1
 Gl8ugQNbpt8zIH0DnwAhLQ3R488iixo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090056

A single CCI_I2C_WRITE command can only carry up to 11 bytes,
so every i2c write was capped at that size via i2c max_write
quirk.

CCI v1.2 introduces burst mode support, where consecutive
write commands (marked as burst) run back-to-back as a single
transfer.

Use this in cci_i2c_write() to allow longer writes across the
whole queue instead of a single command's payload, and raise
max_write_len accordingly for every CCI revision that supports
burst mode.

unlock/lock commands are required to ensure the commands for
a given transfer are executed atomically.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 43 +++++++++++++++++++++++++++++++--------
 1 file changed, 34 insertions(+), 9 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 46eed2d85f1b3e73a5e07a872dd7de9c6c239136..188847b853c42674c662f07b3822ae7fb2781cfb 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -83,18 +83,30 @@
 #define CCI_IRQ_STATUS_0_I2C_M1_ERROR		0x60ee6000
 
 #define CCI_TIMEOUT	(msecs_to_jiffies(100))
+#define CCI_XFER_TIMEOUT (msecs_to_jiffies(500)) /* Sized for the worst case */
+
 #define NUM_MASTERS	2
 #define NUM_QUEUES	2
 
 #define CCI_I2C_SET_PARAM	1
+#define CCI_I2C_LOCK		6
+#define CCI_I2C_UNLOCK		7
 #define CCI_I2C_REPORT		8
 #define CCI_I2C_WRITE		9
 #define CCI_I2C_READ		10
 
+#define CCI_I2C_REPORT_IRQ_EN	BIT(8)
+
 #define CCI_I2C_WRITE_WC	3
+#define CCI_I2C_WRITE_MAX_LEN	(CCI_I2C_WRITE_WC * sizeof(u32) - 1)
 #define CCI_I2C_WRITE_NWORDS(len) DIV_ROUND_UP((len) + 1, sizeof(u32))
+#define CCI_I2C_WRITE_BURST	0xf
+#define CCI_I2C_BURST_OVERHEAD	4 /* LOCK + SET_PARAM + UNLOCK + REPORT */
 
-#define CCI_I2C_REPORT_IRQ_EN	BIT(8)
+/* Largest write that can be bursted through a queue of @qsize words */
+#define CCI_I2C_BURST_MAX_LEN(qsize)					\
+	(((qsize) - CCI_I2C_BURST_OVERHEAD) / CCI_I2C_WRITE_WC *	\
+	 CCI_I2C_WRITE_MAX_LEN)
 
 enum {
 	I2C_MODE_STANDARD,
@@ -436,7 +448,7 @@ static int cci_run_queue(struct cci *cci, u8 master, u8 queue)
 	writel(val, cci->base + CCI_QUEUE_START);
 
 	if (!wait_for_completion_timeout(&cci->master[master].irq_complete,
-					 CCI_TIMEOUT)) {
+					 CCI_XFER_TIMEOUT)) {
 		dev_err(cci->dev, "master %d queue %d timeout\n",
 			master, queue);
 		cci_reset(cci);
@@ -516,11 +528,11 @@ static int cci_i2c_read(struct cci *cci, u16 master,
 	return 0;
 }
 
-static void cci_i2c_load_write(u8 *buf, u16 len, void __iomem *loadq)
+static void cci_i2c_load_write(void __iomem *loadq, u8 *buf, u16 len, bool burst)
 {
 	u8 cmd[CCI_I2C_WRITE_WC * sizeof(u32)] __aligned(sizeof(u32)) = { };
 
-	cmd[0] = CCI_I2C_WRITE | len << 4;
+	cmd[0] = CCI_I2C_WRITE | (burst ? CCI_I2C_WRITE_BURST : len) << 4;
 	memcpy(cmd + 1, buf, len);
 	iowrite32_rep(loadq, cmd, CCI_I2C_WRITE_NWORDS(len));
 }
@@ -529,6 +541,7 @@ static int cci_i2c_write(struct cci *cci, u16 master,
 			 u16 addr, u8 *buf, u16 len)
 {
 	void __iomem *loadq = cci->base + CCI_I2C_Mm_Qn_LOAD_DATA(master, QUEUE_0);
+	bool burst = len > CCI_I2C_WRITE_MAX_LEN;
 	int ret;
 	u32 val;
 
@@ -546,10 +559,22 @@ static int cci_i2c_write(struct cci *cci, u16 master,
 	if (ret < 0)
 		return ret;
 
+	if (burst)
+		writel(CCI_I2C_LOCK, loadq);
+
 	val = CCI_I2C_SET_PARAM | (addr & 0x7f) << 4;
 	writel(val, loadq);
 
-	cci_i2c_load_write(buf, len, loadq);
+	do {
+		u16 to_write = min_t(u16, len, CCI_I2C_WRITE_MAX_LEN);
+
+		len -= to_write;
+		cci_i2c_load_write(loadq, buf, to_write, len > 0);
+		buf += to_write;
+	} while (len);
+
+	if (burst)
+		writel(CCI_I2C_UNLOCK, loadq);
 
 	val = CCI_I2C_REPORT | CCI_I2C_REPORT_IRQ_EN;
 	writel(val, loadq);
@@ -719,7 +744,7 @@ static const struct cci_data cci_hw_catalog[] = {
 		.max_mode = I2C_MODE_FAST_PLUS,
 		.queue_size = { 64, 16 },
 		.quirks = {
-			.max_write_len = 11,
+			.max_write_len = CCI_I2C_BURST_MAX_LEN(64),
 			.max_read_len = 12,
 		},
 	},
@@ -728,7 +753,7 @@ static const struct cci_data cci_hw_catalog[] = {
 		.max_mode = I2C_MODE_FAST_PLUS,
 		.queue_size = { 128, 32 },
 		.quirks = {
-			.max_write_len = 11,
+			.max_write_len = CCI_I2C_BURST_MAX_LEN(128),
 			.max_read_len = 12,
 		},
 	},
@@ -737,7 +762,7 @@ static const struct cci_data cci_hw_catalog[] = {
 		.max_mode = I2C_MODE_FAST_PLUS,
 		.queue_size = { 128, 32 },
 		.quirks = {
-			.max_write_len = 11,
+			.max_write_len = CCI_I2C_BURST_MAX_LEN(128),
 			.max_read_len = 12,
 		},
 	},
@@ -746,7 +771,7 @@ static const struct cci_data cci_hw_catalog[] = {
 		.max_mode = I2C_MODE_FAST_PLUS,
 		.queue_size = { 1024, 32 },
 		.quirks = {
-			.max_write_len = 11,
+			.max_write_len = CCI_I2C_BURST_MAX_LEN(1024),
 			.max_read_len = 12,
 		},
 	},

-- 
2.34.1

