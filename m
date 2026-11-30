Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035047;
	b=JXfNYaoXxllntYyrLplpzyM8xYyuy0EvWz+K6mLRmp3U7vEbyXNC2e5aTG40zxRX0eMD
	 FqxlqkmR7WuPVpacDb9ypLwMl0kule+lWorZfjIZ1BTeSvYiX3/6p6xlntTWgEyUK8T1w
	 CD5Iv/J1ySyJQhh+WK8vZiQzD0xz7oxZWT9rjyn3tfZDqym7OmUyFuFZ5wnuSlTTfmr/M
	 b4Xov1xFJ8T+8+U/j687Z+lhgrorwTfQPuc70mIZk4bMFQcZoQCFMEgnbe2/+k4Nd7ofq
	 3q5rhbo9c8UAewHwqS/qHkfHeFoEiHLZgwhiu6mT+NA/pPPu5NXalZsf5InXy5FdHiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035047;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PJA7a+OjvUXt04rRNFJHP05HDHbK/ArDI5w0rz95R9A=;
	b=SVJoTj014uxLn/U4f4TftFfEk7hJs7WenPyzaWO9G6a1le2lX4Uar4LQPwlBKSiUKpn7
	 Sv0Y1BocxENaPm39FL4oyHQ7d8lYh207PM4JNJZ6JHirw0u5z4F7PKbHKs6092U2tKU9D
	 2rooeS4BTG7ipfY68hUCSzRLNYAwrHCUILQbMmbwYHixTSMd0OxgljQfGKgHvO9kMbjo1
	 QpNg/FHmN/BwzReYD/hbYqSIV8kr65WUX/qVjlpiGqCbZCi8AUGldRubMSZNVcqwNz3Fq
	 C1aObbjqZFLOy6nrd775R/4w/HttRT7bgXuump57/tU8zh64800HuWTwmGw5eTb+IGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XGkvkkef;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="a/fYTcUG";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4D40606A329
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 10:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4D40606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XGkvkkef;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a/fYTcUG
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9XeML3935037
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 10:37:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PJA7a+OjvUXt04rRNFJHP05HDHbK/ArDI5w0rz95R9A=; b=XGkvkkefxY4iGi4G
	kC1oc4wVHGgEsoFsbmPou3vA2ZBcGdyh7r6Y0mWW5jkPy8eP8UcdSHIvsLjkQ3yT
	jDrazZObh33YBPk+e7VeKRcLX6/iNG0WPtX/BhQM9ifMvIm/XMSH4gSVsaIWOeh9
	u5OchoBZRCODsDbKwFrvIgwaQn0rvK5SVYPMTq+onlYr3wzxnjLWlVpRPJt5UrHi
	xy8rIzLwibjmTMFsfph6CpovLRHacozKd8NkReJr5PIuKQ3CzHPH0Kqp2wCC80E0
	TVglpNl/TIVl7RQ3hFilp6moNm5TUMKboBsvm56eriIAjxHhIe+bkiZ30neyGyrd
	dTBX/g==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j8skyjbxu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 10:37:25 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-948d83322f6so997835185a.1
        for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 02:37:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796035045; x=1796639845; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PJA7a+OjvUXt04rRNFJHP05HDHbK/ArDI5w0rz95R9A=;
        b=a/fYTcUGJ47rbucfeOdxo6j/GrjC3tZ0mjAcE8C/VooTCQPiDOYojtt9rAysXmPQ1+
         P5a0eEYiBi5cRuQai+KaJkJ8auABKyDMuBwD62SG++flrWZ7dwE+fnRU6eg0L+3ReiFt
         hxf2wtxoXBTjg7VB+Ed1E7mRK/TqDP49B24aWSeju62xAeE8vNMWX5yhJJUFUePEirtR
         Hl1gIYAwQwRP/YH6zkYVXLD+FjPZWHZh79N8sI4FEoHoziw+P+Wx6I5lQ0xOxS/19Yec
         haBHc9NkA0m2WnssTzmn3yUmAc2R+AtZYz+jJxfSuYV/LlMvzPDjOWd9uo3hfkoyHmwc
         M50g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035045; x=1796639845;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PJA7a+OjvUXt04rRNFJHP05HDHbK/ArDI5w0rz95R9A=;
        b=KLFtdJFT5xaQM3dg9mRXMdHDzf5JdaqjWD/sS7+zTv6RkCvCjOv94iwLZWEuoVE+CU
         o6DfTdXrIS2KkY9QviDiuhLtcXko4qtRtpkBdEd0XRHp0L+PApSZ0CG7vmSLAutGmNUv
         Nd/LiFTvoEn7XxUvqivmYagT84NcwN/hOVAo9G0UDt+AVTIPP3CYN13K8m25aSwW3KSh
         9eg8d09AFoaxnIy0RQ30xzR5ogN8osP+Ht0HgHwnNEOntywzq3Etj+QHl8gdO+UwwK0W
         O3eGGZn0kPUj/OSbTGYrApZSCuNmemsA6O/MoDzjR3jtABjWSW9fEFD/1sXjc7Z9Lmmu
         mTYA==
