Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828014;
	b=iHM3GakI6Ac2a7yQMAwvdJBVks3wuHzkrXbiyu2a3pg1FnFD0ToBMqkkhWwLZFrZiPYe
	 EtxAS3WsHF6rNeI7jrlcKKTgi7w6cvZgmVlL4p6Eq0R8rJNwgLS/RP3xJvYIiSbMIgqD0
	 oxwIMo3kGVhpXrrm7PUSl6SOzOPvjo6+Ja534jpFGPIcPV+P9/6zMkdBcg9q/TADQuX4l
	 bCK0Y2dWGccsWxxPnqr/SWu4/2l+NZEenfMMjTS/L6ODSYonL0WEvVHOc+w3vX4KM+3DR
	 eo7kVfDtbvpL8gBxQWGkCy7bug4fR5CzDBY9XUbnR0HqUAQBfQkj/D2DntknVTZ7FlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828014;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=oBJ3M6Wl3vO/3cg20DtpBoHspO17iX9qgfU9bA+rqtU=;
	b=gROYzgd+RRNMQ072UCX8jiBPyC8sQ5cjPCpksLX2+YrAHjEVWtL82Rh/JUkSxdRnEIN5
	 YTtDhp/1RKqdsEYOQJOjozK0AXH0ebemS/mgrgtwX+tGaV5ypP8zCjic2YNWmmLeKfoRj
	 HNhE94l1lEDfPq0kJIjYHMMkoz7TuxyjtZbfCP6sWFD+JloTyfweyz/CbAD/s5v7DefhP
	 Vyg2Ld/eWmZ7+gmiA4ajguEK7Pikns/ki5JX6kRBPHYjsgV1BXwn/nvgfF+u5MqCFC8vh
	 Aqz/5rnLnzO5tPJYznorhDZgHlmou87p6RDR3p3NhTAEqb/YCjcmKnseN+fNi3V2oLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nRbs2uL9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="e//PU3jo";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EE15606D0BB
	for <linux-i2c@vger.kernel.org>; Wed,  9 Dec 2026 14:53:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EE15606D0BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nRbs2uL9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e//PU3jo
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Edmls1658280
	for <linux-i2c@vger.kernel.org>; Wed, 9 Dec 2026 14:53:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oBJ3M6Wl3vO/3cg20DtpBoHspO17iX9qgfU9bA+rqtU=; b=nRbs2uL9+YbWbnpL
	+RcP7p3uJamYd0n7hg9mNgLb2izyzFqGNTgJw2AivWL69PJ+xGd+hnzTZAg5IsS5
	AAiUjC/LneSiTgPL6m7aLDkoS8Bt5114i++JUXHYobDU6/asGN3bSOhNQLOFZ8z3
	fIrw4uQRQ+Ty7oCSFUKcEp4Xor5bSJP+tsVDe8PW8hw9zDu/uZSPEOCEXTtq2glG
	KA/N/N12IBam63B1ZZgNOAUhE54ogTETYaGXJdkmbmsacGYewIcPRB+duiXZ/ER3
	MQI6j/aKLbmeNgIt1bPOksR6fkAv2nbtIUxxF6VnP3e8wuWVxNdc5ewYLvWGmPBT
	C+U8aw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8xv81yw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Wed, 09 Dec 2026 14:53:32 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55db3f05536so20362991cf.3
        for <linux-i2c@vger.kernel.org>; Wed, 09 Dec 2026 06:53:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828012; x=1797432812; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oBJ3M6Wl3vO/3cg20DtpBoHspO17iX9qgfU9bA+rqtU=;
        b=e//PU3jo5IzNtIo8hydp2arVl/ISKtUlxfBDbXEm06BPDfkzJP9dMM59nx4hLIj8qP
         F1LiDl1wfEZnc6h/KTQoDZxBO1+ORwjhuIVcNmfsZ7DbUf5DVAbcsdchZE/eC0dB5V0m
         Ak50FpCFJD+WTgTfoREyRSKoMyg+CcqEGJ4rhqboD0W0k2+REX26nHK1PbxEAXUdwVNZ
         aZ9QwodxnhIa57XN/OVusKkSDCXDsoGwDMhNYatCHJl+vuW4PF21ZnL3trYM9IZbCXQ0
         lhuf/PntpvPRT9y6XBbRP6NuKL6pjv+J1rEVik+pgQRlaeOgz8bMijXp4BvXyx+iNOu0
         BTTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828012; x=1797432812;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oBJ3M6Wl3vO/3cg20DtpBoHspO17iX9qgfU9bA+rqtU=;
        b=T0MFA8imCb5mj6+/U1M28i97EyeSUb4ZHmquyqIiMdS4EAbLS6t5/faJA6FOJYTVc7
         iLPVNVsyQxMEI4FYo+UpkJr3ACE0vs8wE8PFLVjcSKLiKivUH8grJYSlDooZk/1nnlo4
         nLm782VXbU3hA5nvNiRMadxZR0stlEj0WKgix/sqUFR0rmYurylXCnh00t4hfFodTaVW
         vvXWpH8bE/Pb6YKBhXEIC+9EkMPukPjZ8OcqUAu1plBrfVWb835WLeBjdu/fztcM25Eh
         wTQEVRN9JFefvSZGEWgpG4JfSOZqFfc+B4YLeKnbspvRS4zdEhq/FJfdQ8CNRa7x2feu
         k+7w==
