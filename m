Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588677;
	b=UNpd702gn1bUyOkVJF8ywkwtoLPexLPLr11rf/TQYuc3uBHJZrJlYcxDMaFUYZLXmovW
	 bTJHlBKhNMRXwNzWcHmX/tTsfEejuErwotYw/XRsvpcvJMghQWAxnc/Kwlwvb3uQK3Q1Z
	 BK6DQETqkiVQidETgwJBBHk2fiWoGQVKqVJy2ZXnCqD3Bqw90XnUqDEXHr6DMhD90O1cg
	 70zwc22sKbA21J4LxHcvZAn9Bz9rZjjH4fGB4vbZLKd1pNW1tskF2VgubZAAiElxw4aVy
	 z/e9URxdW61MPT5hmHpQDLIm26WaA/K17wYdxh+VOQAkBK6d84ByvGB107677gn5ptA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588677;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8xJqu4UphgaMUg08hzSsXUzArboZeSP3Xf/BmLV2Lzk=;
	b=00IjwLzLNo8/AFmG7vld949E09flX79fuFzHlVAp/UrzHZ+1Y+a00onr3HSwBhcfsiId
	 apXGn+bKEoFyhWHnVMY8xdB3vA/XFDBN4Muz+vTYT/lgrH8Vf5ks4/nxxIKZ9UFfx5gRX
	 GJM506BSdn2CMlJ8WR3sIX+hfAzMx+5oO6OjlYhlNfAqNlJ8kF0JRW4ZC/W/9riVULECZ
	 oXSb5mPpt9j6hJGu4tN4m9ZZo+rktzho7CqwkXSxuxUF8QbRxDZLC0hGkSzH7CEdMSVJj
	 33P7NsGHcLznEN8fFKzaTQJoRuuSt9k+reIBke4kGpcabiEKn0MiGnpK23JdQFc1vTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=okOMtJ1+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FDN7U0ca;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B658606A6A4
	for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 10:11:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B658606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=okOMtJ1+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FDN7U0ca
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Prn41844128
	for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 10:11:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8xJqu4UphgaMUg08hzSsXUzArboZeSP3Xf/BmLV2Lzk=; b=okOMtJ1+a/yXLxzA
	4vemu9v/Mw93Zo4q/+g3pdwhwvsTCZ/iVCsmAVl0e9CLweY99reZJFhl8l9BlaoC
	5NnnpjBYx1O+atIqVSQZvOmXOvBdXzBKz7jNHD/98dMtQpxYN7/5HoY5y1wZZIsg
	lRDNFB1cJtvo7u6LoAz1Z1JU6oEdAa7XZnXXcfkJ4UW9N7VHx4MI5vjDgOmHBcsl
	yynOv6GYflZbNWRMKUeFJlfmqUQq+R9PEoFp/1yNmCk/ObPP7uTUX3gWFRZ0Pz2e
	qb6CJ2BC2kqJ7LbsNHRf2oiFD0W88OrMajZd489r7dxJ/V88YBUsBt/Kvb8Bh6Xa
	0Oc4qw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp0xmd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 10:11:14 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f32050e72so515608185a.1
        for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 02:11:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588674; x=1798193474; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8xJqu4UphgaMUg08hzSsXUzArboZeSP3Xf/BmLV2Lzk=;
        b=FDN7U0caS9mdgupT2haON7YKb0rWkpVtovkZwEYnBWSdtJGu7lbnaXLuxROQjGw3ci
         RRaeZyv2vZg/MRdfRytsekjRWsnUhRu+PfpBMK7AQd7Kb1yaZYDvtMuD8sT5NRfXPyH6
         scXVUUNKnV4wqyravN35uhlimSEm0b35LM/OkdHNxW1d9XfVMl7y4mv9xiYufxU9jLtz
         zYTOfZ6ha3JQrR4k5P0Sg5pexwXmsF8/RAER+670VuqYF3zxZ4QdW0YLt8PThjYNLU/4
         VWUhC1XMYHx4yW986dSDICjd2KG2FgzOC+HrrtOX1A88iNpx7PVdDddk0kAcsBHFcFgl
         9CPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588674; x=1798193474;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8xJqu4UphgaMUg08hzSsXUzArboZeSP3Xf/BmLV2Lzk=;
        b=nk9USqm3BmdWHLCr0WTIO4j6eH/pDTCRsHF5ZJ8Y0RWYTrcQ9A0l0zLugHzrqXClI6
         Nvp7x1BCHiVAtcUngmwuhYeKc1FtljVbZadthpAaskHq1aFADvL0s7tCytptDsJhBLId
         40x1iie5Lxmoc4PsRX7LQp50AUE2trlp2ma8Yh8NibqYQjLWIWiSz8uzC9/ecFTpktuN
         CLfVXkgDMv80qhi1nm/bWa2nweR1Rh0GJ0Qevef+mxSuudpK9pmk9aLytu8DCr6xxS/E
         srge7KxQ2/8eXuPk37/fYXgNFHi1lIQEDk+k6bLnwf2iEI05FgSWmUQHznMLnxvZcgTG
         i+WA==
