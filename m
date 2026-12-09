Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.121
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796795886;
	b=y9l3VvPdSkJP2/0EbKbKXNmaJfNASNZozUX/yXplDTHTzjW4locdlNrMKYwmv5Fx9wtM
	 dTdXkhR90UZRHsH2FyNJ1fjvro/lhIG8CkRmrZi2rldZH9ZZ3Fr+svabc0vjQ+iZhZDJ8
	 3RcKR4GvTVjESK33WaaX6KOwsW+EDLDd58KpUgpONLvI1YxdFMZeKVUM/hhENpUsbZzmw
	 0i1nqp7kxYFEUdzqBCjlCH9Zg9ot7TASa7vrYD46TyXP4zkvjFgRgPnGuTxh6TZsEFBZt
	 Yuu3Vj+itmEHfyUcgZjZqnx6fkwpeqS3LbkvRH3+HZLH52f3kGVLl9JNfGTlLh0qD8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795886;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-EOPAttributedMessage:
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
	bh=HJwpUlfsvLzzv07byXV1cDFLzpC+Al5KEYkzwPLKU4k=;
	b=1RcwAK7A63UL+aV7AGqRX0x6vLUZ+jm/gUzsE66jXSuvNPxFBeJLiGDqCAlEZyi36Eg4
	 lB2CwtFXqMQzz5tytlr8Ih/XD0TSPJlH7Ekg1aW/vzyBENhzbA34OL0lM7dvjgUqXKVWS
	 tcEX2w1QV0ClgrKOnlzzaYgTaaubkR8DnXtd3LEhifGl66jl2MaA3G39tZ8HBt6Dm1XIJ
	 w7XRAQMKKclRp0C4xc1c4bWzfiFKHW1x2FTuKOGN/xocFCMC1zqgs1160Ado2v7Tsr5Ua
	 ZF3w36G00zW1Zb6YgQXRdgp+Wok+taNN83gpymuLlBSVFugCvIA213HrohqnqwRvLjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=axiado.com;
	spf=pass smtp.mailfrom=axiado.com;
	dkim=pass header.d=axiado.com header.i=@axiado.com header.a=rsa-sha256 header.s=selector1 header.b=gmLWD1kY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.121
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11023121.outbound.protection.outlook.com [40.93.201.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCC9A606A32D;
	Wed,  9 Dec 2026 05:58:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCC9A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=axiado.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axiado.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=axiado.com header.i=@axiado.com header.a=rsa-sha256 header.s=selector1 header.b=gmLWD1kY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fH2ETrwYGofyDyWs1aoaoDznKl2F3DiO3aH6uu5wdGG6xF5lAXj7Yb3B5gr8sVpN6Aal+Z/Rq5HXQexq6iEA/8qi8K8AuhelA/nKIeF/5VjeDCq9VcbSmyfqV5Qnen1Iu+liGudvB43NZ24EoAlGLvX/2AfngTuLLjllJwXc6l+65cQv3F63G6US5Sp2/19s/wEOMVYCyexrMHmrSa6v3ZbQyY30cTANuY1gELL25ZgzLBJbW7qJQGQFU6DgTTnd+EN+f7j6GjFRNW+GLCCQeMEZ/ucW0Yhz4qGNY28lfFsKe/8jFy67BXXxTghnP/u7UrA7QI0jMU7errOASOYIJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HJwpUlfsvLzzv07byXV1cDFLzpC+Al5KEYkzwPLKU4k=;
 b=NJAtRxA70sHzBfj88U/EZOK2u+Yis8Gv7ucNd5yinHZ1p0tyydHs7ZGKyMD1u6oCHNfn9CDgbnST5+t52eqnIMX0PabdBMPmnrCenEzQv+8J1IrXj5cl4ZiMLVjmx8v1tmSppp9YN2FT2WlxDyaHqjtkiAbnr3gbonx2/NToX1nwiiug4U4eiy8hWK/nQhfAapUAHquZRBCvuZCtEumqZxStBfEjxH+qAP3B5K+8oYfXl2fRxAB9lyUrMg36hEOKGy7Jj1RxhYbVxZ1kpDUe1x19uOkmOT+LfYuiLpG+6owdt0CYVu8XaX9Hg/v3+P6KL2CxLtrt2w77W92yFqFtnQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 64.62.143.114) smtp.rcpttodomain=amd.com smtp.mailfrom=axiado.com; dmarc=none
 action=none header.from=axiado.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axiado.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HJwpUlfsvLzzv07byXV1cDFLzpC+Al5KEYkzwPLKU4k=;
 b=gmLWD1kYpIHFmf/tLzA200zNgUCnG9jmLc4RPuGyO+B8LYsGCA3u8L0OGC/w0T337igi/UFoHh11LgUIoRA89jcz2sapUApWe2Vwf9AqEWcFxEt5Wu+vuX5n7LJEEQtoXGZprLFTMqnD6TQIOUryVCDgfDQrGcoa8+yyR/8DSO6+fqS74tDwOs8c8vpX4h1nftoRSAfjhiZtSkOQoVBPJvRwJ9FANS7J/sLpPCKZyIpb2bee58kOHIqmXGWyYc6zWbu20PXKesjJ7Ela9B6DWMNW3SuxNhaLW3Hu9nu/fZCIoQ0FqAM28SXR4N/J3VwAnk3/PCu3WFUO46oRC+hKsA==
