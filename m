Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588675;
	b=byGAOsu1PiVvrAARjZsftCubNrfu8VCdi+xtpcBcSnA+IzqmjmYj3cJ4XQ4AJ8ooLBK0
	 O7s5a5AUY1/jHvYxD1iQJn4DhAynB2z6iEMPjHf6P7lax+P+mJWAk5zvduR5s5C4KU47z
	 i9GZBcJFA2c6LQgNedWedQ6ZwciMQqqWhsCCs2WyhkAMDeYSqmPcExo12Xfqotrh8ELjG
	 GY6s7bwgNkHpccOtc1wWSxwSfXWyW0Pf1jybDNEJX7x8H4e8W4XPSt7faIdmaM1+0MB9K
	 Z4iuJPdiJE+os0z4Tvhv5dHo4q8iLkXIttzcw4AiEDGQyDfbT8ooKJ276B3ube0M6/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588675;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sulSThSFNe881kIKpjPdEafXo3Npz/D+vrcpMX+AGmg=;
	b=rHuXHaZVHVDJx25OUTBZZWlOYVwLjB9RW9DpuUk9A9Wu+Hvm4FRxXPBf4fnEOtKoTYg/
	 lz1bQXqBScb/dpHfT9sz3qr/QH0QdIvmDKpyEcqg65HQp0mE1oE6NgvSMEpAr2cnMgEFi
	 UIdKVDk8QUGJhfHkvxV6Ar81kH2lkkqQsmHLRh4BzklKKoh8tyX9itTFoM1T/9oYqxV+/
	 KTlJ7LSrXDRgWnM3dbdM6rVVlKiYCfU0vh6PeNFCy4qc+Y5vaBPD3DO7/sMpTOyITD3Dr
	 dkfy+3PJN9r77F1PZ0LjgOhsG/yPkc2gw9js9E0BEMJQEzo4BWoawnyxE4a/+e54vkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Jb/3Vm5q";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lg6HRsaH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3838B606A6B1
	for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 10:11:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3838B606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jb/3Vm5q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lg6HRsaH
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q7q8479558
	for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 10:11:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sulSThSFNe881kIKpjPdEafXo3Npz/D+vrcpMX+AGmg=; b=Jb/3Vm5q92j7CXAz
	MGjofpZwWDHMB1JbnSAAz3v5gvEEFY/j1lIyqPZgluslcocr0ESdL6DgszUPr7qN
	p+cYcLisXn1xueOVOzk09UEs79qDQSkhZK4DqYKLkhoYUch7wvu9VSLDt9732HCa
	dfhUaYBiJFFiApQthcbSX0avLsEEQ02zjGnBn68U9x/GqbaF+slc2ZXPmTSWREsT
	7D5c9uvY2nEiVDdHT53F8QBasOUT1+1AryznlA2Fvd3VHXOwnOdWGj/8r86KE1Tp
	qYfm8tjs0g4TnWC6fB6hhWJp18sq4weWSwQZ5Mj54UfW0bwaCbS1CxtOPrNyCcHq
	2fPUeg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hb4yn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 10:11:13 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-949b0d322fbso281654385a.3
        for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 02:11:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588672; x=1798193472; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sulSThSFNe881kIKpjPdEafXo3Npz/D+vrcpMX+AGmg=;
        b=Lg6HRsaH8QAQWHRF+BHgeMog30d1pVM5yjLwEwZ8mJKGi5mY/MidCokuvvwN3z8vVl
         Zmhrb6+hD1HzuNv0MzoIc9BilxKIcFV2fUShlMw5HDEnylPlXAXFsEZYKBVpuCtpncMz
         t31bYQNl4Tyy2ewWIZsTWeCKs0OpGrq6R4F9r+h0isSXWpe47Ob6rHnCm8pNeo5kveTz
         P+pMrFsUTtJOXxgd8C46AUcbR4YzGJpaRbl+vUl38Jdo3xOxXYvbywseG91DlC+L6qXw
         d8QxGh/nlChkEw3wgYoQYkerzt7rKwlIK+KW/yq13YdZMXEzSI9WUTXTlcs9gX9Suhay
         Gqxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588672; x=1798193472;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sulSThSFNe881kIKpjPdEafXo3Npz/D+vrcpMX+AGmg=;
        b=TsyiM1i/9jpzMuMWDqEtWXt+zRqZKTz1OfmQcZSTHeANQ6g2qJHZa2P+1hCCZmMmLp
         IC4JbOfJ62s6tcQw+gtMEiccjaGyzD7o7iTyFNECGsyQ+uFgniCLDFT90hpqMvIrR+6a
         S2HEzD8ECs0BRQuxNX95Zr3htmFVz5d1MILssNO+JeZ9H/0Q9VjVXI+j/HKJ5/4KHo8Z
         LEvhRwOa13cVqtO8DTlI85a7kGorjjB35MPftl4ggk2FlW/+ZV1WF4FLSAUtdRRqufsr
         dWchBP+YW5gwXwUFw8/25huPSZudEyyCdww1jSNk09vbPuN4zyzB7/jJDIwZaX3JQPOo
         YFdw==
