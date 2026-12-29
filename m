Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798523017;
	b=TmFQVNhvV6QPnsLjCu81Ym578hKBkqiA9JsIfA+oq1rLSSl88hmBh0vLCCsYaCJ6PmG7
	 76d5Z+UfzWjsIbFCfKDiMzF1ADT5IA+s3cx6m4hgOgGOtKEnXO0VUIVat2ikeZg6Fpjoi
	 ETJlxIvC1Sr0v3C0iep45b9rlo2erDHia0rAIThN1iBkq37DNL8zsFaGWqoBy19ZE+cEY
	 h3+dfWOGnJ28ue2/pLHJeSRtAPFHrOC5jctbsqFMHryz412KsDdNS9rxhnDGQ8rlN0p59
	 qIRgOeH/00x70+AxzYOAxUl+Mum5BniFd7s9w/58b8MkOSQx2hJJ6HZl5P9YD9qUe6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798523017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=s8Y5RYbBej8QNE34SY1iy4buPmkS5F2ZurwjFUlD9Q4=;
	b=WjtJIm5Ci+6JE3IC3dYPQ3Kg1as9hPtNdMRHJ9Z5Mk/ryIFur+1qq0jamY/FIV/I58Gg
	 IdxotZbUqQG7Hd2o8Tz299TL8ICEt6Op/Td3XbxV+ZDb8SEKPDh4AGCrjhrK6YU8OzQwH
	 kaTHijgx2Lmh4v80xuvrU4Vvw/Kuhv9k3naW5Kk81kk0xgHWHuC+3tN/8hSMDlqF4Zmfe
	 mz5uYcgW+vINc9Wuw7WgsJNb70z2H01buBNbCwpPxxXpA3kDETdd4XX2sSMeVoesEXtnS
	 HA6E2UMCdtEBBNHINT2fBV/Cq1Km86l/MCfZcSWVSBUHkNVrOD1AXB9JLz6m7j7rfuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v8IDBm5s;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99427606A31F
	for <linux-i2c@vger.kernel.org>; Tue, 29 Dec 2026 05:43:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99427606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v8IDBm5s
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-386bd881d39so9357962eec.1
        for <linux-i2c@vger.kernel.org>; Mon, 28 Dec 2026 21:43:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798523016; x=1799127816; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=s8Y5RYbBej8QNE34SY1iy4buPmkS5F2ZurwjFUlD9Q4=;
        b=v8IDBm5sldN4HK0AHZ8Nuh8fBCFldIscmH8POB0Kk0Mv91xyZHcW+G7+JWfemCm3vB
         DIj7LoLxPeRVDoOqEcg4ZVPgmQvErUP4jlgfKGe1A9T5UNcXNsu8zEnZWe4ASnyRgPWi
         SYAWebRRddq2LlMQIcIqWQp+wUlzPtDZ2rd3SYdthtx5qToPINShywTzQj7bcaMRU7pE
         SOvmTEOehioS8FHdXq/ikdjsyCg+achj0shBmwta/AtGrHGp27X9LL24xNGVInxjmFZg
         N4Lk33bCFYgZRdhSLDj69WZrEI/7rfYDjJp9145yznPvCKB7xBPNxLaSmnB4iN/c7vPg
         yenQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798523016; x=1799127816;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=s8Y5RYbBej8QNE34SY1iy4buPmkS5F2ZurwjFUlD9Q4=;
        b=Rog2JMDCxqF43V+Ey1EPWAku+a0xds6dYRh9nOhnR23GFH4BXb7Rmnm8V9Z8OPYX6V
         iT5Bd5CYTRjFNYBFV5XSjAVBMRFgN5o1LJv86vbeaumRNIH7LD2saQ+5Yk/qI0ihjckc
         TaL0RTJ16LGphw1wjxf9LRVadLIT/7CgdKO5MTD6/5LvJG61pRLd9xYqTlg8kp1q1Dz0
         HK08AtblezjzbAeHwet8P4dFSBBRgRT8wYmdLmMtChs8X6P2uDFHv0IiJGhUbEbkCXM7
         11HPKVjyHoN/7qV2PgeflNfeaUdcFAhuIAOovFWZN957RsyToVRnVs1GRYDX09yPhSRF
         +PYA==
