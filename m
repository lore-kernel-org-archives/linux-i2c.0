Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366456;
	b=0Bizs8YHtgtPRnATNnrtkRqroadc00IuwdFqjMKJd6o4b1daEjB/ARwyqVyxDZT914eL
	 5FPJzx2TdH/itJ8sIHjgnitaMYc693+hKOBwGBvwB8oTj//WeyvA81oLygyVDU8jLu9az
	 73qgumL1VUvwUPPWqTw7iJk+pQLZo07siEG4Sr6yg+q60nDMMdWQC+hnQ8vFjWdg+NM9T
	 KdrxNvjVM7bXdegQVaQ5cbjKLsHg85VH0h7UqfEkyPNWerWGLJe+NFxkvRBB0jUof5xsq
	 qXnBm9E/DfoA1LkCF4MoL/l61fpRqbYb7Z+9PwyMjGxslJxeQg/KSobUDDOvawosF4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3nR7wisWLzYmS+jwl01BC1+1iceOm47NFwTZkLUrVsk=;
	b=Z9zJP2rG3dJrqV05liNZmO7fJeyqXMT3CkGzgyuQ9jjY5oU+hnMuo2FXx/wlSU0wz+xQ
	 iAxlbWvOTlXIkq5Q3YICzlnYXfJ/fYdPLe910wRVg5PcQzZ2HvAWBBX/CtjfN9Jqs0GII
	 H5U17fONBqOyQLAaegQq9o7rEIJP555Dwo/TsyN5vfnjN4QDk6Mj8fLqp4adkysdkVEuz
	 nCv5hpzsvetSCgs9SRI8pvmry7Fe490IZUU5QbHUNVnOVX7epa/TNlvofHVdqYiRstsq/
	 MIOjxMIZYwkI5SRv9WdTEoDOpC063PTVRtBaTRe6vy6LReOu2SAN2c+1ElhwYJma+8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nd9uH2ce;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE5C9606A32D
	for <linux-i2c@vger.kernel.org>; Tue, 15 Dec 2026 20:27:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE5C9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nd9uH2ce
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-3869f03af6aso1464887eec.1
        for <linux-i2c@vger.kernel.org>; Tue, 15 Dec 2026 12:27:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797366455; x=1797971255; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3nR7wisWLzYmS+jwl01BC1+1iceOm47NFwTZkLUrVsk=;
        b=Nd9uH2ceqLCWU1JwpmXGza2zYP23qKv7UMawsK4q6oVcyF9Tod4oT1n6IrZ49R54lU
         TBQPgGm/AMXgWsX9tD9YcOiNaQfXko6FsCrsKMPor9EP92Zm2KZ/3YZmIDYGt+uUtByJ
         gfp59SkavtddAVgMdPCAy6/3VLPfvO+Cvi42P6ECuqOkDbtGoG5LXfqDTU3KP5MuD+p8
         zBEBrauaIToGwi0392+fNbpKVhiFodcwkh2Uo8LDchZ/w3m00tL/nIiPMCf3Blper2Tz
         EDiwpAbd1myf9WvO9l1BBWQP9D5VULew0QKJTeo2VEPRk8zO4j/CxRbjhbYHXrsQp51v
         gxJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797366455; x=1797971255;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3nR7wisWLzYmS+jwl01BC1+1iceOm47NFwTZkLUrVsk=;
        b=wbJ6wvzHUFbs0YvwpVdjJL3mkQjBIsikgPfKPtrZoSBIHJ3W/btFmTYG3Hi13VNiz5
         srjJzQnp/wrjoDZFVVOHTnJccqfipqQNs3DismW8AMErnZO2cci57/pnNSUdbqfbtOJJ
         1MqtKikST30rxPxjjPEuSd6U7E5Y+MllnrrjBI+Sj6a8rHexqeEfClS52eNw9YJOJM98
         OViHQvdXgkj4SkweSJTxTmNkhpF6i++AlsGDpduTZEBwF5OW6aI6tezh1K3B16SDgkkF
         /XVkMBWWEjNWIi+dUrS6U6YnfHjuPmGlNMjgCa/xKYcSS2MAN4zKzoXw+wajO4OEoEti
         Ut3g==
X-Forwarded-Encrypted: i=1; AL+hErF0VT6wEWPjYQgShnYm16GTGIP2JVqyMZKVY3nHad1Zl2GjpSPcbpFmIadQvxJIwG0J0arjTSeQPIc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEz5dRjG2kIk14XKvOy9WiIf6QZl57jdantKOX2e7pzPn8PmkzW
	7aDFAtMjmbgeJ/cwUvxXA21s0gepyxAap5d0i0+E+JU9aZdNiGKClnsa
