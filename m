Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941955;
	b=lPtvaxTWoECL9TW5AV6ogmKx1axbRoYc1l+APcM5pIEl8o9f9IT3BbMHmG43t/6tAj7s
	 JqjPfJQz7QT6efb8WoaPFmxiWannvhD8ADeshSrE0i96LQfLAIdPPgoxfyaIYZh+1V/4j
	 R0lpoBKAJQTA1KBSGQvEdTgTzwrdTpdTozH0PR8WaBzSeUk/nOmM5z60GKFYFYmcz/Tz3
	 kvNf3yskCFXXqOlsGM4+mCpk/r8rVJLuHMTO/jBjDQ/+aZ4ctjCl8qsvRmynGQp36CNkg
	 6kUw3agQxNqNF1XuFMDcxe35+KAWjAfeHO3IJ+mSYZAX2jRR6u9H0OAM2eT4d48x3VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941955;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=v9vSz/xRBWdS1u9a3pvH3E38exxTWQmEytR+nyqjRYE=;
	b=hUoHXDzyi2E4/QikkwDu1A6AKYbKEKmhL48qUT5jOK2zVQvx/XgMTP/O2dpUmwFCvGNF
	 OhxCtN9zFzDNW7nWlHy0IEQbMmGoi/B9jHH20wAc6Vjn45dTldPuT1wrnhTmuaxOZ8j1F
	 UgXprJnkktmXYeXdc4tT70McG+AVY3X9CF2ExucmhpVASozUl/iei+mRGcmVy5XNFaGPr
	 Mi631P/diXA7DOBUtIpYyKg3W1BSxmCXBs96B3ROWXbbCc0VPpUxFhylkLsEdYl9O5Ql+
	 OCmki/SVec1cSuevd/vIzDnL1kU505QuZT6aGcpck5s7KCrxpGxEh+8udf7aKu+lbEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rq+EdjEq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C08CC606A31D
	for <linux-i2c@vger.kernel.org>; Thu, 10 Dec 2026 22:32:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rq+EdjEq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47D221F00936;
	Thu, 10 Dec 2026 22:32:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796941955;
	bh=v9vSz/xRBWdS1u9a3pvH3E38exxTWQmEytR+nyqjRYE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Rq+EdjEqy2L9vBMax6pIr+AbsUMtZzdxKBzk301be+wf+lIR/26uoF7BLDETjhUFf
	 um96MdynpFgFPsXCaI+MOyavhTUoHzkm84jPI+pCZBQWTdvdEufA2NWGb8S54irOcm
	 HsXuWF0CRNVWL6oVb/X0OQ0+/uwkwW0lbdQXHFyJBNn1Z4RFX/k2k8dq9VDSEn83zy
	 V0kmMnhpTItPX+hMuozh5ianiTDLlK/eMzUpGbhYrub4eQroWO4GOQEDL0jDyyFcCb
	 hm2tvz8PH6lE2EnRs5hhOkqzt45frr7Y/mG8ES3GtzrYnHIe79gXmb2uBviSewBIOz
	 fZy5ahL1dhrYg==
From: Mark Brown <broonie@kernel.org>
Date: Thu, 10 Dec 2026 20:23:10 +0000
Subject: [PATCH 2/3] i2c: dwc-adv: Read ACPI bus speed limits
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
Message-Id: <20261210-i2c-agi-v1-2-619a45558b36@kernel.org>
References: <20261210-i2c-agi-v1-0-619a45558b36@kernel.org>
In-Reply-To: <20261210-i2c-agi-v1-0-619a45558b36@kernel.org>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Aniket Limaye <a-limaye@ti.com>, s-jain1@ti.com, 
 Breno Leitao <leitao@debian.org>, Joyeta Modak <Joyeta.Modak@arm.com>, 
 linux-i2c@vger.kernel.org, Mark Brown <broonie@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2739; i=broonie@kernel.org;
 h=from:subject:message-id; bh=uHGO2fTyGnkQxl1KuEEkVZ6TLmEoZotIgrGkvz6PSgI=;
 b=kA0DAAoWL+9zsLPQOIkByyZiAGsbKHygZWzfXOWtWWXW6QzgO95V0AgTltW/ZiQfUGGWlyYaE
 oh1BAAWCgAdFiEEXmoL6X9066wOwaGGL+9zsLPQOIkFAmsbKHwACgkQL+9zsLPQOIlk1gEA7sb9
 hdhzbx9HOlGJlKThD+xMwtI5ZIUVk61QgNxd+5oBAO0AUoVkZIHQa84Pgkvhn4lvpny2x376Ukw
 iuAOV9vIE
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

