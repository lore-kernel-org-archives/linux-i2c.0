Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796518698;
	b=BypzvLWMtN6N8EbHrlrlUAjtFi+iLe5NnchVOwie1mU6P9zj+EdwIqsEzmuDGrM+NpHd
	 AG8gff8lPn/IfsDe3JLCdG2Z8Ub7fthR/nMFQq41YOxjeNhQDD3WC0Nvdn3EgutR95Ldq
	 4OY8TZOsZpSo/wEcOVJvSmId4+Q9UPutLCnqkkEgpAZ8gbvWtHTEHJTYy1X5+DWhM7nnM
	 N4lMvAEIUptdpIQ1J8R7+RN0nCPmIiYdFzNZa+yvFatbwAU1Q3JyhtxNmbBKwkGnWyQ+n
	 I7MhOdatXG17J0CcnFEGPmxPCRlP1L0uqytiCq+vy1Ap4PoUEfxKNhATJQVM8ANZLMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796518698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nKAFCVUj25vr4LNM91fNEUof4E8h3KDKn1/TWnlJV3g=;
	b=fxSVsJzr/FzfmIGJz7X/IEp4IGtM9qgRyzPM7tgFe4XZUBn5GZdBqMNBaT8rfZ0j907Q
	 dDu/VxdiW3j8KikOtesdeTMJStyPWand70kZ/bn9TIFgYolyMVcRDyHDy4A7/+1ivjRot
	 fu5t+ZUYLPV/dyqyCwela/DrkM0fNrJB47RYX/anHko3oilfeaiPw07X4AZuEbyBlV4WO
	 YlfFUb9oYU8n7cjmb7uLcWW/gjuvLYfG331Oks6CD3BDC19I2tpB288yzWY7zGCCSowfB
	 rscI0J+cR5Ld+VbAujeukI0xI3AQZjST2HKD+t0jin/3czC1+p96TgxTDEceWW/pspg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jqDChZeC;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7190E606A32F
	for <linux-i2c@vger.kernel.org>; Sun,  6 Dec 2026 00:58:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7190E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jqDChZeC
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so2504005c88.0
        for <linux-i2c@vger.kernel.org>; Sat, 05 Dec 2026 16:58:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796518697; x=1797123497; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nKAFCVUj25vr4LNM91fNEUof4E8h3KDKn1/TWnlJV3g=;
        b=jqDChZeCuzmxXv+if/m4uZgzjiFa/tMo/5KzsMWfVEVFg77q3AjnEa2B9DO3SUp08r
         QHrdlLgwdO+7TKNu6MeHYJNokzGCqL/CJk1MmIj0I/3rsdJeYy/ouA0D43DObhBHQBCb
         fRue4bssowxY9JWm3soxnaQ51g/AUDWjZO15xiFEJB8vBBZw7MB4lGzlRbT2792WyKCX
         uxOYCgYXy1FwR2WD0DpAHfwah6HMkqnp5VYY5hrtzOnvPZOlfXWGR0Md4SNHm2Yol+RO
         LPCGunRn5mDIPIms3m+SpDOvevynaEzCjSLSN8ZwZBtUaheg/j7nUKGCawQAIDLXkzoP
         2Niw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796518697; x=1797123497;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nKAFCVUj25vr4LNM91fNEUof4E8h3KDKn1/TWnlJV3g=;
        b=xI5oTTTyNoTm5M7liI7S4onCMe456SmFAYmkRA7MvO8goHjDNzEgBr3AygAOo5y79X
         mUaOg4LhCch8Yl4e74gVHY7yeIc7Jp6qGELYtzMkX83GKpHIFNzW8tdKcJfTrwB+EmoW
         tbZTLvn6Y8ExA0llazPBQlYXF1NY2O50SHlbXTYrSaPGH+5WwWZtvILrnqwKl8unUPgC
         x7j9pN8PyoE1AJsqFJQcc1zyVuf63vhi+2dSTeHGK5VLnCCONEchuzE2+3UHmpc22vFR
         Hla3eXwNfufeteroBfLP9oF9u/HfVCM8blI1m9QMMBHcRF94Nh9jMCBO/+AbgmcGmdpl
         tebw==
