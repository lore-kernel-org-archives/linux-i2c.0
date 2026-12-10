Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906032;
	b=RoIbFnw9suk8CCbrVJxsCUsYtVbmcN3oieIC7R6DAq1vBGoftGOp2h80el4qHcqP+gw9
	 L6Vc4+k7wEYJkj+ozRe+zAv6nYKHs22jBaVHmTN3O07AowQNyFOVGH/fDHtyn6A+gwjiM
	 3H4Gz2p79wJcDVPtTni7Wa5w8Q1T075cchV22FAx6TsWUN6lcLPNrdU5kxbV4deALRSwY
	 givEydmLtkKnJY+gHjVFlVk4qx4RAW99XqdlegCmUi800gB5ObIjNo9H0ckXzmGthkt4x
	 ec+qcTX32o1PMtlrZPsJvTnlvnovJFOn+gXjATncgu8/Bs2UDrT+jQ2qeBDOaG2BeMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906032;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=awj9EjaXq4tAdLPBvFBjqNLjtNoC2HoxyR/lYVK+DV0=;
	b=Y3P8rWucSPjeDe3B9Y105gLZp+RWTlcE7L7M+w8K/aas7XkQUdMzlE2IfQTLfmsUL2ws
	 5m1o0/CKYL+UR8cIOKrbKwBPbrJwEnAk9lPPBC9JVoCmw1B763xmzgGf2iKQrqdVoE+/k
	 L5Z1WUCLkYcXuoNFNW4Ot6p/axDzrc7ncaEPKZZ8Fb7Jsj9BhqqVl2K0FfEbv3iVOErft
	 nyc8anTXvgcJ3fGWLRXs7M79wCTmVTz7+b96R+xZEuP4+9RsyUyCuTB8MH71IRZQmbt65
	 QMJ87VD/RR83ucat0cPkqNCpbBJTOtxfKH1LP2FnuD1RChAFSBmSaqhTWIvw4YMTqYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bchVMreg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TV4aiiwL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60E41606A69E
	for <linux-i2c@vger.kernel.org>; Thu, 10 Dec 2026 12:33:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60E41606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bchVMreg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TV4aiiwL
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7NvNB098270
	for <linux-i2c@vger.kernel.org>; Thu, 10 Dec 2026 12:33:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	awj9EjaXq4tAdLPBvFBjqNLjtNoC2HoxyR/lYVK+DV0=; b=bchVMreg3lDdgU4T
	Gch2ZjtxOxF4ictJeCWUWZbIcjRiS819Qwegok03+tt7lis2mahQ8xGKI/2llv3m
	5xO/CFew0H/p/lQd0ids4PKkV6lboIbeNqZGNgemP83aWMHxA3PG9EVN/lCClpzx
	6819IJCadX8JHv+VQDSatU5B/wSFDui3GBXGjnb+6YP3193+iUOs8F9Z8Y9ZcYdw
	hOh0KG2OuD8gGKCJnHTS2ESmlRir7/mDwBRzLJ8epFfhPoSwo8BJDWhdGlZGnZbq
	o9z2dBUHJOzKxa/A3T779YJ2gob3zjT/IsR+ns7Qs51Eu0YKWcbuDVkMwjqYD3xH
	hEE8dQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqngh5xu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Thu, 10 Dec 2026 12:33:51 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55ba5fccc4aso43878421cf.2
        for <linux-i2c@vger.kernel.org>; Thu, 10 Dec 2026 04:33:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796906031; x=1797510831; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=awj9EjaXq4tAdLPBvFBjqNLjtNoC2HoxyR/lYVK+DV0=;
        b=TV4aiiwLLdTrWrVfqckRqt1i0ufKWEHvTerl3AS30ikafR8iNT/s8NA00uVFbM7cba
         j5EvqUarv0W5F5m96sM1xTFKaI0P26rhTBEY+sLoxpeRnHKJqHVL8C5ilwp79zZh2usS
         ZVgx9ibi/x63qLUwvwJnB/rz2ihrD7QXQjgw4x7a5asQ7EgqDhvRfysnE2UgVO+egJmp
         KusICfzjDYe1mfeN0A9/XZo+exTaxuU6Cx3q+Oe8p8cZMHO5V6AfLNfbGD7+BBiMqw4t
         aiPCeEn7x9Micixt5WNdZizu2wbNT4N3IInqOFPExHHwe72ohlqAnutrwYjURXg8nw81
         lxEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906031; x=1797510831;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=awj9EjaXq4tAdLPBvFBjqNLjtNoC2HoxyR/lYVK+DV0=;
        b=EcQZr7KgSW3kIAz5ujYqI3+BzfU/pfl62TZVg1YXGayDzfUSQSIUVIubSH/cTAmWBW
         dqsa0vZENA47nIBmI/2VZxk+Efwo2I+1MsCgYS+bsKeynK0GAIvm51F4x+90tkaiYh+9
         CrWTtZtzKA8BHWFCNTLZjSnt7UpX82Vrf5UXREQqjXPg3r07kr2okoNyb1RlQY8VMFBM
         Qr1SJT5aZhAgiBRSDMDJh41lGHvmfiDQvVjDgQqRLngzFrYBm5947++8KMay0ldFFOn/
         bMm/HqbuwPN+x+NcP913ROR0SN3SnZOJojPNnZowTP3ykANG6rOgwUQmb0CTZVq1G1gF
         VFUg==
