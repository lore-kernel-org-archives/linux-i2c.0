Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941957;
	b=N/stiuyDgO394akctfmSfrfw/xtStp4hHgPmRfT3WQpMfh11nbS2R1TepZtUoYUoA2/l
	 ZUqxOJdVzmb5u82Z5wIDZhSf8Pw3thDgKmlGQXvM213mbx9qrfRgBCe33NODz1bGPxf6x
	 Ty1F+NXfKHgXRYgIXEi5lLo19yXj+7CCP4MhSGShCt31L8iUI/TcODzsrn6iXlQFhDJQg
	 RPSIxa/Qh7b7Qn6f/+G0lKmp6y+p/mP+ptW7sb7ySXD9jD1wkMd2JMK0KfrSLs76C6Bs9
	 q+Az80/QFA5gKrtNKfQK1SAytYQvBEqjsOGjg9DSz1O0gmHKDd0Y/WaSdncUTyexwIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941957;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=nNxplXUZDiCgD9RA6Zai7Pvxg0GMk9dBp5hT7FvQpSg=;
	b=BZPixNJq3zcMTy+XsYWJD5V6uO0pj9RAJVhjCx/c5sZlsG1+qz4yxTVS52GXbaqisUlM
	 KdsfjG7dL3C0gWBJUIl1lVvwvaDDb9lzumVkVxfXeInd0BjkvdDinK147We51aauu8aa/
	 8+xEdPWB92i9UGu8+EgKQB4KPTZgTApfXMj9ZHgpaUsvtnFsLo3Tgji9SbbE+9M0FzevI
	 sI9bOCeAoE7HVbLhy7smETSoqJMFt10owScxBNVIC2//MjVZ+fBF2K1xAD8dpHgcBJhua
	 KmsGlttMFOaJdqrnDHW/h9D5e3UniOVbcte3rEVpxB1GFmdwAX4Y2UHlDnB8paFl6ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W0r8QJhh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCC05606A685
	for <linux-i2c@vger.kernel.org>; Thu, 10 Dec 2026 22:32:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W0r8QJhh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E3091F00936;
	Thu, 10 Dec 2026 22:32:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796941957;
	bh=nNxplXUZDiCgD9RA6Zai7Pvxg0GMk9dBp5hT7FvQpSg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=W0r8QJhhgs4wN+3eThSX3Cgh+Xcg4tpCjpDXPhykY8bhBbmn9g+8KKLmGlrTPx3m9
	 92Iiz6I+vVbv/oxeecsgeMYYmSJTRG/fTbp64GVVtKjkDYUFtQe4kepE2cl1D0wzqT
	 jsYq/anZAFdzSplDQ6jHc+rxs5dc/34qSgW62w341WLnQfzZhD5Qju8EU+n+pGYPpI
	 HHXbPbLLigF5aMfVX0KgA+84LVwB5IuHp4SIqUFBbu5Ss+jtqQnNRWxzAycnELH6BK
	 siTjBWApncltDjongXSc2l2BrRQM5jdLmt2myHxQvqoK5M7Oha+MUx3hyE63EqxyEi
	 1sCz9bi6O3pWQ==
From: Mark Brown <broonie@kernel.org>
Date: Thu, 10 Dec 2026 20:23:11 +0000
Subject: [PATCH 3/3] i2c: dwc-adv: Support the controller on Arm AGI CPUs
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
Message-Id: <20261210-i2c-agi-v1-3-619a45558b36@kernel.org>
References: <20261210-i2c-agi-v1-0-619a45558b36@kernel.org>
In-Reply-To: <20261210-i2c-agi-v1-0-619a45558b36@kernel.org>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Aniket Limaye <a-limaye@ti.com>, s-jain1@ti.com, 
 Breno Leitao <leitao@debian.org>, Joyeta Modak <Joyeta.Modak@arm.com>, 
 linux-i2c@vger.kernel.org, Mark Brown <broonie@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2255; i=broonie@kernel.org;
 h=from:subject:message-id; bh=J34m/IqXEkn2Zdc/qpm2HIZL4+OntzCcC10WJJpISZs=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKlNWr+drwvX3b67SuJY3yJnzy56x/3CfMJdE3O6jkv3
 JASuKaqo5SFQYyLQVZMkSUui/tlfcnrNXwHF7bBzGFlAhnCwMUpABO50MPI8PDV4x27Y/WffHJL
 mXZd0WXv81+9mzubts62PPjsxuQPbkKMDPPPLqqpePyT/4l9hTEH02TPyb3Wt94/8H36zE12yUS
 jw2wA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

Arm AGI CPUs include this I2C controller, enumerated via ACPI. Add an ACPI
match table and driver data to allow the device to be instantiated on these
systems.

Signed-off-by: Mark Brown <broonie@kernel.org>
---
 drivers/i2c/busses/Kconfig       |  2 +-
 drivers/i2c/busses/i2c-dwc-adv.c | 13 +++++++++++++
 2 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/Kconfig b/drivers/i2c/busses/Kconfig
index ea91221638e8..5524d6730957 100644
--- a/drivers/i2c/busses/Kconfig
+++ b/drivers/i2c/busses/Kconfig
@@ -651,7 +651,7 @@ config I2C_DIGICOLOR
 
 config I2C_DWC_ADV
 	tristate "Synopsys Advanced I2C (DWC_i2c) driver"
-	depends on ARCH_K3 || COMPILE_TEST
+	depends on ARCH_K3 || ACPI || COMPILE_TEST
 	help
 	  If you say yes to this option, support will be included for the
 	  Synopsys Advanced I2C controller (DWC_i2c) driver. Only controller
diff --git a/drivers/i2c/busses/i2c-dwc-adv.c b/drivers/i2c/busses/i2c-dwc-adv.c
index 657c695bc575..baeffeeba517 100644
--- a/drivers/i2c/busses/i2c-dwc-adv.c
+++ b/drivers/i2c/busses/i2c-dwc-adv.c
@@ -267,6 +267,12 @@ struct dwc_adv_i2c_match_data {
 	unsigned int clk_khz;
 };
 
+static const struct dwc_adv_i2c_match_data arm_agi_i2c_match_data = {
+	.tx_fifo_depth = 256,
+	.rx_fifo_depth = 256,
+	.clk_khz       = 250000,
+};
+
 static const struct dwc_adv_i2c_match_data tda54_i2c_match_data = {
 	.tx_fifo_depth = 32,
 	.rx_fifo_depth = 32,
@@ -1378,6 +1384,12 @@ static int dwc_adv_i2c_probe(struct platform_device *pdev)
 	return devm_i2c_add_adapter(device, &dev->adap);
 }
 
+static const struct acpi_device_id dwc_adv_i2c_acpi_match[] = {
+	{ "ARMH6990", .driver_data = (kernel_ulong_t)&arm_agi_i2c_match_data },
+	{ },
+};
+MODULE_DEVICE_TABLE(acpi, dwc_adv_i2c_acpi_match);
+
 static const struct of_device_id dwc_adv_i2c_of_match[] = {
 	{ .compatible = "ti,tda54-i2c", .data = &tda54_i2c_match_data },
 	{ }
@@ -1388,6 +1400,7 @@ static struct platform_driver dwc_adv_i2c_driver = {
 	.probe = dwc_adv_i2c_probe,
 	.driver = {
 		.name = "i2c-dwc-adv",
+		.acpi_match_table = dwc_adv_i2c_acpi_match,
 		.of_match_table = dwc_adv_i2c_of_match,
 		.pm = pm_ptr(&dwc_adv_i2c_pm_ops),
 	},

-- 
2.47.3

