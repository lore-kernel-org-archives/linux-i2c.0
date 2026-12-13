Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797161487;
	b=EV931+CeM/Stm7jyYOLw49H0/TpEbVKDaFRFInhAXTRvW/Ojgq/gxPp0jmed9jvVZoWF
	 Hxf0aClcbq4nVKUtXCafkNn3+NOxiiXParRrrGXGGIVaMkh155ybQvUODHZDGlS9z257e
	 +4i7vhTcev40IVjwhTmjBquy8ziVmKUJowVm5Q66caQ45yvSTdkDuiqyj7oFA43Rxg2UQ
	 TEy+bZGw4qhUlAOXO65HTJmw0Epg+358kMN1bRjKKYn0X68CYYFVJYGZ/ebMpRQ7TN95u
	 +t3t5ilrd/UBYQatCUVab4805D+Ikrzb0dgH0DOQKRyXoebq03iNpG7eF8yxnkk8TVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161487;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=c33x3KA9hfl0Itw0alCa8YkOmp0m7V6f/qJfkMeJVfg=;
	b=Djl+rvqmb0Pgu7QGFCBsd28VVT+Mq7U7fhgNFOgDzIdInO2SI/gybdTF05PfobL7o/bn
	 ujCc2YCfQFIRJW7h+b9DoMQXIPaWLd3YJYI8zRrEA2jU4hiQcMVlOJEM7LZQgdIGh/jdQ
	 yKa6p2gbYE7MkWeVfx9b8sywgGzcyQqZxzvQ/b5xAPmQ1c5Nvdwghr97JGu4r0Li8Q8vo
	 CPuikoi1xqw+nVagUdVZ2rbCvIQd1Yb3ViEFO3CkwruIaJ+epxxF/pdMA5kosBU8BSuGp
	 0dxGB3tulExQQEj8tmPLHHEFpwcpOQ48CcVyRdJ/STl008F1dnjuknGV8LMiYAbGYNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Is7xnLF9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.3
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012003.outbound.protection.outlook.com [52.101.53.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A46D4606A684;
	Sun, 13 Dec 2026 11:31:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A46D4606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Is7xnLF9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j3LKIlJvTfbHhyqnMwuLWKuGUGlz27thvWBMD8pfB59MrLsMnyN1B9ufDGNnBnDehVwMka2QHFL23itDwp5ahXWXXm2Nn4uVhAXq7uQaiXjpo/ZpUdAbdGOdbh+k7+P6KYSNC8b2O9mRZf9H29TMTKeqCMQ4sXGYCOf2cywiaubS21cAIEUxd1gKhTeRJEJbRS0xzcw8l2RydvpKVXaWiX064bVOEvuqFaEPB4DXiPRFiaomOdD6X7TqlMJ2xydY2caKad/ycRpbpCuBKhbaynpjzMGWwm7tQkxbU7cgQMWj1owu0iTx/Kva/OIdRIjjUTmqWZlcOYNZU9DQEiluyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=c33x3KA9hfl0Itw0alCa8YkOmp0m7V6f/qJfkMeJVfg=;
 b=gcDzXrhfQwUGSGqIWjGE5/lV7fZrGr623PNVZ0GRGj94rizdr6Dp/auARyrvyt7oDcjaIhuZIi0KlE8sIvftauN46SqNj+4YMyEF0mm9kjg7daMpdPvfKx/i7f43+YS3aXqiVPHT3oDRDDrJj49E/R3WrhhWuZ7BbGwuc7lxdJn2MVkI9J3MBSPcb05Rtr+wF70j5Zk0V+tFdNxDkoDdaggawCFAthoh/18shSMo9QMLSEPFT0zCMXzAPtTHfatONTxTN0WgmOsC1kGrQKbWzqZy1v8/OmebNPR1jx86PHfun71e/eNtWVDNIdN6Xpt8dGSG2rBgsfzRCmvISUq7gw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=c33x3KA9hfl0Itw0alCa8YkOmp0m7V6f/qJfkMeJVfg=;
 b=Is7xnLF9RSF7qjOG+/VCh8U2qcnYaPKlaVDAb8ARJV64wpYszN9k2i0ZJxrZt+cmvXT7dOWmuOjxLkfNyLkfaL9lHnP1NQizusrJmAolLQkv6cPFlZOCfdfEDtvF5urIc/SdCWcmMgrun5Gx18sU3INB3FakAyPJe57ylqf2Si5H0/KX68euSGhj8tB8mNiG1G6bqu4tfk2JZxxhRnlAtsTRnMSLqG42ChF74M5i8YCVxyJbNFyExy6FBpeXRaTqfyrjALvjxMH3PXbUIxkxBpRJCAJZWWRULDZlkYb2Zh6ca5EIAweSPkcT2DGekVg65B+YPfcFDdQhrR710dppmg==
Received: from DM6PR03CA0166.namprd03.prod.outlook.com (2603:10b6:5:40::31) by
 DS0PR12MB9727.namprd12.prod.outlook.com (2603:10b6:8:226::15) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Sun, 13 Dec 2026 11:31:20 +0000
Received: from DS8PEPF000000DF.namprd05.prod.outlook.com
 (2603:10b6:5:40:cafe::58) by DM6PR03CA0166.outlook.office365.com
 (2603:10b6:5:40::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Sun,
 13 Dec 2026 11:31:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 DS8PEPF000000DF.mail.protection.outlook.com (10.167.23.201) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 11:31:20 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 13 Dec
 2026 03:31:08 -0800
Received: from r-build-bsp-02.mtr.labs.mlnx (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 03:31:06 -0800
From: Vadim Pasternak <vadimp@nvidia.com>
To: <andi.shyti@kernel.org>, <peda@lysator.liu.se>
CC: <linux-i2c@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Vadim
 Pasternak" <vadimp@nvidia.com>
Subject: [PATCH 2/2] i2c: mux: Add register map based mux driver
Date: Sun, 13 Dec 2026 13:30:40 +0200
Message-ID: <20261213113040.2344520-3-vadimp@nvidia.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213113040.2344520-1-vadimp@nvidia.com>
References: <20261213113040.2344520-1-vadimp@nvidia.com>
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
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS8PEPF000000DF:EE_|DS0PR12MB9727:EE_
X-MS-Office365-Filtering-Correlation-Id: d5a2a372-a4d7-48ff-1fc6-08df590c9c69
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|82310400026|36860700016|23010399003|18002099003|22082099003|10067099003|261026121527099003|261026140227099003|261028144727099003|261022075727099003|261022105027099003|261021121427099003|261021123027099003|261102123227099003|261009221227099003|261009223027099003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	fFFmS4U8UEComu6eU6XJjeb1c+w/sKxdbCD98QSxWs/2TAgQEi6c7XGs8eMNq2rBfO9NYtiKnoWIx/gq54fVVU+hWGIENPcGOMvCNXOLVgbEva496w5MUQzJrIZlAOKZ0dEE4EX101ct2cAVwLjDmJdJv/feq3vKoy7Qmwfvlb+GU2s8GZOsXpsO4ZPJytRbGSLxD0EHx1sZ/lWqNQAjvDDSThCi8sPgty9Db+uWJpIgPcbaMvXXe3XzPnJpar7pMQgmO3vxZ01Gxe66n0MLFmzu90flSQ+BfCLJZmYKYcqCrzFLTaKjD6pcNz0EF4U2m4gAhPcuyIjXDcIrjYJ63hn6UskjmiLb9DvZEBJau0REMc/IygnrMcEkA86UOVK/0d8OYtXbC3tOonQuy7DUqJLuiw8c/jzM7L1SjyO9Hyzf69ps3GSTOeDcZ9LqtNjUd0PJGBpMSOqEqcWofTSbwaE2GxnubYRH1+AqgFtLNA7XeYPR/Hmqpp5tXq/bkeeBypwBtNvzjz1h5/61vLnxYJlYFirjuUgWUFmdtm1/SurL+OwX5eAZdbK4MZI3nyluLf5fbJScB4TdsHjJ2Fwhbqf15Uao4OikHgPsEmmKrE2BkSo9BEq6nRyLsLTrC+94oVNGASMFrNRg6cbKAMm5L/AY0UrKIiv6gxegcd7N5W4IZ4B7UFcm1H879mbdqVr894JExj2qRVbdtoRQUuGUCA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(1800799024)(82310400026)(36860700016)(23010399003)(18002099003)(22082099003)(10067099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009221227099003)(261009223027099003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	KeMaiDbiDOIWQywwVdZnSdscaylWcZ/BDmIDDuH9EeNyXKFxs4DEZTcPITJjx5x2E+1TnFHOuY52Uqa2rVtdfbYW4h8FixY7/1gZ9+TkuJVVCO/0Gz91ajHyUNDKPtVOXZzRGMM/9TXwSr/y46t42f6eyAidjjdeuqEofbG4lDyLvLHUwFv6rkuS9YGw1r1Iw2Z0HXUbFmUJcEh8FVq2D9dupRwrsh87MZgyAiXPvqHW5CPnCS3Rxr8E1I76r4JT6JwLMGOjnVJJ6jIVdB5Vu61KCtzRE0IhhkLzDHZrnk5zyrjp/vCK+1kLWdKHj1GyHNG/FAFx8k0Ofb1sEJ5ocyMrQKhPTGeMQlOxa0mBB9OM3F5VZFSXvnMTD+LUr2UIaMynbh6AVvNjNqkXbAMfZd/A6gNuiOSkwIqlcrE6/yPLbv5Cl201zyC9OwfV7y1z
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 11:31:20.7263
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d5a2a372-a4d7-48ff-1fc6-08df590c9c69
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS8PEPF000000DF.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB9727

Add a platform driver that switches an I2C mux by writing one
selector register through a regmap the parent supplies.

Motivation is to support mux selector registers accessed indirectly
through transport-specific protocols. The regmap read and write
callbacks implement that protocol. The register space can also be
reached through the parent I2C bus while the mux selector itself
sits on a different I2C bus. The platform driver that supplies the
regmap is a separate series.

i2c-mux-reg programs an __iomem register, including width,
endianness and ioremap. mux-mmio with i2c-mux-gpmux needs a
devicetree mux consumer. i2c-mux-mlxcpld requires an I2C client
parent, adjusts 1-byte channels, and deselects by writing 0. None
of those match a parent-supplied regmap. Channel 0 is a valid
selector.

Every transfer writes the selected value. idle_in_use also writes
the idle value before child adapters exist, after each transfer,
and on resume under the parent segment lock. The caller keeps the
regmap alive until the mux device is gone and parents that device
under the regmap owner, so resume is ordered. The regmap must not
use the parent I2C adapter: select() holds that bus lock. A
sleeping regmap uses I2C_MUX_NO_ATOMIC. completion_notify() runs
from probe, including a deferred retry, driver registration, and a
later rebind. Its contract is documented on
struct i2c_mux_regmap_platform_data.

Signed-off-by: Vadim Pasternak <vadimp@nvidia.com>
---
 MAINTAINERS                                  |   1 +
 drivers/i2c/muxes/Kconfig                    |  13 ++
 drivers/i2c/muxes/Makefile                   |   1 +
 drivers/i2c/muxes/i2c-mux-regmap.c           | 173 +++++++++++++++++++
 include/linux/platform_data/i2c-mux-regmap.h |  58 +++++++
 5 files changed, 246 insertions(+)
 create mode 100644 drivers/i2c/muxes/i2c-mux-regmap.c
 create mode 100644 include/linux/platform_data/i2c-mux-regmap.h

diff --git a/MAINTAINERS b/MAINTAINERS
index 0308f4f17cd8..2fb94b7b9437 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -12552,6 +12552,7 @@ F:	Documentation/i2c/muxes/
 F:	drivers/i2c/i2c-mux.c
 F:	drivers/i2c/muxes/
 F:	include/linux/i2c-mux.h
+F:	include/linux/platform_data/i2c-mux-regmap.h
 
 I2C MV64XXX MARVELL AND ALLWINNER DRIVER
 M:	Gregory CLEMENT <gregory.clement@bootlin.com>
diff --git a/drivers/i2c/muxes/Kconfig b/drivers/i2c/muxes/Kconfig
index 6d2f66810cdc..ee6711759ba7 100644
--- a/drivers/i2c/muxes/Kconfig
+++ b/drivers/i2c/muxes/Kconfig
@@ -99,6 +99,19 @@ config I2C_MUX_REG
 	  This driver can also be built as a module.  If so, the module
 	  will be called i2c-mux-reg.
 
+config I2C_MUX_REGMAP
+	tristate "Register map based I2C multiplexer"
+	depends on REGMAP
+	help
+	  If you say yes to this option, support will be included for a
+	  register map based I2C multiplexer. This driver provides access to
+	  I2C busses connected through a MUX, which is controlled
+	  by a single register through the regmap. The regmap must not sit
+	  on the parent I2C adapter.
+
+	  This driver can also be built as a module. If so, the module
+	  will be called i2c-mux-regmap.
+
 config I2C_DEMUX_PINCTRL
 	tristate "pinctrl-based I2C demultiplexer"
 	depends on PINCTRL && OF
diff --git a/drivers/i2c/muxes/Makefile b/drivers/i2c/muxes/Makefile
index 4b24f49515a7..edecfc593df7 100644
--- a/drivers/i2c/muxes/Makefile
+++ b/drivers/i2c/muxes/Makefile
@@ -15,5 +15,6 @@ obj-$(CONFIG_I2C_MUX_PCA9541)	+= i2c-mux-pca9541.o
 obj-$(CONFIG_I2C_MUX_PCA954x)	+= i2c-mux-pca954x.o
 obj-$(CONFIG_I2C_MUX_PINCTRL)	+= i2c-mux-pinctrl.o
 obj-$(CONFIG_I2C_MUX_REG)	+= i2c-mux-reg.o
+obj-$(CONFIG_I2C_MUX_REGMAP)	+= i2c-mux-regmap.o
 
 ccflags-$(CONFIG_I2C_DEBUG_BUS) := -DDEBUG
diff --git a/drivers/i2c/muxes/i2c-mux-regmap.c b/drivers/i2c/muxes/i2c-mux-regmap.c
new file mode 100644
index 000000000000..1f15de759d9f
--- /dev/null
+++ b/drivers/i2c/muxes/i2c-mux-regmap.c
@@ -0,0 +1,173 @@
+// SPDX-License-Identifier: BSD-3-Clause OR GPL-2.0
+/*
+ * Regmap I2C mux driver
+ *
+ * Copyright (C) 2026 Nvidia Technologies Ltd.
+ */
+
+#include <linux/i2c.h>
+#include <linux/i2c-mux.h>
+#include <linux/module.h>
+#include <linux/platform_data/i2c-mux-regmap.h>
+#include <linux/platform_device.h>
+#include <linux/pm.h>
+#include <linux/regmap.h>
+
+struct i2c_mux_regmap {
+	struct regmap *regmap;
+	unsigned int sel_reg_addr;
+	u32 idle;
+	bool idle_in_use;
+};
+
+static int i2c_mux_regmap_write(struct i2c_mux_regmap *mux, u32 val)
+{
+	return regmap_write(mux->regmap, mux->sel_reg_addr, val);
+}
+
+static int i2c_mux_regmap_select_chan(struct i2c_mux_core *muxc, u32 chan)
+{
+	struct i2c_mux_regmap *mux = i2c_mux_priv(muxc);
+
+	return i2c_mux_regmap_write(mux, chan);
+}
+
+static int i2c_mux_regmap_deselect(struct i2c_mux_core *muxc, u32 chan)
+{
+	struct i2c_mux_regmap *mux = i2c_mux_priv(muxc);
+
+	return i2c_mux_regmap_write(mux, mux->idle);
+}
+
+static int i2c_mux_regmap_resume(struct device *dev)
+{
+	struct i2c_mux_core *muxc = dev_get_drvdata(dev);
+	struct i2c_mux_regmap *mux = i2c_mux_priv(muxc);
+	int ret;
+
+	if (!mux->idle_in_use)
+		return 0;
+
+	/*
+	 * Child adapters are children of the parent I2C adapter and can
+	 * resume asynchronously. Hold the same segment lock select() runs
+	 * under so this write cannot land in the middle of a transfer.
+	 */
+	i2c_lock_bus(muxc->parent, I2C_LOCK_SEGMENT);
+	ret = i2c_mux_regmap_write(mux, mux->idle);
+	i2c_unlock_bus(muxc->parent, I2C_LOCK_SEGMENT);
+
+	return ret;
+}
+
+static int i2c_mux_regmap_probe(struct platform_device *pdev)
+{
+	struct i2c_mux_regmap_platform_data *pdata;
+	struct i2c_adapter *parent;
+	struct i2c_mux_core *muxc;
+	struct i2c_mux_regmap *mux;
+	bool notified = false;
+	unsigned int flags;
+	unsigned int i;
+	int ret;
+
+	pdata = dev_get_platdata(&pdev->dev);
+	if (!pdata || !pdata->regmap || !pdata->chan_ids || !pdata->num_adaps)
+		return -EINVAL;
+
+	parent = i2c_get_adapter(pdata->parent);
+	if (!parent)
+		return -EPROBE_DEFER;
+
+	/*
+	 * A sleeping regmap cannot serve the atomic transfers the mux core
+	 * would otherwise copy from the parent adapter.
+	 */
+	flags = 0;
+	if (regmap_might_sleep(pdata->regmap))
+		flags |= I2C_MUX_NO_ATOMIC;
+
+	muxc = i2c_mux_alloc(parent, &pdev->dev, pdata->num_adaps,
+			     sizeof(*mux), flags, i2c_mux_regmap_select_chan,
+			     NULL);
+	if (!muxc) {
+		ret = -ENOMEM;
+		goto err_put_parent;
+	}
+
+	mux = i2c_mux_priv(muxc);
+	mux->regmap = pdata->regmap;
+	mux->sel_reg_addr = pdata->sel_reg_addr;
+	mux->idle = pdata->idle;
+	mux->idle_in_use = pdata->idle_in_use;
+	platform_set_drvdata(pdev, muxc);
+	if (mux->idle_in_use)
+		muxc->deselect = i2c_mux_regmap_deselect;
+
+	/*
+	 * Program idle before any child adapter exists. Client probes run
+	 * from i2c_mux_add_adapter() and can already transfer.
+	 */
+	if (mux->idle_in_use) {
+		ret = i2c_mux_regmap_write(mux, mux->idle);
+		if (ret)
+			goto err_put_parent;
+	}
+
+	for (i = 0; i < pdata->num_adaps; i++) {
+		ret = i2c_mux_add_adapter(muxc, 0, pdata->chan_ids[i]);
+		if (ret)
+			goto err_del_adapters;
+	}
+
+	if (pdata->completion_notify) {
+		notified = true;
+		ret = pdata->completion_notify(pdata->handle, parent,
+					       muxc->adapter);
+		if (ret)
+			goto err_del_adapters;
+	}
+
+	return 0;
+
+err_del_adapters:
+	i2c_mux_del_adapters(muxc);
+err_put_parent:
+	/*
+	 * -EPROBE_DEFER retries probe. Skip the callback so a waiter is
+	 * not told that this attempt has finished.
+	 */
+	if (!notified && ret != -EPROBE_DEFER && pdata->completion_notify)
+		pdata->completion_notify(pdata->handle, parent, NULL);
+	i2c_put_adapter(parent);
+
+	return ret;
+}
+
+static void i2c_mux_regmap_remove(struct platform_device *pdev)
+{
+	struct i2c_mux_core *muxc = platform_get_drvdata(pdev);
+
+	i2c_mux_del_adapters(muxc);
+	i2c_put_adapter(muxc->parent);
+}
+
+static DEFINE_SIMPLE_DEV_PM_OPS(i2c_mux_regmap_pm_ops, NULL,
+			       i2c_mux_regmap_resume);
+
+static struct platform_driver i2c_mux_regmap_driver = {
+	.driver = {
+		.name = "i2c-mux-regmap",
+		.pm = pm_sleep_ptr(&i2c_mux_regmap_pm_ops),
+		.probe_type = PROBE_FORCE_SYNCHRONOUS,
+	},
+	.probe = i2c_mux_regmap_probe,
+	.remove = i2c_mux_regmap_remove,
+};
+
+module_platform_driver(i2c_mux_regmap_driver);
+
+MODULE_AUTHOR("Vadim Pasternak <vadimp@nvidia.com>");
+MODULE_DESCRIPTION("Regmap I2C multiplexer driver");
+MODULE_LICENSE("Dual BSD/GPL");
+MODULE_ALIAS("platform:i2c-mux-regmap");
diff --git a/include/linux/platform_data/i2c-mux-regmap.h b/include/linux/platform_data/i2c-mux-regmap.h
new file mode 100644
index 000000000000..e38b98f53b4f
--- /dev/null
+++ b/include/linux/platform_data/i2c-mux-regmap.h
@@ -0,0 +1,58 @@
+/* SPDX-License-Identifier: BSD-3-Clause OR GPL-2.0 */
+/*
+ * Regmap I2C mux driver
+ *
+ * Copyright (C) 2026 Nvidia Technologies Ltd.
+ */
+
+#ifndef __LINUX_PLATFORM_DATA_I2C_MUX_REGMAP_H
+#define __LINUX_PLATFORM_DATA_I2C_MUX_REGMAP_H
+
+#include <linux/types.h>
+
+struct i2c_adapter;
+struct regmap;
+
+/**
+ * struct i2c_mux_regmap_platform_data - platform data for i2c-mux-regmap
+ * @regmap: register map of the parent device. Keep it alive until this
+ *	mux device is unregistered. Do not build it on the parent I2C
+ *	adapter or any adapter above that one: select() runs with that
+ *	bus lock held. Parent the mux device under the regmap's device
+ *	so resume runs after it. When an access may sleep, child
+ *	adapters reject atomic transfers.
+ * @parent: parent I2C adapter number
+ * @chan_ids: selector value written to @sel_reg_addr for each child bus
+ * @num_adaps: number of entries in @chan_ids
+ * @sel_reg_addr: selector register address in @regmap
+ * @idle: selector value written when the mux is idle
+ * @idle_in_use: when set, write @idle during probe, after each transfer,
+ *	and on resume
+ * @handle: passed to @completion_notify; may be NULL
+ * @completion_notify: called once from each probe, after the child
+ *	adapters exist. Probe may be the registering call, a deferred
+ *	retry, driver registration, or a later rebind. The adapters
+ *	argument has @num_adaps entries and is owned by the mux core.
+ *	It is valid until this callback returns. On
+ *	success it remains valid until remove(). A non-zero return makes
+ *	probe delete the adapters, so the caller must not keep them.
+ *	remove() does not call this callback. If probe fails after the
+ *	parent adapter is acquired and this callback has not run, it is
+ *	called once with a NULL adapters argument so a waiter can
+ *	unblock. -EPROBE_DEFER does not call it, because probe is
+ *	retried. A non-zero return is not followed by the NULL call.
+ */
+struct i2c_mux_regmap_platform_data {
+	struct regmap *regmap;
+	int parent;
+	const unsigned int *chan_ids;
+	unsigned int num_adaps;
+	unsigned int sel_reg_addr;
+	u32 idle;
+	bool idle_in_use;
+	void *handle;
+	int (*completion_notify)(void *handle, struct i2c_adapter *parent,
+				 struct i2c_adapter *adapters[]);
+};
+
+#endif /* __LINUX_PLATFORM_DATA_I2C_MUX_REGMAP_H */
-- 
2.47.3