X-Gm-Message-State: APuU4Z/bCWTueJoTrgv9wVsqMJKMe+5UlBgsayOVVnZ2o/U4KlDz3CLM
	VMmISqr34+9lcf7X84CqDs4P3Qm/tdYE/Ywl+d5l8rpQ+/H3ts513q/2aVpgQtou/DY6p36tU02
	W7kgz95cUExJr8zMj8haOhwYSDrrJXZr1gqp4QVk40qi2B4jdrR4LnlmYD0+8b0uzu6kV2TovIg
	==
X-Gm-Gg: AZFdTZfuVOAD7/CQfxAH9quspSHLh8aPKJRVYPYejyJ3Xum2wrYmbZwgiSk2Bv19zf+
	kAPOPqeuP7UHV04ByreqMnoxgOQq+rwlvAZg5jRuJeVSTpefFGPPaWdDMJj/4jrhhv7HwM3QK9G
	+PmdnPBIQA0forfDMzyKvE5LBDUwHJO1Ey2WWubSGQtgP1h/JU2IsAd79BZFPHDINWvArDhuwdg
	T1zHRjNg6TdYh5dQIMihjIUe5cT1bSO6xrsHLK0Ulu2R4DA8tbtN5rCWhLD0NrcKY7+HJeC86+K
	FPtCiysNO8ULhq5cSaU9QFKgVR6IgsAIWIAalQjZ2sbEMQCf9jOeRj3B+AM5tDa/KAgKFYHnb6c
	jEfmhD4EmZL0UVLktnvs4kZuQXcjpd5l49vsMMANhr1vLvhapfr+iKAH7xa6ZOUXp7hWjBHGWZ+
	PpU+50LImId+jGvNH0zkRRygDYSLyU2nREStB7YDVbuwejxIPSA9HAdt4ky3DwDE2Hi3na6PNvW
	cdBwFp+pGIKw2eFXpsal/gqoixQ
X-Received: by 2002:a05:622a:992:b0:537:cc9a:a8fb with SMTP id d75a77b69052e-55e7da50fbfmr78065281cf.33.1796906030507;
        Thu, 10 Dec 2026 04:33:50 -0800 (PST)
X-Received: by 2002:a05:622a:992:b0:537:cc9a:a8fb with SMTP id d75a77b69052e-55e7da50fbfmr78064741cf.33.1796906029821;
        Thu, 10 Dec 2026 04:33:49 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:34e1:94a5:f7e3:6faa])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1be4dd2esm53704295e9.10.2026.12.10.04.33.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:33:49 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 13:33:44 +0100
