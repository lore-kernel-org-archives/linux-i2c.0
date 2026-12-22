Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797927410;
	b=nzpAUb34VaffpbBUQCyxUZglbe9kjMIU57lL1JE/ZyJOjylPRtuhnkGlmgmAYknrrn+I
	 dUqEl/UBHZGWJUXAckhMvRlbvQE7n6g9IaatFVBwCRoFbxB29x5Q45olttjVCt63dU/jw
	 Oh4D8x36+ZkCpUOPemwV7dYBlPUqH7qf57N32o+YNx8R1KQR4B5L1scQgc5izZ6wI6gL+
	 O1tcPbrw2TfOCZd07iq9fESR0dW0bygzBaIJsjx3qDXzWriHHm7IEBbFYmbAYOP2yumG+
	 i97Lzxd3/C1UVEeHKmRf1yDiH1rKOFHj/JyXTzKYTfyx+POMXUBKpiEevGsRZxRlGAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927410;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Ge3fV1XzhsFAU/0WlDx56lgknQnLX2Cxt49VDfUka4A=;
	b=bZ2DUEhUp8Y+w9xSE05FIvt8ySByVhbgVdpnrdjH8XJ+LcYtNYwXTgQ/lE8Ylsot+dJt
	 oQUB97EfhF90qF5xU9wkyzCYmrLWeybXYyyXHM4BXEJewsXI+np7JIDI+xiC8VXdHpSKk
	 ZLoJxqAibkjRl3U5pUVz2MVJqKcZ8X99kUochhCNRepAW86SEf/+LfCrtx2y4VJOEUCAu
	 Au/Ri/t8PYkIkWHjDGMT8wu+Ki9FSXNdd008MWaLetbXj1ZXWSZeVnXLoaMEr+0GVwb5e
	 vNldn81SSwXBHl22TnysgsAQWOU9mfQgoQUBb95NKY2PxfJ1TNNZJ5DicYRbyAX2bdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JPd7HOcp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 198DD60A2629;
	Tue, 22 Dec 2026 08:16:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JPd7HOcp
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797927409;
	b=P8d9gSTpXofQ2MuezKVRZrepOQxFFzhP2SziT3h6cvrjiMUkfYgm9OnvOipPwb4HD0jz
	 JHbOaenrbLYMqqSQAMzLDSceO0hkab9cdf9SNgJ6IHSXCLxG+hMJqY1xmck0gIhyYc/BO
	 6NYqqPhUEXPZ0HGBYQGRRtWnX/1ptl7MWUcRy60XSSBVjwxfNS/xD+zQTFM4tIO4Zy8wM
	 58Hnz3ZALqxmPBfQzmX5FThcYks0mVft9mdcAUkbkXjALe2gn43CleHOWTCJrtoS/WFez
	 24BJqPXj5FQUkDaA8FU/tnolTr/ilzbFg5+i5Tk76hNi6lXQK5XJkgQyaIeSlrWsPzA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797927409;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Ge3fV1XzhsFAU/0WlDx56lgknQnLX2Cxt49VDfUka4A=;
	b=gX80hXJADCsu5ouEEiHMMauo+hmI4qRPQlwJ0BK9mFivcZcehqiu3PztCIojUo2YWPSr
	 Ac4ogyU7xWO3iUEmiUR1Q2C+A8QjM3jlJtO8KoZeO3hNgyzmEBOiFXOIgqBYLArFt/TaN
	 JkdRPtUv4vNpLY4WvOfbQNx6dsIM04STg3ihR8SSEi5PuJnn9mrkG40ru1D0/9g1PhkTj
	 wyw058wghh0t8AmdRE7VAAyGNHzbS4gYv7aFDMYFu04MXh6a90ZmGdkUYjQJodjtkJ+nf
	 DPv+foV4uE66GpS8HFiqBl4PIxCy6Gz9KstRRmGCKN5/lVVPMs/hx4Ty37ho8vfhHmw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3EE3B1F000DB;
	Tue, 22 Dec 2026 08:16:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797927409;
	bh=Ge3fV1XzhsFAU/0WlDx56lgknQnLX2Cxt49VDfUka4A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JPd7HOcpuKHPhvRm8C33Rr6Q94uPcn9l2gzJGc6ZRTWRnhKGsNJtoFdB90h9wFa5X
	 63Cbm+LzG900i4PJeqmNyniCGqp+AL4IsqOprop19hlMMf1I8k6ohRyHYBV7MgZAGG
	 wPs6QKs2sJ0s7cBeS8PfaaFbM0Fy6iDHar8Rc6hpUHwzVCelWaBK3L6uSpornKdQgD
	 HVVVIVRh0D+oYzwmyZRRa1ViOmjc4MGKIILH+2kMohYEEmgaXbNDYlKKRt8sMvpNkH
	 kyuI6bLBuWO6KhIitnM3Mwzq2oGLjpxLS4V0mDpQgCM3QSVvkH4YAMBIaM9hgNxKTd
	 Y3RSANgcwDkcg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 71703566AB;
	Tue, 22 Dec 2026 08:16:47 +0000 (UTC)
From: Muzaffer Kadir via B4 Relay <devnull+muzafferkadir.mainlining.org@kernel.org>
Date: Tue, 22 Dec 2026 11:16:18 +0300
Subject: [PATCH 5/9] media: qcom: camss: vfe-4.1: Add support for ds write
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
Message-Id: <20261222-msm8952-camss-support-v1-5-a709c141d393@mainlining.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797927403; l=3553;
 i=muzafferkadir@mainlining.org; s=20260816; h=from:subject:message-id;
 bh=3dTYn6PtV5oPUELEpLP8pKCh7zzlnPfyhe3O+XaRrwg=;
 b=cHKRmtfZSoB5CmXPilz0F7Yk5KTshhXqWjZiCBwAoLo71LHdPehUQqIAg45BIm4cmVrAX/NRV
 OZMubwsguZyBezvaTwbyqesL/5BvONUjtbR9p8nt/4DrmTm6kOKWzEY
X-Developer-Key: i=muzafferkadir@mainlining.org; a=ed25519;
 pk=4zkv4suQ3cYcO4Z7CrV8JSSjEGLBGepUtvQCFjgnYIU=
X-Endpoint-Received: by B4 Relay for muzafferkadir@mainlining.org/20260816
 with auth_id=954
X-Original-From: Muzaffer Kadir <muzafferkadir@mainlining.org>
Reply-To: muzafferkadir@mainlining.org
Content-Transfer-Encoding: 7bit

From: Muzaffer Kadir <muzafferkadir@mainlining.org>

Vendor kernel does Danger/Safe write on vfe's.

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


