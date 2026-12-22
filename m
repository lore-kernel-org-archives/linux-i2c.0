Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797973829;
	b=fnJcPqD2sJjWt1n+C2pkk0ZcoLIEmY9qPsWkbnz7rQv0ppXgbvKV3eZ6q9dowR1OPHpw
	 vRiLUL/nYj+h4+QTssC063DCoOvv2o6u2nnp5UVMOz2WFUB006+WXZGkuqEw87HaORKsg
	 WIIdQ9oQkKxw+OzxBHf3NVZgG+fGh4oG1u7zTswdJXyItjd8X8AwsHljRM1H4+g/9I6SE
	 DHmbctjKhS5gUQ097ibADZxndVXYHhYujKyMNaeSZLPrvIiw5WdlGUKUX240Sf+43VGKF
	 MtJdHGE5AFbWtjrC8/f8bSyvN5Uo3EvnsQFQ7IqULXr5BkEB0Bg/LFzJI09eK1tct0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973829;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RttNivu0ZN92vqiwnsldNdM04v5vTt/WRkULhzw5IUU=;
	b=C32BnXC5Qzz3F0nU+rBx0YyB65AkgYfMTb7lUE3c3cZbEK5cauofPiuoLPl53XS7Hq7p
	 3/uLWqCSRP8VD/om1rZkNlXTmUPJhy+UeNZsxko71MF3mYAXtRGARu60ueoFl9up3LXqW
	 X31TjogtxpcVg1jtB0a5SGM5hOWWmIAmz+4aDngf+0H2nmnLx31wbZxrIxxYXkfdJB+nL
	 ZIuEHLMuoU8yAL17r7mtrOyvD1m6w7Uk0rVIA78Ux9nQ+a/3MqZ4hVgnKjNqk22apfT+o
	 DTc0fUuTTFKAMZj3vKdjz7nLLz/gY5n6msKqs1DGvaOYzK8DWuVMPiwDNPRgPmHBuQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BRe4a4yn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FC1860A3813;
	Tue, 22 Dec 2026 21:10:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BRe4a4yn
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797973828;
	b=A6HuIMd+D5SMD+aXZ7Uy9eEJAEcJ6EK4GZFWEzxbzt8SsHQNp+SVIaI6TimCLRc5M1/5
	 w6WD/Tj5CBKTUP/iNK0+f7yl+gydDLxMBSwIpcNv5jg4bifif5WfUF6kDt0bNbP91Zs8g
	 dm3kTea+xB0cIrXX660Ge1bZlh4YS4ZDNHVLYLraGdcXIk4PA6uoMhsuA3kckHiv/M1st
	 +VzO6K8YBj3eRsLg7SQWkFWaEAChPZ4lABzOT03/TE2AO/4PWa2PJ/EXGaeJ//tawUCRA
	 kFiNsFQIQbUd98B4uOUgZP4EVZTbv7o5wRyLYXe9JcHbrrgqBK1FADTOPafAdlSafog==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797973828;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RttNivu0ZN92vqiwnsldNdM04v5vTt/WRkULhzw5IUU=;
	b=Dgr92tKrcu1ldXwa5TKb5PTnMuOzj5ePW9rAePftp4602cO9nhkm7nw2xK8P3YJtbA0F
	 3AXCPHt7NwQ5rk9AkfbMj6EDC1UEhdCzeyvRlYznNBv7/WW7ovVF3ZLEW7AMNkpiDZX48
	 FSjGm3l0GjBuj+SZuG2e/TIJxNgS/4eDjQRipMLS1QRRt6isA7Lf24oOWv1Kkjh5hDUrt
	 ZfJMVfhuuKVWnoxOOKO70yO07vUxHmbfj+xrxOfAbqz6l7HPEwl7ZzpgvXFvCx9jo7Qq8
	 vBVstYQtqFJ9/9O6DMAMZDzdlpmtPhB7L8x0UncYSwIVsB3LlEdv5JZ5DgOEX84xorw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C4CF01F00AFC;
	Tue, 22 Dec 2026 21:10:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973828;
	bh=RttNivu0ZN92vqiwnsldNdM04v5vTt/WRkULhzw5IUU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BRe4a4yn+IeuJ9APXi44CPGg3CvzvB3RvBdq8OP/X+zeQ+5TOSht0A/45PRsxeRVh
	 Fty/BL10CVwcPtqJ4z1/egwXO11vciqkgIli4/LOGh70srh0ajtc/7Xi4zhD6oGHOj
	 iCnv6koWg5YNINJ4cEr/PmpytPLwQipnSE/5u1CAERCMKK//X/0az4zGnYoKu1YPS8
	 LDxYZ3Zb/YOnjWdG7DnOtBpN3ucdLHyAxSzMbKT+I+5oNoTlYyKhqpbZDF8eL90jzk
	 whM1Jy9Sx9dD3uTpKZqwOZSDtWPh9FyjaMkJ5QfpL1C7aSWKFrExVIl6pzkLxgyplc
	 f0nYtFBRiAoTg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 35E6C56B28;
	Tue, 22 Dec 2026 21:10:25 +0000 (UTC)
