Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035043;
	b=L0VnPgjAQWoxvhUKavuTw2lyFEnQJeF9YG5A/ihRsS2HjT8xyJiPJ8ofAlRcA8VODenZ
	 kK7QYCpkS6LWLlZjTSo3HN696jXQCfGoMwfFCSltZSCWMOUk1dRWze0/jphtUgEHhwUv5
	 uOuNh01z5UoMkzjzWvZpLoBzr29v8ufw4zSTMMJxyziI4wx9k2U7mtBH/tCkkIJw9Fn5c
	 oWWcyG56sQ2BT+wYXhz88Jm3HZrUUhPIREyG/80XxJmitAyO/+5zsgDtIkQW27syS0i60
	 JPulI3vK6wHP6PLbqyhX+HsDSylQK1pvdt5p5w8kgG8I2UFhnKLB5VmQhWQxkFaxXVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035043;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zIAwCxt7MbLQ0OShnaMC/+FYwaOfw3/hRITBRgP+/p0=;
	b=bLcYw+Idsp/vWtSqPSxLN7Y2nXKVliqGJQWKib6Xvi0qwVoUCvCKxLdKdOQqaxnY/2vw
	 Ce6P4OKpPnAzA22SzmFCsCxP1Mm5ELdKsdjocwBeJKQMHfywqfCmAHFVNqaUV6Gv8lDM9
	 9vTKXlccTRnsJeiARQzyu8M7gcvSdlfhBh6g3iL5jS6K6yYpvedQjC4JFiicj8LNk5mto
	 YICRFOkfn9CCOdwxBQGIv1OsYwjXUW1SZErCi8JWjJ3Rk19/viznVbu8uFjcWHw4gP84D
	 uLw3g7jegUQdI5KFml1WAuqnzjuaeR5hSrO1R772/ad6wbm1VfvE/MROHO5ZqAWhy/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y+2wX97p;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=epVGBxyU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A7F6606A32C
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 10:37:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A7F6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y+2wX97p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=epVGBxyU
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V0LO2004036
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 10:37:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zIAwCxt7MbLQ0OShnaMC/+FYwaOfw3/hRITBRgP+/p0=; b=Y+2wX97pz4WNlHO9
	3LN176iLjvhZ/6X9lsDra5UsmiOWMbHFEPpBrnqorJQzA/HZGlmWaDWdipwCh8IV
	YgsleUIiwhX1n8gORuZZQnKppcrJ00e/PGb38AmkyxUfSyQdS8YgSVPENxewQZ1J
	zv6z59LpMxcdqcg8z87uJJwlr158Hs9gV0t4aaT2pXEDALqCI8w6DKMSBSlPg1rA
	K/GneuiwxGT+rif6W9zI6vdA5mhuQKVZxg9Aaqz4qOHAlpXIPtQWUUQxu0PSoJ8D
	ozgLj5oJYP6KQ3k3QJw65ghK8h4oSi/gvM39ko587pSjdtYL2P48xhkPbxHBQKRd
	Irp5/g==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477gw3k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 10:37:21 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-934963b2bc0so1756552185a.3
        for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 02:37:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796035041; x=1796639841; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zIAwCxt7MbLQ0OShnaMC/+FYwaOfw3/hRITBRgP+/p0=;
        b=epVGBxyU7o/uoxSTcJyrCuE179wYTVeHrCdgR6FhCCk6l6jXH9GVovw20+SgATOZEm
         +UFOdLeVMStToZ2rPyD5wB2jB053q8chIA4aargU37niYZPp1OVvEGCqSmXpR0qVRkck
         uHlFgnKu1amznP+3TSZ0C6aMDU0+8gyG7oVQZGPqyptuVbQAMXx++0GwvJavM3lvAxZz
         etEcaTnRs9RkLhGFFFrRDWk1clDUZeoQCKMh8ttvFcMeZtbmB1y5kjUZDo5saIU9cVZX
         EqdAlrjb8hpXm8bXE4Ze95TWOMqFSZweCNvltbjZ3Jzb7WDc7t9Q1sgDFRMGgETi3/cB
         075A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035041; x=1796639841;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zIAwCxt7MbLQ0OShnaMC/+FYwaOfw3/hRITBRgP+/p0=;
        b=cXpX5XBS09v1AIH2vxeFBOpvLRlgPu4DvgoQ2z6VYPjCbFGDn6vrhMPlK09HbZxuPl
         fPk+u0QeoZ3ybv9P+GwJMl+vEJV9M6mrGaifCiyPOQP3kEZd6oMEU+HU9sxYe5LNNAS6
         Uzt93Hn6b0C4QTJK/a0KeJtJazoX3ma3AmS55057DLUVwLeUUrjqL4gotbNveU5+aRWI
         gNUmXKTZFtJbSBqWETrlXimza7Cst24fBazU1y4oQO0F/D39qoj9H+JSD23UcxuxW5dA
         Gb4zKQcmGwvb3DIs4OgTIsctiMd3VSjLhsP95xbNX7oomfLoObNPasEj18f65yHGPt/p
         YSdg==
