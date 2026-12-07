Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796613727;
	b=jVOwTq1YxIXaWV4LrFHo+iz/wLOhRy6ipNCl+bK1ehWMla21DBebUen9BiVjtYsdzk6c
	 PhYPD4Ld4oluT3sSMpeeVIwy4ROj662b+LFretIMkG+u1ehEzRXZSsOKd0DnG8UNaCtLv
	 HNmLKeQi6vGdPDJPCuQUozKFA3bS9+fq93/4CMAaDTQgvV21L3F5dOCB3hrw0wJzZC+X+
	 UMiIzVOcKv9oNPTNsg1CA0XxWcJEZn5B1rxqwrLuMG6ZeY03iVPTfSQM1OSPmfP3lr7s0
	 mvuoU290fv2+W/Z6NCzdn/Ev7XYFGeiADMZl8tyJoAxxFE36FmPYJ8EYVOdpaWsRQQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=UlKIVRfKaCw8GBmWk1yJ8vM1b3ZMMNDWff8OTfZc6X8=;
	b=eS1XUBm6FgV5/RZCrLt9AktO7rxQ5G9XWMyXyLfdKXqDhlgel1c7c4sdoUKfr6DhVjCr
	 R+xchOgVChJ+BDTkGzGM1b0KMLL5D8doaz4Tk4AmBP5KZ7u/yjM7ZxrZ9IWED7CsTXKhN
	 9TPsv7mCUUrvhY08g1AzW6yGq7CYeUDy2fJfjne6SsPg55sxx4akAuN6bTvfxGTNpOfKP
	 G2BAAeZ12fRKKy03O+RTevt++C/tbrxCxj1ZNKdFgMrJ27dsDaJ29Hy0ELWVbi9mMeuCW
	 74PvpxSKWF/Sc0MPrRKfemr0JY8GODYCdN3e6XzdQSMRSRH1+2q1mCzo0MayPgnj3OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GAS5W2wv;
	arc=none smtp.remote-ip=74.125.229.4
Received: from mail-dy2-f4.google.com (mail-dy2-f4.google.com [74.125.229.4])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8797606A321
	for <linux-i2c@vger.kernel.org>; Mon,  7 Dec 2026 03:22:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8797606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GAS5W2wv
Received: by mail-dy2-f4.google.com with SMTP id 5a478bee46e88-387362aa672so1179174eec.0
        for <linux-i2c@vger.kernel.org>; Sun, 06 Dec 2026 19:22:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796613726; x=1797218526; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UlKIVRfKaCw8GBmWk1yJ8vM1b3ZMMNDWff8OTfZc6X8=;
        b=GAS5W2wvOh8fBobmxkzexkcb4pxwznHq9gz/ZCHEz9LJh8HCUQuAs8EZ5XodGLBK/s
         CdvZaDC39Mr5zTXbpTxxGdiG5wxg6Xo2tR729tgpi7f8stCgcRYGH5MoUWE4eBcIK2vl
         bLv+WtylUKuOZssIWQT6I08DbsVpY4dSl5yBVMuWSwXOZFNn2rJv3ngbQqw5M7rP4hAt
         o/5FIe5sLIf4kyDR6Zs8bVqxtgj0+Vo3Mqpl8qxQXuT2/JAvvOi/LlPJNxaM1R8W4fDn
         Log2Gxc2oI1er2Ai36ol8zldvQ+hJiz5hsRZPq8qSGAiNsJ0/DULu/kwvAevWJSpXwJn
         dlmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796613726; x=1797218526;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UlKIVRfKaCw8GBmWk1yJ8vM1b3ZMMNDWff8OTfZc6X8=;
        b=NfUpArcSXjYQM+JBsp9Fxw5O9dWH2OVN17dd+1uwDpz7lGrSRWLhWi9tcoAB7lQIcL
         9GGy1w5VTPkT4OwoKB2pClLL2yU7Sy5CqU8Hll3io63oA1OGP+PyW9vG0LcrN16CiLq7
         9+Zf/iAnI7PL0Rzs0FuQ/EnE2VtziXFcPBEkGOPP4zhImUgeAbmMwsNphaJnE21Gt5T8
         fhG53nfKhyUGln4Uo738J1mToP2wLENRfT4ZuF55CLLjJ5iYspY5ApqieS3mQYSgnPax
         6peFigSvFURlCb31WYlvKcrtlDBVBQxPz2hxGomN56pooFs8dSaD0krPdofe6tPBAiuk
         dy5g==