From: Muzaffer Kadir via B4 Relay <devnull+muzafferkadir.mainlining.org@kernel.org>
Date: Wed, 23 Dec 2026 00:08:03 +0300
Subject: [PATCH v2 08/10] media: qcom: camss: Add MSM8952 resources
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
Message-Id: <20261223-msm8952-camss-support-v2-8-840b98d8183a@mainlining.org>
References: <20261223-msm8952-camss-support-v2-0-840b98d8183a@mainlining.org>
In-Reply-To: <20261223-msm8952-camss-support-v2-0-840b98d8183a@mainlining.org>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Bryan O'Donoghue <bod@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org, 
 phone-devel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Muzaffer Kadir <muzafferkadir@mainlining.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797973819; l=10059;
 i=muzafferkadir@mainlining.org; s=20260816; h=from:subject:message-id;
 bh=5wGZOlPX9+MhbfQJ9xwAtYINu47SdZEibLM4a7iUYUM=;
 b=51/GkAUMyhjeUTQe7nB4lTwPVyZJyER05yKY+pqSpHISLDvNfrfeCeL1JJAEkDYqYTbo3bvWX
 B/+/4qqf6ZgBgKW2br6iUmTjx+UttAu45RlXPxxZ9HrMdjLDVKD41kU
X-Developer-Key: i=muzafferkadir@mainlining.org; a=ed25519;
 pk=4zkv4suQ3cYcO4Z7CrV8JSSjEGLBGepUtvQCFjgnYIU=
X-Endpoint-Received: by B4 Relay for muzafferkadir@mainlining.org/20260816
 with auth_id=954
X-Original-From: Muzaffer Kadir <muzafferkadir@mainlining.org>
Reply-To: muzafferkadir@mainlining.org
Content-Transfer-Encoding: 7bit

From: Muzaffer Kadir <muzafferkadir@mainlining.org>

This commit describes the hardware layout for the MSM8952
for the following hardware blocks:

- 2 x VFE, 3 RDI per VFE
- 3 x CSID
- 2 x CSI PHY

Signed-off-by: Muzaffer Kadir <muzafferkadir@mainlining.org>
---
 drivers/media/platform/qcom/camss/camss-csiphy.c |   1 +
 drivers/media/platform/qcom/camss/camss-ispif.c  |   7 +-
 drivers/media/platform/qcom/camss/camss-vfe.c    |   1 +
 drivers/media/platform/qcom/camss/camss.c        | 190 +++++++++++++++++++++++
 drivers/media/platform/qcom/camss/camss.h        |   1 +
 5 files changed, 198 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/qcom/camss/camss-csiphy.c b/drivers/media/platform/qcom/camss/camss-csiphy.c
