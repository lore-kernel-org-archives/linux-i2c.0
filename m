Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797927410;
	b=jpMDf18wxPfGtvYW7mDMlOIehfdsgonM2zdsjU33icKdtFgQHAsXAHuZtS/ReQztGf3y
	 mQJazogm9voNCet5qucl9bwPuUvPk0GtPibQt+oRN11Y106A6aCMKKBcoaBzeWRTfyx2Q
	 xlJFLjif/t+wH0fcxU8SAC9xrFeVmYj+nbdq6BIMQtUuqAs0MWKRD9MJikLu98/tVz4nW
	 WOJJ7Vk0tqQ4ACGHTicgM/hXhrmdiDijD0uM5OOJzvKYjDXtDLpHE5Gy9y3sHiMlQ3O5O
	 /5KVFEv2peLCien6gS0nSsBRYkgmqhmK8zUgEYv+G23UmTiGXCTWxzQRPgai2T/ekPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927410;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hfmIntxvoAfiHmupKh63Xyxa0cpL5+vacS+y5VqgAKY=;
	b=gpKAOv3Uq001ZhG4tCoXzeXOTyxReM4QotJ8fQ70zcxpcuEcUuBN5J1uoE7qY26HJaIe
	 D6uz/gJNlFa+YvKmD8KvG3eJGt+aVObCpqIVAm9MA0222Lwvjv31CjOPJwFywA8ikmWee
	 ynngfqlUbChaxFLgKCg+9q1s7EzaCTqp2kJxsrPjMs9ZbQ4llCw8k/pwaJewHmIU8xgzr
	 zSJvPwppw5o5igopN2EYR9iYFzcx/oCn53rPi3ErUKpiBUt9X0baWpsJlnYI6eZ/v4tUE
	 JIny8j2bibGCeV+obLjweJwNCiGeLFSd6hFdz84ETlR5ZHEBpih5gsF4Wso6Rh80GDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QsCwZwpl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A12F60A262D;
	Tue, 22 Dec 2026 08:16:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QsCwZwpl
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797927410;
	b=iKoDDrdRfkieGzgSyB/6fo+MyXdklr8BBFsd3lUGk2lzfxLudVIKf9yXJ5EsU/13zd5W
	 3+TjmEfOYnasNRceOpUTwMoMajO3GB9x7Z+3HxUjUBz2z8t165zowUdxURjYrrNjdfSEm
	 pbX2bLpzt6qqichJ7nWiZcObyFia7WFbxGdyL9V/rRJudr7VdEX5LYkl3+gsVE9DtPMur
	 9iZNuReEU3lKfXDkzPOlh7xWLyAEhPrhkFDUkf6ev8kSHjBhObmE5e84VchXrwhbyEmu0
	 Bqh7OWdHzpU14AV+jc81MB/dT9DluDx70uhlrsdXrGRsXObBCJTemZhJM6HFdeYKG4Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797927410;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hfmIntxvoAfiHmupKh63Xyxa0cpL5+vacS+y5VqgAKY=;
	b=tXPsNpNgWULy0X+IYwwmrYccTzA1/TAINaFAhEctfYuwK0jJjsOF9dcCHWNAxI/5jE1E
	 1Id11jRCx4xAGKyn/xCU1ocLJHDiNsb7nGoCbjUSS4PaX9LShWtW20aujXVfOp0zm4Krf
	 5asilnJDldtIb293kcVtKnwNRRHNO8CYVHT70KcJEo4F3hv95PXs5HhKmFztY8huMo0u7
	 eDa1+ARQQgZWeX2EtNP7imfrU7lriQnpagznxesuc9TehN1Igh3bEa0NG7v3TD1RJIpx7
	 1tiQ2WrSIfMx/wI7qUAgpA25C5yix2SLNV+Mso3QTquPC/qjCQ9+LGodIkHC8YKBwEA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 422961F000E7;
	Tue, 22 Dec 2026 08:16:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797927409;
	bh=hfmIntxvoAfiHmupKh63Xyxa0cpL5+vacS+y5VqgAKY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QsCwZwplWjk07WHvRxiEbkYHB0Wj8yH3voA+bGHuWGHWxeg5lMC4fSUbGZufRNguc
	 FBMhShV/QDcX9nVAmkCsNN4YmB3afWfyksmWtbClVCU48AqLWilqXdfBRfF0haftnw
	 Jng2c1xLL5B9n84NGBn7J58iBg5nZ4LuayziLTfRLCKTxnjfwZXS6QWTTzqPyMnVQX
	 HSWpD5YQG5eHDULD6vsusJKA85kmHYsvv2wa2Xl/99YY4jzbdjPdYHrnSznw7ApCKP
	 W97WYLhry7GfrqwzcrjmSfpZ9ZyI5pzFdBp5HGoUSW7hO0EWyOpUa1OaxLDyJ1MKcJ
	 UqsxINhwaY5RQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A49D1566AF;
	Tue, 22 Dec 2026 08:16:47 +0000 (UTC)
From: Muzaffer Kadir via B4 Relay <devnull+muzafferkadir.mainlining.org@kernel.org>
Date: Tue, 22 Dec 2026 11:16:19 +0300
Subject: [PATCH 6/9] media: qcom: camss: vfe-vbif: Add support for settings
 for vbif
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
Message-Id: <20261222-msm8952-camss-support-v1-6-a709c141d393@mainlining.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797927403; l=3305;
 i=muzafferkadir@mainlining.org; s=20260816; h=from:subject:message-id;
 bh=o7dE5p2UdzT2SI7FWTk5tS/ekFkFFPeFYXU9KrvfPRA=;
 b=1a/FnOxwCRtu34WEZ18/FmquLI0sW8NhEXoIzFWfpXojK1GunqX1pqmejAF61ZYgRjanc2fGn
 junWmVCfoHaAlxHYReAik/foFwjWoQbi4KTSShF6j2ikgLLQJw/PUBo