X-Forwarded-Encrypted: i=1; AL+hErGsInUI5hCvr0eqKlrMRzMizEilyoIvXN90zL4DTq7oijEGASjG51VkKw6PzttpDhbqO6lOLOKqU/s=@vger.kernel.org
X-Gm-Message-State: APuU4Z95+48PCIlYkhN3MWCqrGop8mw3B28ykLnPAYCStCziIyUN3kFb
	tp2kpyFeHmfcLB9QBFqtR/sJW8HPxiK94+zSO9zSFDFLGuQ5bO9xg1+D
X-Gm-Gg: AZFdTZcSDxVYl7s+q+jNCStkiohcWec64R0/6PHteT9oMC8EhWnL1ey0+04LUF42JZg
	rHaLT7gxVv7Ntr+yIJ8r4sIy0k9DG0bZdPk3Fd6UM1ynv4TUDIUioJk+U11mNfb0Aq/JuEoKPtC
	SQiIRFJEsjkd6LBtgQDf73+K38DajHWn5Hz60zfLyXzSPalFcGiNz2ffIFethqL35dXNh43zIbu
	mCDhuCEon9nj2CYtAcoVu2D7fwcA8qdbh+ha7j7v+OdOJOilqsxIDPPwSE4O6L/4mAmmJgLwoO3
	QGBotOF9h9A3eno1EUvk0ybgNDfYThDHqcoWBivKNmVx0nz8LupX5yTsmLb4TKJeGGUYEURWVbN
	cXRXM+Cyqm6q2FjNY68w1i3Zaw1ZmOokZP6RZcjeOdKNVZNHSeu7KHDMYmd/+Eg8FzDJj2CsNcz
	pglO3USZQpYjC3jHYjEDnt/XCSkk92OLVOP2PfixAbLcKH/1M/6pNdNHjCbV42Ot696hLLm++Ft
	XBTVeGtYshZDcElBaajZ446djMDmeh0Av5EZSe2WLX5z3+xFJCgvmWAJ1XKYaoLLw7QYeusBjhV
	gZzdLzhdv8UPiJYRpdhN
X-Received: by 2002:a05:7022:5f0a:b0:1b5:330f:6209 with SMTP id a92af1059eb24-1b5d70e0ffdmr5394301c88.20.1796518697475;
        Sat, 05 Dec 2026 16:58:17 -0800 (PST)
Received: from cachybull ([2a09:bac5:49f8:372d::57f:56])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d646ce0fsm19367296c88.12.2026.12.05.16.58.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 16:58:16 -0800 (PST)
From: Cesar Cibrian <cesarcibrian.ai@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Johan Hovold <johan@kernel.org>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Daniel Scally <djrscally@gmail.com>,
	mfd@lists.linux.dev,
	driver-core@lists.linux.dev,
	linux-i2c@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] mfd: core: Remove software node after unregistering platform device
Date: Sat,  5 Dec 2026 16:57:55 -0800
Message-ID: <20261206005755.27703-1-cesarcibrian.ai@gmail.com>
X-Mailer: git-send-email 2.56.1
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

mfd_add_device() attaches cell->swnode before calling
platform_device_add(), but mfd_remove_devices_fn() calls
device_remove_software_node() before platform_device_unregister().

If the child driver propagates dev_fwnode() to a sub-device (for
example, i2c-designware sharing its fwnode with the i2c_adapter
device on Intel LPSS), removing the software node first clears
fwnode->secondary while the sub-device is still registered. When
platform_device_unregister() subsequently tears down the child,
software_node_notify_remove() sees dev_to_swnode() == NULL on the
sub-device and skips cleanup, leaking a swnode reference and
leaving a stale sysfs symlink that triggers a warning on rebind:

sysfs: cannot create duplicate filename '/kernel/software_nodes/node0/i2c-0'

