Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828006;
	b=D8Rmyd1fHHhkJHCdKLrpWiwMANc3ORitfHQRkxorb1NuqRXjf85EiaPF6MreIc//nBgH
	 WpzfZWj6zvpsbmQDYZUltdLQS6dtvJ6kjWdIbN8KGw4QcsfJFOK4NK8aqvkFS+MZ8Vgc8
	 ns2hfF5JlTjb/vB304bXjdxvtAy6yXrE9YUz2dvBawVsMtSxKaLB+2QVl8QX1N3nmAzYi
	 +qLd7i8Epvz0UOtM60Ump68nNTF4OWNZh3UPSgbKRVqd4PhnWH8wSy09s90M48s8gWExx
	 /bNRZ5ci4g543r3TK7E6i2ZhRzUZY51OmHjuemNQmmd4WjM9jO+5/wiAqaeolASPx/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828006;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PNE7UeFD3CZT2HYsECuluNDjft8DjsFlTkIlEltoOEg=;
	b=REwBq6Tg9aF/s6aN6QmUPazGjcqWdOveVnFb/2uD3OISKgDhnvo+1oIt7XhMr3ywPgGY
	 oyDLcjuJYFunw2X7xsJAmdTagkJgpzjb6fy0EiXLm3UOfZZEO6Xtnt3GM4VR6ZMZjs2tE
	 Nfaj/4ybntYp8w6ukgOuqQ8TwUtQh5gNYSj4NwI/aA+NZ2iXAG/ztdNidT4O1m02/hvt0
	 YzUAG+X0vCgFHAE3r2GzhN3J77Yn6s6HrDhWH5ZkhT3Ag3ia4k7OVIkfdTx67UzJqbdr4
	 nOn4/uOKyDphx18jYiRB8C9AXN8bKSY7RDyDOLyI0kqZn+ONBToXNPaM8SSBAXe6cog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gR8aTmNC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vpp7II3n;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E934606C3BF
	for <linux-i2c@vger.kernel.org>; Wed,  9 Dec 2026 14:53:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E934606C3BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gR8aTmNC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vpp7II3n
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9BEh1e1062890
	for <linux-i2c@vger.kernel.org>; Wed, 9 Dec 2026 14:53:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PNE7UeFD3CZT2HYsECuluNDjft8DjsFlTkIlEltoOEg=; b=gR8aTmNCgg2+iiPc
	IpvStBp7olvFwXcA0b/l1P6wFMLX2ROxUdwyN2EvPYFEegmhLYZOE1sizjSUpeSd
	kyS+GlVOsZpl9CvjK2LrMQJRaA8FliZGEZ1v8zHdEZnRqh+c9eNwKD1l/bbhplPe
	kwEOyYXlfidN083mQ9ZTgLtWDJqQJUC8SONpbnBJU/vZtw1F3iMGD8C2vc3mbXmH
	+Zt39oWCCxrpffvyI89CTDmyTx0Spm+jkSnodjS688b/BPfbimkv67cSH2UN/2QK
	/HHGPMMcy0FUKV+OA3NeSuvc5hYPORpvj+Lu8i6M/clj8U2CPnatekm+FWRy4X2E
	ZDFTuA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqrycv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Wed, 09 Dec 2026 14:53:25 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d53d0bd3dso16237701cf.1
        for <linux-i2c@vger.kernel.org>; Wed, 09 Dec 2026 06:53:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828004; x=1797432804; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PNE7UeFD3CZT2HYsECuluNDjft8DjsFlTkIlEltoOEg=;
        b=Vpp7II3ntpJMqKINfBB+OZuboumKVyjgMKU9T8A/xwVtiApIwq/0P6mIxWZ6MnWa5g
         KqpyqPhNLhUQh3gOeIN4PiN7ylYlScbtjXhdxyBdXua4BZE66RzibbSW7E1Ff3SBpNZD
         DxHoA+WSn6+pTlufnMdwO81tKhNnC0MoEvKgHKA3XCIKdz5H8s2Z8gsXz8qPwxyW7ABG
         vXMR6RDERbhm0Jyb4MORA8erQepbnwCXLGdVDNw2h+sLRpPqYGMcaGE/JpO+lHHdE1xW
         9BXVD15aOGGDo5Ai02syFlCwBIS0O0RbpnseM3ENZW7urSIyWyrvxc4mo2sqo/vo3cvI
         b9Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828004; x=1797432804;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PNE7UeFD3CZT2HYsECuluNDjft8DjsFlTkIlEltoOEg=;
        b=NLiDi11L1MWyeAkbZCizRPwDGDgJ8I38s/S2gXhWS2tzJdRB8GxG71jBMUGn7EZcvm
         zpKk8C596ZR7FB/048agIRR7yS8xgFf4+zqFcAqoup/jZkapULm7aX8AJ/gDMPwFOVIH
         tO3ps1b/oXalw0ckSKgQF8xBT4LPPSrelfwE7My2tQ9cBCWgSMoDlVfClIf+Vxxr94cT
         7nZQMrU5Njdf1EEGyLWg1w2LieRHYgxAAO30biJRZzeCQxX1uqcyPP23yHDu+qwk8hgX
         bNGFWk3hJUXg9f16MCR9E09pSal8oStedxvV4k7bGKgSzXAf1LM0sJKjgF/KygXY76Ri
         6VEw==
