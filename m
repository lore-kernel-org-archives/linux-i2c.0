Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657535;
	b=KAosM0m8KEboUAwRfA5jg4int9XkqBxFt7GOOLHbAA252Ncjl/c9eh6comm3jVQyW17X
	 NwUoFsBuwUTPcTZwLUoSQpQhESRty2Eg7ZOPRheAa5MR2oJSu+4ywM83gvUz2IY6cCAfD
	 QzyKECa5BOywWmAii6PXy0+VGmpcLlRjl1fiEfdLEYaDUIm75ED78FiHK25LdMDzBcLqo
	 YNJa5X/sYXOysg2lL6pLEZB59YBfqP061/8e33cJoanrDrJamUhFW3UW9MAxj0XRBVbdD
	 Wx/2llDcsVh5cYz4ATyCPn32JOo/DKcyVMWm7U38Z9oL4nnAE7mQXxwQ80yVnDpCnaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657535;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aE+Sve2V2Fpw0rWnIgTOReXM0IJGVGsFxCINv7IMce0=;
	b=Xi34MkgIYewZS+4ku6vEoQwFXTzn/nNvDtKYGldweqZDdUCn5DaAM36eJaMMXPo5F+sT
	 WUmJgtrTI/WWQ/tuiD9NIwaFpf7Sq5ba1lg6nfu6VH2GTNGDb+KRDY083134tNTAYSc6T
	 Qwuy7K+TLk7aKKKP5DDuXXEtgeMR/KHsgAIKbvLGQQhWZJqMFIOUutGflNxz6oM/46Ncd
	 OTr1XTm/q4AWj7f4ZFG0QfcOCb/a2ztQLcqb6PQ+a/X3P0z4dQu0cosnGXngdBQLlFh8P
	 Zm1nv0EvHGmpaaoRVJafplVBaVgt2tUdB1zcn3vpkiXaeO4UuFwu+uk290s/5FxFc4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fc6vkwls;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AkIyGyeB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E704B606A336
	for <linux-i2c@vger.kernel.org>; Mon,  7 Dec 2026 15:32:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E704B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fc6vkwls;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AkIyGyeB
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FUxHj4028441
	for <linux-i2c@vger.kernel.org>; Mon, 7 Dec 2026 15:32:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aE+Sve2V2Fpw0rWnIgTOReXM0IJGVGsFxCINv7IMce0=; b=fc6vkwlshSf8Lrpg
	sh7p0f5CgkRoehV2k4/QrRvvsma8v9mpTYfYyooIl9N08bySrH0xyW2Ezy81YdUr
	UZvCjwJa84/xzg8hVjDx18TqmjY1cvVK5kf2vDWL0kK3QJVlZkcfvMk93zptnGeZ
	2ysFhtOfCDGrUwsZQfQUgb+E65dj94VI5iPsWYd9VM9xk5bB4j5GGIVLcqxMtimO
	Nttq54pLw5a97VT7NBmIe91GVLTSLKmvK6ByFsU+2R+3tRnX/tBpxrzatTMT7zV7
	b/4PjP9P0YRv1MbnWZgTTIRh+obsHadtNfG8KT0YVgPI9IC3/6pc3icMtGVhx59a
	zdhDLg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw0e8p2c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Mon, 07 Dec 2026 15:32:13 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9496ff065bcso393578685a.3
        for <linux-i2c@vger.kernel.org>; Mon, 07 Dec 2026 07:32:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796657532; x=1797262332; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aE+Sve2V2Fpw0rWnIgTOReXM0IJGVGsFxCINv7IMce0=;
        b=AkIyGyeBpdkxMxLjSHEJFlHA7jSp+tofChmiZdFIwV8NBz56bCpb+G1uE9DKHETN2J
         6F5sMX8XnX5Psi7y804R5EuIhYqik7PINThtr75SVcq7S6nXCrmI8qrwgFtExJn/dRq4
         MW4z0jvUcYwLLUYX3Hjlgzb9qEwCJdituvaf+iIpMdNfi2NQu4if2zTpd/YvABm1e/kW
         DPZIJP6HxsZQ3UXtM4471/cUZIlVipzGh/qLq9lEPWbJOdWJmroI6XG/YHB4LMZ7v3KU
         HRCPwNAGOr8ATFCxgbWFn/njRCztfuGZfNHRCY0o6KSAglK0n2Y3ym1ny7t1Bz0CX5SF
         OVXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657532; x=1797262332;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aE+Sve2V2Fpw0rWnIgTOReXM0IJGVGsFxCINv7IMce0=;
        b=XuI2oZeV7orinajfqZ7Aucv4Rd0xWuYFQ+LKLrRdqJvl398c7kgwFhgY3upIPTVKap
         ySR0m9K+pRW7Feq906sv5KHLY5O74QQE2Jt250Whjij3108mxgqcTptO/rXwrTsioKp6
         HVYW8FdpRFAwG+NW9o99s1KDyztCvm9rgvXQRV9aDkbLrygjWak3Bng/cZX7yRNUbsV2
         f5Forfb3R6wQRDoc8OjidrUyLy6oRof5oRvWxijA/pmyi1a1PXJh6h/2oIJiyL0E+GLz
         FSu4HR+rEycEyHgN7aGqKINONZJjs+jwNa5krwsYuZYMQ3X+OSs8QhBDcJXkShlj2j2I
         2v2w==