Received: from BN1PR10CA0028.namprd10.prod.outlook.com (2603:10b6:408:e0::33)
 by LV0PR18MB927530.namprd18.prod.outlook.com (2603:10b6:408:343::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 05:58:01 +0000
Received: from MN1PEPF000793FA.namprd05.prod.outlook.com
 (2603:10b6:408:e0:cafe::8b) by BN1PR10CA0028.outlook.office365.com
 (2603:10b6:408:e0::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 05:58:01 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 64.62.143.114) smtp.mailfrom=axiado.com; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axiado.com;
Received-SPF: Fail (protection.outlook.com: domain of axiado.com does not
 designate 64.62.143.114 as permitted sender) receiver=protection.outlook.com;
 client-ip=64.62.143.114; helo=smtp.corp.axiado.com;
Received: from smtp.corp.axiado.com (64.62.143.114) by
 MN1PEPF000793FA.mail.protection.outlook.com (10.167.249.196) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 05:58:00 +0000
Received: from axz-uw1-build-vm02.corp.axiado.com (unknown [10.14.1.22])
	by smtp.corp.axiado.com (Postfix) with ESMTPS id 0BA724186B59;
	Tue,  8 Dec 2026 21:58:00 -0800 (PST)
From: Swark Yang <syang@axiado.com>
Date: Tue, 08 Dec 2026 21:57:58 -0800
Subject: [PATCH v4 2/2] i2c: cadence: Add support for Axiado AX3000 and
 AX3005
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
Message-Id: <20261208-axiado-ax3000-cadence-i2c-support-v4-2-88e9e6f020f3@axiado.com>
References: <20261208-axiado-ax3000-cadence-i2c-support-v4-0-88e9e6f020f3@axiado.com>
In-Reply-To: <20261208-axiado-ax3000-cadence-i2c-support-v4-0-88e9e6f020f3@axiado.com>
To: Michal Simek <michal.simek@amd.com>, Andi Shyti <andi.shyti@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-i2c@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 openbmc@lists.ozlabs.org, Swark Yang <syang@axiado.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3319; i=syang@axiado.com;
 h=from:subject:message-id; bh=Pn4oOb91Iz99einIRGMX2Wn/xpQUSF0f5qkvWHhPUqg=;
 b=owGbwMvMwCHWlWK8+EozbyzjabUkhmyJt8/XmCpwf1in2JS4z3FtZEWSQuyaW61svFfsQtj/n
 Exnv5LRUcrCIMbBICumyPJV51v+yVzte517V5bCzGFlAhnCwMUpABMRM2FkWPSynItpqobaxAPP
 tA2tnuwQv1b+gWtVv222iJz879W58YwMM0o2f/X6zrppdZxp1I36CwkyU6c57n7ud6fzZX71vAs
 rWQE=
X-Developer-Key: i=syang@axiado.com; a=openpgp;
 fpr=F52CF66FC96D2BDE89BDA9758A6433A3D4830D5D
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN1PEPF000793FA:EE_|LV0PR18MB927530:EE_
X-MS-Office365-Filtering-Correlation-Id: af85016c-6cd6-4e5a-3747-08df55b961df
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|7416014|376014|82310400026|22082099003|18002099003|10067099003|261021121427099003|56012099006|261022075727099003|261102123227099003|261026121527099003|261009221227099003|261009223027099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	4GC9vAjpoYdwXVqCy+ne8tGLr79g0tV6QcPFdnUJhwz3O4g953LhxD2jGvCHGBJE0/lJ8S4y8uBHZAhuSk33AMxTBIuxl/QYCFq7ZIQEzaJBFvAdfRqbc/2iJY6bjTM7XUMxW3rgD8/UeZ7O26rXMHQhZJmrv+Cofa/ZYSXsTJCyFeFMIuee5C3qstmTlvGxlhWh+cS9pROdIvu6l/mjG/3msf5QGZTZ2p5DuTDdaj1yhd87opHMZU2uibrdaXesXzOLzhHznB+e1qJ6j3511mPImWhMkZSBZVHYI1Kx5IxPkV7haJHIYkT1urDYCLU8It0CyjuGIK06I0piQeZX6gtO8UL1H3yYPS5SRhYetFpXTT8IuLwPq9YngFuT7lTXwh8BoKZOINlw//VAk9KHfqUSd2/HAELopFMhmbfJLVrVhu9ZrQ7htUx8RnbYxIk3iyqHkoq7XvMPLRUNqYqEdujs1sUaq4SprjtXC50Dmu+CGgk+LoCisSkwHs8FouLzHAxjqFJBLLVtPYDnSEpLn+HrEfGBPBDZnOSeWM6bLJ2XAeEKoJP4cBljY/nJWozK9DDUM2rR3theB0mKLU6swWpktFQ2C0IzribvnDWkgMI4dt2RkZA3Y14+N4Te4awbwE/aQ5nvLO83JixxgFpo+eyuuQ5DkJl49SCnAAMYyadK1wJZoPb561HeeStdh333qVNyldj1ANS5nvk6+PPENg==
X-Forefront-Antispam-Report:
	CIP:64.62.143.114;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:smtp.corp.axiado.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(7416014)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(261021121427099003)(56012099006)(261022075727099003)(261102123227099003)(261026121527099003)(261009221227099003)(261009223027099003)(6133799003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	CJT5nXv7FGiUeKcaoH9kaao54seykysjmaRWMgw1mWMz8z+joQpdpjjKxI02TNzPWaaGOpGD/nyqdweek0wywpYC/0Tvkeb5+DO9nyQh4tpH1aU5bg90ur45nVOA5OOZYiez5jHk86m4LuVK5wLEKq8/CRRDWIPRLFAm+9ckm/lnLAOrmIFAchi1WM2cm4Q+41+9gf6TnPHY3YpKcyd5Cgm/ZrQkpR1jFtoYf3WBhtAx3VxMro4BOIGV+2+7SDXX/ycOggNF22wnIZhfjfyYAvClYI8q7SO0Ux4hRTyH9SBezXVYJv0vz/eXZEIc5yS+N3m7YhP5pMOgwlKpEasGBZbZrFCZPJz9AwOAQhfLY5f4blw3duSLjtHnBLSxSDEF67+eRjW0cp8CQYDLAdi1YDfu4zjeY1pAPJ+jPThnRgeWfscFS5yeAjMZenxkRA+u
X-OriginatorOrg: axiado.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 05:58:00.7567
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: af85016c-6cd6-4e5a-3747-08df55b961df
X-MS-Exchange-CrossTenant-Id: ff2db17c-4338-408e-9036-2dee8e3e17d7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=ff2db17c-4338-408e-9036-2dee8e3e17d7;Ip=[64.62.143.114];Helo=[smtp.corp.axiado.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MN1PEPF000793FA.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR18MB927530

The Axiado AX3000 and AX3005 SoCs integrate a Cadence I2C controller
that supports SMBus Quick Write.

Match the "axiado,ax3000-i2c" and "axiado,ax3005-i2c" compatibles and
add a new quirk CDNS_I2C_ENABLE_SMBUS_QUICK to enable this
functionality. This allows the controller to support
I2C_FUNC_SMBUS_QUICK, enabling features such as bus scanning
via SMBus Quick Write.

Additionally, enabling SMBus Quick emulation in the I2C core exposes
the controller to potential 0-length reads. Because the Cadence IP
does not natively support 0-length reads (writing 0 to the transfer
size register leaves the hardware in an unsupported state), also
populate the adapter quirks with I2C_AQ_NO_ZERO_LEN_READ.
This ensures 0-length reads are safely rejected by the core, preventing
potential bus hangs.

Signed-off-by: Swark Yang <syang@axiado.com>
---
 drivers/i2c/busses/i2c-cadence.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/drivers/i2c/busses/i2c-cadence.c b/drivers/i2c/busses/i2c-cadence.c
index 0c6887da47d1..8c595d155e81 100644
--- a/drivers/i2c/busses/i2c-cadence.c
+++ b/drivers/i2c/busses/i2c-cadence.c
@@ -128,6 +128,7 @@
 #define CDNS_I2C_TIMEOUT_MAX	0xFF
 
 #define CDNS_I2C_BROKEN_HOLD_BIT	BIT(0)
+#define CDNS_I2C_ENABLE_SMBUS_QUICK	BIT(1)
 #define CDNS_I2C_POLL_US	100000
 #define CDNS_I2C_POLL_US_ATOMIC	10
 #define CDNS_I2C_TIMEOUT_US	500000
@@ -1175,10 +1176,14 @@ static int cdns_i2c_master_xfer_atomic(struct i2c_adapter *adap, struct i2c_msg
  */
 static u32 cdns_i2c_func(struct i2c_adapter *adap)
 {
+	struct cdns_i2c *id = adap->algo_data;
 	u32 func = I2C_FUNC_I2C | I2C_FUNC_10BIT_ADDR |
 			(I2C_FUNC_SMBUS_EMUL & ~I2C_FUNC_SMBUS_QUICK) |
 			I2C_FUNC_SMBUS_BLOCK_DATA;
 
+	if (id->quirks & CDNS_I2C_ENABLE_SMBUS_QUICK)
+		func |= I2C_FUNC_SMBUS_QUICK;
+
 #if IS_ENABLED(CONFIG_I2C_SLAVE)
 	func |= I2C_FUNC_SLAVE;
 #endif
@@ -1442,9 +1447,25 @@ static const struct cdns_platform_data r1p10_i2c_def = {
 	.quirks = CDNS_I2C_BROKEN_HOLD_BIT,
 };
 
+static const struct cdns_platform_data ax3000_i2c_def = {
+	.quirks = CDNS_I2C_ENABLE_SMBUS_QUICK,
+};
+
+/*
+ * The controller does not support zero-length reads. Enabling SMBus Quick
+ * commands would otherwise let the core emulate a Quick read as a zero-length
+ * read message, which writes 0 to the transfer size register and leaves the
+ * hardware in an unsupported state. Reject such transfers in the core.
+ */
+static const struct i2c_adapter_quirks cdns_i2c_quirks = {
+	.flags = I2C_AQ_NO_ZERO_LEN_READ,
+};
+
 static const struct of_device_id cdns_i2c_of_match[] = {
 	{ .compatible = "cdns,i2c-r1p10", .data = &r1p10_i2c_def },
 	{ .compatible = "cdns,i2c-r1p14",},
+	{ .compatible = "axiado,ax3000-i2c", .data = &ax3000_i2c_def },
+	{ .compatible = "axiado,ax3005-i2c", .data = &ax3000_i2c_def },
 	{ /* end of table */ }
 };
 MODULE_DEVICE_TABLE(of, cdns_i2c_of_match);
@@ -1510,6 +1531,9 @@ static int cdns_i2c_probe(struct platform_device *pdev)
 		id->quirks = data->quirks;
 	}
 
+	if (id->quirks & CDNS_I2C_ENABLE_SMBUS_QUICK)
+		id->adap.quirks = &cdns_i2c_quirks;
+
 	id->rinfo.pinctrl = devm_pinctrl_get(&pdev->dev);
 	if (IS_ERR(id->rinfo.pinctrl)) {
 		int err = PTR_ERR(id->rinfo.pinctrl);

-- 
2.34.1