Move device_remove_software_node() after platform_device_unregister()
so the secondary software node link stays intact until the child
driver and any sub-devices have been torn down, while still detaching
cell->swnode synchronously before mfd_remove_devices() returns rather
than deferring to platform_device_release().

With DEV_FLAG_SWNODE_ADDED, set_primary_fwnode(dev, NULL) called from
acpi_unbind_one() moves the secondary node attached by this device
onto dev->fwnode and clears the shared fn->secondary, so the
subsequent device_remove_software_node() drops the reference taken in
mfd_add_device(). Without ACPI, dev->fwnode is not detached on unbind,
so device_remove_software_node() clears the secondary node directly.

This change strictly depends on "driver core: swnode: only release
owned secondary software nodes"; without it, reordering leaves a
shared ACPI primary node with a dangling fn->secondary
(use-after-free on rebind).

Fixes: 42e59982917a ("mfd: core: Add support for software nodes")
Signed-off-by: Cesar Cibrian <cesarcibrian.ai@gmail.com>
---
Danilo offered to take this patch through the driver-core tree on top
of Dmitry's series if Lee is fine with providing an Acked-by [2].

Changes in v2:
- Rebased on top of Dmitry Torokhov's series "driver core: swnode: fix
  release with shared primary fwnode" [1], which tracks secondary
  software node ownership via DEV_FLAG_SWNODE_ADDED and handles
  detaching shared primary fwnodes automatically in set_primary_fwnode().
- Dropped the shared_fwnode / set_secondary_fwnode(dev->parent, NULL)
  workaround from v1, which leaked cell->swnode on non-ACPI shared
  primary fwnodes.
- Documented why the reorder is safe with DEV_FLAG_SWNODE_ADDED and
  its hard dependency on Dmitry's patch 1/3 in the commit message, and
  added an inline comment in mfd_remove_devices_fn().
- Tested on Lenovo IdeaPad Slim 5 16IRL8 (Intel LPSS / i2c-designware,
  ELAN06FA:00 touchpad: 10 intel-lpss + 3 i2c_designware unbind/bind
  cycles) and KUnit (platform-device-swnode, property-entry,
  software-node-links).

v1: https://lore.kernel.org/r/20261204181605.22364-1-cesarcibrian.ai@gmail.com
[1] https://lore.kernel.org/r/20261202-swnode-shared-primary-fix-v1-0-7ff23caaa1ed@gmail.com
[2] https://lore.kernel.org/r/DND6CYGDKSSC.1ZXTPX17DK3GF@kernel.org

 drivers/mfd/mfd-core.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/mfd/mfd-core.c b/drivers/mfd/mfd-core.c
index 16ad4fd26..c425efce7 100644
--- a/drivers/mfd/mfd-core.c
+++ b/drivers/mfd/mfd-core.c
@@ -368,9 +368,6 @@ static int mfd_remove_devices_fn(struct device *dev, void *data)
 	if (level && cell->level > *level)
 		return 0;
 
-	if (cell->swnode)
-		device_remove_software_node(&pdev->dev);
-
 	scoped_guard(mutex, &mfd_of_node_mutex) {
 		list_for_each_entry_safe(of_entry, tmp, &mfd_of_node_list, list)
 			if (of_entry->dev == &pdev->dev) {
@@ -383,6 +380,14 @@ static int mfd_remove_devices_fn(struct device *dev, void *data)
 					       cell->num_parent_supplies);
 
 	platform_device_unregister(pdev);
+
+	/*
+	 * Sub-devices may share our fwnode; drop the software node only after
+	 * they are gone (device_for_each_child_reverse() holds a ref on dev).
+	 */
+	if (cell->swnode)
+		device_remove_software_node(&pdev->dev);
+
 	return 0;
 }
 

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
prerequisite-patch-id: ed0efd312ca226c19c3c6916586712f824a1b169
prerequisite-patch-id: 81bc64d09d9fff08f990ad2644078b100f3ee30d
prerequisite-patch-id: 411121a99a0e343557184b4b20615ca0b5ceab02
-- 
2.56.1