X-Gm-Message-State: APuU4Z9a8CWepfQDgdfQERpTX5S6wGhc4BqzyaY+DGw76tSdHt2K+OQi
	qc3Y41cwiaJiCEdfrOqNawE5g/76A1eqtPs1AE2mD2O4XKVfk2j54bto5aZzC5dcHZaujJkRTV+
	dXGdQMmIsSv7e6N1AC6AJnN/mJzPVA4MsCA+Cd5VEv2fkLs2lxAvxrULLMadyze8P4YmFEugzTw
	==
X-Gm-Gg: AZFdTZcVpm6DdYsME7LBIo6Md7jkbFFb/JQoMoLhIntGCxEYjQWbxZl36bP9dSV4jHW
	V0oVkFb+SZev70DFVw2UyVSHpQvUYHqMTQ7d7Hnw6mbbWcy3ZbtxEWd6wTMGMNDaeMWWNB93Di6
	p5OF58DOAkaXJJtWlWAoh9oBAeTRcoGsARE7JkmPO/ab2JFLsb1SAfOxhNCiUqVXZ2CA44P6rcg
	GoA2zlz70d8ht57HO6otQJQYpwl4xbdPHTn6QuNnGboJ22/sNDlX0QPA+RTKnqvulG28QU32o5t
	JkicKiy0HvPvQGPg+/h5qZQmGEC4OlruGsluL/QZOA6Bdezja9ktvdm6nVqotuxfEVBPwG+lh2U
	WXNHhCQN5HdA7oaUhWuswbXY3SnC02V5YwQs0ZATN0cQRulJYUEh3P6SVKe2NggF6b4mtWSDT4/
	xQW5iabUqaOHS/k+Vpmriu/onIHq378d2LpLBKHq9hHYQoAI9oMbKlgOnpp9D3UKn3a0lnV03zI
	uemU66HK2Jnui3PpYjj26qTmipf
X-Received: by 2002:a05:622a:5c0f:b0:55e:30df:da8d with SMTP id d75a77b69052e-55e7da31134mr38569901cf.35.1796828011429;
        Wed, 09 Dec 2026 06:53:31 -0800 (PST)
X-Received: by 2002:a05:622a:5c0f:b0:55e:30df:da8d with SMTP id d75a77b69052e-55e7da31134mr38569591cf.35.1796828010886;
        Wed, 09 Dec 2026 06:53:30 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:34e1:94a5:f7e3:6faa])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d10704sm39616375e9.15.2026.12.09.06.53.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:53:30 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 15:53:22 +0100
Subject: [PATCH v8 8/8] i2c: qcom-cci: Build command words with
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
Message-Id: <20261209-cci-imp-v8-8-4f8457a4e6d3@oss.qualcomm.com>
References: <20261209-cci-imp-v8-0-4f8457a4e6d3@oss.qualcomm.com>
In-Reply-To: <20261209-cci-imp-v8-0-4f8457a4e6d3@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX2KAo8LprkvhE
 yO+qcxB5la3ZKqnJJlH7n41zHLbRPDKBy7tLD7KZmk6eSRRC7ww3MdPJKtNyifz9YxOitENjAKq
 uKHZ9AsWhhr/jVZIDo5E4cYkXnqZY4c=
