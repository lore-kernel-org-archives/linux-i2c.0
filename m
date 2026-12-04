Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379592;
	b=TX2ob9DywuEvz57MY5DAXWwrOrbGUkumA1VwFE6gu3SB0wCs927V+ooZVkoqg0FplPyP
	 qOJtBjw/GnBIrOLkmFvnBpTWoiH+rBAnfWAMsUCte9IRNHsXaUqPHJ/g9EkuRRKssqxxM
	 Z3G6M7QmzG7iVP3wBLg6DhERpnRdUX2etd3FzLLAQk3fqL7D90X9ZHAf64QAuRC96JSv3
	 uaZcRWD4XLFb5d2NeU8CMve/hyUXDdOmJgFHSQZreJgC+ZSJbAeGw1EghW8W1Qc9kI/+e
	 U48Wue0B/6Fqz9N7x4bgmORNZoNmAVku5WRRFE+k45qCbkyHefPMIxbuNkF89pDea2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379592;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SoGeSbAfvT8Kqca/RWaSF6KyAV0tvLPydL8mTTGSg1M=;
	b=3qjukgPP++3B0DWuldrhnMFLkNpjlj45u8nDs5o3ucO0EuCBcVw9cY5ShwbymNpFsRDo
	 wZbIumVnjKjxdv706Df0dByjTNxAGy3Bt7kH3LyHGi2pOy3PHnc5aX1sevp3sRrrH0H+U
	 hKH36DHyb4kkbBl6SVWGbpkhdE8Pcr5WdGfUGb+Z8UchJWyuYPSYbcQA738NmjPS8q5HG
	 BuAOMmkzue5o8eDLNFMnkJtBrnqLUNgkd4nMCRzNAZabN8H6ajCWKGmGmZKRr72dSixKx
	 p3Knag8aV5VajqjEwZdgVPjntFHW4fdoBNw9n/IxQGiCkYYn/OtMTnRR/RHle/m3ENg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MfVEgcur;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FCTkBVWa;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E53D5606A332
	for <linux-i2c@vger.kernel.org>; Fri,  4 Dec 2026 10:19:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E53D5606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MfVEgcur;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FCTkBVWa
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45I27u2772736
	for <linux-i2c@vger.kernel.org>; Fri, 4 Dec 2026 10:19:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SoGeSbAfvT8Kqca/RWaSF6KyAV0tvLPydL8mTTGSg1M=; b=MfVEgcureaXuYwMH
	nb/sHUIbdag8MN8QXULiQwyz4w/MEMOWpg6a9AdjLAhV/pckeb5MBq4DEsyQHVZy
	NuHcy0mbM7OJ3bO24yqdNM6BfBE5/Kzk8v1cBHJuRy/2BzZvJ4Z6S2Je2a6YDb4m
	eCHnuErHi6PrSwy0ndjLgi6skt1t5q3acNBe2R89OSK/2Ksc6WxsSnox9Xpe6S01
	bcmChwi/KnhyWxbwK2PhDYxEXS0u8BOYkeCKLIAhH/cfG4oUNZqMtQvLwsN+Z5lI
	Wi96X1xscv96EVcgVnzJFwKYQQJB85YQI2SiwdfxaUs+omZ8K9tuHg6qy+Z3EQbX
	eCZRKg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7s0w4q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Fri, 04 Dec 2026 10:19:50 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f1f2fafeaso79427185a.2
        for <linux-i2c@vger.kernel.org>; Fri, 04 Dec 2026 02:19:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796379590; x=1796984390; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SoGeSbAfvT8Kqca/RWaSF6KyAV0tvLPydL8mTTGSg1M=;
        b=FCTkBVWasJLgEkEB8Sq21UWe3Vgz39pLntmmlvOlZ8IVWTGJaaUHrOLMT9YE053ozD
         P4fL6GLR6gVRDV4dWItUK07RhqfOZMcNVOX4Xui3nj5BBsH9uID6Rozop2/QBepif7v7
         Pkcf07RlOmSar4CP+N0wOQ6hl1J+S9LV3SMgtXsLNUHK7HmZq5pJ3NNw+AU5WOCycTai
         VoOzQ6Hz1x9kRMMJHwUEKR+fTYzlkl/iti0X/r8Cge/X3XA3DNbEfA2d00cIdYhLblf5
         16UqmiAQMWRj2LRvJJ/Rl3aK/ukLyuaRixNODt3Ic82HChdOx+qeLzaAyrkW0AtQ7TGI
         COaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796379590; x=1796984390;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SoGeSbAfvT8Kqca/RWaSF6KyAV0tvLPydL8mTTGSg1M=;
        b=hpPk9LdSqjrCTs5XzQvXcJ9vZFbPf93YDEsVfMkywUUpEuvYq9sUF3BkVIglztw2ZC
         pekK3MlGVj5Lwpm38kXaITw6R44IIv4pqONZnEYTqgB364DNyHGKMIykBxmN7gAhgNIL
         bSttfQxX66zlA9IeYkRdk7N2H1cyeJEWvjbF0WBLttIUxel5npispGvH/A5WSj1P6as0
         waZRY5zsj47yPYfWYB9pgAtdoPh845RWHsvGQZ1UW845NIeEMsL5X4Qq5tBM0vNEMJ5/
         7K1uLHK3xxrUXxccMHwM7nWrk1lI05OLOSx51rPYZ9Dl+2EhOYEiS9wCpopCDD8tMR2q
         T4Lg==
