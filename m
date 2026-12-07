Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657533;
	b=XE95u7K10ADcHkRbYLYol0mmPIJN3c9Fw0gits6dgMicewiUmtzg4koFJAH2gaIIFqOl
	 IvZFnJy3z+AXKeuYPH0xbmrKQYd3O2+Yiih+1UsuCzbziECVsbrrCAlDN7qx7WTTdCQ62
	 A47vYrWHPTE46QRqHhNYWzk/0aQLJOQ8PhqCcMM52fb3HK1zjaWhzaEHYJt7qK2alYmDG
	 rlfHgxQqnXhVI+n434M8MubnbkhmAwlFgSGwPuTArgbUSxF2vGdaFglxI/u243Jyc3K+5
	 UCPTNTnv2y0Oq8dd+en61agVdmWufcYtK72wIeit+oQ0uZgH1S7DnOTinYxjsdmFDLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657533;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=evL3DAib0nRFh9RCCq4VSzTkdhyMwpJHUtVeQEmUYYE=;
	b=MHYxpFnZ6xNszlwJawSp29x7uAjtw8DCtVYGhJCDlsdL4sOfMw+6jkcGISXZKHjhP426
	 TcHGahxbY8eLumynD3jggtm3VKde0LTyIBJp98sEFq3Xo48SRziof0Ko7jQzLAJUh7VzA
	 ZU3MbyN6l088pdcNf7KnjObzQfEzXTJn69xZGY0X2QtBK5ajOYnGtiypCTz+DH7H+nauf
	 hphQEGQkMESJWUutZZ/kq9ec/KDZ96cOt3lWpmcHR6Fk6MtF4j6ONoGQAOWQ+oSyBP7sw
	 9t8jRuHVIOMaJTPg7mAc1Exl+wzJjVBFR6gva3Mz1EtQYb2Sfh/uqeW1WSeRMbhxmqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ixWmb+k+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cwvWMSFl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B440E606A6A1
	for <linux-i2c@vger.kernel.org>; Mon,  7 Dec 2026 15:32:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B440E606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ixWmb+k+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cwvWMSFl
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FVKM03507789
	for <linux-i2c@vger.kernel.org>; Mon, 7 Dec 2026 15:32:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	evL3DAib0nRFh9RCCq4VSzTkdhyMwpJHUtVeQEmUYYE=; b=ixWmb+k+qrEgNQZr
	Z3rvs71kRvxjnbsz3SxFjwpa7gq+0sOJaUwUmi+vd5MqVsPcE0qn2w1eYTzrSA2L
	UwUCSFAfGcSroYSkqp3J5Rl9E7w/NlKTjizGL69bq6PgY+oTZqw67sQ8RcAezP/Q
	93pTkbQyYA45KtI4uPGLzmNq51CahYrcUC7AKp0Fgo/e1UhjIdH3F0y4+evFwB5q
	+hj8C62gPxyIffwp4zsLXBdE/XDRmLHpLY87kSJyKWqsnJ1LVza/rGoVaEBh2uLi
	FcRGQaBza5pCRbPmt3zKbt98DzWpNGKJPzDTBX8zk/z7pQQvoriBWAKuu1oU2/s8
	J0S3UA==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduf411gh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Mon, 07 Dec 2026 15:32:12 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-92111028a03so67113236d6.0
        for <linux-i2c@vger.kernel.org>; Mon, 07 Dec 2026 07:32:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796657531; x=1797262331; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=evL3DAib0nRFh9RCCq4VSzTkdhyMwpJHUtVeQEmUYYE=;
        b=cwvWMSFlFRm2MIa6zw53r0Z4RgDHdFCQi3BZaw9HGkaLB8hWa/nr+tV2IiuAWxtABs
         lU0j3UWucgURkb7+NYy5c5B3Nn7I/9tsUzIrb9xBDhcHp4YkKSixjYTmzXmi0yGfAJJ+
         iEs06E4W5UZ4XqK4n6JZigdctj2EBOig0rGWd+hGntlwWjBTVeZjqUwLXzOuPBTTsOSZ
         n6subwsOz1m0JTY9clONGX4ZFIBzbGv1iISCU9pBEGzURqcncw0cY1z7jQWKij0rIhOE
         dtMiJB7HqUNFhY1cdX3g8r6Ovcmo0xKcP8Vd40Mo/BGlFRvH4LPBUdEhOz6SeiEuk+1p
         y+cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657531; x=1797262331;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=evL3DAib0nRFh9RCCq4VSzTkdhyMwpJHUtVeQEmUYYE=;
        b=GIzPVwOkOMMigabpUK1KaV+V3K1nXoKCK0P0hQE1kbeh41zqv+XpwUnHhHbg9RO7fb
         yMSml/u1563UkPtpyGndBgA6GSknRiQ2EMfhZzSN3/fkjPNqN49R3Fof9HED6Cwy5Exj
         kFY2hO5dClZ51tgJhNDaJ9K7MIg4fNyIIxQ+EjXB71b0j7gD0+4XPG1POSTF+h0jPMvz
         tRfJpIP2T/2U7ZLZKuY4CLdApphCEUDO4Qtwy7gPkYCrLJZhXYOXNJ+TN3BmpUOlE+Lz
         y2u5UiUdCmTU9jZ+Ij1AI5bYZ6AsWdBnoUsmvUTHzGBNKx8NJO1u1X2MVGcVLZ2Zk8hW
         Cvvg==
