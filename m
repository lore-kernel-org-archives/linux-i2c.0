Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906034;
	b=AE3m8E7u/O3JZd+xMjhg5uOJIdSrKB68kJU8cyDEnZ8G64NNwgmcnn4KB3J28qs25mOT
	 S4h9aiAo/gB1lwDVq0D4dbRWtkhvRSBmf5SmUdajElLpoXf0rN49muLvm3HRlAwr3/KSu
	 tGuUqJ6mqejv7kxCGNPMUfFbsCIGjKatgiipAsmSmnaAufT+0gQMxswoaLN9+i0dsFaoh
	 eYWAUgI34TLemzTd+JCIUNp+8d8fYG4gWL/3DMYEHWqf8v3L11Lqv70lVndoCdR7CoJwg
	 NqKQCX3+xCJ+RTR3akip67V95shlmGx8GLJUvOx7NlpEolm0YR0jU79/gF9bGb+92SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906034;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nFEtk9zpXAoLov8Ao0+2z1sIePNryUcXJ4NBEPPld3o=;
	b=o8zH/DLCFnLdKqK3ONX4P+vROjzF9Npti/BJ3vSxOuWEoyqp5xDFncPHlCuvx+Md7Zsb
	 G1Sm0HskeYx8sa9e18diIARq5lQf0ZPo8UF5IQBnVUbWOie+5PFVZ/U8azwrfDBlyovD8
	 jwu69NiDdeJPhfzzG5UbxeZzAmI5b2zibrswNVFXNUQMfrygo8Ciw/ZqdQ4f57mxIWGaG
	 Jb1EudJ1StWNLR4kIaamwAGRS1FYbJpWj4VUKLoqcBz7STPMoczl5U/AbijIK5Uu1hKVP
	 l0oNqSZxPyIXKmU1yE8zHpO3hElDGe3e10uxp5V0SZgDSiW/W0X5ba/fBK75+l8iiEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="P4uVlg/u";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a32C2rMD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D389E606A31D
	for <linux-i2c@vger.kernel.org>; Thu, 10 Dec 2026 12:33:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D389E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P4uVlg/u;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a32C2rMD
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA8KDAj513318
	for <linux-i2c@vger.kernel.org>; Thu, 10 Dec 2026 12:33:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nFEtk9zpXAoLov8Ao0+2z1sIePNryUcXJ4NBEPPld3o=; b=P4uVlg/uG4XCq+Ae
	8K5kp1s5c3rqjzPZBbKj0Uxj1XSO9shHl4HSzr27N9WY+ajUAXlvcgfLjME04CKe
	oh0mr1J15hJ77xCTeQmrHpDdoFw9scFjo9VLOeUjUUhKjO4ai+UzwlyU6/RukTM2
	cPXUiRWOi0IEVqj1NzXycHMUb+rGgcsLFkhepZxmIGccYylqbQW2ZeDq4hlkoJaK
	m963pJvAVw8poIRHbSO4PAGjGPmTN1HDE52x+cQKE4ccDhyUE7TuC6l/JxTfXZEz
	mU9Klt/hUA35Wgto2qlyyJwlFGZMNqWpHAA39tMuqR2g4RupKC8mR4d1zGwL5pXB
	YPXdAw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfc0k3r8p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Thu, 10 Dec 2026 12:33:52 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55c5caceee8so9761241cf.1
        for <linux-i2c@vger.kernel.org>; Thu, 10 Dec 2026 04:33:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796906032; x=1797510832; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nFEtk9zpXAoLov8Ao0+2z1sIePNryUcXJ4NBEPPld3o=;
        b=a32C2rMDOdIgnhFBX881xSi/q9cOdJ6zUE2C8sOjt1MGOacOplSfPfWnO6vZtiyVSL
         MjezHJzEi1mIfXwu7rb7rrcNv5kIqiBLtAulffsUYgj/Qy+4y+7zzvor5yvoRF2nN4Cn
         dPOntF74em/rlGsabi14AsPflqNI4bCtsiBgOcvLLPkF2XYoBHHVxOdc5LNmHdfhxIyB
         Ot/3l3OFZ1/CmFgaMkQVTjRIkssaFM+BzZQeNNejcbtvANJgr697f1mvaGwPaHTzzp5N
         7c+6ygNF0Ea56QSdyL/QAfg4inHI7Qj2m05uwZJEj8DnvpIAnp6Z30wbeoFcuB//CdH0
         7gEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906032; x=1797510832;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nFEtk9zpXAoLov8Ao0+2z1sIePNryUcXJ4NBEPPld3o=;
        b=UGMcjJWv1Bud/fbeotXEQW5HRO//PNAVyDdV8GbtVw8/yTZpW2++QZBVV8ypIYMWb8
         JP00njOlHmQ39rqyuDxwM0RFmK0qxO/CHhdyLftRiFwlbxYKDRoqx4ttQRiDTa+nznm3
         GcwyHOvtEXGhY+Hs7smSR66Gcw1IYoU0B4VTeP1lHmJXb/uhVAzJJ4sGSpj3t/qNYZEA
         P+qs5qqDY1UfAE4rUwIgTrBwCBj7ZjQokEudPC5jWNjxTmKuQX0CGY1ZscNu0WOx1a0v
         wxkohL3+Alk4L3iGgfIHdtPV/lxDeD645ueR+vydg6MTByPR3OZD+qqcI5YslhwDACTV
         IZqw==
