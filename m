Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798640181;
	b=CqBy4Sr7aiE9/rVE2aaQO4UFL1MIxZ1J/gtCRTtwb3mcFbrjmOUXalsSqwbA5CHB8GfS
	 v1adgZb0iAqQ/2RZ6swx7Rcu/fAUnZLtj6IxcKk6ZR2o20N6c4mD2udqTjB1lRJnmdN6+
	 AOW3wgytyH7K01d7x5y221Dh6Jf+HMwa55eEEZcAKPH7cNJFdlJuYZvol8azb4DUkg/Ak
	 jTqkvAPtdDQPSIIMJH+Rc7zBB4TjCUcJsq8v8AgkOLVmvKHhLO18I50BaqwP8TPV0vO37
	 fgcOs+B42jl1OfKGJ406zpJ5kZ+vyts92kTCBBIk0QH7gBde7QmuQs0DQFFD0oWKoCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MM+K6TUU8vr38gRwu6Cjyx6neCqSJ3kXg/fG9rkeecQ=;
	b=WnU1fELmlna1Nj8qOcCqe7RFO+g7AXkJyBGmhJurrMH8+Ji7oIdDfQ3xXbBumknohgzI
	 ppdE2UY1WghjwqHzVTRgvFVPHX2SloJXclSrT4Zi1uTX7iOyJYi6vw8A0r/zGjPT49iyx
	 tnBfNdJsyU3v03qP+21u84K9T5+BOTwPL+ITn6psxYej2+QEhFGSg+sRwamcqzkwqDQWj
	 z3ciInZwp716dgzUsUrZ28pGc4U5N34DtwRMu/ywYpBPr84iBDE4/Svi9XawfkMHYkRas
	 mA8PDsdljxWhKPYPdNGftfTX6VbUpWhN5UWhyLIseXqdAYOaJXXewZDfa0uGUQowPeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CyUiAygt;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A11D606A684
	for <linux-i2c@vger.kernel.org>; Wed, 30 Dec 2026 14:16:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A11D606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CyUiAygt
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-49d05d51553so51419375e9.2
        for <linux-i2c@vger.kernel.org>; Wed, 30 Dec 2026 06:16:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798640180; x=1799244980; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MM+K6TUU8vr38gRwu6Cjyx6neCqSJ3kXg/fG9rkeecQ=;
        b=CyUiAygtp1zKUk0yaVx5j/mxlVxTc9n3h1UkqeoYaADBBYXMTASztWnX6lF4aXkGI5
         LZQbwtfjBQYnWt3i0HleQg61HlYks/M1JtJ5/qyElHHHA3c81BftH9rw1D2dAH7WH/NO
         glmVTE9C+b4QPg0ApYaStvC7BNfFyiuQQnhHVCGm87uZQWyLrJEXaTZ0BZnKE3PAGQch
         BYoAzwPU9hrNXbdouR3xh6cMdGXXEE3YXJwAcaszi7YJJGkoXgKWtcXrNM5JGD7exnkZ
         5hvUhuZXHcGbWMes42p4wq4DJeKMB03MzpeJXWYfrHEeI7pdyURLiknNRwDJ8sOSZ9PR
         Mhtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798640180; x=1799244980;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MM+K6TUU8vr38gRwu6Cjyx6neCqSJ3kXg/fG9rkeecQ=;
        b=rRv5IPk2LxVKf0no1gK/aZ8tjJG0biLy792C6GUQdW2Fbiypd06vpp48HZ/lzXxdvc
         QvlfnMYkNhje6OhvQrOTQ4J0KF58ZRLSt88hZvmdts6Z84K43WpGM2Eh4zKFjTBir97U
         LwGat56afsbTPv2b/Dkhd5OrzPUSa9c8Pxo1ECHuMKty2C7O4/Bx45DABt0ujWzj4fVS
         K6rBRF7K9WHaGNL8q+1XPK5XMW0fEYRCytudKhrMh4O1llimonTBaiJbXYRP03m4p4K5
         OLVzn7bA/BQIAVX31g40Iv3qRByWEYAUE8DBC8AUvTpeDQaqDEOEYDpNFNBiFEgYV+pf
         7k1w==
X-Forwarded-Encrypted: i=1; AL+hErGPwpYb77/WokG40Sdy5k9tZ98Awc+UlFciBMq3FU8aE3hp92OfiS7g+GBisNyvielQ33lecYcvERQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3Lzg2VZI6I8OY9S5eZS84BeChGezHYzaXU871WXpdkXL6em2K
	yqAIhto+HaINanjbO6v0NsiUPocLiLhOo8v2uKKPxK9ev3SaOd7ZTeGu