X-Gm-Message-State: APuU4Z9cNS24HdHdLq81g7Hv/aklkJrnkgMWsYx34kArq29ycabJHMiQ
	tIw13NOi1k6TxzWI+FNGfLMIyxhrHtQQWphIhfIEPS3MvpuXdaUZSF2i9oMlSyRqnOh0fJdgMSt
	3B6Mqd92Cqx0JD6pgG5p2GVJqaNqIqDM3Jn+r4nw777YWe3JWMaK+qFazW/S4aDg=
X-Gm-Gg: AZFdTZfVPpljiUHAlv5oeG0driz2HCIBfhn1CZrfg3xRjHSJ6edgjhYemGEVjisH2MA
	pTi5S4Vw8xdyQl2M83XbS1sEsS8VRYJ2rnReuL3D00ZxZlNWR9JJcwh6fgxZ1IKXO03iwXQt/+E
	EPxEqLQj2lx7jsfpro9Z5/DrrWuq4Cy79uz9UW4ONOQI3bBEUBpRXyo0vrNWUnl6VSwBT3atYrS
	4fy/ipsTRMOXC/IfDwpPlub7L6CNxY1PEmSdSF+Z4Y6HRwF2FS6Blzp5brOdwKL3a9bMCHT6TLl
	8a4quuijN3KPa6MyhunKUcznqIm4wyzPLITITBeG40VtEpLXEEdxVDOouADfFfQttTuiTfMmCjg
	uT4+8MlgSqbfFTacvX+wB35JMUFw/dBK+ZrB9WbvsIZuyiUowwoMOaMiL+jbnfhm3j8BtSj9JdK
	scA/kE5FTShxHqHBS7FKXsYVfPgAf+3aAJ9ZXy9YOXtTNw11XTadqUagZ5EdbyrRzmGwITLywui
	MG9wrK1zCa7RNnswaozXVcEOrzG
X-Received: by 2002:a05:620a:4406:b0:94a:1e1a:69f4 with SMTP id af79cd13be357-94a8255d58dmr1578510785a.0.1796657530705;
        Mon, 07 Dec 2026 07:32:10 -0800 (PST)
X-Received: by 2002:a05:620a:4406:b0:94a:1e1a:69f4 with SMTP id af79cd13be357-94a8255d58dmr1578498385a.0.1796657529884;
        Mon, 07 Dec 2026 07:32:09 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:44f0:75fc:4e29:8379])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00890f4sm407962345e9.8.2026.12.07.07.32.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:32:09 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 16:32:05 +0100
Subject: [PATCH v7 3/7] i2c: qcom-cci: Detect capabilities from
 CCI_HW_VERSION at runtime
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
Message-Id: <20261207-cci-imp-v7-3-7a2f2752758f@oss.qualcomm.com>
References: <20261207-cci-imp-v7-0-7a2f2752758f@oss.qualcomm.com>
In-Reply-To: <20261207-cci-imp-v7-0-7a2f2752758f@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-ORIG-GUID: LbDMHRw0IQk__Ci82Cjce4kurQC4D5aV
X-Proofpoint-GUID: LbDMHRw0IQk__Ci82Cjce4kurQC4D5aV
X-Authority-Analysis: v=2.4 cv=dJszC+Zb c=1 sm=1 tr=0 ts=6b16d17c cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=8R-5LDRAFMUVkZqLBecA:9 a=QEXdDO2ut3YA:10 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfX7pm0OMBhEh9l
 8T3h7ioek5nc84oHdl4vySDfnfwmXV0hI+uHMdHzF49tKDOOU8UBEgnu2JQs4Prnvp1wzpvOxCL
 oX2obALl5fgZ7krCNER0xkKK3iJ6aX4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfX1bbcwfy2F9yx
 nt5SEMbToHKGUw8nzV/C9WZmOlCyY0q1FAOZ3T8hcbDLrlZbIT7b1dZ0ArJ22zH0Ees+OHJBZT+
 49lPHlPQLTRRaWskvd7AwD5WTxCSsmHfkuScz+iQN7I6RsAcfCipqf3Sju+gRhs/3MAY2AlBIdW
 MQzU9lDN/XzyJznHETRzcyAtFEmOPJbMgZE++RGRp3sJ5Xo2N473tlDybOQcIZomkf74C+XmsJQ
 0ESaOzbPZRkNbi010JPp0fym2BK7Oh6RuHYCfGp+OMLv6zCNNKeDoQ06HF18n+4q2x+mK42Xoen
 IwMJHdXJ4C8QIqeTDFYQLbMLdzTvkoX+AIheI8BsJkLtxVNZd0ilR3Rjq/zqC28w5NmVyMtvZTG
 TTfKDRIo9A9H8Nna2HcnzjvWY0oCzsCMbWztYYaA+EvpiRHLpobshZfFlFDV69HXyqgcV214Rys
 F33UEPfwGl/wLhVktxg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0 spamscore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070051