X-Gm-Message-State: APuU4Z+gGXrQ2N2T/MGmpjc+WYyBGCE6teEcyZc/P06ZqS6dy+SSzPru
	7iToHlAxViUm+os9T3kJfK5ximHY3B/lmT7m+kBSjBFljCfSwMFDtMiQm3ozRLhHjDr2ynrgsjP
	rSlE1Ku+Bru93jYz+tFZxynS3z7xnsYwczj/Ivx7uOqAcaqGvm1JpRs7uq4UdIfs=
X-Gm-Gg: AZFdTZcnQ1Y/TxpZXJCb8tiljiE5Plg+AM6v+WydF/fSFSz4hy0LsP3HH8stl4uz1Th
	wpXA/4546P/X0Gs4BtOSrariKoCTXopyoBWrMszKPtURWuQbSpEhO4ATTuGx2wySAc2LITjUI/A
	N4wo9CIUD8Llr4rRNjU1Jaxe4JvXiClBVjS/2q8woJIvXLu3o9JJI/gaKBxLe4wXKDqEu/IlHvw
	+HMcGUjkhY/IRjjjC3lkS8W1ylps8sjhAiwEafb4OetUsY6x/B31lJWN6NpoaRBqNoSMjyuLxbj
	zmtjyFGNUgn4Fik0eKfHcjjSVczsuTOs4nvjBJzDuyLfQV77qpQDHx5RQSUjAGRE9tsWG9c3oqA
	c/N6wD8xwf7rZ5loJJPfSRluFkLGbj1EDJT6yZKpD8rtH6mtGjRNWn52aEBfD/9CMKMzD1ERfKN
	dxGkiO5zfEBxXcYJk9W3PUtHsXjnWAqKCdOmlsT9ZYYA9k85umfT6Irvbo8fUauBlZLBGFmURdB
	b92srtAUO//Quy+OTILfXREbMDv
X-Received: by 2002:a05:620a:46a5:b0:949:7c8c:54dd with SMTP id af79cd13be357-949bab23d38mr5823487185a.59.1796035044946;
        Mon, 30 Nov 2026 02:37:24 -0800 (PST)
X-Received: by 2002:a05:620a:46a5:b0:949:7c8c:54dd with SMTP id af79cd13be357-949bab23d38mr5823484385a.59.1796035044494;
        Mon, 30 Nov 2026 02:37:24 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:6046:9c83:ea4b:ae9c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbab390cf5sm486441005e9.7.2026.11.30.02.37.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:37:23 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 11:37:03 +0100
Subject: [PATCH v5 7/7] i2c: qcom-cci: Build command words with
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
Message-Id: <20261130-cci-imp-v5-7-d2ac891f2bc6@oss.qualcomm.com>
References: <20261130-cci-imp-v5-0-d2ac891f2bc6@oss.qualcomm.com>
In-Reply-To: <20261130-cci-imp-v5-0-d2ac891f2bc6@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX3u8NpL64v0wB
 MfVRVg2HQUSRrxvlNF+fM1V5sbYScHZGh57TjRTX9pwPohndPCrxlMjH8K5SGBAntqHTgnoQbGi
 1XYXJ1yEtp5qnY994nAuHZqz/sQO6u+/dVeKg0HNqEx6pmqP/JlueqdYm+qwEe4GlRBrJtcrZYN
 KE1Fg5KXg/Hyuhxn1hGAM8wOSQS4v5mFFxXmrTenHGInl8HI9LymlKZ/78VuFPgpkmv3lseFzRx
 yS/UvkNG1C8oJe+rlR6V7YAjU3CpEI5x4YMl0ZY88uXTTMQZrTDc0XOrZhhhmjtnUX6/ZnlMZQY
 ilEnB1Hr2B1eV9iQPjrfPOU2sSS8xmJ9qoL2vSEMbWmid6YtQJRtNU/OHHnZ/tjYuT6KF9TdiNH
 FnNn1b2chuK0qfum3l8ijlMgtIiWEljSe5OAiG1rG0fcS2H4OFDjKavyUsI0kVd7Sl6W3s+ltf7
 eb5wRd6Fb1LS/eItaGg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX5S1hb3yCpyTe
 c744neUgZeNkIalo9VII9Y+er1iQjSFtwrvZkk6kXSfIlQLEhULG18RtaDlxl02YvNA0ZI5Zivy
 sITI7wL8e1a60CFlOIF+CHez3lQ2lxc=
X-Proofpoint-ORIG-GUID: WdDXUfJpGNYbFIvkXM_EPbZDXnRbHFT9
X-Proofpoint-GUID: WdDXUfJpGNYbFIvkXM_EPbZDXnRbHFT9
X-Authority-Analysis: v=2.4 cv=Ie4Symqa c=1 sm=1 tr=0 ts=6b0d51e5 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=aws9h2sAfGIhmysyGwIA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 suspectscore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300042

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
index 613156644fa3cf7fe1c8a7f75a5267864fba196a..69a7d03478e5c34d3859895daa084302b23250f5 100644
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

