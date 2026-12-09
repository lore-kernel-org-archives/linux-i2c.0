Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828005;
	b=gg5DpilS/jZtnutoJy43lhHpCCyi7HJJNmXBZLyk6yH6xk59CPDcYGZkGQNc8aK5O+Kn
	 yxnFmgIZ9AxlJYVL2gSYF4qsbh1JaSrqrcguwx30I35G6dDs/AjuQrhS2yNeTto+Kl9G8
	 VHNih8atMpoYdIRdvqw1WeeL+Z71R1QaGiFEa+9pjDpJVQTu0e0swKZjOPbkz7hmsHPL6
	 /SyMR6qH9pDv2mbRvYYVuLwN5njaQc/VF1x3eLcTaE+gg38a4o0PXQVVxpBO54HML9sqp
	 ckEISW3K96PaD+DDl3LGkBAgtjS42hJ0tCgD1OVxp7ytPK3tQrYibJGWVhozKWXnfdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828005;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NJAWZ/g2X6LIo8qZjtvJxMvqC4p/QxxWTCbOXDxPNYA=;
	b=KDkFGc/JsDSPSVexXzu2nlpdvcMZL4EDCf5RYmhUmFn1Hr9iEyNpFX0gWFFwrTviJT9V
	 I4Yo9Xf78f7y+556M71PEVe+LxOYWoYp1EeciuoY+1tM6QH9Xc1HDvO+85pIOJ5vl8Bvc
	 eO/CJXfAWr+3el9Hb3zwpmdq32GvrKH3jQfodO1Gu5KQiP7qzT3bWZcYEqCMqk5wNws4e
	 BT+Mj86OLmXJATd3zNtViniVbeEz/Dk8lWAH6gcQZ2iO9SCMO4gZK1UPrhAmp0RrCRi8N
	 UgN4kA90XNxdYWtlXvv47DJl7nIjMiI3Yk0v2lZ/5ZvSX2pYzaZUVBuAyfnbjOqECqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=irsxOzVw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fq3xRUjH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 788A4606C38B
	for <linux-i2c@vger.kernel.org>; Wed,  9 Dec 2026 14:53:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 788A4606C38B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=irsxOzVw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fq3xRUjH
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9EMGo82019505
	for <linux-i2c@vger.kernel.org>; Wed, 9 Dec 2026 14:53:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NJAWZ/g2X6LIo8qZjtvJxMvqC4p/QxxWTCbOXDxPNYA=; b=irsxOzVwkaw5Qeq2
	LwfN7b4de8IG7Qz0IlwezTy6XXSZSQChlM7WvGt14aECce1rO6V0aAI01xstQl/E
	V8BAo/nP0y+fQB7WxS7P5h9zYYuDMiRPUvG/MjV1E8U/90zIz4iKtSxW5axa3pqD
	o3fLvO4pwloSXAcbYqz0/NjGfnv08T+1zll3eJ54PZb1MiunVApcdjKDqex1uwcB
	lDkrQEzBYOKNOS5SqsaLau/2ToNzqnvcUzr4hhDqPrMMbAzBFtFPYR7f7NSLFaGe
	4FL0VHqXvuzfhxicgIcGqq32xixUsLV033L19DmzFF9KV+028alDky1a/IYDQggl
	o0LhDQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pn84um-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Wed, 09 Dec 2026 14:53:23 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d414ff1e9so24354921cf.3
        for <linux-i2c@vger.kernel.org>; Wed, 09 Dec 2026 06:53:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828003; x=1797432803; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NJAWZ/g2X6LIo8qZjtvJxMvqC4p/QxxWTCbOXDxPNYA=;
        b=fq3xRUjHfWHEYJyUuDBtr2zrxhvq+7nEaC82k9VHKOfs6CJPUEp/SP4eBNewryJ0Il
         SMCkF9K1j1BJenfr4v0vPzlBNl+7LSYgT7Q4xQ8CVUCgPMqRLUb9EyNLfZka+P6++StJ
         ZCst0/8lJx9m/mbmuv1b/6PyTG9TbnzPy4FptmErecsYh4pk8PVUvhnZLKQZ0RHYKDVp
         86ORerVTfp6g8M0NvezEQxMiROz/m07EjL9HGtfIGdouxFSV9wJijQ7EJtencgBR2At4
         R5XZ2p3OQ3R6RY71JTtWqoq9c+Upi0ubhBypcb/GZb6Q0wyI5hIQKsrJD+ER7f3OPHU+
         hadg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828003; x=1797432803;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NJAWZ/g2X6LIo8qZjtvJxMvqC4p/QxxWTCbOXDxPNYA=;
        b=mT3OWX76st+R1vcgs2e3ATg0wlvN/I3Yvv8XUv/oz6dC9mLmsHB8K4SHRJOu4jEjZ/
         TzGxHfTwORzi3m1+tEhzVz3srZ3ii9GbgcKHVqzzbuSPfmLyD/zz+yV/WDUCuFbeoSw/
         eBP950yrdVk3DPaWul++70M0e51iVma+21rDFI8+UamcIjIlZu2LTNFf04IpsNr+p7vu
         1ao2GG5vnZTCNWnduJznaa+p5h2etNPxWetZZafh7qTmJxbV/l80p5qyeNhYZ2PN/0AU
         RtJqGzWrHOMeAzehqGucJb1IL17mPNoUP5IFWU1QYuQb0coJID3ugH0GnwJRlxeCPZcw
         yW2g==