X-Gm-Message-State: APuU4Z+NSlttTQmfqYW3m7HNYvZnnmcNW33l66kSP3iLfqQLk4ni+H6i
	IqMgbTm/y8B4q7I2qKx+IUdyOGzxcuRMSAN+IS/7YgRQQKIeK4gKGmFp8eqccwU13ieG2PblUmC
	oIlmTRI4cJB7MBuziiVQuzAOI4Xwjc2x5A74eKinCC/LKcUG8iTSMdkGxUrKYXZdzPApSHWk3JQ
	==
X-Gm-Gg: AZFdTZcUKQJv3dNGl+WOz8yrObYd61RUFwiw4AuxyHBqivYOVF3EqWKu0SCBBwEEPja
	T9L8VJme/3nBsj2Y4+URJDRz1tD/LSNe1Q2JTEufI22zP3aZ4lHgwPuv+KBHvjBsLCbtYVlN+7b
	/DJF8q5bj9Lk5gzYDHjwA3bitKZiMHOw4kuUo9I8kQ3spzHMIXL0nCu0IgHMhON/po7qwVwVFvk
	qmhfohxl2we527WDGoBGq1vnXuy6u3EYZtArb2BgJvL3nAJI64yoy9CHCHk76KM/pGRmZTKEWfN
	Zt3GI2Dbt1e8Tou4TnpDpQ4OM1GVku7cYRNmOeKZRicZGAMx+H+5aQFqMfH64cQm2+Psj3+K5hL
	l6gLosTCCWc9nepBO9tsJDfHNyQ7Ce8XkDK1MhKxw5Pfrk9b6rzI2r6gFGB+vOgEwaotvLV29IR
	mf5rcWRe065zdjNyg0ri14hesMDpAUB7Q+PrqekiGAMuPMi5Hb/0McYVZMYafFogK3Z+4+TG2H1
	r23704hMkzXitu8wGZN0MQ+vsqz
X-Received: by 2002:a05:622b:190:b0:55e:6ee6:d0b8 with SMTP id d75a77b69052e-55e6ee6da5bmr50845821cf.25.1796828004331;
        Wed, 09 Dec 2026 06:53:24 -0800 (PST)
X-Received: by 2002:a05:622b:190:b0:55e:6ee6:d0b8 with SMTP id d75a77b69052e-55e6ee6da5bmr50845391cf.25.1796828003799;
        Wed, 09 Dec 2026 06:53:23 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:34e1:94a5:f7e3:6faa])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d10704sm39616375e9.15.2026.12.09.06.53.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:53:22 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 15:53:17 +0100
Subject: [PATCH v8 3/8] i2c: qcom-cci: Handle and report queue
 overflow/underflow interrupts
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
Message-Id: <20261209-cci-imp-v8-3-4f8457a4e6d3@oss.qualcomm.com>
References: <20261209-cci-imp-v8-0-4f8457a4e6d3@oss.qualcomm.com>
In-Reply-To: <20261209-cci-imp-v8-0-4f8457a4e6d3@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
X-Mailer: b4 0.14.2
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b196b65 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=KKAkSRfTAAAA:8
 a=EUspDBNiAAAA:8 a=evMMxQzpuMoYWPS4nqgA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX9W1wOyT7KVcO
 sPxyQD17Tdg0sFbniK/GI4EdXe5fJ/+ZGAhYTCnpcmbNXr+FbsxHKqsAmI6LdD/TVK3TR5SOhfz
 wpX4JQGPJNAu5MrZh8Xleo2aLijqXDw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfXz1/qX/LBi10Z
 qh66V26QzIQyiFZLkCtw3+3R61LVCjDTVtzHoBTrYrsVa6oMqDE1cEQfUJBVKjpgU8QgwgVwleT
 WjB78Bud5H+8JRnmEQje7B5OgwXA9XPsW+IcO1205my5W9aQJ4A2mIARjgH7eo0qQXS4cFaXWly
 3xRKfNk1FOE1NKb2pY2aHpF7wusNpDkP7jLUwicQXDOISa7JSP0R3hxOKnQpesIkbIZfiz4s0uy
 ukvBMwJPXEpeXQZZ0gjDAzyJY0heLZQtFcxj7fr1KUD97cm+VmczdgNPCptGHWpcEWwjViPwqXy
 BSYWaLw90POCWuocQwprsDRQJ3Osmw8iSvn2FeyBxcuDGN/1R0i2VbY8bj3kCcFMWxKnk/tMFgM
 4YTtsEMBYCIY57taRHm9TAK1ZtXhFBKSLGX6k3OY9Gio8UDnTRHm39IHv26S6YRNNH931v1kzUU
 /vIym8x/egzUAxrKoKA==