X-Forwarded-Encrypted: i=1; AL+hErF4U0rLqLatPi1q6XuLFEZhfV0MRRQpsQlqyqEwoIH2+JrvOPbPf7Qn+NND117rnoNcnnDMx4F2LSU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFo9pyTbrCJRrUDS8+z/QOpOuB+Ql1i/KbGp5DmYUDRyA2klJ2H
	oiTkEoSTw5Vfu/jl0j+6NQR9V5zg7Fb++C83QzNbb4UFZa6RmGzD37/a
X-Gm-Gg: AZFdTZfcX3REHRWw1tMIzVhX7n4FOuiIjs7Af0JOZ/qYHI5umNRRqrkaMcO+1ayDp5U
	QDAYDld55XJI/zXLBUUxslffR6aI0fjpvvHCN8rivk9seJEutrvPIcnFIjsUku+cPOjGTfvbABs
	MC6P4tDkeLUdht6Vp2ykLTCvyjNS9lSRlZe50BUZUOq8HzLsdXPdy3Cpsee69+DeDf1jrPCqkXz
	a4aghZXg1y0AzU9GQcQjP/UHnN0V7c8cYuUN4nq/RyeKCOuC9on0WRbFbD9Dt+N39Fhq2bij/Ms
	YkCzP+dKmKMrEsbgHtv1Z7K0L2lZ93Cud7TB6XFluWhqH/dxxnwiE+4BkDr8uQgBncSGiSdvYNH
	UFhgPm1A8QyNeZ4nfRsqCDpr/Tmyag7/Ii824UtZAngS6bT76IVaQaY6jap4+BCriepkHYYussL
	3Rzwwz0UN+7DndIVVvpin5kqVo9fhM0tsYObrfy/wNe8LU9RHiG/fs6FVKZYr4AndKr21/k+Yi+
	Sb9rdIz565Y61lVjwntEjtb+Sod2QXoVgH9o/+RqIftS4n5ETUWt4EsjagoX9zxXuVUyY3/aBIH
	OabS1sn6lRajgGUQjLb/S8sJ2aCSseGxXPrpOiTppsLw/9Kmm/hpVXMhaWnzppGTm2hzZDItRxh
	Hzyoi7BeysGo0iO8=
X-Received: by 2002:a05:7301:1695:b0:36c:a321:9fbc with SMTP id 5a478bee46e88-38b181e7623mr34897563eec.1.1798523015558;
        Mon, 28 Dec 2026 21:43:35 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:6960:a960:f197:a848])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm77842799c88.4.2026.12.28.21.43.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 21:43:35 -0800 (PST)
Date: Mon, 28 Dec 2026 21:43:34 -0800
Message-ID: <6c8d375d0d3ccad9a6c689935863fd2d@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: nick.hirras@gmail.com
Cc: linux-input@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	jikos@kernel.org,
	bentiss@kernel.org,
	westeri@kernel.org,
	andi.shyti@kernel.org,
	wenst@chromium.org
Subject: Re: [BUG] ACPI Chromebooks: probing an absent touchscreen powers off the fitted one (shared GPIOs), i2c_hid_acpi fails with -121
In-Reply-To: <179843212657.591534.2875498004648797609@gmail.com>
References: <179843212657.591534.2875498004648797609@gmail.com>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Nick,