X-Gm-Message-State: AB4q+uH0Mlnw2Ywt7qSwyuU5greLAuIWJNoFROrVds9vsmMBlepsPZ0P
	601/5+fK8DRrRAtZ1BfkmjJGMofjvlmlzbwBxB3N220I769wfvrzt+HVjSjferG9Qw7R6B1ShXS
	OHvv9jY5o5XCXfneaKndtb06Pd8LnPzpZJT74XSut0ZedJcAHD4Xv7NcnJvZ11BgWoKX4vp74V1
	LI
X-Gm-Gg: AZFdTZdyDL8G4xK4bLDqBPvwspZ9vVeZ28bUUEokc88iwb8ngk21CAbNsQ6NE8Ff7Nt
	+Z3KAulqEOwzohYlTI3MYSbYv4/KFXvIQ9QQ6eUjYQ+TbNKymCUgTPe6Z8pVhw2rcQftK9I7VkV
	0rFLpm0Rgs5rxrYrvrjyPKgtq9DfgDzCXE8ScdZ4nlYxl3RYWnxsSsPLKwbBOi0+ZSZ2XGPRBIW
	8Jy+D54oMxogx0JXiOhIi9MsrxgHric7slykkCGMdKuUMHi1czHm8PWGf/wljnStCA4jqkxQ44R
	cCqLzhkNRIw66eDxXdbCCl2WL+rkVh46GApGG+WyYL59CwdQ/P5QfNtFlkDhMd9SWfp/gn7PGY1
	YOuZp7D6mk40hcYnA3tPYNgA5d6dQU2t72Uw0Nc1uNJc4fGAeUBRWYeUvslbBDieNJjPuxbj/w1
	HA40QEOgkAudFN0/zFF02hQ1Hu60a1Ua0F10cVt+IK94ydLKh7j8ER1M4ZdqYwySGBpEW03vOgu
	4lC1ShyxYZsh/Tyrte0oRk4MKyP1REQ0j4sa6M=
X-Received: by 2002:a05:620a:2412:10b0:94c:9c51:c9cc with SMTP id af79cd13be357-94f129b1344mr642790485a.71.1797588672450;
        Fri, 18 Dec 2026 02:11:12 -0800 (PST)
X-Received: by 2002:a05:620a:2412:10b0:94c:9c51:c9cc with SMTP id af79cd13be357-94f129b1344mr642788085a.71.1797588671925;
        Fri, 18 Dec 2026 02:11:11 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8a17sm240636425e9.5.2026.12.18.02.11.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:11:11 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:11:07 +0100
Subject: [PATCH v10 4/9] i2c: qcom-cci: Factor out write command queue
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
Message-Id: <20261218-cci-imp-v10-4-a84394fc76ee@oss.qualcomm.com>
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
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfXzZdESTn8PpRN
 o9OCwv4WJ3XjE3rqMKtHuNsgg+WHQx/t5VRaSM4GD7ycwO/ueAnnvuMfIfSVDm1wrzIu+/S3Q7m
 wypOG5d91cK1pCOrjS6kOXR1j2P7cPsU3z+k+uyXyNDbAncsu9skgo/3Xq87tgKytYeRTTuNbIh
 NKmCZeCBYXwlP10qzXGu7toGLtVapsyT/hzBm0/BksMAA+l3cI+FUmWB2KztnKQUJ+L/CHcnQ4o
 wowBGoLi6BS4n8Qp7TeL1wmFQ8sueTQ5/tlGhFSn4iT8pfV5Xp5bEL0+yb+xwLiltUtwL0zKtUm
 bPGQt/7/+e9D2LYDrznl4GDpI7dHOLuHI65djNZ7a34bj9UPVL9JXTTB2TlxAeTGjOWcTi9tvxl
 A7FagD23PWzJx1Atteck2T2KLi/0jCqPs3DPipooDo4lMIvzr+dBl8Lh4dK6epyQvzNB/bOt6CZ
 aellDUqv6oys0up5HWA==
X-Proofpoint-ORIG-GUID: iDWJgjL1n-UOjeUZqFfZHLQiR6bKIG-z
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b2506c1 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=EKMQ_w68-2WzcSmJptwA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfXwvsWZVndA0TE
 IAK7kv0BjvEmJJoe4adttQ64Ol5X4SvfYOQaTSOA6oMW6qMz8l+sFoqk9Enk5dEbbEthLwLtpML
 +VO8COwP8G4KGMERw55KDpyMVnL7aoQ=
X-Proofpoint-GUID: iDWJgjL1n-UOjeUZqFfZHLQiR6bKIG-z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180040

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
index ab7eaedf38a8326ae38776f5cfb22a7bccc4bfe3..3e6f191f8eaca1c205cd9e9e4ff60cad3e379a66 100644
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