ACPI systems describe their maximum bus speed in I2cSerialBus resources,
the core provides i2c_acpi_find_bus_speed() which parses this.  Update
the driver's clock discovery to follow a similar flow to the driver for
older DesignWare IPs - if ACPI is present with other firmware
description take the minimum of the two, if only one is present use that
and otherwise default to 400kHz.

Signed-off-by: Mark Brown <broonie@kernel.org>
---
 drivers/i2c/busses/i2c-dwc-adv.c | 52 ++++++++++++++++++++++++++++------------
 1 file changed, 37 insertions(+), 15 deletions(-)

diff --git a/drivers/i2c/busses/i2c-dwc-adv.c b/drivers/i2c/busses/i2c-dwc-adv.c
index a86ff0a511c1..657c695bc575 100644
--- a/drivers/i2c/busses/i2c-dwc-adv.c
+++ b/drivers/i2c/busses/i2c-dwc-adv.c
@@ -1152,24 +1152,46 @@ static void dwc_adv_i2c_configure_controller(struct dwc_adv_i2c_dev *dev)
 	}
 }
 
-static int dwc_adv_i2c_parse_fw(struct dwc_adv_i2c_dev *dev)
+static u32 dwc_adv_i2c_round_bus_speed(u32 speed)
 {
-	struct device *device = dev->dev;
+	static const u32 speeds[] = {
+		I2C_MAX_HIGH_SPEED_MODE_FREQ,
+		I2C_MAX_FAST_MODE_PLUS_FREQ,
+		I2C_MAX_FAST_MODE_FREQ,
+		I2C_MAX_STANDARD_MODE_FREQ,
+	};
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(speeds); i++)
+		if (speeds[i] <= speed)
+			return speeds[i];
 
-	i2c_parse_fw_timings(device, &dev->timings, false);
-	if (!dev->timings.bus_freq_hz)
-		dev->timings.bus_freq_hz = I2C_MAX_FAST_MODE_FREQ;
+	return 0;
+}
 
-	switch (dev->timings.bus_freq_hz) {
-	case I2C_MAX_STANDARD_MODE_FREQ:
-	case I2C_MAX_FAST_MODE_FREQ:
-	case I2C_MAX_FAST_MODE_PLUS_FREQ:
-	case I2C_MAX_HIGH_SPEED_MODE_FREQ:
-		break;
-	default:
-		return dev_err_probe(device, -EINVAL, "invalid clock-frequency %u\n",
-				     dev->timings.bus_freq_hz);
-	}
+static int dwc_adv_i2c_parse_fw(struct dwc_adv_i2c_dev *dev)
+{
+	struct i2c_timings *t = &dev->timings;
+	struct device *device = dev->dev;
+	u32 acpi_limit, acpi_speed;
+
+	i2c_parse_fw_timings(device, t, false);
+	if (dwc_adv_i2c_round_bus_speed(t->bus_freq_hz) != t->bus_freq_hz)
+		return dev_err_probe(device, -EINVAL,
+				     "invalid clock-frequency %u\n", t->bus_freq_hz);
+
+	acpi_limit = i2c_acpi_find_bus_speed(device);
+	acpi_speed = dwc_adv_i2c_round_bus_speed(acpi_limit);
+	if (acpi_limit && !acpi_speed)
+		return dev_err_probe(device, -EINVAL,
+				     "unsupported ACPI bus speed %u\n", acpi_limit);
+
+	if (acpi_speed && t->bus_freq_hz)
+		t->bus_freq_hz = min(t->bus_freq_hz, acpi_speed);
+	else if (acpi_speed || t->bus_freq_hz)
+		t->bus_freq_hz = max(t->bus_freq_hz, acpi_speed);
+	else
+		t->bus_freq_hz = I2C_MAX_FAST_MODE_FREQ;
 
 	return 0;
 }

-- 
2.47.3