X-Gm-Message-State: APuU4Z/XNPCx+IVBLW7+/dzZ67tPso2V7wOz0rFos/+Y/rCitGeWK1XZ
	O2CeKNybpt21zJpHDBi1Xtwy9CsDhzo/pmnbO/8GA2iG9KZTayiqhhYApYDdC+zgkPdXgR7ek+T
	iJAm8Rg7/sWGRQ90K/ZujovKY5CZy+Zc/zbvhLBs8DqmxDsThXjkz5VKLBQQEzEMVAdwB7LMu0w
	==
X-Gm-Gg: AZFdTZeajSJHfXzvsJTrY3vTr8nbvGvJjYf5u5hmXDA0QFTWSDjA0RzT7jmiz5urB85
	uKgiE5BvEtvPH4yAis+VJSQMnZkeNGfQZKXB6sBpuZH27XR5fClfKW8FPmZ1HvIVars2xrm97fh
	4NavK7ggfWsChcaPJU5KS1hNv6e2MEDurrdQSuj1oKlyzoxYPc6D4STLq5grOjgEyusjyon/LFt
	7mTKcJRx0zKvw3JdJLexAMRsSTAA6wCTKCuBXTL9ZoQDxwJt5T8fIFQZivUGTXl5r1kNs0ii1WU
	BNS2smM/FAAZNOra5BPYAHyKHY/fB960VDmtt6ov4hccPV+ii20WzOQOorhxh71VSMebIPznXHJ
	xFtJ7b21tHtJQVD21XYT+xfKlvhgE4TwQWqy8ItV59vjqlhqVpJ/lAmWrW/6SQle9Mampf4DiDN
	3twfiV4Y4fYNqODP/pauKANeJ2PS1bZPdLz8BgjFd9F0Gx1+h7LOS864ydnn+izbvgemPRIBgHa
	YwAKyyF0uXaaj/MfpBZ5trmFepN
X-Received: by 2002:a05:622a:2506:b0:54d:ac62:b7f5 with SMTP id d75a77b69052e-55e7d8ca179mr39493401cf.3.1796828002546;
        Wed, 09 Dec 2026 06:53:22 -0800 (PST)
X-Received: by 2002:a05:622a:2506:b0:54d:ac62:b7f5 with SMTP id d75a77b69052e-55e7d8ca179mr39492791cf.3.1796828001871;
        Wed, 09 Dec 2026 06:53:21 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:34e1:94a5:f7e3:6faa])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d10704sm39616375e9.15.2026.12.09.06.53.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:53:21 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 15:53:16 +0100
Subject: [PATCH v8 2/8] i2c: qcom-cci: Factor out write command queue
 programming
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
Message-Id: <20261209-cci-imp-v8-2-4f8457a4e6d3@oss.qualcomm.com>
References: <20261209-cci-imp-v8-0-4f8457a4e6d3@oss.qualcomm.com>
In-Reply-To: <20261209-cci-imp-v8-0-4f8457a4e6d3@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: K_Je8CAJkPu9qFaATwOQhSqXco_GQMC1
X-Proofpoint-ORIG-GUID: K_Je8CAJkPu9qFaATwOQhSqXco_GQMC1
X-Authority-Analysis: v=2.4 cv=W+etxhWk c=1 sm=1 tr=0 ts=6b196b63 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=EKMQ_w68-2WzcSmJptwA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX6hLNYj0QqvHX
 xTpl5Dn1PU8XXrzm1GETW/x9axS8GWpgqTZjqQ6fJmKntCJsbTeC2/ToX2/bFRJ/puHgKesz1eZ
 HDBcDh6pSpFjanvTiU4uEHoss6qrF3M=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfXxLoi40mvfuHo
 q7sUwllxJWEXwwOpdTxe4waRIS2x5eaX7u+vC7gXu2fJq8CqWTfZRrxhGMh6tazntB0xVd7yZkE
 Gr3mRn+NTUZKuQ9gKt8QB8shWM7sNr5lQWWpYQ/2C6Tmr4eh4u3Bf0q2kJF7di+5EoBaXwanuJj
 tN4tCO4EYWjx0k9e2kJL5aqsB6IQw2tgLiL4AyY0vSfRsh+U+plCUPfcI1YjlKN+OjGCxpTFImo
 ge5wQxFZ/Ms+e/haJTXSm5r3L/tYB5woBYLBThPodjtRZMI9qvjwdOotoz7u6ZgoHmkUlXQAarq
 Dxcoh40wIZFCct1ncANeawhqnqzS77OdV7/d2oD6qak8IVwKmb1mjuqwozyFQEqlBUpQBDdZtd7
 PyhLXjnx59BFWixC9dw4ca2lZPMrx7H77z5RVt710mjiw37BBzD8fNbHvd1tV0M6Y/MKlm7VRgU
 +xAk4ycZrXs8p1xUYUg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 adultscore=0 malwarescore=0 lowpriorityscore=0
 phishscore=0 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090056