X-Gm-Gg: AZFdTZcFPvXfo63WNrpqwnAMqZPsyppCzgXU/SRpBII8U91oFZWC/3MeNh8RiBIyG0o
	g9x2KJptIbFM2ppcUzMcf9DJawxOnDrfF/sL5IzY3eGO76kZGndya0K/YcMjQWlRjWCC0rtYUBf
	Ev+rZaOEYwvbnD+A+eNOF2++WBMTqi1R8aBvuz5TLLe0NXaAUHwK+lBNzsM+xsgNezmp6m8rINh
	FKDCZKTH1Z//gCO5XnkHaaDxw7fcCgOcpLqRFjEVY/AuRXRgc8OKuK7/o+Mfd0cTgNyHPx2PbCx
	hrL1EG7lbP1ZNLOlrTbJprpBMrBkEid1WP4uHYyPKyhpEWtfh7GkKisPuD0bWRYXpKjFeEf8UGb
	jtQN2oUsdZ55/A8Ny1znxwYfiKZFAFXgvWK6gy7W1c7Qw60wj4n5jILHU6WVaM1XFxM+53xZgGU
	7va6yIvjb3DfOcOk91maCw2bY1gbT3bETFavTNW/v/Pg0BsbGopdXfbpMwC/yxWC7ONYZAe1WmV
	1wr1mNhsBN8TtHBug+cAyKOjzXYXA4bvAgPg//DerRCuaJiNLel8Wk6JTOFm8BeQCklAc/cNXXT
	QYb35uv6gA/2V2f82kzD/1/9pBDkEcdveO6Yy4mOx3d/S11/Ypf3fHwQsqTOeUQC20Zj77usrTL
	Oy2n0uA==
X-Received: by 2002:a05:600c:4e0c:b0:4bd:d38b:41fb with SMTP id 5b1f17b1804b1-4bdd38b448cmr427623925e9.30.1798640179615;
        Wed, 30 Dec 2026 06:16:19 -0800 (PST)
Received: from laptop (82-67-47-146.subs.proxad.net. [82.67.47.146])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm723504325e9.1.2026.12.30.06.16.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:16:19 -0800 (PST)
From: Dorian Cruveiller <doriancruveiller@gmail.com>
To: andi.shyti@kernel.org
Cc: heikki.krogerus@linux.intel.com,
	andriy.shevchenko@linux.intel.com,
	linux-i2c@vger.kernel.org,
	Dorian Cruveiller <doriancruveiller@gmail.com>
Subject: [PATCH] i2c: designware: Use SCL counts from the AMD platform _DSM
Date: Wed, 30 Dec 2026 15:15:40 +0100
Message-ID: <20261230141540.30680-1-doriancruveiller@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On AMD platforms the firmware can describe the SCL high/low counts of
the AMDI0010 controllers with a _DSM (GUID
d93e4d1c-58bb-493c-a06a-605a717f9e2e, function 1) that returns a
buffer with the LCNT and HCNT values as two little-endian 16-bit
words. The Windows AMD I2C driver uses it; Linux ignores it and
computes its own counts.

On the Lenovo Legion Slim 7 16APH8 (82Y4, BIOS M1CN48WW) the bus
\_SB.I2CD (AMDI0010:03) carries two CS35L41 amplifiers. The _DSM
returns LCNT=229 and HCNT=106, while the driver computes LCNT=119
and HCNT=81. With the computed values, every transfer to the
amplifiers first aborts with lost arbitration and only succeeds on
the I2C core retry, which floods the log:

  i2c_designware AMDI0010:03: i2c_dw_handle_tx_abort: lost arbitration

Evaluate the _DSM for AMDI0010 devices in i2c_dw_acpi_configure() and,
when it returns non-zero counts, use them for Fast mode and Fast mode
Plus, unless FMCN/FPCN already provided values. Standard mode and High
speed mode are left unchanged.

On this machine the _DSM values give an SCL of about 400 kHz with the
150 MHz input clock, while the ACPI tables declare 1 MHz for the
amplifiers, so the bus ends up slower than what the driver used so far.
That is also how the Windows driver programs the controller.

Tested on that machine with v7.4. Number of "lost arbitration" messages
logged during boot, with the amplifiers probed but no firmware loaded
in both cases:

  without this patch: 312
  with this patch:    0

and 0 during and after audio playback, against 1520 per boot with the
distribution kernel (v7.0). No i2c-hid errors were seen on
AMDI0010:00 (ELAN06FA touchpad), whose bus also exposes the _DSM.

Signed-off-by: Dorian Cruveiller <doriancruveiller@gmail.com>
---

