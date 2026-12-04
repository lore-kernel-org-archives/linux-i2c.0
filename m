Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796408183;
	b=qajn34Q8xuLoRKZbCrWvA0EC8IVpuftEifi/INKPUCBF/9avP6sAByX7ey2AFjhoC0Xr
	 Sh/Tigg37vDxAFyQje59DnfruNI3pzq11poYgMZU+MkGSC4feRdLHIk6Z1gldd0G1qUqp
	 h/8xJxgoRudLdrZ/KkPrnkAoyKZ1PIFhfoH0rWP7apRHWGwBSbH2SHyEarL8Z/6i8GOzV
	 UIeMhtp5w8GjCO0z6jOMdhW9kXPGvn/i6kTvTRVbr7DruMh+ChR5TpVpiCW6PmFBegj72
	 KxR83IewyOPVGv4hrVwlFc0WAK328mZANDoOF1Cot2uwRYxhu0yOq0TKlVRjfvjFDzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408183;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/tqXNfbS8+MXVLUjbif4CANmeQQWtq7A93+0nMdVJ4E=;
	b=Z3QMa8Ex1JxYfVhCMbYLVjUB05a1cPbFb2eo+pRjOrEjpFGXwfh/SNVhp7AByuRx4d2V
	 kAUcXAKk/y7xG4jnEjcuzu9ScHZjcpiU+kX66PGdZXlMJ/qRB7e+8PVtxA4Tq4YuCft/H
	 rqrXrvBqvzZNI5w31J6h22PZop/Ol2QF4TpKC2+K6cUq0JN8jmjQZVPcBeIbDiVBnDC4b
	 QzJPuP1pEjxI9V4Gax8jOtL9GQ0NBLNVN6rjTc/JG0WKlkaxNuJ+vPZolXG3HgOdjnVWz
	 YxiXm0U68SoGqQSDPyqmyvoUZjuwniXn9ewYiDe/nGTlxp7Z4qZYkFx15Kx5H3fIGmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dDjgjexv;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA7C5606A682
	for <linux-i2c@vger.kernel.org>; Fri,  4 Dec 2026 18:16:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA7C5606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dDjgjexv
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386bd881d39so2226499eec.1
        for <linux-i2c@vger.kernel.org>; Fri, 04 Dec 2026 10:16:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796408182; x=1797012982; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/tqXNfbS8+MXVLUjbif4CANmeQQWtq7A93+0nMdVJ4E=;
        b=dDjgjexvMkI96nExmqgpfKCdNY+ciPr2Og7O1h7wbbuUH+jIrvR5t0ASM81Ni1NFoh
         PHkrFKticP8DIy47hL/YoRv7NFIciZjxhD2qFxmmLWe73hU9O57oXnsYb3vynxZqfqIR
         GVhhMT4aJJQ09OTLE9YHoM5Y04Ab156dWHlHTfMUpGiqbLMGCY+bqhdFSxLe8PPAkVXj
         gVGodoY9i7QktImjhJJ7/zd/ucJBAuKx58Pj1RofH/H4dc2mHnwUj4q3NoUe4EUb+mTm
         XPrxsxIXgOuH4m8QkMsE4SgbwupvRRfZ2st8WQynYrNQ8Wm1es2LrR3VULruKeeypYFn
         5rmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796408182; x=1797012982;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/tqXNfbS8+MXVLUjbif4CANmeQQWtq7A93+0nMdVJ4E=;
        b=Z95uTZrWl0imJKO1MT0AR+viP+HdLTTA3JjG4IofxesunHdx+YyfK7s1gE+H+g6cyK
         tf9xALKgZCFSKRtkuybZrvmjoWNm3WkCnlYpSajLa18dY7/lC/W/3AwbcOTclrFXiUdd
         QsNnGBuZPqxT+ClAiIpdtFoePtlJxnkDXyUVoffHGV7AERSnGMUTrHXsosS7Uzki3RX+
         1rN4YNDNPOu5FX0PibHKymrmZLpvWb+mn2AZ1negp2iSMZXy58wKK/tpgqkiK9KVMHEP
         pwKaWZqIG6L9qYwfX9iCWfkxLd6FkrYrK68IauOVWEQBZRCWeR+ZT9S++/H6K/Ra38Wn
         jT3A==
X-Forwarded-Encrypted: i=1; AL+hErGqAqymXq12tHZIyusAWW1dgvyoLhJJ82ZnmF8MSlX1VtIpUTa7omhnh3YRuNgUHmKNtXfR2evsQiY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFx3Pyqs40VMy8oZGEQz6NSHy7+sIdyumwCZEFMIyL/wOzwDBla
	2iDHJarQ4DJq5eUlDjd7VQ8DAtCPq/YwNLhXChfY/repA6t/t5xyeP7A