In theory, every SoC integrating a CCI revision that differs from
an existing one should introduce a dedicated compatible string.
In practice, most CCI instances still fall back to the msm8996
compat (v1.4.0), one of the oldest supported versions. In order
to take advantage of capabilities introduced in later versions,
such as larger queues (v1.6.0) or threshold IRQ support (v1.7.0),
we need to properly distinguish the different variants.

Replace the static per-compatible cci_data definitions with a
version-sorted capability table keyed by (hw_major, hw_minor).
During probe, read CCI hardware revision register and select
the newest capability entry whose version is less than or equal
to the detected hardware revision. This allows revisions to
automatically inherit the closest supported capability set
without requiring additional compatible strings.

Several compatibles that currently fall back to the msm8996
configuration (e.g. sdm845, sm8250 and sm8450) will now resolve
to the corresponding capability tier, gaining access to their
larger queue sizes instead of the conservative msm8996 defaults.

- v1.2.x CCI increase I2C write payload + burst write support
- v1.6.x CCI has increased queue sizes (64,16) -> (128,32)
- v1.7.x CCI introduces threshold IRQs (leveraged later)
- v1.10.x CCI increase queue 0 size (128) -> (1024)

Suggested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 165 ++++++++++++++++++++++++--------------
 1 file changed, 107 insertions(+), 58 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 80171fc128cb84ca00076d33a0317ea3ab12dc76..97827257697cbcfd7ddee94def4ad88bdbfd6acf 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -2,6 +2,7 @@
 // Copyright (c) 2012-2016, The Linux Foundation. All rights reserved.
 // Copyright (c) 2017-2022 Linaro Limited.
 
+#include <linux/bitfield.h>
 #include <linux/clk.h>
 #include <linux/completion.h>
 #include <linux/i2c.h>
@@ -14,6 +15,10 @@
 #include <linux/pm_opp.h>
 
 #define CCI_HW_VERSION				0x0
+#define CCI_HW_VERSION_MAJOR_MASK		GENMASK(31, 28)
+#define CCI_HW_VERSION_MINOR_MASK		GENMASK(27, 16)
+#define CCI_HW_VERSION_STEP_MASK		GENMASK(15, 0)
+#define QCOM_CCI_VERSION(major, minor)		.hw_major = (major), .hw_minor = (minor)
 #define CCI_RESET_CMD				0x004
 #define CCI_RESET_CMD_MASK			0x0f73f3f7
 #define CCI_RESET_CMD_M0_MASK			0x000003f1