On Sun, Dec 27, 2026 at 10:28:46PM -0600, nick.hirras@gmail.com wrote:
> On a Lenovo Flex 5i Chromebook (Google Taeko, brya, stock firmware) the
> touchscreen does not work after boot. The firmware lists two alternative
> touchscreens, and only one of them is fitted. Both ACPI nodes drive the
> same enable and reset GPIOs from their power resources. When the driver
> for the absent one gives up, the fitted one loses its power in the
> middle of its own probe. That probe fails and is never tried again.
...
> Earlier discussion
> ------------------
>
> In 2021 the ChromeOS patch that honors "linux,probed" was posted here
> [3]. Dmitry objected that the I2C core cannot power up and reset a
> device properly, and that without the patch there would only be devices
> in sysfs with no hardware behind them, which cause no problems [4].
>
> With shared GPIOs, probing such a device does cause a problem: it takes
> the power from the one that is fitted. The ChromeOS tree still carries
> the patch. It was reverted there and then restored in late 2024 [5].
>
> Questions
> ---------
>
> Which way would you like to see this solved? I can think of these, and I
> do not know the code well enough to choose:
>
> - an ACPI counterpart to the OF component prober
>   (drivers/i2c/i2c-core-of-prober.c), which seems to address the same
>   second-source problem on device tree machines,
> - not probing "linux,probed" nodes on the same adapter in parallel, and
>   trying the ones that failed again if none of the others was bound,
> - honoring "linux,probed" as ChromeOS does, given the firmware that has
>   already shipped.
>
> Probing one after the other would not be enough by itself. If the fitted
> device is bound first, the absent one still cuts its power afterwards.

Thanks for the detailed report.

Coreboot did eventually switch from "probed" to runtime "detect", where
firmware probes the bus itself and omits absent devices from the SSDT.
Unfortunately, Taeko's shipped 14505.704.0 firmware predates the brya
backport of that change, and older branches like volteer never received
it, so there are still plenty of machines in the wild with this broken
ACPI setup.

I still do not want to support "linux,probed" generically. Besides
encouraging new boards to rely on it instead of fixing firmware, it is
fragile. i2c_new_scanned_device() only works here because
PowerResource._STA unconditionally returns 1, which causes
acpi_device_init_power() to run _ON early at boot. Once _STA reports
actual device state, scanning fails because the device is still powered
off.

An ACPI counterpart to drivers/i2c/i2c-core-of-prober.c would not help
with already-shipped tables because there is no clean way to tell which
devices are mutually exclusive or share GPIOs; _STA returns 0x0f for all
of them and the pins are hidden inside separate AML power resources.
Serializing probes does not work either. As you noted, if the fitted
device binds first, the absent one still cuts its power afterward. If
the absent one runs first, its _OFF cuts power while ACPI still
considers the fitted device to be in D0, so it never re-runs _ON.

We have historically worked around firmware bugs on shipped hardware, so
I think a closed DMI quirk is probably the lesser of evils here. We can
honor "linux,probed" via i2c_new_scanned_device() only for affected
legacy Chromebook families matching DMI_BIOS_VENDOR "coreboot" and
DMI_PRODUCT_FAMILY values like "Google_Brya", "Google_Volteer", and
"Google_Dedede". We should log a FW_BUG notice and keep the list closed
to newer platforms. Once firmware moves to "detect", "linux,probed"
disappears from the SSDT anyway, so the quirk becomes a no-op on fixed
firmware.

Mika, Andi, what do you think about scoping "linux,probed" behind a DMI
quirk in drivers/acpi/x86/utils.c, something like below?

Thanks.

-- 
Dmitry

diff --git a/drivers/acpi/x86/utils.c b/drivers/acpi/x86/utils.c
--- a/drivers/acpi/x86/utils.c
+++ b/drivers/acpi/x86/utils.c
@@ -631,6 +631,47 @@ bool acpi_quirk_skip_acpi_ac_and_battery(void)
 }
 EXPORT_SYMBOL_GPL(acpi_quirk_skip_acpi_ac_and_battery);
 
