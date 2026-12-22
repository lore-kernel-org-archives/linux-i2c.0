Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797927411;
	b=lQHtPlvTvH90ZQidb0lwfpGEbC9lGdhwkm3RTeycwP8y/bboBC1hfVfxzuD9ePbR2yxO
	 7LR40+h4/XfEr1Msmp5/JfIC0mCODYtJ6api1jw22jL1D7oTIvsDC/eEG8IL3wmNffRMl
	 T5DwRQubaR3SUQpgCfZF4/ah3HZNap47izpY7joCFECkwQDEgZQ7GCXDfSYs1M9OE9SVf
	 WUAsVgiVx5K4Ac/5Rtc66GN9Mr2bMt/kvnHldH4lAohhKD8GgRrUgElxQvWrA7GHW+SFj
	 2TP+2shHTg5Ze4aMZLnuqvsoeHF+IHOhWk8Qzybgvni5DdoFkYs/f5v4hr8kDq5qW4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927411;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2cgZM8VlKS1pOOCJHPWfKJpqUXqs++Vp6QxF+kahR6s=;
	b=h6/vf/Rdb8Ahn/taEvpvXQN2kmRWQDvR3t9PCEqv3Elss20hUqyRn8FJEhv0qKph+QlZ
	 EnCvIfPceLsx+yiS5uTVEpejnvqCfLxHixj2Mz9u1mhMQZaCtyClv4aZsSJFfJl3B+QrU
	 nCEit8yBQxBYjFWUUopnliqYB7ybWTuHmJbJr9lFBzsdVvgkvO4H+bWcyCf1PmmgxB/zn
	 vK+tJ3KrmNNvDSC1MjbwpRDWGZWYgpXiPS2jY1DJ0j9yvGcTuZNKDI6zQIS1DfE4RV4q8
	 GdihtgGV8+Doal5J9DYKWmqev9eMMKqJ9nY9LGqAhLo4rAz456N9g4fDHKIAXOd3RYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OhIcU16V;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D23A860A3821;
	Tue, 22 Dec 2026 08:16:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OhIcU16V
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797927411;
	b=sL0SS/in06nVPKCs8a8FSAw37M+3YRJssPreQDtuoVNOebzOwnhvZYXzoxcEfz1qTYYm
	 7BnLMZvU1pVGuN9KIuHx6heqwENHo5TvVIZw8Vzl5lh8Vf95050avB82d4zV1Y1h/Efmb
	 7MqT9gC/WegFvYzn7gZRDc9d5RZCbshghrYE/hASrhWqRZ9nVc2QnsHaplq2WR98AIewO
	 1TVDi6icwrrrSBDXdAZYUyHH85onDoj0hNTFpNoSY4wvR8x1s4j3wVm2ZgPnnwoDLP6Mr
	 rxIzxNY8RPf84X8oqokP2ZnmjpVqR19y8y5Dw7LtjaKLf203GnRmlPQxGo3yl7/ZzIw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797927411;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2cgZM8VlKS1pOOCJHPWfKJpqUXqs++Vp6QxF+kahR6s=;
	b=0BMriass8y4bhDaND4YmQfkyz/RXxl/2uKubr5JF0wnjaYQfdl/WEA+REEjRNMOK5aQD
	 FCbdwk90gMbSFSYHecYSJCvfiqvQjKvNNv+FCTSAXeM/z4YS/To5uvJUevGwqjVNYdIKN
	 tD2oImMRoeZfqyGtNy6ZFuZPK/xATpSdzDQxLXlr+HOI3l0wkonqtRl+APv6gx9RAp7sp
	 kpABSMrC6tmIbI72jVtrh4G4Zm8NpvL8694aElFlCTsp4dT4dkLk2t1bdUQlIoXuwL8ow
	 OfVKOWQJd2+k9rGvJ0hkg1v9xmM/avOuLn42PNQKPlopnhDBt1Djjaeax77jQcFxuAA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AE33C1F00AE9;
	Tue, 22 Dec 2026 08:16:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797927411;
	bh=2cgZM8VlKS1pOOCJHPWfKJpqUXqs++Vp6QxF+kahR6s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OhIcU16VCmHp+r2ERap27u8JGY7yozCotOzf4lWyh8/a+ZMupHMb9x8SyaM6oG1PD
	 16OoKieAeIvLeG7DoYBkKaDB3ZsnHE0HwvMs2ADD2flf7mcUR8hmZDNLTFQfMdaKNG
	 3SSMpqmULsLwSFKcRzx197pXn8XiS9CUA/CL18SoP+AbRlWfle88gtYV0cP80zZWo0
	 n4uohqOeqvtOZElGjGIUqF+gVKxz4IYcUA0//fxnkaUX/1ak4XdK0cHlqD8BamwHLd
	 25xjeUpVlgLc15UA8N8yF+b2k94PNpAZpFNhKXKlsnowH8bmPBoVvZaZYaRgqUF+EN
	 elbnqIy06ZoXg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D762E566B3;
	Tue, 22 Dec 2026 08:16:47 +0000 (UTC)
From: Muzaffer Kadir via B4 Relay <devnull+muzafferkadir.mainlining.org@kernel.org>
Date: Tue, 22 Dec 2026 11:16:20 +0300
Subject: [PATCH 7/9] media: qcom: camss: Add MSM8952 resources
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
Message-Id: <20261222-msm8952-camss-support-v1-7-a709c141d393@mainlining.org>
References: <20261222-msm8952-camss-support-v1-0-a709c141d393@mainlining.org>
In-Reply-To: <20261222-msm8952-camss-support-v1-0-a709c141d393@mainlining.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797927403; l=10059;
 i=muzafferkadir@mainlining.org; s=20260816; h=from:subject:message-id;
 bh=JX22vga9ceSMkCB69PckL+UiVTWSRtMTIez5pMJ09yE=;
 b=TI6+yWiQmaL7dS8smVWDUO6tgf37N7cXYG3lTL9CUSurdP9Dq6XgUk3JODTWBZ8F3t3S9Ztd4
 B8J9mm4UqB2APEk70DWQhzW1joMeo5X9bYwEmKwUdyVcMlKwQ9MSdab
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
index 8c939ecb2ec2..33f8a3e6a9d8 100644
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
@@ -6052,6 +6228,7 @@ static int camss_probe(struct platform_device *pdev)
 
 	if (camss->res->version == CAMSS_8x16 ||
 	    camss->res->version == CAMSS_8x39 ||
+	    camss->res->version == CAMSS_8x52 ||
 	    camss->res->version == CAMSS_8x53 ||
 	    camss->res->version == CAMSS_8x96) {
 		camss->ispif = devm_kzalloc_objs(dev, *camss->ispif, 1);
@@ -6232,6 +6409,18 @@ static const struct camss_resources msm8939_resources = {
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
@@ -6468,6 +6657,7 @@ static const struct of_device_id camss_dt_match[] = {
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


