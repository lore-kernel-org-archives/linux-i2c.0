Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797973829;
	b=0ZkOHfghJRlgi5scU/OWw9qsylYtR5PP6gflgYEqRAaXRX5U8dILawoQymKimqCgrsBk
	 kRsrtwn/9y/+oQvgrjP8b2p8VR7qKNqrGazHLIRFd38HPYU9Fqxs85t5Bf3aUOR1Wisbs
	 yXTyDrmRJ65SGN6HhBLPcDtszU+Ed8NswI5NCpEYUp0qER+7E+08nVAdIAll35F4WEFgl
	 gsW+/mk+cljA+7soR5qy52uWgWGmzAFFH24dWFcE5RnR7QaNxPmGKcUqE+JCEldksTRfA
	 UcJi6zIPLRtScvBq13NhxwruuTkwBxOXQGN/81Cza/FrRoYMO0b52EoEREptkudkS/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973829;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cBonD4r8i2Xc+4iTcdX6Lqvd4kfLvjOvQQe/yvtF9Ig=;
	b=QbZ7cHmhamCMIlvyG+ZBdv5RZ1lelXpN2Rhs2o2KZudrPNnvzH8DLFOQE++K0ROz+KLt
	 G5AIOInJARWyXGdKWFtxy/O6kjjN0LhOD/mKPsqllnxWPfDvBNi43WKKKUCyrZyAyV3Gc
	 YzAtsx537lWMRqZBx42esNcZWNnt6MQkjrPPC61UkqGHgOppDdHsujwWHNGj7A13AEcOY
	 9CaKYLAoyKdKxLfhWznB4dAi144Dlf3u/U7VrtWz6256rVIRA1gSLRrntPpK6u61o6yZf
	 RhiCfkFPeaLOxWyDV1cvrvdfRvRISacosSC/XQvCNXproIV/ysZtnKwlFCzs/iRsJ4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lxdiDPb5;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FBA760A3809;
	Tue, 22 Dec 2026 21:10:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lxdiDPb5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797973828;
	b=vxuigsiBexUTR0Ye3KKHzwzjJJgyuMw+AFA5pMSqeE/nWBeJk9hk7dkuuflls/pYequH
	 nowNQFT5Qw3Dee/MB0Y6j9LFJ64I3GwNU3lMWTByuclSbKA3l6y5z0qhhadp1AhfuyQin
	 U/bc4GnQeIe1UycGqIz9vjYRGpiSKNKthdPRfLfz4sQYswaMr6OxO9PV2vnbWSGblUlTg
	 in8ycz5+xznk8dx8cb8vFPRhQ3qawyudJHu/XF8Pxlpp3RXH6oolx0WEIzD8+BIcd5UVb
	 l7cSTsifiaVfDB3M+A07JTlmsCdQ50YMHDzxeCFOBVM8/vvCsROMUv4RexisKjryHAA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797973828;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cBonD4r8i2Xc+4iTcdX6Lqvd4kfLvjOvQQe/yvtF9Ig=;
	b=ffqVP9Dr6G3Jq0fFsUSAADW+J5PdyK7JSxQoZcP/08mxBCxgmx7Y9fc/V3fbhG6Uh6pw
	 uK51TEBNiX7GnoUCkSsCCNxSJxVZ8j+OECuuk67HFDI2pFmS5JyRTsWYJ9zWkwXoyduUN
	 8rbVEpKoUQD4kl24lN3IOdqxkaXM6OZtJg2Cwr6akF1Kdrqs2RuIDxnGvZ1e5+r7LPNsB
	 l03rsbfu0+dLAjr1T1TtGQnAJbrTqcmymy8JsJswZMyqQnNeJRRM65agYXUoQq5Oms759
	 CrMN7hFRBrvMuDr1s71o7eAyOsbshgGhodjDVz6bMZpeYJ1FLDiefIZhMXUuKdUiZSw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2BD7E1F000DA;
	Tue, 22 Dec 2026 21:10:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973828;
	bh=cBonD4r8i2Xc+4iTcdX6Lqvd4kfLvjOvQQe/yvtF9Ig=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lxdiDPb57ZhY0eZ31Y7wyv9EwA2VAz3Hvxugt3gW3ljLpEFtA9uDZje1Kxpp+hp+e
	 MAcfPAm58RmnvdLvN3mfEPe7d2iZnOt2wUo3EerEaY8NVL+dKwjSMdV6wRzm+Z/Vym
	 0B7gYJ17le+4MMpiUW2lFQ3B+dcZSKk5OEnHoFXdPrK/g3wXdduOq/eGz1V/ODegs5
	 Qo4XOYeEVWuaFCDPSxQz8kM91oQ1km+rhGu3JXmgK+3WGedIQ7KEefQIzLfcabH7kg
	 3UIYjdLOjv2mfJhnjQrqXpfET1H8e0WkAFoav6TM1RiTv2fUwpjJUJk5TGSHw5rK/2
	 k4hlFdT+VaApg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A348756B22;
	Tue, 22 Dec 2026 21:10:24 +0000 (UTC)