X-Proofpoint-ORIG-GUID: 6WAw0pZ3Ou8rRLHxn4TwjjpLFO3XwtvF
X-Authority-Analysis: v=2.4 cv=Is6L47/g c=1 sm=1 tr=0 ts=6b196b6c cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=aws9h2sAfGIhmysyGwIA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: 6WAw0pZ3Ou8rRLHxn4TwjjpLFO3XwtvF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX+qs+gbGrOgWn
 Y/J/eYkVgfmc06h8KAoGMK5PGFCFM62MOF2RPjASaIq+Mbn1o5kEFP8AR8OJ3BlCJLmcQqBOSsL
 dZLO0lrQ5S5TTHxJxlo+w2EYXLDUsavatfKe1nXLjK/2j/xTAI9i3EwGOyH5dYFvnZGAxZcPKpF
 +rqQzOf+mzzLr9DzJICYNXcEdrPfxiR4BX6YrKJl9Tsj72S2VU/PG+X2o4m3zgTk80C0idvyZ4k
 6pbreIlEJlO5giPrCXmkl3f/mEJyFfAx4TtWmidM/D+kKL6Qp+B25q8dk+SattdTyGVQS9nngOz
 lW0fuvnr6UrUGieFpG77OOx8ML6HoyY3NS2IDEdWov/ol/2m9eYIucgLzXJYT4CXyAONYF1X/OB
 25z0UiiOB8SSFj7vVMPPX6x1geoJfyTra8o4MalFaR0HiujTr4DA81fyA70JsBDTYPCDIMBOIiZ
 ISCx7jofFBWmCR2jUag==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090056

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
index 64dc676298ccebf2f62a1451f5633c139d89f20c..47d6d20932e06de3ac7ca56e0967bee8667a0d0d 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -107,6 +107,11 @@
 /* Masters whose waiter the interrupt handler has to wake up */
 #define CCI_WAKEUP_MASTER(m)	BIT(m)
 
+#define CCI_I2C_CMD_OP		GENMASK(3, 0)
+#define CCI_I2C_PARAM_ADDR	GENMASK(10, 4)
+#define CCI_I2C_WRITE_LEN	GENMASK(7, 4)
+#define CCI_I2C_READ_LEN	GENMASK(19, 4)
+
 #define CCI_I2C_SET_PARAM	1
 #define CCI_I2C_LOCK		6
 #define CCI_I2C_UNLOCK		7
@@ -619,7 +624,7 @@ static int cci_validate_queue(struct cci *cci, u8 master, u8 queue)
 	if (!val)
 		return 0;
 
-	val = CCI_I2C_REPORT | CCI_I2C_REPORT_IRQ_EN;
+	val = FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_REPORT) | CCI_I2C_REPORT_IRQ_EN;
 	writel(val, cci->base + CCI_I2C_Mm_Qn_LOAD_DATA(master, queue));
 
 	return cci_run_queue(cci, master, queue);
@@ -658,10 +663,12 @@ static int cci_i2c_read(struct cci *cci, u16 master,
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
@@ -744,7 +751,8 @@ static void cci_i2c_load_write(void __iomem *loadq, u8 *buf, u16 len, bool burst
 {
 	u8 cmd[CCI_I2C_WRITE_WC * sizeof(u32)] __aligned(sizeof(u32)) = { };
 
-	cmd[0] = CCI_I2C_WRITE | (burst ? CCI_I2C_WRITE_BURST : len) << 4;
+	cmd[0] = FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_WRITE) |
+		 FIELD_PREP(CCI_I2C_WRITE_LEN, burst ? CCI_I2C_WRITE_BURST : len);
 	memcpy(cmd + 1, buf, len);
 	iowrite32_rep(loadq, cmd, CCI_I2C_WRITE_NWORDS(len));
 }
@@ -772,9 +780,10 @@ static int cci_i2c_write(struct cci *cci, u16 master,
 		return ret;
 
 	if (burst)
-		writel(CCI_I2C_LOCK, loadq);
+		writel(FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_LOCK), loadq);
 
-	val = CCI_I2C_SET_PARAM | (addr & 0x7f) << 4;
+	val = FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_SET_PARAM) |
+	      FIELD_PREP(CCI_I2C_PARAM_ADDR, addr);
 	writel(val, loadq);
 
 	do {
@@ -786,9 +795,9 @@ static int cci_i2c_write(struct cci *cci, u16 master,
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

