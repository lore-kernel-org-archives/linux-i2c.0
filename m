Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941954;
	b=VQzYRrB2xlepObwo3dpMVdUNq6wmO8ZhCQONJG9UEbxbw+Ft0B6tvDq+nPNMem11VMwL
	 QsWM1RalZeacFdUbbKp95wZWeCZjOuwqgmT1uqvHNjkTKi6L6ZmHMW9p4g14YVKoVuO0r
	 0hy5kCJh5zkshplROAv+KgzR20YhkZB4W2tdihzgpXy8yF50eAPM2f7RJsJy3DZSLfm/b
	 rDPUELJsbn47mp532E81hhYRGasDN2WyADny2430e9Kue2br3oYHsXaameUoopd691Nnu
	 yo10NsIPFRmlKPdMuq0KPD7uhtihRZ5zBZ57qiVYLukRJcXBoxnqj3PpH3IN0wJNtkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941954;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=zBRruJmctvDz/c7NNZoJ9I2qf42hF6K2Cl1pQMyc1Bw=;
	b=txOZLJNnvabnxnrJmxxm9tt+hYBXn7KNU1v+BEgKpPgqYy3mGlWr8hkDtYKENVnp1HX4
	 hAcmGnzxFvB6A+0GVmzLwyDdU8dYy8jYxM2ieDN7jxTQ+E3zKooA3bJy3/89kJ2LmpqmP
	 UztjQ5BKYsK61WiLqbkxQ/RP8JZuvUIVyN31w+dJGqIUNZSRmXkMA7WUcQKyB+GvFpusg
	 IiMvemqtku6w/QpKSGn3IEZRRS1en6UtTkn1lQ0oWKreTqNSAofhQTkm5u7tFqrk3rPFw
	 nUdT+wq5pviKHj4tedrpcFGanPsCN3wtixyes0mDF2UP823Mga3gmq/ai9xHSTDDz/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xz23Mtj8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9C13606A329
	for <linux-i2c@vger.kernel.org>; Thu, 10 Dec 2026 22:32:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xz23Mtj8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 713701F00A04;
	Thu, 10 Dec 2026 22:32:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796941953;
	bh=zBRruJmctvDz/c7NNZoJ9I2qf42hF6K2Cl1pQMyc1Bw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Xz23Mtj8eJfYGyuLIU7JaZs8Bs0yvxHBFqsGsO0lVQ0LS13dpzPvRo7EAdg+fcSeL
	 ayyCBOIeHg6rN3UlHbqM2OmF+hWtvPod9zIwZLlIsIxbAD6ikbElWHlYlJ5kdWVwQq
	 4CV6RiHBLzahfQotjdpPC51IYXiBs7tcvOjyTQSWjcviFPpUG3lyGYDhFLhPboaJu0
	 evI3N27hrPicxF3AtoZEcM23qV0NxX8tJ5ekX2z95CrPJo5ncOnX9ThCg35EUAhzDB
	 b7J2zqjluYFQTRHBZUa6jXXaBoMVcdIagIk/l+5nZ2WWUz+eeYsdv6bveYStxJEiHz
	 k95ga2C3uV5vA==
From: Mark Brown <broonie@kernel.org>
Date: Thu, 10 Dec 2026 20:23:09 +0000
Subject: [PATCH 1/3] i2c: dwc-adv: Allow clock rate to be specified in
 match data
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
Message-Id: <20261210-i2c-agi-v1-1-619a45558b36@kernel.org>
References: <20261210-i2c-agi-v1-0-619a45558b36@kernel.org>
In-Reply-To: <20261210-i2c-agi-v1-0-619a45558b36@kernel.org>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Aniket Limaye <a-limaye@ti.com>, s-jain1@ti.com, 
 Breno Leitao <leitao@debian.org>, Joyeta Modak <Joyeta.Modak@arm.com>, 
 linux-i2c@vger.kernel.org, Mark Brown <broonie@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3474; i=broonie@kernel.org;
 h=from:subject:message-id; bh=Xg+7If2ENb1j9oozWD+VYqxfcfNMCXCDz+CY9whergM=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKlNWo8rjrWrr0Ttl9gXfOV3+vi+njUJ+VwfPwcde2cm
 FRj6V/vjlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAExkUxQjw4GZV7d8cKgOttz1
 Yvf51Gy1anZVo93Mp7SmXnm661ntnB0M/9SXKN6I3Pln/v097Or7tCrWt9msvDqT68/5vPPf4zL
 /vmMFAA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

