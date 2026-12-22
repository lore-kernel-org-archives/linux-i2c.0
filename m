Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797973828;
	b=pvEVx+D0ydnVpyvS7/g4PQyi3yrlUD+KEdgaQZ8t/1za0QGGr6p/b6oVisFFZ7BB8RA1
	 UpUsJRJlI/Hj14pOuXlWQ4iOxyxQxgEQ5O+kacOZluX+pZTcA0HnnBqq1yAUQjoOU/0VS
	 j51nplengFPBZ1dGQ0tH6gHxEr2zXz+zEqMf9BZL7bgh4KW4NkrM39JUlgjmD3tVmNxpW
	 qbhO1wxkAliw7Q6dnXekwXWkqNWEfXL3Hz1KjZtwQgMDk2Va+PK3f67LO576W6T9O00lv
	 /hQb4oPh+Td6aTwNcPklb0cqv1ALHhllw3hCswZ2VfnB1zA+1AaGIAs/iiGVLE0Isvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973828;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FTLLLHDhM/0tBI/j1VEUD7X3mRVVIJG04agDK/hwvMw=;
	b=But4dD1c4HITP5zy4tlWlpx50yETrlB3Md2gvWrzc+r4lCsBT4h6WueC43TlRlWn2RRK
	 riqi1CzInzFrFqDVo117rvA7r+oE50/+DTtn8JB+fcgfQcljqz27MQWeStuox971Iu8jz
	 mMLTx7XbhtGZDRPoXgv8Ae2JBSRzNJG4v2BzXivKaP5DgVxis52IayLpJettbwBWeRTHf
	 /pWVxeeKhCAqq9cnBiV+RJkc+vD9kkXJ3rEuu3mQKs30wd1l8Yjns5MITEBKCx99l4V/5
	 nar7WWj7xPGxnlggxVDCRntxFP5pJO9twNOqFK2EZRz43ZfAfK8WR2rCE0CdbcxyTvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I4A5ohAu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28AD2606A693;
	Tue, 22 Dec 2026 21:10:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I4A5ohAu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797973828;
	b=XW/TdzeRUwBp2tPWp9unQ2ppJ39pEk8kbRLOZGhRTSK3EPlvSQ+7PA+coKeipXCEPSLa
	 pZnbzrbYG5kceL8IsJ/6+7CXO6LRT8LVHtK4UEfhL71n+ooxYv4xLTR5dVvA9I75FO96k
	 UtGx1w8k6QFkcfdjewNJ4dZhCs4oC8JgALyRp9s371Qvmki21E6AKQhUqvp5aBneUDH7w
	 CzIsblgBI0893HpzZhsa8ub+PCWF7K9UNXGNbfr29R5j4h0y27Hwm0aJgi73Psp5t+7QX
	 F6RFjt5kVp6mLPOU9uCaF6Di0CHduHNJ0Kq4BACovFhW0enB5VrS3CIdV3yjrGcPGLA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797973828;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FTLLLHDhM/0tBI/j1VEUD7X3mRVVIJG04agDK/hwvMw=;
	b=KPHF+CZoZQjC8zGVYsJHfO9v70e4bJZNvVvhy7/HM15IAt33wrS0AM5FreTBl5bhMOrV
	 N/V/kHc6ZKR/zUVGGxabUeZ0x6X0bzS6mrnFKfnym+6Za7im9apC1nuk7UC9fYMU/CJdv
	 e0S+M2qI+PoKELn56IJYv4s6a1OkLtW76kIeOv6l/0MUwJ08bK0FawUpwjuBSaKX88CM5
	 ZSgUzqG2tUiyjbj7Ovxtockg0rUWhItr4xZpRt6m1oGXWT5qODmB82UFciX7AKhCxLuHI
	 7DX2pInvYSUr7896cs9wTECeKPTg4gTg8+Cp650eEh7cIEyslWIWATMtS6shpdSOi8Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7D5D01F00AEE;
	Tue, 22 Dec 2026 21:10:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973827;
	bh=FTLLLHDhM/0tBI/j1VEUD7X3mRVVIJG04agDK/hwvMw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=I4A5ohAucUiPAHy1k7ZhF4Gx3jCs2O/44K4PLPhzcvZWaIdY8TefW/S1tn5MY1Z8R
	 W5dy/EVUkpUVmyZNXCDGaPsXOIhf7Kfw1D2hL3ZuQ9eiTm4CL4f7Bjbo6TMzs75H5H
	 xNKxA7H6/h76tLtjxhdfXT2VykJx9M6bZ8OfEIJci/FK7JqKqa/4MsRnGgobGYDN0h
	 MblTXXoHk7+g63OXvQ3ca7mdISPIYJ9xnh7jeI3WgwvN6p9gKGcsWoFvvh9VLlYtJl
	 qHT/iPbMcjTGh4AgF1tqEWOVErgwnhSLlop1bp0Opva+Jj2GQ0qyQ3IUMiPQHngdYn
	 DTBbQfemlOPaA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E046156B25;
	Tue, 22 Dec 2026 21:10:24 +0000 (UTC)
From: Muzaffer Kadir via B4 Relay <devnull+muzafferkadir.mainlining.org@kernel.org>
Date: Wed, 23 Dec 2026 00:08:02 +0300
Subject: [PATCH v2 07/10] media: qcom: camss: Make VBIF settings
 SoC-specific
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
Message-Id: <20261223-msm8952-camss-support-v2-7-840b98d8183a@mainlining.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797973819; l=3350;
 i=muzafferkadir@mainlining.org; s=20260816; h=from:subject:message-id;
 bh=kJfrR7WS0oN9OJSqXvJoZKt+q3ZtURxQUOHzp97ECjs=;
 b=76uKs9Zb6ynOzHLG2N7EmGCVoGWCXcDd8HFIJ5RQZ7goEz3lOsF+1uZFOW/3xZjb2HdSP5uCD
 531+v3iKbCpC3Qrzsv0yTQAl6L25eqmuNGf0HcbWMMnS4pLRSev9j8p
X-Developer-Key: i=muzafferkadir@mainlining.org; a=ed25519;
 pk=4zkv4suQ3cYcO4Z7CrV8JSSjEGLBGepUtvQCFjgnYIU=
X-Endpoint-Received: by B4 Relay for muzafferkadir@mainlining.org/20260816
 with auth_id=954
X-Original-From: Muzaffer Kadir <muzafferkadir@mainlining.org>
Reply-To: muzafferkadir@mainlining.org
Content-Transfer-Encoding: 7bit

From: Muzaffer Kadir <muzafferkadir@mainlining.org>

VBIF settings differ between MSM8939 and MSM8952.

Move the VBIF register settings into the SoC-specific VFE
resources so that each SoC can provide its own configuration.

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
index 72355d94d952..ea746dfca506 100644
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