X-Gm-Message-State: APuU4Z9IQkiO1Aic5EtfCVqRuagWjVOHmlFSj4lZjnoFLX8Tb2cYA3NF
	zFRBleiZ0+Q2kUgXZVtk4bngPIrZ5e4Ked3VNHztEypTWjZ4A3RZWZ/j5wDx3dj/qo+wfiMu3Wp
	JndAJnr3BudbFhaZDqxpHvhdQsN3VhDZaa5UL6gS9z9CFY/hzkqZokYCDtHOyfo4=
X-Gm-Gg: AZFdTZe+CL29DaX4Ok6Ui7VKuMfD0K1mBQRZE5WNsXPL/RloTchqjsngK3xIwHLTyK/
	Gie70tVrK6kUvW3JDxKiJ5LAJStamGnVQVOQMWje3GxWIoQ6sW0vP/Wx8ic55J/DERRHlsNDMk3
	r9eotNg62+KYOFWZVJ7qSq+v4g/FxxyqlEYO/2WqoLBZ3B/e5h//5wh+f24jFQu2JFOXTVznj//
	BJxqVgLtiIju+UN7Heo4mbiJsLrJXb3qsxiVgLqD3cLzKiyRTrnVsMzMvTlWmgzQNAYcfZtv4ij
	+knRlAkjo1ebMUk5PKey1kNoF/+21TNgBt9LBvC4ljJCBhDqQpxptIqhhNdvAGhg347xkKRiqUO
	ImBX4+RxrcPAh2TyoI1zhrP3h3tbdI7r8BsP6gPV3vedGGTr/8Agkp7HmOrOnTZy9zgpU53ouIK
	25EM7FFfHSZU3X1eNwNElCdFEpp23sWKKGRpGRK0N8Q+ky6xHzYDBiH2zXhYgR946qeAg4kEvIx
	xYj370Yusqw+AQVju9fV3i14Wmu
X-Received: by 2002:a05:620a:2587:b0:93e:8614:bbe7 with SMTP id af79cd13be357-94a82693d71mr204850485a.12.1796379590295;
        Fri, 04 Dec 2026 02:19:50 -0800 (PST)
X-Received: by 2002:a05:620a:2587:b0:93e:8614:bbe7 with SMTP id af79cd13be357-94a82693d71mr204847085a.12.1796379589732;
        Fri, 04 Dec 2026 02:19:49 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2886f6sm48049005e9.8.2026.12.04.02.19.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:19:49 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 11:19:44 +0100
Subject: [PATCH v6 5/7] i2c: qcom-cci: Extend i2c read limits based on CCI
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
Message-Id: <20261204-cci-imp-v6-5-bed67559c66a@oss.qualcomm.com>
References: <20261204-cci-imp-v6-0-bed67559c66a@oss.qualcomm.com>
In-Reply-To: <20261204-cci-imp-v6-0-bed67559c66a@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0MCBTYWx0ZWRfX/4qfJHxsnU1L
 OUxdWK8hGz/CPIfMetq3d79TnKDBpYhAsgkQICpxYWC5U10TF/cPF7zZJ7g6Jwalo8EesI0uRFt
 u1XzmYU3AWkXHT+Tc3MxZ8SCKlYqwLYkkh02a0xT7Ps4oayK2X0M69emhD5f3aKW/GbVrf8CdCq
 YxjJ6D8dwAyDWpzX4KgjCFUXEkc54R4R5n0KDPk6aeN0U+QmifKXJVpXvmz5/TbKFRInHHuwaEm
 i370FceyVWldCwdYrMnMFbG2jckY6bvWPQyPAfeAKRqJ3+ojyNX/QMQply4IQhAaVWnp8MvUGmY
 frRspw08qFduntzXMqQ0YBuNA3Nofb+68GuZb7570UUuCy4B+Mgdq84chpHH1HxBukcwvH6Wp96
 smzXMzKrzFgc/M8Lq+lxRpDIc+pB9dD0zHmIbgr8+9sV1b5zURpR0sARAkztNkHJrGMveZUmzle
 E5kxUiD8iBUWLACQdsA==
X-Proofpoint-ORIG-GUID: FUiO6oU-DRioCcqINIKRWBPladc_asB4
X-Proofpoint-GUID: FUiO6oU-DRioCcqINIKRWBPladc_asB4
X-Authority-Analysis: v=2.4 cv=AOKPfg2Y c=1 sm=1 tr=0 ts=6b1293c6 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=Q-BVT9UuQ3EDAlpGIL8A:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0MCBTYWx0ZWRfXyIdBAcja86ZH
 THhtBd2WkHVTzdJBcTywjaaliizTqW3vutCN5LzfDhZprCS7dPYwaePucL7WKU4EwZmPESVXvA/
 CpUmiKKifLWRzlgJBFSJarBCWRz1W0s=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 malwarescore=0 phishscore=0 bulkscore=0
 suspectscore=0 priorityscore=1501 spamscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040040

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
index 6bcb34eb006c8936640f7016c3731cd9a950d8a3..21b9ce23b4f9897c7c42a774f37e61fb10f9cbef 100644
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

