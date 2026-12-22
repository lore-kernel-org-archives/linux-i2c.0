Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797982971;
	b=FD0hGPAAMp8Zd6rAuN1/wugNLyMo7RCCmiGNv6a9V7jROzEl5vaRsXQPhLWaG2GElrMP
	 BeVrQf3oVyl66FzlKBoS06MDGljJ48aSnXwo6n5Wpd84aVDG+wSeKXiYFas32+VGPvUya
	 Mi91iXjrzlPfYI2snzOQGfNgguV+D/T95NofFYNtJVuKE0nEHCTZqLOKk7PI98w6FaO0s
	 jM2qlUbMmwzIDZ9RPljjyIbRpMa4e3dHNUcIm8r9XPXvLKSjzOgoVXxE9sHHwjNcKQxed
	 1yGqShn00ujBrliq3aPYMjqd+/Z7Q4ugmH+ErYxrJXwE38W5M82RR/uzsdTe4wn8+kw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797982971;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-OriginalArrivalTime:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:Content-Type:
	 X-MS-Office365-Filtering-Correlation-Id:X-SET-LOWER-SCL-SCANNER:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=DvpVGn+TnsVigbJvvjXPJuxVXzC2EqorJJ6J5O4WaqY=;
	b=uGLHD59al1Ib22QjIdDdPRthj+R0QBL/lh0Go0C8OByMhDHc/IdJTM6c2R6evgARIQSr
	 eb19sbbl5JulyAGrj+odJSWp5IRm0ieASnu8+psuNrmT699zsKXG2vYGh+prZ383QztKM
	 BewxLE6J/ufRD99YuSQmJ/Ue2YLMJPN43iPOJzqynwRJVg/Ugf4Vu20DyVtZnQByv3uX7
	 UJxPfgUm1ZekDSMnucZemfvy/xSFkyyYvJ0cpT6/M6FP/QFKUZhg8VmJtEETf7YtBYqtA
	 OsWcF2FZj62d65clj0qE+yjKQV7mfc0IbdtGD1ekzZl89yYacV6jxBaTaLNV+Mqrz4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leica-geosystems.com;
	spf=fail smtp.mailfrom=leica-geosystems.com;
	dkim=pass header.d=leica-geosystems.com header.i=@leica-geosystems.com header.a=rsa-sha256 header.s=selector1 header.b=u7MmqkgE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.5
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013005.outbound.protection.outlook.com [52.101.72.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32E6C606A33A;
	Tue, 22 Dec 2026 23:42:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32E6C606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=leica-geosystems.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=leica-geosystems.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=leica-geosystems.com header.i=@leica-geosystems.com header.a=rsa-sha256 header.s=selector1 header.b=u7MmqkgE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LxZjPTPv91bCB/4vrXjjhJeBZVnG0Hwj9czRp6Cd15MJMo8ZfXZBi6jcGhmm9BjbYxIC6Rj5kukpYROQv7edZzH2AGsoSPR5Z8YGT/+fSu2/TS/lMgfT9cIQGiKXwluvKYqHuUwauxOpFd5/gTQw7Dc1HhguqwpxCW8u9KjI81H/6I+IBZ9/8jEQtFpwfyRoOrv5QoQ5jINm0yJEBe6NXXBjaDV08KSVM0gRVErPvWZcKk7B5qLaX3Z9oevXK5KcpgnYiDb09qswt3lLwggiIiOwPQcX0fhkSF4bdAYSex/2FzxVbAq6YAivIrq3bo9Nvnr0cpJu4hXom7vywXA89Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DvpVGn+TnsVigbJvvjXPJuxVXzC2EqorJJ6J5O4WaqY=;
 b=TFjThOOYqHjFUpNKq1/+Rz3QKE5KJbfK2f05Hupx2JVnO2CILApKtLuGytZRtZXicAKwU0qa16i/FNVgZrB/2qKQM5PBvJ3TTAfZd4hjUWBg9RagAsPDirer6jfN5SFUWs5dZuY/UDp4PndoVIwEgW1pC2HHH0R5dhQnfJW1GyvbchD171E3BZjRZDIatYPoeCYHenBCNN/2wiPzAovwhiTAGGvgocUe9V3dor22ag4wL696RM0s37CmfYGxN+/FALkoqaSOBM3krZQLLYg8cpOH66g33xXoQYgGvyZ6YzXYG14hVn4tsc0UKuzxbWCHbozjjecHHlZPoAg/gTCMuA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 193.8.40.99) smtp.rcpttodomain=vger.kernel.org
 smtp.mailfrom=leica-geosystems.com; dmarc=pass (p=reject sp=reject pct=100)
 action=none header.from=leica-geosystems.com; dkim=none (message not signed);
 arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=leica-geosystems.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DvpVGn+TnsVigbJvvjXPJuxVXzC2EqorJJ6J5O4WaqY=;
 b=u7MmqkgEBY8viEgpQ+0/oe0mrN7zaR7kvOwjnPiXcauZ9qFnid3qXQVc8Tdbr4KCgOaQHdpY8f4pExEQq3bqmm1pHm+SAOvIh+9CcOLQxgMQk6cob2iK+OusdHYAiyj/ApVkWpj503CSvMXaP+bKz6MlNilFWBv4qhYfflZo+rU=