Factor out write-command queueing into a dedicated helper and replace
the manual byte-to-word packing code with iowrite32_rep().

The resulting code is easier to follow and will be reused by
upcoming burst-write support.

The command is built in a byte buffer rather than in an array of
host-endian words: iowrite32_rep() streams the buffer to the queue
without byte swapping, so the command header has to sit in its first
byte.

A command can only carry as many data bytes as fit in its words, so
validate the length before building one, and do so where an error can
still be returned. The I2C core already rejects a transfer longer than
the limit advertised through the adapter quirks, so this is only a
guard against building a command that would corrupt the queue.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 44 ++++++++++++++++++++++-----------------
 1 file changed, 25 insertions(+), 19 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 5d12624f0aa279280422d3104299a483cef64ce8..fa328143459f1b80678001e06f6b6d6239877581 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -78,6 +78,9 @@
 #define CCI_I2C_WRITE		9
 #define CCI_I2C_READ		10
 
+#define CCI_I2C_WRITE_WC	3
+#define CCI_I2C_WRITE_NWORDS(len) DIV_ROUND_UP((len) + 1, sizeof(u32))
+
 #define CCI_I2C_REPORT_IRQ_EN	BIT(8)
 
 enum {
@@ -480,42 +483,45 @@ static int cci_i2c_read(struct cci *cci, u16 master,
 	return 0;
 }
 
+static void cci_i2c_load_write(u8 *buf, u16 len, void __iomem *loadq)
+{
+	u8 cmd[CCI_I2C_WRITE_WC * sizeof(u32)] __aligned(sizeof(u32)) = { };
+
+	cmd[0] = CCI_I2C_WRITE | len << 4;
+	memcpy(cmd + 1, buf, len);
+	iowrite32_rep(loadq, cmd, CCI_I2C_WRITE_NWORDS(len));
+}
+
 static int cci_i2c_write(struct cci *cci, u16 master,
 			 u16 addr, u8 *buf, u16 len)
 {
-	u8 queue = QUEUE_0;
-	u8 load[12] = { 0 };
-	int i = 0, j, ret;
+	void __iomem *loadq = cci->base + CCI_I2C_Mm_Qn_LOAD_DATA(master, QUEUE_0);
+	int ret;
 	u32 val;
 
+	dev_dbg(cci->dev, "master %d write: len=%u\n", master, len);
+
+	/* This condition should be guaranteed by the caller (i2c core) */
+	if (WARN_ON(len > cci->data->quirks.max_write_len))
+		return -EINVAL;
+
 	/*
 	 * Call validate queue to make sure queue is empty before starting.
 	 * This is to avoid overflow / underflow of queue.
 	 */
-	ret = cci_validate_queue(cci, master, queue);
+	ret = cci_validate_queue(cci, master, QUEUE_0);
 	if (ret < 0)
 		return ret;
 
 	val = CCI_I2C_SET_PARAM | (addr & 0x7f) << 4;
-	writel(val, cci->base + CCI_I2C_Mm_Qn_LOAD_DATA(master, queue));
-
-	load[i++] = CCI_I2C_WRITE | len << 4;
+	writel(val, loadq);
 
-	for (j = 0; j < len; j++)
-		load[i++] = buf[j];
-
-	for (j = 0; j < i; j += 4) {
-		val = load[j];
-		val |= load[j + 1] << 8;
-		val |= load[j + 2] << 16;
-		val |= load[j + 3] << 24;
-		writel(val, cci->base + CCI_I2C_Mm_Qn_LOAD_DATA(master, queue));
-	}
+	cci_i2c_load_write(buf, len, loadq);
 
 	val = CCI_I2C_REPORT | CCI_I2C_REPORT_IRQ_EN;
-	writel(val, cci->base + CCI_I2C_Mm_Qn_LOAD_DATA(master, queue));
+	writel(val, loadq);
 
-	return cci_run_queue(cci, master, queue);
+	return cci_run_queue(cci, master, QUEUE_0);
 }
 
 static int cci_xfer(struct i2c_adapter *adap, struct i2c_msg msgs[], int num)

-- 
2.34.1