X-Gm-Gg: AZFdTZenEw5CXPE1U+9MDgk4rbdMgjAUJ8buhXXqxn837HJLkypYGQS0VKw7PNz6vl1
	PvMgUQWPKawOYSk+Z75iPZkGz6qorjsJvgOZKYA0ppm7m6xUJIUeKoiF8Dff/B/3CqoNTQvsknE
	+ycj9ccQ1hKtScYDGsu2dH66KnM0JVqtEvsDGq3OrRL+6KdcyM++Yw5jJV8+ABz6fj5Eq/uRcaG
	76MneUOttB7TAF9mJhm5iCk2KuOHOk0hudiidTwxTa3ZduAyO6CBM++kzCwPNi9Xudof3JxA1MZ
	vjFWK7OjRlx88WdyYoZgIK+cXjfehvqWEWC+ZzqNo8cgKBYy7RQKb5U4ujCUZkoWMyRzX8jzsnP
	V557amb0l5XbetPFHK/YO/uyXv6VCSwDy34pB8BmpQ7v0vRKZsuOdkY9nthHmsdfIf4gRJ8ZDbX
	0cEB2FhHeJ68iNprXvLLOTWghW+76gZtOD/OSDCiH/VwP20M2tSfXlv/dmwomxtzoulCtXHXPC9
	Gqvxm4GsU65RQl33Q8qW3zDBrQklVdQvEVz5XqEJEsBve9Xygx/JVNyNGzX4ULuKzotQpUcObJX
	BmH567BbjLeYLgpZR5jp
X-Received: by 2002:a05:693c:65ca:b0:36c:b138:651e with SMTP id 5a478bee46e88-3875212d2a9mr2559864eec.22.1796408182021;
        Fri, 04 Dec 2026 10:16:22 -0800 (PST)
Received: from cachybull ([2a09:bac5:49fa:2da5::48c:65])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c6a6sm10150311eec.5.2026.12.04.10.16.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:16:21 -0800 (PST)
From: Cesar Cibrian <cesarcibrian.ai@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: mfd@lists.linux.dev,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	linux-i2c@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Cesar Cibrian <cesarcibrian.ai@gmail.com>
Subject: [PATCH] mfd: core: Remove software node after unregistering platform device
Date: Fri,  4 Dec 2026 10:16:05 -0800
Message-ID: <20261204181605.22364-1-cesarcibrian.ai@gmail.com>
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
(device_for_each_child_reverse() holds a reference on dev throughout
mfd_remove_devices_fn()). Because acpi_unbind_one() calls
set_primary_fwnode(dev, NULL), which skips clearing fn->secondary
when fn == dev->parent->fwnode, also clear the parent's secondary
fwnode when the child shared its parent's fwnode so rebinding does
not fail with -EBUSY.

Fixes: 42e59982917a ("mfd: core: Add support for software nodes")
Signed-off-by: Cesar Cibrian <cesarcibrian.ai@gmail.com>
---
 drivers/mfd/mfd-core.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/drivers/mfd/mfd-core.c b/drivers/mfd/mfd-core.c
index 16ad4fd26..aa479c2ea 100644
--- a/drivers/mfd/mfd-core.c
+++ b/drivers/mfd/mfd-core.c
@@ -358,6 +358,7 @@ static int mfd_remove_devices_fn(struct device *dev, void *data)
 	const struct mfd_cell *cell;
 	struct mfd_of_node_entry *of_entry, *tmp;
 	int *level = data;
+	bool shared_fwnode;
 
 	if (dev->type != &mfd_dev_type)
 		return 0;
@@ -368,9 +369,6 @@ static int mfd_remove_devices_fn(struct device *dev, void *data)
 	if (level && cell->level > *level)
 		return 0;
 
-	if (cell->swnode)
-		device_remove_software_node(&pdev->dev);
-
 	scoped_guard(mutex, &mfd_of_node_mutex) {
 		list_for_each_entry_safe(of_entry, tmp, &mfd_of_node_list, list)
 			if (of_entry->dev == &pdev->dev) {
@@ -382,7 +380,17 @@ static int mfd_remove_devices_fn(struct device *dev, void *data)
 	regulator_bulk_unregister_supply_alias(dev, cell->parent_supplies,
 					       cell->num_parent_supplies);
 
+	shared_fwnode = dev->parent && dev_fwnode(dev) &&
+			dev_fwnode(dev) == dev_fwnode(dev->parent);
+
 	platform_device_unregister(pdev);
+
+	if (cell->swnode) {
+		if (shared_fwnode)
+			set_secondary_fwnode(dev->parent, NULL);
+		device_remove_software_node(&pdev->dev);
+	}
+
 	return 0;
 }
 
-- 
2.56.1