Received: from AM6PR05CA0035.eurprd05.prod.outlook.com (2603:10a6:20b:56::14)
 by DUZPR06MB8905.eurprd06.prod.outlook.com (2603:10a6:10:4ae::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 23:42:45 +0000
Received: from AM7PEPF00000051.EURPRD83.prod.outlook.com
 (2603:10a6:20b:56:cafe::9f) by AM6PR05CA0035.outlook.office365.com
 (2603:10a6:20b:56::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend
 Transport; Tue, 22 Dec 2026 23:42:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 193.8.40.99) smtp.mailfrom=leica-geosystems.com; dkim=none (message not
 signed) header.d=none;dmarc=pass action=none
 header.from=leica-geosystems.com;
Received-SPF: Pass (protection.outlook.com: domain of leica-geosystems.com
 designates 193.8.40.99 as permitted sender) receiver=protection.outlook.com;
 client-ip=193.8.40.99; helo=hexagon.com; pr=C
Received: from hexagon.com (193.8.40.99) by
 AM7PEPF00000051.mail.protection.outlook.com (10.167.242.37) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.0 via Frontend Transport; Tue, 22 Dec 2026 23:42:43 +0000
Received: from aherlnxbspsrv01.lgs-net.com ([10.61.228.61]) by hexagon.com with Microsoft SMTPSVC(10.0.17763.1697);
	 Wed, 23 Dec 2026 00:42:38 +0100
From: Johannes Schneider <johannes.schneider@leica-geosystems.com>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] i2c: sc18im704: add GPIO support
Date: Tue, 22 Dec 2026 23:42:37 +0000
Message-ID: <20261222234237.4193143-4-johannes.schneider@leica-geosystems.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222234237.4193143-1-johannes.schneider@leica-geosystems.com>
References: <20261222234237.4193143-1-johannes.schneider@leica-geosystems.com>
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
X-OriginalArrivalTime: 22 Dec 2026 23:42:38.0090 (UTC) FILETIME=[208926A0:01DD926E]
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM7PEPF00000051:EE_|DUZPR06MB8905:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 4aa087ac-77ce-4113-30f1-08df6085467d
X-SET-LOWER-SCL-SCANNER: YES
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|36860700016|376014|82310400026|261009223027099003|261102123227099003|261009220027099003|261028144727099003|10067099003|3023799007|261009221727099003|261009223327099003|261009221227099003|13003099007|11063799006|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261026140227099003|261026121527099003|56012099006|5023799004|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	AruF4B4vXJds2as2heR/zIxqqNo9r0qpfO0F3uDNYIrJurph65pSZ0S8/gW+cKlWq80ycaqcpP4SD61V5LoieUaWD0cOiyresCK8U6RFNTvGD/laHAGDUXkzUw1MlW3/tUhN6kLqGf5SYcdEjL/m48SKCNDngl8M+RMXh6d4BsIgx9w96UdbZKIxbwCxDQYPuNXAbFEzk2nQQhH2vBTgC81jTIbzphmUVBjQhuJI/tnd1a8gx/t6R1kcILYVSuHiCBod4tqg9u+NKEy+kxU2xSk3FKPVwAxWsr30iKLm3r2XbVkdL0Saqxrx8EqoIOwFCfcPHCNs2TIYxNVKSGFbE8e9/7jQxepkm7nddqr2EJ3YapM4g2Fk69dFsCUihT09nMAZ3QVoF08m7MzetTXpOk8Q8hF9H0zbQPMfCiut8jSnG3AjbhLXNAo9DlSOaRWGTR/VFwBrHUfgT7Ehnt1q9MswxSQu6JyQF5F/XN1dmu6TXo4te5jaNjyHluceFppUNBCDu1J/qguTr9RNOaPKQAOLWV3JIGRq7+LUpjdLXKN49FbQxxL80/Julqv4oruDnNEqlzcSVsAxHHwcq0OatQDR0gqDWu7I1mPw8aZdA+YRoaAFbfX6ES5/K1gXLj0tPFmWRMZ++tkyrm8pzasGHQ==
X-Forefront-Antispam-Report:
	CIP:193.8.40.99;CTRY:CH;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:hexagon.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(36860700016)(376014)(82310400026)(261009223027099003)(261102123227099003)(261009220027099003)(261028144727099003)(10067099003)(3023799007)(261009221727099003)(261009223327099003)(261009221227099003)(13003099007)(11063799006)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261026140227099003)(261026121527099003)(56012099006)(5023799004)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	cHoCHzAn7/F5qHFuvZAy9LQwTzrktX2js0u136Lgbojau5vjuKtgS3wGo8LLNH7Yc5XBb3RiOMOITCmYFdt9dIMiyOKP0vqdNnHcDYTjVCtM4NySXOjUrtcqeWsQOqIgbuvEHtayCeFLaQG7FgdU+RmjmycNd8+PB610FgViO9hCU5N18DCyetMkmbh26eHV+X2e2xIuMF+bTuAyxht5iTObjZZCgYxvRJ1Y1EXEM2vLzcB/KsSwqpla20wiDx5sCakGSNJdr6xrDvB8mx2w7UDd/5uIjRKx29kz0/UzlQafum9VAr9zz9JzyGtF2f4QsNVIqRu3MOy0M9ZF9Ak20TNqR/CyaeeNa1DgX9PzrPjTbh3hiSzHPRtYDfEH3K6XZ1eZ097hQ3ScIeD9J2h2cwC89IbueSZAgrBlUXkoFPwHQCNv9Dj9JTkxwV1VNZgg