X-Gm-Message-State: APuU4Z+IsDraOTJPGeGlq1ZMyO0TqV4N6sYhqnPR+U/8oavM+ryW53fp
	S7LSUvAWPHSP5R6wNjnaMlmj0dxdVOzwcjfkfRGcEJyuCE2kLY+3eGk5ua0yHovgcgu3HhZ3y0c
	vaeQi5+rI+CIH5D2S/ukubc5Agpwwm3Ce0t1dliSKPHYx5OXXpVHJaCaTs0DqdNY=
X-Gm-Gg: AZFdTZejD/N2WH4mkf7ZkqVxXgpR1+NfX2R4lA9PPJ/Pui5qt8+oiac57NAa+r9TGmu
	0ljPX4OUzrBrMB/dzEmEvMUOD/cgVHRBOFlJFJi2csOJk/baA8BnHNheTuZt7VOUrHCigWIwzel
	sQ/UmWYod355ZwXoaNENGB4uZ8MikeR+zOyVG3iskyr257lca1ScVXBPXJzSg+RLkC4YlNbYaZF
	F0IzF6XudYXNJYv3E1fl0+MHRNrJ3v+w0Q9wut5IlnMbMD4Yyhwq5PfXXW8//eItB8A7bHru9KG
	J/oQq5Zkt3mjsxlKrCB/oTSwRp7F0IGB874zaOCmm7CH+aV1VkfqHfIt4c3PjMaOxmf5WrVMvrQ
	VXmaLP5m6M7M92itxNVdp26MbAdmqZDAigStsAWr4HQkcOV8tWKzLqJ/kjtjULh2uAkmzv075Qt
	DcLJfst0zi/so5BHSh8tSDWmyVChGlo9yN5iTaBicjeZGopIE746qcS4uviRjDlxFGa1ftxf8ky
	ONjySGSMIGtbgTEieQVgYvFC63K
X-Received: by 2002:a05:620a:6910:b0:949:ac4e:fad2 with SMTP id af79cd13be357-949bab38112mr5732837885a.51.1796035040772;
        Mon, 30 Nov 2026 02:37:20 -0800 (PST)
X-Received: by 2002:a05:620a:6910:b0:949:ac4e:fad2 with SMTP id af79cd13be357-949bab38112mr5732834985a.51.1796035040292;
        Mon, 30 Nov 2026 02:37:20 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:6046:9c83:ea4b:ae9c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbab390cf5sm486441005e9.7.2026.11.30.02.37.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:37:19 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 11:37:00 +0100
Subject: [PATCH v5 4/7] i2c: qcom-cci: Add burst write support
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
Message-Id: <20261130-cci-imp-v5-4-d2ac891f2bc6@oss.qualcomm.com>
References: <20261130-cci-imp-v5-0-d2ac891f2bc6@oss.qualcomm.com>
In-Reply-To: <20261130-cci-imp-v5-0-d2ac891f2bc6@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-ORIG-GUID: HYRbc5LWZgSSBALcfh0xRfy-7KJyubh-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX+q9CN0PfLpbW
 MkBLHqi2oxWf7nhBubF6HUKXq+hjOTgk+V41QjKgb9Lesn+agPLmqULv/pJ/diIoz6Go+dEZ4MN
 yEmP5hS3AsrYrVymNxjwtrGLTpmZSJM=
X-Proofpoint-GUID: HYRbc5LWZgSSBALcfh0xRfy-7KJyubh-
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d51e1 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=Yp3SuMTfTe4RQKdpiVsA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX83rWqr7P7l8p
 YVkw+SSBQl41rfKZSK10NbSIMNemX6k3KDMhDO4zXbyo4oXWRxeocczkpPUobp3C282slElFe1x
 fx1rSP2t/VG3N39VJbxKpmXe3e/tc8erE52PkExKkj05rVbR5C0jv9q5SKx9s15unCyPX5b8wm6
 wyhMlRm4GQkBAMzomdZk3BSBvk2TsVEs1WZcfkgSr413ilZQGHHYp3Ae0OR/zH21HpNAAuCc1fe
 oPK6gir9H/YJYhf4ZrPQ1b5kccWZbtHVxlquDEX3yDu2Rt+IDhnHGEWKiSowww8eWnUBLDlXWFL
 UAif438veOvsI86yJRwKu5f/BfVL49bSb6JaDccqXjKgqSIy7qKkqBzN0RBjdyPIqrvihqpKOkN
 qgYymstFZStsFC/KckxajkOAT4rcy5X4sAlArYKarmsZ/7c/a2w6aPB27C1aTs8dIV/zcXS9pgI
 c9OdHfl/bOCHcf9YRTw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300042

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
index 02e170182357fba4cb05113c3eb9665cc03ebad5..5bb39534578e8887a7bf54e9fe219a58433c91cc 100644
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