From: Muzaffer Kadir via B4 Relay <devnull+muzafferkadir.mainlining.org@kernel.org>
Date: Wed, 23 Dec 2026 00:08:01 +0300
Subject: [PATCH v2 06/10] media: qcom: camss: vfe-4.1: Add Danger/Safe
 write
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
Message-Id: <20261223-msm8952-camss-support-v2-6-840b98d8183a@mainlining.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797973819; l=3716;
 i=muzafferkadir@mainlining.org; s=20260816; h=from:subject:message-id;
 bh=a8386kqyH0VBy24JUY+aPojircqftzOiwWHk4GDSYxg=;
 b=Ve2czT0WwhtHfzy8Z+ElUnMUNDEHJpQKeF5EsrX1khVui/aOcUVAvyooYRy8AL3RSHefChrlE
 cJYxYHKvAMADqhwujOaTO3pM8DYPFYpo4HjRfoTfhb0ODutcK3eHrgL
X-Developer-Key: i=muzafferkadir@mainlining.org; a=ed25519;
 pk=4zkv4suQ3cYcO4Z7CrV8JSSjEGLBGepUtvQCFjgnYIU=
X-Endpoint-Received: by B4 Relay for muzafferkadir@mainlining.org/20260816
 with auth_id=954
X-Original-From: Muzaffer Kadir <muzafferkadir@mainlining.org>
Reply-To: muzafferkadir@mainlining.org
Content-Transfer-Encoding: 7bit

From: Muzaffer Kadir <muzafferkadir@mainlining.org>

The vendor kernel performs the Danger/Safe write sequence
on the MSM8952 VFE.

Replicate this sequence in the upstream driver to ensure the
required register writes are performed during VFE initialization.

Signed-off-by: Muzaffer Kadir <muzafferkadir@mainlining.org>
---
 drivers/media/platform/qcom/camss/camss-vfe-4-1.c | 43 ++++++++++++++++++++++-
 drivers/media/platform/qcom/camss/camss-vfe.h     |  1 +
 2 files changed, 43 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/camss/camss-vfe-4-1.c b/drivers/media/platform/qcom/camss/camss-vfe-4-1.c
index 53ebc12c4526..bdfebaa4c84a 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe-4-1.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe-4-1.c
@@ -130,6 +130,26 @@
 #define VFE_0_BUS_BDG_QOS_CFG_7		0x2e0
 #define VFE_0_BUS_BDG_QOS_CFG_7_CFG	0x0001aaa5
 