X-Gm-Message-State: APuU4Z8SbTJFjnKxS5gUiQGygh6xzPowgfsXob6rPQRw4U2FEphBArBD
	4maLyiF/druHmZSKdydcOETtpxcal7wbrE1rmmo5clnnCfntq8etKH+JNuBLhnweuOmZb8HTB2w
	p0cmkpGmIu1UwyKqU9GJ1+m6Qw6pO0/GrT8dKPhPd/vh/4FgKQJTVvPoA0CTeWbw=
X-Gm-Gg: AZFdTZcm0glMYWOKHFKmYGLGuQ4APkKHbu8DMwehkngfvIKTr+JoW+9iKBAyCfMhMWB
	4PYS2xiu036dmeOfynmn9cRmkF1q36+FNp4kU4C7EDwhIaGwgBgi0JZLY166r9y77292DOxcP29
	lhl+2Wc3aUeB+ToNVFA2piaJ0cEMcpE8Ltf86iphHtg2vsM5klNo1wL6WZsvjMOM2hBqf4Hmhwf
	ItVYuRiZbWEANnrDWyfPCoZuQp9jDYjuX15Btrb3BoD95JQHujaf8Y018X/wyX77NVtuO1KII31
	VvtZMCrJgoggYZr4pS1VWFpoP+CjZZWfwvccjfJirZ2iI1VUvRo44dQBdTAW9wEuh+ZjA+LVvuQ
	3nauxi+5vvF6l9UuGmljSc9R1hZivvg/aw0l0HkXGAsVUhiRJTTa0lfsYoSFi+R8e8xJGlKp+Hg
	rvNolE7xeQTCMA2Yo5xC0Caxu6ZNnH7lb04i30L6plXSf1J/J0ZhGsqw2t8PnZRgXfuEKExr0AS
	HeHg/3Tw3Ft1KnV9lA1XAUERxNz
X-Received: by 2002:a05:620a:4413:b0:949:6fd4:354f with SMTP id af79cd13be357-94a827d7799mr1625424585a.18.1796657531956;
        Mon, 07 Dec 2026 07:32:11 -0800 (PST)
X-Received: by 2002:a05:620a:4413:b0:949:6fd4:354f with SMTP id af79cd13be357-94a827d7799mr1625414685a.18.1796657531267;
        Mon, 07 Dec 2026 07:32:11 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:44f0:75fc:4e29:8379])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00890f4sm407962345e9.8.2026.12.07.07.32.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:32:10 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 16:32:06 +0100
Subject: [PATCH v7 4/7] i2c: qcom-cci: Add burst write support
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
Message-Id: <20261207-cci-imp-v7-4-7a2f2752758f@oss.qualcomm.com>
References: <20261207-cci-imp-v7-0-7a2f2752758f@oss.qualcomm.com>
In-Reply-To: <20261207-cci-imp-v7-0-7a2f2752758f@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-ORIG-GUID: Cqy6XArMSiAL2zpygjn_UMRblGfzi89Y
X-Authority-Analysis: v=2.4 cv=GOSdgeNK c=1 sm=1 tr=0 ts=6b16d17d cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=Yp3SuMTfTe4RQKdpiVsA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfX6Q7hkYB4VyQi
 OljkzuQbo3XF7My6sJ0VYJ0rpVmxJOIGPMdD/VFt6yO4BEPEfaNyukDQ3iZqSq7eXhKDez4BZmy
 HiSFlnCzIjtVAm9DaB6CpRX2JA7BOjRQPTnmw11s8nxuf39dtmpBrg+DrxCcW2smJFEcPI0YLk4
 5tHqfgO/4hVrPfVM6JMi84iqwjzNlD0T8fFaRyvEt7Jj5a+CaNVNzgIBAnW1Jrz3yRJZDFv8zyh
 d+H4C3dY08NhJHg/T9duGLvCNCAODAVG4Hh+2PJL//jFbHFfH4LSS+HZV4rrj/PeovmiA5jEtUO
 GYJ+FeFNcEx0FbX+bbuxrhQsKbqkNS76/HUISevgoirZ7/9LPU48urbjVnAkAYbDxD6su3uO6XP
 EC6Hac7nSxm5xWIC3BRg/FrDyiSUXTgTRs5rAKk3dkVcR4GfU4cDe15ElfgbAhRiLSUoRubCUr/
 FtVYdvWlEKTl56b3EZA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfX0x2rb8cBeiNV
 PgyWHn91bMoQyc8nnlGI5BbEIdHzyqFP8bFPwEhw+6+8BCGkcwXMzQu1t7H8kbZohP87PJsQBlm
 G91lWOEQzi4cx7oxb93JTxY4JpkQAo8=
X-Proofpoint-GUID: Cqy6XArMSiAL2zpygjn_UMRblGfzi89Y
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 suspectscore=0 adultscore=0 phishscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070051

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
index 97827257697cbcfd7ddee94def4ad88bdbfd6acf..e7c8a3969319a6df95450074172d33c2ed9358a7 100644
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
 	u32 cmd[CCI_I2C_WRITE_WC] = { };
 
-	cmd[0] = CCI_I2C_WRITE | len << 4;
+	cmd[0] = CCI_I2C_WRITE | (burst ? CCI_I2C_WRITE_BURST : len) << 4;
 	memcpy((u8 *)cmd + 1, buf, len);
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