X-Gm-Message-State: AB4q+uE8VbBjGt/3+RlvsS+7a40WyabVvOS4l3silyOPqZ4JgCvCH6mc
	khu3QUDfqSa4DxwGM7LWrkiNjhMieIhVx0xBoeZe+Zo84TEP2JBJUncF85xff6WQ
X-Gm-Gg: AZFdTZdN3cLVv45e1KY77AfruppiWWjvyKjkPogU5V8HdlTkQJ9mZrdBK0nmO4sGiNv
	9Y2Qn3A26LMlAC4MqbexinhIerM5xnF7q6SOIjn0MWH8lkD8bJzsZiIuSCXDwGpG6Agm/W/HtfF
	QbKVenvSAMrjEyXMJmskcUddBuE9S4eml/wq5gQj0J2hibfAh8zbLgcH0tmHdp4FtV3Xt0+q2J6
	jjL9JqCmn7PvX52gjibRWqtfLo2DGwkj6bAWYN+hK1qaQG0dIBToIB1ZaqCK8avOpxvxrdAFObm
	XWN4rEfIHK2oRUeUEEqQKYkkGNRkdVenTCS+gTPKNMTQIaabKkIbCdBPTFGmneA2lxXVm87xDvc
	yMRal1IfhkTk6M2OdC1PG5HtftNe9npu3uN1aORYggEWtEhfKQXC1LLn58xcqdvbtljG8Xa43Im
	7ChF5AUrvHpIx3Aw2BplGez6XnGti7Fhy19Irk3t+vmUz4+kN7GSgT4nx4POpO8601BIBPu/qH7
	yzjlx0AmCwDMfDb1jlso4leQ+tH+7ial/8VTA+6sRQr7LYRjpdvH0JhvximI+8eZV3WpSXmGXyp
	anEJwgreO6Z2vkUr+djqJGezviYgTMlZXJ1Lbi6MbHgKi+YSGFn+vzXZPVPBEKglGZBppTsASRA
	8eDeVI2NVAR9tr1wJoZ3op718/iTrmY3EI7OMUotogUesrbZg+otmrD9R2YDt76JqXAglTqMi7w
	ml+IoWxUqoQNuG1JnMGKg=
X-Received: by 2002:a05:7301:705:b0:386:c6e4:5732 with SMTP id 5a478bee46e88-38751fbfe04mr9782520eec.3.1796613725838;
        Sun, 06 Dec 2026 19:22:05 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm36690959eec.27.2026.12.06.19.22.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:22:05 -0800 (PST)
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: linux-i2c@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Gregory CLEMENT <gregory.clement@bootlin.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Robert Richter <rric@kernel.org>,
	Vladimir Zapolskiy <vz@mleia.com>,
	Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	George Cherian <gcherian@marvell.com>,
	Peter Rosin <peda@lysator.liu.se>
Subject: [PATCH] i2c: replace GPLv2 license headers with SPDX-License-Identifier
Date: Sun,  6 Dec 2026 19:21:54 -0800
Message-ID: <20261207032157.15535-1-enelsonmoore@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Many files in drivers/i2c contain GPLv2 boilerplate text in their
header comments. Replace this text with SPDX-License-Identifier
comments. Also take the opportunity to fix a few formatting issues
noticed while reviewing these changes.