X-OriginatorOrg: leica-geosystems.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 23:42:43.8436
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4aa087ac-77ce-4113-30f1-08df6085467d
X-MS-Exchange-CrossTenant-Id: 1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a;Ip=[193.8.40.99];Helo=[hexagon.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AM7PEPF00000051.EURPRD83.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DUZPR06MB8905

Register a gpio_chip for the bridge's eight GPIOs. Each pin is an
input, or a push-pull output; open-drain lines are left to gpiolib's
emulation.

The PortConf and IOState registers are read at probe and shadowed, so
a bridge that kept running across a driver reload keeps its outputs.
Direction changes write the output latch before PortConf, in one
command, so a pin turning into an output starts at the requested
level. The bridge has no interrupt output, so the lines have no IRQs.

I2C transfers and GPIO accesses share the UART and are serialised by
a mutex.

Signed-off-by: Johannes Schneider <johannes.schneider@leica-geosystems.com>
---
 drivers/i2c/busses/Kconfig         |   5 +-
 drivers/i2c/busses/i2c-sc18im704.c | 212 +++++++++++++++++++++++++++++
 2 files changed, 215 insertions(+), 2 deletions(-)

diff --git a/drivers/i2c/busses/Kconfig b/drivers/i2c/busses/Kconfig
index 7a7df38cec5b..da08595da955 100644
--- a/drivers/i2c/busses/Kconfig
+++ b/drivers/i2c/busses/Kconfig
@@ -1459,10 +1459,11 @@ config I2C_ROBOTFUZZ_OSIF
 config I2C_SC18IM704
 	tristate "NXP SC18IM704 UART to I2C bridge"
 	depends on SERIAL_DEV_BUS
+	depends on GPIOLIB
 	help
 	  If you say yes to this option, support will be included for the
-	  NXP SC18IM704 UART to I2C bus bridge, described in the device tree
-	  as a child of the UART it is connected to.
+	  NXP SC18IM704 UART to I2C bus bridge and its eight GPIOs, described
+	  in the device tree as a child of the UART it is connected to.
 
 	  This driver can also be built as a module.  If so, the module
 	  will be called i2c-sc18im704.
diff --git a/drivers/i2c/busses/i2c-sc18im704.c b/drivers/i2c/busses/i2c-sc18im704.c
index 53f5f61fa26f..68c2ced6bdec 100644
--- a/drivers/i2c/busses/i2c-sc18im704.c
+++ b/drivers/i2c/busses/i2c-sc18im704.c
@@ -5,15 +5,19 @@
  * Datasheet: https://www.nxp.com/docs/en/data-sheet/SC18IM704.pdf
  */
 
+#include <linux/bits.h>
+#include <linux/cleanup.h>
 #include <linux/completion.h>
 #include <linux/delay.h>
 #include <linux/device.h>
 #include <linux/gpio/consumer.h>
+#include <linux/gpio/driver.h>
 #include <linux/i2c.h>
 #include <linux/jiffies.h>
 #include <linux/math64.h>
 #include <linux/mod_devicetable.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/property.h>
 #include <linux/serdev.h>
 #include <linux/spinlock.h>
@@ -24,9 +28,14 @@
 #define SC18IM704_CMD_STOP		'P'
 #define SC18IM704_CMD_READ_REG		'R'
 #define SC18IM704_CMD_WRITE_REG		'W'
+#define SC18IM704_CMD_READ_GPIO		'I'
+#define SC18IM704_CMD_WRITE_GPIO	'O'
 
 #define SC18IM704_REG_BRG0		0x00
 #define SC18IM704_REG_BRG1		0x01
+#define SC18IM704_REG_PORT_CONF1	0x02
+#define SC18IM704_REG_PORT_CONF2	0x03
+#define SC18IM704_REG_IO_STATE		0x04
 #define SC18IM704_REG_I2C_CLK_L		0x07
 #define SC18IM704_REG_I2C_CLK_H		0x08
 #define SC18IM704_REG_I2C_STAT		0x0a
@@ -46,6 +55,13 @@
 #define SC18IM704_I2C_CLK_MAX		255
 #define SC18IM704_I2C_CLK_RESET		19
 
+/* two PortConf bits per GPIO: 0x input, 10 push-pull, 11 open-drain */
+#define SC18IM704_NGPIO			8
+#define SC18IM704_GPIO_CONF_MASK	0x3
+#define SC18IM704_GPIO_CONF_IN		0x1
+#define SC18IM704_GPIO_CONF_OUT		0x2
+#define SC18IM704_GPIO_SHIFT(off)	(2 * (off))
+
 #define SC18IM704_FIFO_SIZE		256
 #define SC18IM704_STARTUP_MS		100
 #define SC18IM704_CMD_TIMEOUT_MS	700
@@ -60,9 +76,15 @@ static const u8 sc18im704_stat_cmd[] = {
 struct sc18im704 {
 	struct serdev_device *serdev;
 	struct i2c_adapter adap;
+	struct gpio_chip gc;
 	unsigned int baud;
 	unsigned int i2c_hz;
 
+	/* serialises commands and the GPIO register shadows */
+	struct mutex lock;
+	u16 gpio_conf;
+	u8 gpio_out;
+
 	/* protects the rx_* fields against the serdev receive path */
 	spinlock_t rx_lock;
 	struct completion rx_done;
@@ -207,6 +229,8 @@ static int sc18im704_xfer(struct i2c_adapter *adap, struct i2c_msg *msgs,
 	u8 *tx = priv->tx_buf;
 	int i, ret;
 
+	guard(mutex)(&priv->lock);
+
 	for (i = 0; i < num; i++) {
 		struct i2c_msg *msg = &msgs[i];
 		bool rd = msg->flags & I2C_M_RD;
@@ -281,6 +305,187 @@ static const struct i2c_adapter_quirks sc18im704_quirks = {
 	.max_write_len = SC18IM704_FIFO_SIZE - 4,
 };
 
+static int sc18im704_gpio_read_port(struct sc18im704 *priv)
+{
+	static const u8 cmd[] = { SC18IM704_CMD_READ_GPIO, SC18IM704_CMD_STOP };
+	int ret;
+
+	ret = sc18im704_xchg(priv, cmd, sizeof(cmd), 1,
+			     sc18im704_timeout(priv, sizeof(cmd) + 1, 0, 0));
+	if (ret < 0)
+		return ret;
+
+	return ret == 1 ? priv->rx_buf[0] : -ETIMEDOUT;
+}
+
+static int sc18im704_gpio_write_port(struct sc18im704 *priv, u8 out)
+{
+	u8 cmd[] = { SC18IM704_CMD_WRITE_GPIO, out, SC18IM704_CMD_STOP };
+	int ret;
+
+	ret = sc18im704_send(priv, cmd, sizeof(cmd));
+	if (ret < 0)
+		return ret;
+
+	priv->gpio_out = out;
+
+	return 0;
+}
+
+static int sc18im704_gpio_write_conf(struct sc18im704 *priv, unsigned int off,
+				     u8 conf, u8 out)
+{
+	unsigned int shift = SC18IM704_GPIO_SHIFT(off);
+	u16 gpio_conf = (priv->gpio_conf & ~(SC18IM704_GPIO_CONF_MASK << shift)) |
+			conf << shift;
+	/* the output latch is written before the pin turns into an output */
+	u8 cmd[] = {
+		SC18IM704_CMD_WRITE_REG,
+		SC18IM704_REG_IO_STATE, out,
+		off < 4 ? SC18IM704_REG_PORT_CONF1 : SC18IM704_REG_PORT_CONF2,
+		off < 4 ? gpio_conf & 0xff : gpio_conf >> 8,
+		SC18IM704_CMD_STOP,
+	};
+	int ret;
+
+	ret = sc18im704_send(priv, cmd, sizeof(cmd));
+	if (ret < 0)
+		return ret;
+
+	priv->gpio_conf = gpio_conf;
+	priv->gpio_out = out;
+
+	return 0;
+}
+
+static int sc18im704_gpio_get_direction(struct gpio_chip *gc, unsigned int off)
+{
+	struct sc18im704 *priv = gpiochip_get_data(gc);
+
+	guard(mutex)(&priv->lock);
+
+	if ((priv->gpio_conf >> SC18IM704_GPIO_SHIFT(off)) & SC18IM704_GPIO_CONF_OUT)
+		return GPIO_LINE_DIRECTION_OUT;
+
+	return GPIO_LINE_DIRECTION_IN;
+}
+
+static int sc18im704_gpio_direction_input(struct gpio_chip *gc,
+					  unsigned int off)
+{
+	struct sc18im704 *priv = gpiochip_get_data(gc);
+
+	guard(mutex)(&priv->lock);
+
+	return sc18im704_gpio_write_conf(priv, off, SC18IM704_GPIO_CONF_IN,
+					 priv->gpio_out);
+}
+
+static int sc18im704_gpio_direction_output(struct gpio_chip *gc,
+					   unsigned int off, int val)
+{
+	struct sc18im704 *priv = gpiochip_get_data(gc);
+	u8 out;
+
+	guard(mutex)(&priv->lock);
+
+	out = val ? priv->gpio_out | BIT(off) : priv->gpio_out & ~BIT(off);
+
+	return sc18im704_gpio_write_conf(priv, off, SC18IM704_GPIO_CONF_OUT, out);
+}
+
+static int sc18im704_gpio_get(struct gpio_chip *gc, unsigned int off)
+{
+	struct sc18im704 *priv = gpiochip_get_data(gc);
+	int ret;
+
+	guard(mutex)(&priv->lock);
+
+	ret = sc18im704_gpio_read_port(priv);
+	if (ret < 0)
+		return ret;
+
+	return !!(ret & BIT(off));
+}
+
+static int sc18im704_gpio_get_multiple(struct gpio_chip *gc,
+				       unsigned long *mask, unsigned long *bits)
+{
+	struct sc18im704 *priv = gpiochip_get_data(gc);
+	int ret;
+
+	guard(mutex)(&priv->lock);
+
+	ret = sc18im704_gpio_read_port(priv);
+	if (ret < 0)
+		return ret;
+
+	*bits = ret & *mask;
+
+	return 0;
+}
+
+static int sc18im704_gpio_set(struct gpio_chip *gc, unsigned int off, int val)
+{
+	struct sc18im704 *priv = gpiochip_get_data(gc);
+
+	guard(mutex)(&priv->lock);
+
+	return sc18im704_gpio_write_port(priv, val ? priv->gpio_out | BIT(off) :
+						     priv->gpio_out & ~BIT(off));
+}
+
+static int sc18im704_gpio_set_multiple(struct gpio_chip *gc,
+				       unsigned long *mask, unsigned long *bits)
+{
+	struct sc18im704 *priv = gpiochip_get_data(gc);
+
+	guard(mutex)(&priv->lock);
+
+	return sc18im704_gpio_write_port(priv, (priv->gpio_out & ~*mask) |
+					       (*bits & *mask));
+}
+
+static int sc18im704_gpio_init(struct sc18im704 *priv)
+{
+	static const u8 cmd[] = {
+		SC18IM704_CMD_READ_REG,
+		SC18IM704_REG_PORT_CONF1,
+		SC18IM704_REG_PORT_CONF2,
+		SC18IM704_REG_IO_STATE,
+		SC18IM704_CMD_STOP,
+	};
+	struct device *dev = &priv->serdev->dev;
+	struct gpio_chip *gc = &priv->gc;
+	int ret;
+
+	ret = sc18im704_xchg(priv, cmd, sizeof(cmd), 3,
+			     sc18im704_timeout(priv, sizeof(cmd) + 3, 0, 0));
+	if (ret < 0)
+		return ret;
+	if (ret != 3)
+		return -ETIMEDOUT;
+
+	priv->gpio_conf = priv->rx_buf[0] | priv->rx_buf[1] << 8;
+	priv->gpio_out = priv->rx_buf[2];
+
+	gc->label = dev_name(dev);
+	gc->parent = dev;
+	gc->owner = THIS_MODULE;
+	gc->base = -1;
+	gc->ngpio = SC18IM704_NGPIO;
+	gc->can_sleep = true;
+	gc->get_direction = sc18im704_gpio_get_direction;
+	gc->direction_input = sc18im704_gpio_direction_input;
+	gc->direction_output = sc18im704_gpio_direction_output;
+	gc->get = sc18im704_gpio_get;
+	gc->get_multiple = sc18im704_gpio_get_multiple;
+	gc->set = sc18im704_gpio_set;
+	gc->set_multiple = sc18im704_gpio_set_multiple;
+
+	return devm_gpiochip_add_data(dev, gc, priv);
+}
+
 static void sc18im704_set_host_baud(struct sc18im704 *priv, unsigned int baud)
 {
 	serdev_device_set_baudrate(priv->serdev, baud);
@@ -379,6 +584,9 @@ static int sc18im704_probe(struct serdev_device *serdev)
 	priv->serdev = serdev;
 	priv->baud = SC18IM704_RESET_BAUD;
 	priv->i2c_hz = SC18IM704_I2C_CLK / (8 * SC18IM704_I2C_CLK_RESET);
+	ret = devm_mutex_init(dev, &priv->lock);
+	if (ret)
+		return ret;
 	spin_lock_init(&priv->rx_lock);
 	init_completion(&priv->rx_done);
 	serdev_device_set_drvdata(serdev, priv);
@@ -417,6 +625,10 @@ static int sc18im704_probe(struct serdev_device *serdev)
 	if (ret)
 		return ret;
 
+	ret = sc18im704_gpio_init(priv);
+	if (ret)
+		return ret;
+
 	priv->adap.owner = THIS_MODULE;
 	priv->adap.algo = &sc18im704_algo;
 	priv->adap.quirks = &sc18im704_quirks;
-- 
2.53.0