X-Gm-Message-State: AB4q+uGgK538ZXNZzJtmqbeM2O4JZHPeCInknl0Xmch+0jLrlJAtp6tq
	T6N85FdUradUWCwhWkmdiHdyGCZNHckPBGA6M9uZwRPZlmTLSk91It2uqU7H/DiuurGGBJaupAb
	8trJQLM+HMDo1esYCecadgqCTjNyeD/A9to9W2ap7IKHaSP+FN5p5gmFIp25L/Cg=
X-Gm-Gg: AZFdTZf4unOMc0lqoObXfrJhoI2JyYtpcgSkHiR8mwVE0Ckl/4Dpt/01yv8WVaKCGBN
	Hla+h3DGDLAatgs9wQdOmCO9XV/sqp6W6m6WXfVnGFMKpFPwKi8U7BczwfXA1KBXyPd0KJbqjsV
	GHZNWc4ie2ACH4goyo06edrM0SMD+v3SuwVgSIND4QHGHHtIUSt6jS42dmBXpXew0AgJgYfmEss
	IEHV2FmFap62vPnZlJNUIaGcmIOLCqJjzKJI7CcpyI2gpGwv9x4xckuWVnrU1LAt+R4xtx8fqSI
	fogqm1TdNXT6vLkfGpEjkLIF9lGrTsoSaIg4jQHYC8jCRs0LUHK9/i0HDlPF4oMZ9ZeR47ZcwoR
	5toEFkqi375k2hJR+S0zGDmZYvSMidVIWzrwWZ7NnTs9X1sCK+CB3OPIsWsVJmG9zeNg7sCnGFt
	SIZZFqjmqMUoJ/DFIN9LQA6FsUoBm3o2tHwbuLITuVdXylE5O4fUaV0Eq09mu570okbalY2oic7
	hKuewtERDk2u87y+26qqTpt/Bm36Bu3bB3iAuo=
X-Received: by 2002:a05:620a:2419:10b0:94e:49e3:acda with SMTP id af79cd13be357-94f125cddbfmr657430285a.32.1797588673831;
        Fri, 18 Dec 2026 02:11:13 -0800 (PST)
X-Received: by 2002:a05:620a:2419:10b0:94e:49e3:acda with SMTP id af79cd13be357-94f125cddbfmr657426585a.32.1797588673333;
        Fri, 18 Dec 2026 02:11:13 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8a17sm240636425e9.5.2026.12.18.02.11.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:11:12 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:11:08 +0100
Subject: [PATCH v10 5/9] i2c: qcom-cci: Handle and report queue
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
Message-Id: <20261218-cci-imp-v10-5-a84394fc76ee@oss.qualcomm.com>
References: <20261218-cci-imp-v10-0-a84394fc76ee@oss.qualcomm.com>
In-Reply-To: <20261218-cci-imp-v10-0-a84394fc76ee@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Wolfram Sang <wsa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Todor Tomov <todor.too@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: peCrCBn08tBCIh88vDSGd4QfkNPF6Jac
X-Proofpoint-ORIG-GUID: peCrCBn08tBCIh88vDSGd4QfkNPF6Jac
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX3dFX4aY3Gg+8
 VrzoNBO3HBD+JPzyAobJYP9uK3m3XARwWoGAYc3MrT+JB/pX5fmcv2ap5FWVXRTuCjinYt8SWwV
 YVp7vdspD7FS2Mx/AX4CW1UOxLNjgge6MvWpLiX3UbC+RIDXMWza0j3UHkvJyTRTXIXmGKegFDY
 9cbzp4TAyDHEyDmNl2T3ajZK4rHuU7t3/g0Cc1sBy/YMnyHA+rhFBexfcE/yzrhYbrfM3yl5TTJ
 zfzkEa3WmH2MYndpcE01O68idoJNIhVHR+j0p10mPD84DJNwI18BFm0QAISDhxIKzrRj7z7xD/n
 QTkkj+SC3Yo/CGyNRq7r78SFaFoCHBem/Tsw7DdOv8yz+yMfb+u/NHYhdnSwppx4j0PvE3G+qP7
 CQ9RqPL2lPDUPXh5YVPrUKRTDT7Q5JSKfqwjMKAn1bsoGBMQUQmipHvKu1BLJ9rvHmWoxUkKx6D
 hpmWQNgwXkuDTN0moyw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX4GhcTbbF/5o4
 f/C8v3M1pRKvCJMpO/tmRC2+NQ9knRN0Bu5DkeHpcZldA6J5PSrERltZBiDpOwuSJnfJmz/7CHI
 MDt/Z6E2/cV7tF1eai/OdaFccV1nBiE=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b2506c2 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=KKAkSRfTAAAA:8
 a=EUspDBNiAAAA:8 a=evMMxQzpuMoYWPS4nqgA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180040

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
index 3e6f191f8eaca1c205cd9e9e4ff60cad3e379a66..95143175fe56eb6f6ad464ae88af06736ab80912 100644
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