+/*
+ * Legacy Chromebooks whose coreboot firmware does not detect I2C devices
+ * at boot list all second-source devices in the SSDT with a "linux,probed"
+ * property and shared GPIO power resources. Keep this list closed: newer
+ * boards must detect devices in firmware and only expose present ones.
+ */
+static const struct dmi_system_id acpi_quirk_i2c_probe_dmi_ids[] = {
+	{
+		.matches = {
+			DMI_MATCH(DMI_BIOS_VENDOR, "coreboot"),
+			DMI_MATCH(DMI_PRODUCT_FAMILY, "Google_Brya"),
+		},
+	},
+	{
+		.matches = {
+			DMI_MATCH(DMI_BIOS_VENDOR, "coreboot"),
+			DMI_MATCH(DMI_PRODUCT_FAMILY, "Google_Volteer"),
+		},
+	},
+	{
+		.matches = {
+			DMI_MATCH(DMI_BIOS_VENDOR, "coreboot"),
+			DMI_MATCH(DMI_PRODUCT_FAMILY, "Google_Dedede"),
+		},
+	},
+	{}
+};
+
+bool acpi_quirk_i2c_client_needs_probe(const struct acpi_device *adev)
+{
+	if (acpi_dev_get_property(adev, "linux,probed", ACPI_TYPE_ANY, NULL))
+		return false;
+
+	if (!dmi_check_system(acpi_quirk_i2c_probe_dmi_ids))
+		return false;
+
+	pr_warn_once(FW_BUG "using legacy \"linux,probed\" I2C probing quirk\n");
+	return true;
+}
+EXPORT_SYMBOL_GPL(acpi_quirk_i2c_client_needs_probe);
+
 /* This section provides a workaround for a specific x86 system
  * which requires disabling of mwait to work correctly.
  */
diff --git a/drivers/i2c/i2c-core-acpi.c b/drivers/i2c/i2c-core-acpi.c
--- a/drivers/i2c/i2c-core-acpi.c
+++ b/drivers/i2c/i2c-core-acpi.c
@@ -278,6 +278,8 @@ static void i2c_acpi_register_device(struct i2c_adapter *adapter,
 				     struct acpi_device *adev,
 				     struct i2c_board_info *info)
 {
+	struct i2c_client *client;
+
 	/*
 	 * Skip registration on boards where the ACPI tables are
 	 * known to contain bogus I2C devices.
@@ -288,7 +290,15 @@ static void i2c_acpi_register_device(struct i2c_adapter *adapter,
 	adev->power.flags.ignore_parent = true;
 	acpi_device_set_enumerated(adev);
 
-	if (IS_ERR(i2c_new_client_device(adapter, info)))
+	if (acpi_quirk_i2c_client_needs_probe(adev)) {
+		const unsigned short addrs[] = { info->addr, I2C_CLIENT_END };
+
+		client = i2c_new_scanned_device(adapter, info, addrs, NULL);
+	} else {
+		client = i2c_new_client_device(adapter, info);
+	}
+
+	if (IS_ERR(client))
 		adev->power.flags.ignore_parent = false;
 }
 
diff --git a/include/acpi/acpi_bus.h b/include/acpi/acpi_bus.h
--- a/include/acpi/acpi_bus.h
+++ b/include/acpi/acpi_bus.h
@@ -721,6 +721,7 @@ int acpi_disable_wakeup_device_power(struct acpi_device *dev);
 bool acpi_device_override_status(struct acpi_device *adev, unsigned long long *status);
 bool acpi_quirk_skip_acpi_ac_and_battery(void);
 int acpi_quirk_skip_serdev_enumeration(struct device *controller_parent, bool *skip);
+bool acpi_quirk_i2c_client_needs_probe(const struct acpi_device *adev);
 #else
 static inline bool acpi_device_override_status(struct acpi_device *adev,
 					       unsigned long long *status)
@@ -737,6 +738,11 @@ acpi_quirk_skip_serdev_enumeration(struct device *controller_parent, bool *skip)
 	*skip = false;
 	return 0;
 }
+static inline bool
+acpi_quirk_i2c_client_needs_probe(const struct acpi_device *adev)
+{
+	return false;
+}
 #endif
 
 #if IS_ENABLED(CONFIG_X86_ANDROID_TABLETS)