@@ -133,7 +138,8 @@ struct cci_master {
 };
 
 struct cci_data {
-	unsigned int num_masters;
+	u16 hw_major;
+	u16 hw_minor;
 	struct i2c_adapter_quirks quirks;
 	u16 queue_size[NUM_QUEUES];
 	/* Highest I2C mode supported by this variant. */
@@ -144,6 +150,7 @@ struct cci {
 	struct device *dev;
 	void __iomem *base;
 	unsigned int irq;
+	unsigned int num_masters;
 	const struct cci_data *data;
 	struct clk_bulk_data *clocks;
 	int nclocks;
@@ -245,7 +252,7 @@ static int cci_halt(struct cci *cci, u8 master_num)
 	struct cci_master *master;
 	u32 val;
 
-	if (master_num >= cci->data->num_masters) {
+	if (master_num >= cci->num_masters) {
 		dev_err(cci->dev, "Unsupported master idx (%u)\n", master_num);
 		return -EINVAL;
 	}
@@ -366,7 +373,7 @@ static int cci_init(struct cci *cci)
 
 	writel(val, cci->base + CCI_IRQ_MASK_0);
 
-	for (i = 0; i < cci->data->num_masters; i++) {
+	for (i = 0; i < cci->num_masters; i++) {
 		int mode = cci->master[i].mode;
 		const struct hw_params *hw;
 
@@ -616,7 +623,7 @@ static int cci_get_required_rate(struct cci *cci, unsigned long *rate)
 		if (clk_round_rate(cci->cci_clk, cci_clk_rates[ri]) != cci_clk_rates[ri])
 			continue;
 
-		for (int i = 0; i < cci->data->num_masters; i++) {
+		for (int i = 0; i < cci->num_masters; i++) {
 			int mode = cci->master[i].mode;
 
 			if (!cci->master[i].cci)
@@ -696,6 +703,81 @@ static void cci_put_of_node(void *data)
 	of_node_put(data);
 }
 
+/* Hardware capabilities, ascending by version major,minor */
+static const struct cci_data cci_hw_catalog[] = {
+	{
+		QCOM_CCI_VERSION(1, 0),
+		.max_mode = I2C_MODE_FAST,
+		.queue_size = { 64, 16 },
+		.quirks = {
+			.max_write_len = 10,
+			.max_read_len = 12,
+		},
+	},
+	{
+		QCOM_CCI_VERSION(1, 2),
+		.max_mode = I2C_MODE_FAST_PLUS,
+		.queue_size = { 64, 16 },
+		.quirks = {
+			.max_write_len = 11,
+			.max_read_len = 12,
+		},
+	},
+	{
+		QCOM_CCI_VERSION(1, 6),
+		.max_mode = I2C_MODE_FAST_PLUS,
+		.queue_size = { 128, 32 },
+		.quirks = {
+			.max_write_len = 11,
+			.max_read_len = 12,
+		},
+	},
+	{
+		QCOM_CCI_VERSION(1, 7),
+		.max_mode = I2C_MODE_FAST_PLUS,
+		.queue_size = { 128, 32 },
+		.quirks = {
+			.max_write_len = 11,
+			.max_read_len = 12,
+		},
+	},
+	{
+		QCOM_CCI_VERSION(1, 10),
+		.max_mode = I2C_MODE_FAST_PLUS,
+		.queue_size = { 1024, 32 },
+		.quirks = {
+			.max_write_len = 11,
+			.max_read_len = 12,
+		},
+	},
+};
+
+static void cci_detect_hw_caps(struct cci *cci, u32 hw_version)
+{
+	u8 major = FIELD_GET(CCI_HW_VERSION_MAJOR_MASK, hw_version);
+	u16 minor = FIELD_GET(CCI_HW_VERSION_MINOR_MASK, hw_version);
+	u16 step = FIELD_GET(CCI_HW_VERSION_STEP_MASK, hw_version);
+	const struct cci_data *data = &cci_hw_catalog[0];
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(cci_hw_catalog); i++) {
+		if (cci_hw_catalog[i].hw_major > major ||
+		    (cci_hw_catalog[i].hw_major == major && cci_hw_catalog[i].hw_minor > minor))
+			break;
+		data = &cci_hw_catalog[i];
+	}
+
+	dev_dbg(cci->dev, "CCI HW version %u.%u.%u, using caps tier %u.%u\n",
+		major, minor, step, data->hw_major, data->hw_minor);
+
+	cci->data = data;
+
+	for (i = 0; i < cci->num_masters; i++) {
+		if (cci->master[i].cci)
+			cci->master[i].adap.quirks = &cci->data->quirks;
+	}
+}
+
 static int cci_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -710,9 +792,6 @@ static int cci_probe(struct platform_device *pdev)
 
 	cci->dev = dev;
 	platform_set_drvdata(pdev, cci);
-	cci->data = device_get_match_data(dev);
-	if (!cci->data)
-		return -ENOENT;
 
 	for_each_available_child_of_node_scoped(dev->of_node, child) {
 		struct cci_master *master;
@@ -724,14 +803,16 @@ static int cci_probe(struct platform_device *pdev)
 			continue;
 		}
 
-		if (idx >= cci->data->num_masters) {
+		if (idx >= NUM_MASTERS) {
 			dev_err(dev, "%pOF invalid 'reg' value: %u (max is %u)",
-				child, idx, cci->data->num_masters - 1);
+				child, idx, NUM_MASTERS - 1);
 			continue;
 		}
 
+		if (idx >= cci->num_masters)
+			cci->num_masters = idx + 1;
+
 		master = &cci->master[idx];
-		master->adap.quirks = &cci->data->quirks;
 		master->adap.algo = &cci_algo;
 		master->adap.dev.parent = dev;
 		master->adap.dev.of_node = of_node_get(child);
@@ -785,16 +866,14 @@ static int cci_probe(struct platform_device *pdev)
 	if (ret && ret != -ENODEV)
 		return dev_err_probe(dev, ret, "failed to add OPP table\n");
 
-	ret = cci_set_core_rate(cci);
-	if (ret)
-		return ret;
-
 	ret = cci_enable_clocks(cci);
 	if (ret < 0)
 		return ret;
 
-	/* Interrupt */
+	val = readl(cci->base + CCI_HW_VERSION);
+	cci_detect_hw_caps(cci, val);
 
+	/* Interrupt */
 	ret = platform_get_irq(pdev, 0);
 	if (ret < 0)
 		goto disable_clocks;
@@ -806,8 +885,9 @@ static int cci_probe(struct platform_device *pdev)
 		goto disable_clocks;
 	}
 
-	val = readl(cci->base + CCI_HW_VERSION);
-	dev_dbg(dev, "CCI HW version = 0x%08x", val);
+	ret = cci_set_core_rate(cci);
+	if (ret)
+		goto disable_clocks;
 
 	ret = cci_reset(cci);
 	if (ret < 0)
@@ -820,7 +900,7 @@ static int cci_probe(struct platform_device *pdev)
 
 	pm_runtime_use_autosuspend(dev);
 
-	for (i = 0; i < cci->data->num_masters; i++) {
+	for (i = 0; i < cci->num_masters; i++) {
 		if (!cci->master[i].cci)
 			continue;
 
@@ -848,7 +928,7 @@ static void cci_remove(struct platform_device *pdev)
 	struct cci *cci = platform_get_drvdata(pdev);
 	int i;
 
-	for (i = 0; i < cci->data->num_masters; i++) {
+	for (i = 0; i < cci->num_masters; i++) {
 		if (cci->master[i].cci) {
 			i2c_del_adapter(&cci->master[i].adap);
 			cci_halt(cci, i);
@@ -856,51 +936,20 @@ static void cci_remove(struct platform_device *pdev)
 	}
 }
 
-static const struct cci_data cci_v1_data = {
-	.num_masters = 1,
-	.queue_size = { 64, 16 },
-	.quirks = {
-		.max_write_len = 10,
-		.max_read_len = 12,
-	},
-	.max_mode = I2C_MODE_FAST,
-};
-
-static const struct cci_data cci_v1_5_data = {
-	.num_masters = 2,
-	.queue_size = { 64, 16 },
-	.quirks = {
-		.max_write_len = 10,
-		.max_read_len = 12,
-	},
-	.max_mode = I2C_MODE_FAST,
-};
-
-static const struct cci_data cci_v2_data = {
-	.num_masters = 2,
-	.queue_size = { 64, 16 },
-	.quirks = {
-		.max_write_len = 11,
-		.max_read_len = 12,
-	},
-	.max_mode = I2C_MODE_FAST_PLUS,
-};
-
 static const struct of_device_id cci_dt_match[] = {
-	{ .compatible = "qcom,msm8226-cci", .data = &cci_v1_data},
-	{ .compatible = "qcom,msm8953-cci", .data = &cci_v2_data},
-	{ .compatible = "qcom,msm8974-cci", .data = &cci_v1_5_data},
-	{ .compatible = "qcom,msm8996-cci", .data = &cci_v2_data},
-
+	{ .compatible = "qcom,msm8226-cci" },
+	{ .compatible = "qcom,msm8953-cci" },
+	{ .compatible = "qcom,msm8974-cci" },
+	{ .compatible = "qcom,msm8996-cci" },
 
 	/*
 	 * Legacy compatibles kept for backwards compatibility.
 	 * Do not add any new ones unless they introduce a new config
 	 */
-	{ .compatible = "qcom,msm8916-cci", .data = &cci_v1_data},
-	{ .compatible = "qcom,sdm845-cci", .data = &cci_v2_data},
-	{ .compatible = "qcom,sm8250-cci", .data = &cci_v2_data},
-	{ .compatible = "qcom,sm8450-cci", .data = &cci_v2_data},
+	{ .compatible = "qcom,msm8916-cci" },
+	{ .compatible = "qcom,sdm845-cci" },
+	{ .compatible = "qcom,sm8250-cci" },
+	{ .compatible = "qcom,sm8450-cci" },
 	{}
 };
 MODULE_DEVICE_TABLE(of, cci_dt_match);

-- 
2.34.1