Subject: [PATCH v9 4/7] i2c: qcom-cci: Detect capabilities from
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
Message-Id: <20261210-cci-imp-v9-4-2c876d45ebe9@oss.qualcomm.com>
References: <20261210-cci-imp-v9-0-2c876d45ebe9@oss.qualcomm.com>
In-Reply-To: <20261210-cci-imp-v9-0-2c876d45ebe9@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-ORIG-GUID: Mdr5vyKpz_YJFSGjIyTqdCuoRRhMwx2u
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfX2CLIwy/b/SE7
 GKBah7tpEKI1gPnu17tzT6NOH5Z0pp/mSG1ltOjOTDD5fia4uOqyD+lJtdTPVtDISvipPFo4I2F
 Oo6YhAnfHz1CEhS5yJPeANcIpaXsheOSGDCaJ32Nqb0iaNu1bd1bnlbafLPDA+0+FNdv8loWYZ7
 aWnP1n/jPbRT8Mh91DEgtZaSGLJ2EBJtlqv2VQrEEB8xtnuydjASlGM3HpmqNvS3SFwZHXNl/0q
 ddhxD0mATF4ZhwYWjUlH+ZxWGRMpeKX0/BfazT/bAzhx5ONpE7I/Ql85SxdMPNf68vVpR7rSB/V
 tvg/t6Lu9dyYnq8FlhjUNAPnvtGi6tZSekHkO1x0rDIVPkHX39CzR5jsiiq1AZW9mzbDLYIM9pJ
 x90mn6WyEfiT7l/cZjicZX1yKdc5pFz6n4cIFiRcAleOp1FQaWGn6gt8w0XJl0bYeuTA5nSG24P
 ktHsmDqLa2O9gFgCxnA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfXzMBTEKb1LyvL
 THFlSyaputPzHRerFKkraLN+NmxJPyRfcKUXeW53WTAn8Fr1oGEC7Mnkz2/tWVB/kODJUvBmSPf
 2aMQ/WR5F2mEaQeVyL8i4dvH/+MxWok=
X-Proofpoint-GUID: Mdr5vyKpz_YJFSGjIyTqdCuoRRhMwx2u
X-Authority-Analysis: v=2.4 cv=S4ZMU4sP c=1 sm=1 tr=0 ts=6b1a9c2f cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=lNH6V7c_2qqbs7OJHXcA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100049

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

The number of masters is not a property of the CCI revision, so it
no longer belongs to the capability table: derive it from the master
nodes described in the device tree instead. Picking the core clock
rate now depends on that count and on the capability set, so it is
programmed once the hardware version has been read.

Suggested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 165 ++++++++++++++++++++++++--------------
 1 file changed, 107 insertions(+), 58 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 75d8c0dc2f4136127a32a9cb73bda8cdf7dc9cc5..46eed2d85f1b3e73a5e07a872dd7de9c6c239136 100644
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
+		goto free_irq;
 
 	ret = cci_reset(cci);
 	if (ret < 0)
@@ -820,7 +900,7 @@ static int cci_probe(struct platform_device *pdev)
 
 	pm_runtime_use_autosuspend(dev);
 
-	for (i = 0; i < cci->data->num_masters; i++) {
+	for (i = 0; i < cci->num_masters; i++) {
 		if (!cci->master[i].cci)
 			continue;
 
@@ -851,7 +931,7 @@ static void cci_remove(struct platform_device *pdev)
 	struct cci *cci = platform_get_drvdata(pdev);
 	int i;
 
-	for (i = 0; i < cci->data->num_masters; i++) {
+	for (i = 0; i < cci->num_masters; i++) {
 		if (cci->master[i].cci) {
 			i2c_del_adapter(&cci->master[i].adap);
 			cci_halt(cci, i);
@@ -859,51 +939,20 @@ static void cci_remove(struct platform_device *pdev)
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