+#define VFE_0_BUS_BDG_DS_CFG_0		0x988
+#define VFE_0_BUS_BDG_DS_CFG_0_CFG	0xcccc1111
+#define VFE_0_BUS_BDG_DS_CFG_1		0x98c
+#define VFE_0_BUS_BDG_DS_CFG_2		0x990
+#define VFE_0_BUS_BDG_DS_CFG_3		0x994
+#define VFE_0_BUS_BDG_DS_CFG_4		0x998
+#define VFE_0_BUS_BDG_DS_CFG_5		0x99c
+#define VFE_0_BUS_BDG_DS_CFG_6		0x9a0
+#define VFE_0_BUS_BDG_DS_CFG_7		0x9a4
+#define VFE_0_BUS_BDG_DS_CFG_8		0x9a8
+#define VFE_0_BUS_BDG_DS_CFG_9		0x9ac
+#define VFE_0_BUS_BDG_DS_CFG_10		0x9b0
+#define VFE_0_BUS_BDG_DS_CFG_11		0x9b4
+#define VFE_0_BUS_BDG_DS_CFG_12		0x9b8
+#define VFE_0_BUS_BDG_DS_CFG_13		0x9bc
+#define VFE_0_BUS_BDG_DS_CFG_14		0x9c0
+#define VFE_0_BUS_BDG_DS_CFG_15		0x9c4
+#define VFE_0_BUS_BDG_DS_CFG_16		0x9c8
+#define VFE_0_BUS_BDG_DS_CFG_16_CFG	0x00000103
+
 #define VFE_0_RDI_CFG_x(x)		(0x2e8 + (0x4 * (x)))
 #define VFE_0_RDI_CFG_x_RDI_STREAM_SEL_SHIFT	28
 #define VFE_0_RDI_CFG_x_RDI_STREAM_SEL_MASK	(0xf << 28)
@@ -784,7 +804,28 @@ static void vfe_set_qos(struct vfe_device *vfe)
 
 static void vfe_set_ds(struct vfe_device *vfe)
 {
-	/* empty */
+	if (vfe->res->has_ds) {
+		u32 val = VFE_0_BUS_BDG_DS_CFG_0_CFG;
+		u32 val16 = VFE_0_BUS_BDG_DS_CFG_16_CFG;
+
+		writel_relaxed(val, vfe->base + VFE_0_BUS_BDG_DS_CFG_0);
+		writel_relaxed(val, vfe->base + VFE_0_BUS_BDG_DS_CFG_1);
+		writel_relaxed(val, vfe->base + VFE_0_BUS_BDG_DS_CFG_2);
+		writel_relaxed(val, vfe->base + VFE_0_BUS_BDG_DS_CFG_3);
+		writel_relaxed(val, vfe->base + VFE_0_BUS_BDG_DS_CFG_4);
+		writel_relaxed(val, vfe->base + VFE_0_BUS_BDG_DS_CFG_5);
+		writel_relaxed(val, vfe->base + VFE_0_BUS_BDG_DS_CFG_6);
+		writel_relaxed(val, vfe->base + VFE_0_BUS_BDG_DS_CFG_7);
+		writel_relaxed(val, vfe->base + VFE_0_BUS_BDG_DS_CFG_8);
+		writel_relaxed(val, vfe->base + VFE_0_BUS_BDG_DS_CFG_9);
+		writel_relaxed(val, vfe->base + VFE_0_BUS_BDG_DS_CFG_10);
+		writel_relaxed(val, vfe->base + VFE_0_BUS_BDG_DS_CFG_11);
+		writel_relaxed(val, vfe->base + VFE_0_BUS_BDG_DS_CFG_12);
+		writel_relaxed(val, vfe->base + VFE_0_BUS_BDG_DS_CFG_13);
+		writel_relaxed(val, vfe->base + VFE_0_BUS_BDG_DS_CFG_14);
+		writel_relaxed(val, vfe->base + VFE_0_BUS_BDG_DS_CFG_15);
+		writel_relaxed(val16, vfe->base + VFE_0_BUS_BDG_DS_CFG_16);
+	}
 }
 
 static void vfe_set_cgc_override(struct vfe_device *vfe, u8 wm, u8 enable)
diff --git a/drivers/media/platform/qcom/camss/camss-vfe.h b/drivers/media/platform/qcom/camss/camss-vfe.h
index c37526caf9a6..473226fe9942 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe.h
+++ b/drivers/media/platform/qcom/camss/camss-vfe.h
@@ -142,6 +142,7 @@ struct vfe_subdev_resources {
 	char *pd_name;
 	bool has_vbif;
 	char *vbif_name;
+	bool has_ds;
 	const struct vfe_hw_ops *hw_ops;
 	const struct camss_formats *formats_rdi;
 	const struct camss_formats *formats_pix;

-- 
2.56.1