These changes were largely scripted.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 drivers/i2c/busses/i2c-mv64xxx.c         | 7 +++----
 drivers/i2c/busses/i2c-octeon-core.c     | 5 +----
 drivers/i2c/busses/i2c-octeon-platdrv.c  | 5 +----
 drivers/i2c/busses/i2c-pnx.c             | 6 ++----
 drivers/i2c/busses/i2c-sun6i-p2wi.c      | 7 ++-----
 drivers/i2c/busses/i2c-thunderx-pcidrv.c | 5 +----
 drivers/i2c/busses/i2c-xlp9xx.c          | 5 +----
 drivers/i2c/i2c-mux.c                    | 5 +----
 drivers/i2c/muxes/i2c-mux-pca9541.c      | 5 +----
 9 files changed, 13 insertions(+), 37 deletions(-)

diff --git a/drivers/i2c/busses/i2c-mv64xxx.c b/drivers/i2c/busses/i2c-mv64xxx.c
index 06780dc1f1a4..1e1c575db0fe 100644
--- a/drivers/i2c/busses/i2c-mv64xxx.c
+++ b/drivers/i2c/busses/i2c-mv64xxx.c
@@ -1,14 +1,13 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Driver for the i2c controller on the Marvell line of host bridges
  * (e.g, gt642[46]0, mv643[46]0, mv644[46]0, and Orion SoC family).
  *
  * Author: Mark A. Greer <mgreer@mvista.com>
  *
- * 2005 (c) MontaVista, Software, Inc.  This file is licensed under
- * the terms of the GNU General Public License version 2.  This program
- * is licensed "as is" without any warranty of any kind, whether express
- * or implied.
+ * 2005 (c) MontaVista, Software, Inc.
  */
+
 #include <linux/kernel.h>
 #include <linux/slab.h>
 #include <linux/module.h>
diff --git a/drivers/i2c/busses/i2c-octeon-core.c b/drivers/i2c/busses/i2c-octeon-core.c
index 93a49e4637ec..d18af59d6706 100644
--- a/drivers/i2c/busses/i2c-octeon-core.c
+++ b/drivers/i2c/busses/i2c-octeon-core.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * (C) Copyright 2009-2010
  * Nokia Siemens Networks, michael.lawnick.ext@nsn.com
@@ -6,10 +7,6 @@
  *
  * This file contains the shared part of the driver for the i2c adapter in
  * Cavium Networks' OCTEON processors and ThunderX SOCs.
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/delay.h>
diff --git a/drivers/i2c/busses/i2c-octeon-platdrv.c b/drivers/i2c/busses/i2c-octeon-platdrv.c
index 6c9e108cefc3..dae40462fe5c 100644
--- a/drivers/i2c/busses/i2c-octeon-platdrv.c
+++ b/drivers/i2c/busses/i2c-octeon-platdrv.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * (C) Copyright 2009-2010
  * Nokia Siemens Networks, michael.lawnick.ext@nsn.com
@@ -5,10 +6,6 @@
  * Portions Copyright (C) 2010 - 2016 Cavium, Inc.
  *
  * This is a driver for the i2c adapter in Cavium Networks' OCTEON processors.
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/atomic.h>
diff --git a/drivers/i2c/busses/i2c-pnx.c b/drivers/i2c/busses/i2c-pnx.c
index 9df76f4b15b7..06473b09d3a8 100644
--- a/drivers/i2c/busses/i2c-pnx.c
+++ b/drivers/i2c/busses/i2c-pnx.c
@@ -1,13 +1,11 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Provides I2C support for Philips PNX010x/PNX4008 boards.
  *
  * Authors: Dennis Kovalev <dkovalev@ru.mvista.com>
  *	    Vitaly Wool <vwool@ru.mvista.com>
  *