Notes:
    The root cause analysis and this patch were prepared with the help of
    an AI coding assistant (Claude Code, Anthropic), including inspection
    of the Windows driver to identify the _DSM. I reviewed the change and
    tested it on the hardware.

 drivers/i2c/busses/i2c-designware-common.c | 61 ++++++++++++++++++++++
 1 file changed, 61 insertions(+)

diff --git a/drivers/i2c/busses/i2c-designware-common.c b/drivers/i2c/busses/i2c-designware-common.c
index 22825f27d42a..8480fe5fdd29 100644
--- a/drivers/i2c/busses/i2c-designware-common.c
+++ b/drivers/i2c/busses/i2c-designware-common.c
@@ -31,6 +31,7 @@
 #include <linux/regmap.h>
 #include <linux/swab.h>
 #include <linux/types.h>
+#include <linux/unaligned.h>
 #include <linux/units.h>
 
 #include <linux/designware_i2c.h>
@@ -303,6 +304,63 @@ static void i2c_dw_acpi_params(struct device *device, char method[],
 	kfree(buf.pointer);
 }
 
+/*
+ * AMD platforms can provide the SCL HCNT/LCNT values to use for fast mode
+ * (plus) through a _DSM on the AMDI0010 device. Function 1 returns a 4-byte
+ * buffer: LCNT in bits [15:0], HCNT in bits [31:16]. This is what the AMD
+ * Windows I2C driver uses. Without it, Linux computes its own, more
+ * aggressive values, which can lead to "lost arbitration" on some boards.
+ */
+static const guid_t i2c_dw_amd_dsm_guid =
+	GUID_INIT(0xd93e4d1c, 0x58bb, 0x493c,
+		  0xa0, 0x6a, 0x60, 0x5a, 0x71, 0x7f, 0x9e, 0x2e);
+
+#define I2C_DW_AMD_DSM_REV		0
+#define I2C_DW_AMD_DSM_FN_SCL_CNT	1
+
+static void i2c_dw_acpi_amd_dsm(struct device *device)
+{
+	struct dw_i2c_dev *dev = dev_get_drvdata(device);
+	acpi_handle handle = ACPI_HANDLE(device);
+	union acpi_object *obj;
+	u16 hcnt, lcnt;
+
+	if (!acpi_dev_hid_match(ACPI_COMPANION(device), "AMDI0010"))
+		return;
+
+	if (!acpi_check_dsm(handle, &i2c_dw_amd_dsm_guid, I2C_DW_AMD_DSM_REV,
+			    BIT(I2C_DW_AMD_DSM_FN_SCL_CNT)))
+		return;
+
+	obj = acpi_evaluate_dsm_typed(handle, &i2c_dw_amd_dsm_guid,
+				      I2C_DW_AMD_DSM_REV,
+				      I2C_DW_AMD_DSM_FN_SCL_CNT, NULL,
+				      ACPI_TYPE_BUFFER);
+	if (!obj)
+		return;
+
+	if (obj->buffer.length >= 4) {
+		lcnt = get_unaligned_le16(obj->buffer.pointer);
+		hcnt = get_unaligned_le16(obj->buffer.pointer + 2);
+
+		if (hcnt && lcnt) {
+			/* Values from FMCN/FPCN, if any, take precedence */
+			if (!dev->fs_hcnt || !dev->fs_lcnt) {
+				dev->fs_hcnt = hcnt;
+				dev->fs_lcnt = lcnt;
+			}
+			if (!dev->fp_hcnt || !dev->fp_lcnt) {
+				dev->fp_hcnt = hcnt;
+				dev->fp_lcnt = lcnt;
+			}
+			dev_dbg(device, "using SCL HCNT:LCNT %u:%u from AMD _DSM\n",
+				hcnt, lcnt);
+		}
+	}
+
+	ACPI_FREE(obj);
+}
+
 static void i2c_dw_acpi_configure(struct device *device)
 {
 	struct dw_i2c_dev *dev = dev_get_drvdata(device);
@@ -318,6 +376,9 @@ static void i2c_dw_acpi_configure(struct device *device)
 	i2c_dw_acpi_params(device, "FPCN", &dev->fp_hcnt, &dev->fp_lcnt, &fp_ht);
 	i2c_dw_acpi_params(device, "HSCN", &dev->hs_hcnt, &dev->hs_lcnt, &hs_ht);
 
+	/* AMD: fall back to the SCL counts provided by the platform _DSM */
+	i2c_dw_acpi_amd_dsm(device);
+
 	switch (t->bus_freq_hz) {
 	case I2C_MAX_STANDARD_MODE_FREQ:
 		dev->sda_hold_time = ss_ht;

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