X-Gm-Gg: AZFdTZeqH5VepgIyLCRdA1tSEReczLdx4QYNN4o8CRn5hgM4QdAWjoC8Zv51zf1YLL4
	+wVm0cJvdq2EHHoL1MrGl10H0BYks50hMJMoulr9Dmum8sfoK+6t3s6739pUwUqbtHxg6+JEh8p
	a1IIZ3Qr8BEBm70aeMSk/L2OSJmXCK3elULXP56evBBLGlQ4kMBvUuTiibS5xzVFPloeQ06TJD+
	8oixJL1lqrUT45NotNwe8HSnSHpE93xCpvlbMpCm2+qCqz52oiCmLxk7F+NgmUvV3oUv4jNxRkm
	58ug3dX5YY5ma3f1u0v9KVc3L6kSpMiAjISXGmek/v478vEIGgtSzgvo+RUDGrQo9mTGaSf9R9Y
	XXrO7j7VA6Ms50JV+KLAHCmH6jIedE6/2skFudYzfZPbW/Cg8XsRokuSkidGSds9ns+lVagOlkC
	b5FKrAIuZEutqow2GFeOe22fvgTq801nscGtMXodc+enkiaLtVU/B9t235NgFZYbnvwjJAn/OUC
	Fdl9HcVAwQA37ao9Y1i19o1Cof6jiE2/OxgXq2wqMXtAZ6p4TVGc6YTVea4v9i9GoNS/jgZ6ItG
	XnfXZooi3q7Mhsr9HgXV1YaMLAPiZsT8tVTZ8yQq+YcZ/sJ57Jp94TRQ1w==
X-Received: by 2002:a05:7300:220f:b0:386:9ff1:7f7d with SMTP id 5a478bee46e88-38a53f8d351mr891430eec.4.1797366454661;
        Tue, 15 Dec 2026 12:27:34 -0800 (PST)
Received: from cachybull ([2806:267:6409:13ca:7981:528e:5d0d:27ba])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ffe03sm7395183eec.13.2026.12.15.12.27.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:27:34 -0800 (PST)
From: Cesar Cibrian <cesarcibrian.ai@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Johan Hovold <johan@kernel.org>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Daniel Scally <djrscally@gmail.com>,
	mfd@lists.linux.dev,
	driver-core@lists.linux.dev,
	linux-i2c@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] mfd: core: Remove software node after unregistering platform device
Date: Tue, 15 Dec 2026 12:27:13 -0800
Message-ID: <20261215202713.162354-1-cesarcibrian.ai@gmail.com>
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

Fixes: 42e59982917a ("mfd: core: Add support for software nodes")
Signed-off-by: Cesar Cibrian <cesarcibrian.ai@gmail.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Note on dependency and merge path:
This change strictly depends on "driver core: swnode: only release
owned secondary software nodes" from Dmitry Torokhov's series [1];
without it, reordering leaves a shared ACPI primary node with a
dangling fn->secondary (use-after-free on rebind). Danilo offered to
take this patch through the driver-core tree on top of Dmitry's series
if Lee is fine with providing an Acked-by [2].

Changes in v3:
- Moved the dependency note out of the commit message to below '---'
  as requested by Andy and Lee.
- Collected Reviewed-by tags from Andy Shevchenko and Bartosz
  Golaszewski.

Changes in v2:
- Rebased on top of Dmitry Torokhov's series "driver core: swnode: fix
  release with shared primary fwnode" [1], which tracks secondary
  software node ownership via DEV_FLAG_SWNODE_ADDED and handles
  detaching shared primary fwnodes automatically in set_primary_fwnode().
- Dropped the shared_fwnode / set_secondary_fwnode(dev->parent, NULL)
  workaround from v1, which leaked cell->swnode on non-ACPI shared
  primary fwnodes.
- Documented why the reorder is safe with DEV_FLAG_SWNODE_ADDED in the
  commit message and added an inline comment in mfd_remove_devices_fn().
- Tested on Lenovo IdeaPad Slim 5 16IRL8 (Intel LPSS / i2c-designware,
  ELAN06FA:00 touchpad: 10 intel-lpss + 3 i2c_designware unbind/bind
  cycles) and KUnit (platform-device-swnode, property-entry,
  software-node-links).

v2: https://lore.kernel.org/r/20261206005755.27703-1-cesarcibrian.ai@gmail.com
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