X-Proofpoint-ORIG-GUID: q7mqmQL5857iUGk6Pam5MLp6Qd2LtWIa
X-Proofpoint-GUID: q7mqmQL5857iUGk6Pam5MLp6Qd2LtWIa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090056

CCI_IRQ_STATUS_0_I2C_Mx_ERROR aggregates the per-queue overflow and
underflow bits together with NACK_ERR. Only NACK_ERR was decoded, the
remaining bits were reported as a generic -EIO and halted the queue,
with no way to tell a FIFO overflow from an underflow in the logs.

Decode the individual overflow/underflow bits for each queue and
report them with dev_warn_ratelimited() as such errors are not
expected in normal operation.

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index fa328143459f1b80678001e06f6b6d6239877581..75d8c0dc2f4136127a32a9cb73bda8cdf7dc9cc5 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -55,10 +55,18 @@
 #define CCI_IRQ_STATUS_0			0xc0c
 #define CCI_IRQ_STATUS_0_I2C_M0_RD_DONE		BIT(0)
 #define CCI_IRQ_STATUS_0_I2C_M0_Q0_REPORT	BIT(4)
+#define CCI_IRQ_STATUS_0_I2C_M0_Q0_UNDERFLOW	BIT(5)
+#define CCI_IRQ_STATUS_0_I2C_M0_Q0_OVERFLOW	BIT(6)
 #define CCI_IRQ_STATUS_0_I2C_M0_Q1_REPORT	BIT(8)
+#define CCI_IRQ_STATUS_0_I2C_M0_Q1_UNDERFLOW	BIT(9)
+#define CCI_IRQ_STATUS_0_I2C_M0_Q1_OVERFLOW	BIT(10)
 #define CCI_IRQ_STATUS_0_I2C_M1_RD_DONE		BIT(12)
 #define CCI_IRQ_STATUS_0_I2C_M1_Q0_REPORT	BIT(16)
+#define CCI_IRQ_STATUS_0_I2C_M1_Q0_UNDERFLOW	BIT(17)
+#define CCI_IRQ_STATUS_0_I2C_M1_Q0_OVERFLOW	BIT(18)
 #define CCI_IRQ_STATUS_0_I2C_M1_Q1_REPORT	BIT(20)
+#define CCI_IRQ_STATUS_0_I2C_M1_Q1_UNDERFLOW	BIT(21)
+#define CCI_IRQ_STATUS_0_I2C_M1_Q1_OVERFLOW	BIT(22)
 #define CCI_IRQ_STATUS_0_RST_DONE_ACK		BIT(24)
 #define CCI_IRQ_STATUS_0_I2C_M0_Q0Q1_HALT_ACK	BIT(25)
 #define CCI_IRQ_STATUS_0_I2C_M1_Q0Q1_HALT_ACK	BIT(26)
@@ -196,6 +204,15 @@ static irqreturn_t cci_isr(int irq, void *dev)
 		else
 			cci->master[0].status = -EIO;
 
+		if (val & CCI_IRQ_STATUS_0_I2C_M0_Q0_OVERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 0 queue 0 overflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M0_Q0_UNDERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 0 queue 0 underflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M0_Q1_OVERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 0 queue 1 overflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M0_Q1_UNDERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 0 queue 1 underflow\n");
+
 		writel(CCI_HALT_REQ_I2C_M0_Q0Q1, cci->base + CCI_HALT_REQ);
 		ret = IRQ_HANDLED;
 	}
@@ -207,6 +224,15 @@ static irqreturn_t cci_isr(int irq, void *dev)
 		else
 			cci->master[1].status = -EIO;
 
+		if (val & CCI_IRQ_STATUS_0_I2C_M1_Q0_OVERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 1 queue 0 overflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M1_Q0_UNDERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 1 queue 0 underflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M1_Q1_OVERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 1 queue 1 overflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M1_Q1_UNDERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 1 queue 1 underflow\n");
+
 		writel(CCI_HALT_REQ_I2C_M1_Q0Q1, cci->base + CCI_HALT_REQ);
 		ret = IRQ_HANDLED;
 	}

-- 
2.34.1