X-Gm-Message-State: APuU4Z+RsARlRuLJ8zW/aoBGJDdl+mEsfHUXJJ6+Zm/qqh1PpVdyATFc
	1yZCphpkoOzNElQQlVqMR+lqftWxt95brzoIVtXNAxHTDNN+0GeZVdYsRrRigxmvCV/ma30TQSj
	o6pvFUI9QFzYrpcKqx+qa1tsem0uWb7ET9rTpJj/3KFrxFpfmtNfK1LTqV6I696E=
X-Gm-Gg: AZFdTZdu2tEjc9hbw0qGoO3uVXQcFqTjLI67pvPTXSRrNulENBiZxgAamWhRka7VUj6
	r/X2cCkLqAgO45Y+BntDlLAhv/psFRki7zcDr2irAdZ8eKaosdU+i6XNdEQd9DQ76ontIRBDypg
	rPW/w6GDsEzgLunhW+iPCjAPHhfcClPneBhhLjD42jPb7QDiAX7Ck+geYg5MaKVLkcpAaTrRSqD
	edIfdKIenMvA//rxtrnLcnzLZLqpPXtFgcZW01XiO48zQuBNeXRk2vQYX3rxzE9dfczIBnuYHki
	X05G8geNwlsDPS/ZVf6wFkud2bNL3uZn2OEQmU/X1lDnmCbtH2H775EYufTObRGKA59qVJjylIh
	FflR1bfT7U3IUnxQiQZXVYUFG2TuqWmG+0zTLKP2mtVT2YtHKmgG0CRwi1q+vemaLLRTpmE/Xx9
	4p3DUw/b52wLnlBkBRpadSTJ5XMvnZrsurMAs4WYszzTIc3VMbVxyo3m7ghobXS5FRdb98X7+fy
	cMMi+/oaT3TXwyBwdoXud3ZFt3B
X-Received: by 2002:ac8:5747:0:b0:55d:1db7:3ef2 with SMTP id d75a77b69052e-55e7da8a464mr81915791cf.60.1796906032115;
        Thu, 10 Dec 2026 04:33:52 -0800 (PST)
X-Received: by 2002:ac8:5747:0:b0:55d:1db7:3ef2 with SMTP id d75a77b69052e-55e7da8a464mr81915381cf.60.1796906031641;
        Thu, 10 Dec 2026 04:33:51 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:34e1:94a5:f7e3:6faa])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1be4dd2esm53704295e9.10.2026.12.10.04.33.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:33:50 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 13:33:45 +0100
Subject: [PATCH v9 5/7] i2c: qcom-cci: Add burst write support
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
Message-Id: <20261210-cci-imp-v9-5-2c876d45ebe9@oss.qualcomm.com>
References: <20261210-cci-imp-v9-0-2c876d45ebe9@oss.qualcomm.com>
In-Reply-To: <20261210-cci-imp-v9-0-2c876d45ebe9@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: DvoUShKlHUgxc088YofHPnhzNfWXGj2b
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfXxlUHFnDoDK+k
 XF0bbpHmLg74tRrdFyJ5m9HYR+miWj1uGmtQOTvhV2953K8mVktHqIUjlcAnKiNpog/Udw4EEAP
 bb5s6iuBVWsxvb3ncSq3eWu1yfTb9eI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfX3wIBjn1CaBhG
 Ruuf5wmRvu/BQ67g1nSMTT2HkcrzJo9FkCVfkX4QFH+ul3ojbimJWvsHeDM/7ZooXHFBEsosRLJ
 8vaNHjMHdwWiLb1D0KVQm9C7HEH9nConzOeo15xq7M+Ks9qxqD0pI7r39ili5G0xm59VPA2MaUf
 WK3MNEIz3P4inGgIHkzDwkWR0d8GonJH4Uw9KuEy4VjQEz11JH0pWniTV8siFv59niBa+/zeOP3
 TnynCLpzV+6iBOuZp88FXmDtQ08fFyP9FhWRa71PmtOfthPC0dS/tnzQBsYMyc9cbj8oQe7uNYx
 weRIaT3tTXENg+cHq27gClluUsZpeXmAe6PjnDHTESPV+RiNEGUsjRwD3GolAHjp54CdsoOe3/W
 gXLfo83fpws8vtQR4pDg7owpcLLLbYm6gGv1qZdExT/tRolTIp7nbFqqFqFhrbVEsUvEl87r3FB
 T+J8TZ4+B1fqYOWD/mw==
X-Proofpoint-ORIG-GUID: DvoUShKlHUgxc088YofHPnhzNfWXGj2b
X-Authority-Analysis: v=2.4 cv=LaOpeTfi c=1 sm=1 tr=0 ts=6b1a9c30 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=Yp3SuMTfTe4RQKdpiVsA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100049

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