ACPI platforms do not as a rule use the clock API to control clocks so we
cannot use the clock API to find the main clock rate for the device.
Instead follow the practice of other drivers and allow the rate to be
specified as part of the match data.

Handle the case where a system for some reason specifies a specific clock
rate in the match data on a platform that has a controllable clock by
attempting to configure the clock to a specified rate, assuming that there
is a good reason for them to do so. Since the clocking of the device is
quite flexible don't make a failure to configure the requested rate a
fatal error, we may still be able to do useful work.

Signed-off-by: Mark Brown <broonie@kernel.org>
---
 drivers/i2c/busses/i2c-dwc-adv.c | 32 +++++++++++++++++++++++++++-----
 1 file changed, 27 insertions(+), 5 deletions(-)

diff --git a/drivers/i2c/busses/i2c-dwc-adv.c b/drivers/i2c/busses/i2c-dwc-adv.c
index 990026e09bdc..a86ff0a511c1 100644
--- a/drivers/i2c/busses/i2c-dwc-adv.c
+++ b/drivers/i2c/busses/i2c-dwc-adv.c
@@ -234,6 +234,7 @@ struct dwc_adv_i2c_dev {
 	struct i2c_timings timings;
 	bool hs_loading_400pf;
 	u32 sda_hold_time;
+	unsigned int clk_khz;
 
 	u32 ctrlr_cfg;
 	u32 ss_hcnt;
@@ -263,6 +264,7 @@ struct dwc_adv_i2c_dev {
 struct dwc_adv_i2c_match_data {
 	u32 tx_fifo_depth;
 	u32 rx_fifo_depth;
+	unsigned int clk_khz;
 };
 
 static const struct dwc_adv_i2c_match_data tda54_i2c_match_data = {
@@ -397,7 +399,7 @@ static u32 dwc_adv_i2c_scl_lcnt(u32 ic_clk, u32 tlow, u32 tf, int offset)
 static void dwc_adv_i2c_set_timings(struct dwc_adv_i2c_dev *dev)
 {
 	struct i2c_timings *t = &dev->timings;
-	u32 ic_clk = clk_get_rate(dev->clk) / 1000;
+	u32 ic_clk = dev->clk_khz;
 	u32 sda_falling_time = t->sda_fall_ns ?: 300;
 	u32 scl_falling_time = t->scl_fall_ns ?: 300;
 	u32 t_high, t_low;
@@ -1275,11 +1277,11 @@ static int dwc_adv_i2c_probe(struct platform_device *pdev)
 
 	dwc_adv_i2c_configure_controller(dev);
 
-	dev->pclk = devm_clk_get_enabled(device, "pclk");
+	dev->pclk = devm_clk_get_optional_enabled(device, "pclk");
 	if (IS_ERR(dev->pclk))
 		return dev_err_probe(device, PTR_ERR(dev->pclk), "failed to get pclk\n");
 
-	dev->clk = devm_clk_get_enabled(device, "ref");
+	dev->clk = devm_clk_get_optional_enabled(device, "ref");
 	if (IS_ERR(dev->clk))
 		return dev_err_probe(device, PTR_ERR(dev->clk), "failed to get ref clock\n");
 
@@ -1287,10 +1289,30 @@ static int dwc_adv_i2c_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
-	if (dev->timings.sda_hold_ns)
+	/*
+	 * If we have a clock rate from match data and a controllable
+	 * clock assume there's a reason for that and try to set the
+	 * rate.
+	 */
+	if (dev->clk && match_data->clk_khz) {
+		ret = clk_set_rate(dev->clk, match_data->clk_khz * 1000);
+		if (ret != 0)
+			dev_warn(device, "Failed to set clock to %ukHz: %d\n",
+				 match_data->clk_khz, ret);
+	}
+
+	if (dev->clk)
+		dev->clk_khz = clk_get_rate(dev->clk) / 1000;
+	else
+		dev->clk_khz = match_data->clk_khz;
+	if (!dev->clk_khz)
+		return dev_err_probe(device, -EINVAL, "unknown reference clock rate\n");
+
+	if (dev->timings.sda_hold_ns) {
 		dev->sda_hold_time =
-			DIV_S64_ROUND_CLOSEST((s64)clk_get_rate(dev->clk) / 1000 *
+			DIV_S64_ROUND_CLOSEST((s64)dev->clk_khz *
 					      dev->timings.sda_hold_ns, MICRO);
+	}
 
 	dwc_adv_i2c_set_timings(dev);
 

-- 
2.47.3