X-Developer-Key: i=muzafferkadir@mainlining.org; a=ed25519;
 pk=4zkv4suQ3cYcO4Z7CrV8JSSjEGLBGepUtvQCFjgnYIU=
X-Endpoint-Received: by B4 Relay for muzafferkadir@mainlining.org/20260816
 with auth_id=954
X-Original-From: Muzaffer Kadir <muzafferkadir@mainlining.org>
Reply-To: muzafferkadir@mainlining.org
Content-Transfer-Encoding: 7bit

From: Muzaffer Kadir <muzafferkadir@mainlining.org>

VBIF settings are different on MSM8939 and MSM8952. Convert
VBIF settings to be specified by soc specific vfe resources struct.

Signed-off-by: Muzaffer Kadir <muzafferkadir@mainlining.org>
---
 drivers/media/platform/qcom/camss/camss-vfe-vbif.c | 12 +++++++-----
 drivers/media/platform/qcom/camss/camss-vfe.h      | 11 +++++++++++
 drivers/media/platform/qcom/camss/camss.c          |  5 +++++
 3 files changed, 23 insertions(+), 5 deletions(-)

diff --git a/drivers/media/platform/qcom/camss/camss-vfe-vbif.c b/drivers/media/platform/qcom/camss/camss-vfe-vbif.c
index 911f8da02f1f..5a2db9a2a14b 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe-vbif.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe-vbif.c
@@ -14,9 +14,6 @@
 #include "camss-vfe.h"
 #include "camss-vfe-vbif.h"
 
-#define VBIF_FIXED_SORT_EN	0x30
-#define VBIF_FIXED_SORT_SEL0	0x34
-
 void vfe_vbif_write_reg(struct vfe_device *vfe, u32 reg, u32 val)
 {
 	writel_relaxed(val, vfe->vbif_base + reg);
@@ -24,8 +21,13 @@ void vfe_vbif_write_reg(struct vfe_device *vfe, u32 reg, u32 val)
 
 int vfe_vbif_apply_settings(struct vfe_device *vfe)
 {
-	vfe_vbif_write_reg(vfe, VBIF_FIXED_SORT_EN, 0xfff);
-	vfe_vbif_write_reg(vfe, VBIF_FIXED_SORT_SEL0, 0x555000);
+	unsigned int i;
+
+	for (i = 0; i < vfe->res->num_vbif_settings; ++i) {
+		const struct vbif_setting setting = vfe->res->vbif_settings[i];
+
+		vfe_vbif_write_reg(vfe, setting.reg, setting.val);
+	}
 
 	return 0;
 }
diff --git a/drivers/media/platform/qcom/camss/camss-vfe.h b/drivers/media/platform/qcom/camss/camss-vfe.h
index 473226fe9942..86c145200faa 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe.h
+++ b/drivers/media/platform/qcom/camss/camss-vfe.h
@@ -31,6 +31,10 @@
 /* Frame drop value. VAL + UPDATES - 1 should not exceed 31 */
 #define VFE_FRAME_DROP_VAL 30
 
+#define VBIF_FIXED_SORT_EN		0x30
+#define VBIF_FIXED_SORT_SEL0		0x34
+#define VBIF_ROUND_ROBIN_QOS_ARB	0x124
+
 #define vfe_line_array(ptr_line)	\
 	((const struct vfe_line (*)[]) &(ptr_line)[-(ptr_line)->id])
 
@@ -135,6 +139,11 @@ struct vfe_isr_ops {
 	void (*wm_done)(struct vfe_device *vfe, u8 wm);
 };
 
+struct vbif_setting {
+	u32 reg;
+	u32 val;
+};
+
 struct vfe_subdev_resources {
 	bool is_lite;
 	u8 line_num;
@@ -143,6 +152,8 @@ struct vfe_subdev_resources {
 	bool has_vbif;
 	char *vbif_name;
 	bool has_ds;
+	int num_vbif_settings;
+	const struct vbif_setting *vbif_settings;
 	const struct vfe_hw_ops *hw_ops;
 	const struct camss_formats *formats_rdi;
 	const struct camss_formats *formats_pix;
diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/platform/qcom/camss/camss.c
index 17185a0e8467..8c939ecb2ec2 100644
--- a/drivers/media/platform/qcom/camss/camss.c
+++ b/drivers/media/platform/qcom/camss/camss.c
@@ -524,6 +524,11 @@ static const struct camss_subdev_resources vfe_res_8x39[] = {
 			.line_num = 3,
 			.has_vbif = true,
 			.vbif_name = "vfe0_vbif",
+			.num_vbif_settings = 2,
+			.vbif_settings = (const struct vbif_setting[]) {
+				{ VBIF_FIXED_SORT_EN, 0xfff },
+				{ VBIF_FIXED_SORT_SEL0, 0x555000 },
+			},
 			.hw_ops = &vfe_ops_4_1,
 			.formats_rdi = &vfe_formats_rdi_8x16,
 			.formats_pix = &vfe_formats_pix_8x16

-- 
2.56.1