- * 2004-2006 (c) MontaVista Software, Inc. This file is licensed under
- * the terms of the GNU General Public License version 2. This program
- * is licensed "as is" without any warranty of any kind, whether express
- * or implied.
+ * 2004-2006 (c) MontaVista Software, Inc.
  */
 
 #include <linux/module.h>
diff --git a/drivers/i2c/busses/i2c-sun6i-p2wi.c b/drivers/i2c/busses/i2c-sun6i-p2wi.c
index cf150dc77267..41cf1f1fba95 100644
--- a/drivers/i2c/busses/i2c-sun6i-p2wi.c
+++ b/drivers/i2c/busses/i2c-sun6i-p2wi.c
@@ -1,12 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * P2WI (Push-Pull Two Wire Interface) bus driver.
  *
  * Author: Boris BREZILLON <boris.brezillon@free-electrons.com>
  *
- * This file is licensed under the terms of the GNU General Public License
- * version 2.  This program is licensed "as is" without any warranty of any
- * kind, whether express or implied.
- *
  * The P2WI controller looks like an SMBus controller which only supports byte
  * data transfers. But, it differs from standard SMBus protocol on several
  * aspects:
@@ -19,8 +16,8 @@
  * This means this bus cannot be used to interface with standard SMBus
  * devices (the only known device to support this interface is the AXP221
  * PMIC).
- *
  */
+
 #include <linux/clk.h>
 #include <linux/i2c.h>
 #include <linux/io.h>
diff --git a/drivers/i2c/busses/i2c-thunderx-pcidrv.c b/drivers/i2c/busses/i2c-thunderx-pcidrv.c
index d58c97caf6b6..a48da58cdbec 100644
--- a/drivers/i2c/busses/i2c-thunderx-pcidrv.c
+++ b/drivers/i2c/busses/i2c-thunderx-pcidrv.c
@@ -1,13 +1,10 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Cavium ThunderX i2c driver.
  *
  * Copyright (C) 2015,2016 Cavium Inc.
  * Authors: Fred Martin <fmartin@caviumnetworks.com>
  *	    Jan Glauber <jglauber@cavium.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/acpi.h>
diff --git a/drivers/i2c/busses/i2c-xlp9xx.c b/drivers/i2c/busses/i2c-xlp9xx.c
index ce253a41752d..a586ca09aa3a 100644
--- a/drivers/i2c/busses/i2c-xlp9xx.c
+++ b/drivers/i2c/busses/i2c-xlp9xx.c
@@ -1,9 +1,6 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Copyright (c) 2003-2015 Broadcom Corporation
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/acpi.h>
diff --git a/drivers/i2c/i2c-mux.c b/drivers/i2c/i2c-mux.c
index 53428098ddc7..68d996e28174 100644
--- a/drivers/i2c/i2c-mux.c
+++ b/drivers/i2c/i2c-mux.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Multiplexed I2C bus driver.
  *
@@ -13,10 +14,6 @@
  *	i2c-virt.c from Kumar Gala <galak@kernel.crashing.org>
  *	i2c-virtual.c from Ken Harrenstien, Copyright (c) 2004 Google, Inc.
  *	i2c-virtual.c from Brian Kuschak <bkuschak@yahoo.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/acpi.h>
diff --git a/drivers/i2c/muxes/i2c-mux-pca9541.c b/drivers/i2c/muxes/i2c-mux-pca9541.c
index 9a59129bc50f..e4246dc80853 100644
--- a/drivers/i2c/muxes/i2c-mux-pca9541.c
+++ b/drivers/i2c/muxes/i2c-mux-pca9541.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * I2C multiplexer driver for PCA9541 bus master selector
  *
@@ -10,10 +11,6 @@
  *
  *  Copyright (c) 2008-2009 Rodolfo Giometti <giometti@linux.it>
  *  Copyright (c) 2008-2009 Eurotech S.p.A. <info@eurotech.it>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/bitops.h>
-- 
2.43.0