index 59c0a9876fb9..4be905d24cdd 100644
--- a/drivers/media/platform/qcom/camss/camss-csiphy.c
+++ b/drivers/media/platform/qcom/camss/camss-csiphy.c
@@ -693,6 +693,7 @@ int msm_csiphy_subdev_init_legacy(struct camss *camss,
 
 	if (camss->res->version == CAMSS_8x16 ||
 	    camss->res->version == CAMSS_8x39 ||
+	    camss->res->version == CAMSS_8x52 ||
 	    camss->res->version == CAMSS_8x53 ||
 	    camss->res->version == CAMSS_8x96) {
 		csiphy->base_clk_mux =
diff --git a/drivers/media/platform/qcom/camss/camss-ispif.c b/drivers/media/platform/qcom/camss/camss-ispif.c
index 4f08c6de43c6..a7d2092c819d 100644
--- a/drivers/media/platform/qcom/camss/camss-ispif.c
+++ b/drivers/media/platform/qcom/camss/camss-ispif.c
@@ -1113,7 +1113,8 @@ int msm_ispif_subdev_init(struct camss *camss,
 	/* Number of ISPIF lines - same as number of CSID hardware modules */
 	if (camss->res->version == CAMSS_8x16)
 		ispif->line_num = 2;
-	else if (camss->res->version == CAMSS_8x39)
+	else if (camss->res->version == CAMSS_8x39 ||
+		 camss->res->version == CAMSS_8x52)
 		ispif->line_num = 3;
 	else if (camss->res->version == CAMSS_8x96 ||
 		 camss->res->version == CAMSS_8x53 ||
@@ -1131,7 +1132,8 @@ int msm_ispif_subdev_init(struct camss *camss,
 		ispif->line[i].id = i;
 
 		if (camss->res->version == CAMSS_8x16 ||
-		    camss->res->version == CAMSS_8x39) {
+		    camss->res->version == CAMSS_8x39 ||
+		    camss->res->version == CAMSS_8x52) {
 			ispif->line[i].formats = ispif_formats_8x16;
 			ispif->line[i].nformats =
 					ARRAY_SIZE(ispif_formats_8x16);
@@ -1170,6 +1172,7 @@ int msm_ispif_subdev_init(struct camss *camss,
 		ret = devm_request_irq(dev, ispif->irq, ispif_isr_8x16,
 			       IRQF_TRIGGER_RISING, ispif->irq_name, ispif);
 	else if (camss->res->version == CAMSS_8x96 ||
+		 camss->res->version == CAMSS_8x52 ||
 		 camss->res->version == CAMSS_8x53 ||
 		 camss->res->version == CAMSS_660)
 		ret = devm_request_irq(dev, ispif->irq, ispif_isr_8x96,
diff --git a/drivers/media/platform/qcom/camss/camss-vfe.c b/drivers/media/platform/qcom/camss/camss-vfe.c
index 3225174c063e..922de665ef96 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe.c
@@ -291,6 +291,7 @@ static u32 vfe_src_pad_code(struct vfe_line *line, u32 sink_code,
 	switch (vfe->camss->res->version) {
 	case CAMSS_8x16:
 	case CAMSS_8x39:
+	case CAMSS_8x52:
 	case CAMSS_8x53:
 		switch (sink_code) {
 		case MEDIA_BUS_FMT_YUYV8_1X16:
diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/platform/qcom/camss/camss.c
index ea746dfca506..68dca71083d6 100644
--- a/drivers/media/platform/qcom/camss/camss.c
+++ b/drivers/media/platform/qcom/camss/camss.c
@@ -536,6 +536,182 @@ static const struct camss_subdev_resources vfe_res_8x39[] = {
 	}
 };
 
+static const struct camss_subdev_resources csiphy_res_8x52[] = {
+	/* CSIPHY0 */
+	{
+		.regulators = {
+			{ .supply = "vdda", .init_load_uA = 40000 }
+		},
+		.clock = { "ispif_ahb", "csiphy0_timer" },
+		.clock_rate = { { 0 },
+				{ 100000000, 160000000, 200000000 } },
+		.reg = { "csiphy0", "csiphy0_clk_mux" },
+		.interrupt = { "csiphy0" },
+		.csiphy = {
+			.id = 0,
+			.hw_ops = &csiphy_ops_2ph_1_0,
+			.formats = &csiphy_formats_8x16
+		}
+	},
+
+	/* CSIPHY1 */
+	{
+		.regulators = {
+			{ .supply = "vdda", .init_load_uA = 40000 }
+		},
+		.clock = { "ispif_ahb", "csiphy1_timer" },
+		.clock_rate = { { 0 },
+				{ 100000000, 160000000, 200000000 } },
+		.reg = { "csiphy1", "csiphy1_clk_mux" },
+		.interrupt = { "csiphy1" },
+		.csiphy = {
+			.id = 1,
+			.hw_ops = &csiphy_ops_2ph_1_0,
+			.formats = &csiphy_formats_8x16
+		}
+	}
+};
+
+static const struct camss_subdev_resources csid_res_8x52[] = {
+	/* CSID0 */
+	{
+		.regulators = {},
+		.clock = { "ispif_ahb", "csi0_ahb",
+			   "csi0", "csi0_phy", "csi0_pix", "csi0_rdi" },
+		.clock_rate = { { 61540000 },
+				{ 0 },
+				{ 100000000, 160000000, 200000000 },
+				{ 0 },
+				{ 0 },
+				{ 0 } },
+		.reg = { "csid0" },
+		.interrupt = { "csid0" },
+		.csid = {
+			.id = 0,
+			.hw_ops = &csid_ops_4_1,
+			.parent_dev_ops = &vfe_parent_dev_ops,
+			.formats = &csid_formats_4_1
+		}
+	},
+
+	/* CSID1 */
+	{
+		.regulators = {},
+		.clock = { "ispif_ahb", "csi1_ahb",
+			   "csi1", "csi1_phy", "csi1_pix", "csi1_rdi" },
+		.clock_rate = { { 61540000 },
+				{ 0 },
+				{ 100000000, 160000000, 200000000 },
+				{ 0 },
+				{ 0 },
+				{ 0 } },
+		.reg = { "csid1" },
+		.interrupt = { "csid1" },
+		.csid = {
+			.id = 1,
+			.hw_ops = &csid_ops_4_1,
+			.parent_dev_ops = &vfe_parent_dev_ops,
+			.formats = &csid_formats_4_1
+		}
+	},
+
+	/* CSID2 */
+	{
+		.regulators = {},
+		.clock = { "ispif_ahb", "csi2_ahb",
+			   "csi2", "csi2_phy", "csi2_pix", "csi2_rdi" },
+		.clock_rate = { { 61540000 },
+				{ 0 },
+				{ 100000000, 160000000, 200000000 },
+				{ 0 },
+				{ 0 },
+				{ 0 } },
+		.reg = { "csid2" },
+		.interrupt = { "csid2" },
+		.csid = {
+			.id = 2,
+			.hw_ops = &csid_ops_4_1,
+			.parent_dev_ops = &vfe_parent_dev_ops,
+			.formats = &csid_formats_4_1
+		}
+	},
+};
+
+static const struct camss_subdev_resources ispif_res_8x52 = {
+	/* ISPIF */
+	.clock = { "ispif_ahb",
+		   "csi0", "csi0_pix", "csi0_rdi",
+		   "csi1", "csi1_pix", "csi1_rdi",
+		   "csi2", "csi2_pix", "csi2_rdi" },
+	.clock_for_reset = { "vfe0", "csi_vfe0",
+				"vfe1", "csi_vfe1" },
+	.reg = { "ispif", "csi_clk_mux" },
+	.interrupt = { "ispif" },
+};
+
+static const struct camss_subdev_resources vfe_res_8x52[] = {
+	/* VFE0 */
+	{
+		.regulators = {},
+		.clock = { "ispif_ahb", "vfe0", "csi_vfe0",
+			   "vfe0_ahb", "vfe0_axi" },
+		.clock_rate = { { 0 },
+				{ 50000000, 80000000, 100000000, 133330000,
+				  160000000, 177780000, 200000000, 266670000,
+				  308570000, 320000000, 360000000 },
+				{ 0 },
+				{ 0 },
+				{ 0 } },
+		.reg = { "vfe0" },
+		.interrupt = { "vfe0" },
+		.vfe = {
+			.line_num = 3,
+			.has_pd = true,
+			.pd_name = "vfe0",
+			.has_vbif = true,
+			.vbif_name = "vfe0_vbif",
+			.num_vbif_settings = 1,
+			.vbif_settings = (const struct vbif_setting[]) {
+				{ VBIF_ROUND_ROBIN_QOS_ARB, 0x3 },
+			},
+			.has_ds = true,
+			.hw_ops = &vfe_ops_4_1,
+			.formats_rdi = &vfe_formats_rdi_8x16,
+			.formats_pix = &vfe_formats_pix_8x16
+		}
+	},
+	/* VFE1 */
+	{
+		.regulators = {},
+		.clock = { "ispif_ahb", "vfe1", "csi_vfe1",
+			   "vfe1_ahb", "vfe1_axi" },
+		.clock_rate = { { 0 },
+				{ 50000000, 80000000, 100000000, 133330000,
+				  160000000, 177780000, 200000000, 266670000,
+				  308570000, 320000000, 360000000 },
+				{ 0 },
+				{ 0 },
+				{ 0 } },
+		.reg = { "vfe1" },
+		.interrupt = { "vfe1" },
+		.vfe = {
+			.line_num = 3,
+			.has_pd = true,
+			.pd_name = "vfe1",
+			.has_vbif = true,
+			.vbif_name = "vfe1_vbif",
+			.num_vbif_settings = 1,
+			.vbif_settings = (const struct vbif_setting[]) {
+				{ VBIF_ROUND_ROBIN_QOS_ARB, 0x3 },
+			},
+			.has_ds = true,
+			.hw_ops = &vfe_ops_4_1,
+			.formats_rdi = &vfe_formats_rdi_8x16,
+			.formats_pix = &vfe_formats_pix_8x16
+		}
+	}
+};
+
 static const struct camss_subdev_resources csid_res_8x53[] = {
 	/* CSID0 */
 	{
@@ -6055,6 +6231,7 @@ static int camss_probe(struct platform_device *pdev)
 
 	if (camss->res->version == CAMSS_8x16 ||
 	    camss->res->version == CAMSS_8x39 ||
+	    camss->res->version == CAMSS_8x52 ||
 	    camss->res->version == CAMSS_8x53 ||
 	    camss->res->version == CAMSS_8x96) {
 		camss->ispif = devm_kzalloc_objs(dev, *camss->ispif, 1);
@@ -6235,6 +6412,18 @@ static const struct camss_resources msm8939_resources = {
 	.vfe_num = ARRAY_SIZE(vfe_res_8x39),
 };
 
+static const struct camss_resources msm8952_resources = {
+	.version = CAMSS_8x52,
+	.pm_clks = { "top_ahb", "ahb" },
+	.csiphy_res = csiphy_res_8x52,
+	.csid_res = csid_res_8x52,
+	.ispif_res = &ispif_res_8x52,
+	.vfe_res = vfe_res_8x52,
+	.csiphy_num = ARRAY_SIZE(csiphy_res_8x52),
+	.csid_num = ARRAY_SIZE(csid_res_8x52),
+	.vfe_num = ARRAY_SIZE(vfe_res_8x52),
+};
+
 static const struct camss_resources msm8953_resources = {
 	.version = CAMSS_8x53,
 	.icc_res = icc_res_8x53,
@@ -6471,6 +6660,7 @@ static const struct of_device_id camss_dt_match[] = {
 	{ .compatible = "qcom,kaanapali-camss", .data = &kaanapali_resources },
 	{ .compatible = "qcom,msm8916-camss", .data = &msm8916_resources },
 	{ .compatible = "qcom,msm8939-camss", .data = &msm8939_resources },
+	{ .compatible = "qcom,msm8952-camss", .data = &msm8952_resources },
 	{ .compatible = "qcom,msm8953-camss", .data = &msm8953_resources },
 	{ .compatible = "qcom,msm8996-camss", .data = &msm8996_resources },
 	{ .compatible = "qcom,qcm2290-camss", .data = &qcm2290_resources },
diff --git a/drivers/media/platform/qcom/camss/camss.h b/drivers/media/platform/qcom/camss/camss.h
index 734023839abe..e1dc9f719f07 100644
--- a/drivers/media/platform/qcom/camss/camss.h
+++ b/drivers/media/platform/qcom/camss/camss.h
@@ -88,6 +88,7 @@ enum camss_version {
 	CAMSS_7280,
 	CAMSS_8x16,
 	CAMSS_8x39,
+	CAMSS_8x52,
 	CAMSS_8x53,
 	CAMSS_8x96,
 	CAMSS_8250,

-- 
2.56.1


