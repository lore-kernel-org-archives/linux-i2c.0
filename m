Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.90
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797411927;
	b=KBIbN/PYael92fSP30FbyvMnHdgQEUtTUHnYLFQtehKaEg6CGwWtnBiRfsqvTlQKk/ZM
	 B28TMa+vwphUQojqgcOTOW+VHQcSOM/UHidlewd0gnVHMO2mTvFSb/0gDnJF3PM1qqE58
	 6Fw3xVssnSvSST5+XiHdG0YBcLH/HtoGOSClK0RAuuzKY6nx0iuM0wPIIlO3nUcdkx881
	 S0+k7HiVKGtkNYhxzzqWZp+XDdY1yl/CY5RHu7y73nFDqj+JnDzbpc9ed1bu/h2t/hcLA
	 D7HdIv2DYs2ALiAEQIAYnx4fo94fUziUwyp7iJV9Lc4x7UAZEYzvZZWPmRy+PAuJhyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411927;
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
	b=17xpof9DBvQa1oaX1zKpXHK8sECO2gTp6/w9cPkQPs7ptTy6fIirfgRh7cm00QIib4FG
	 AcFZjJYSpidUepqUk9SjxA1Cv2aFsNeGvmQNWNwedvUtpkNq4ubybDi4hSCicQlEHSJYR
	 6wZbbA2aWgZij14t4gaRT555k3Y+dTYqW54p/A+CCBHTTOOZR2zkQtiDoYlahk04CoHGJ
	 7xwr1gVAjy3lAx9EsgR1gBUhZzHeT8pWRmHv9RFoDv5nd6gTPfNJSxYqApNqWBmrrehsx
	 zVIbK5+3ZuoiryQ/qd2EFj1pTKnJy/GxuBGmn5GWrnTEFAwAP0csSEgiweHvmr6iQeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=axiado.com;
	spf=pass smtp.mailfrom=axiado.com;
	dkim=pass header.d=axiado.com header.i=@axiado.com header.a=rsa-sha256 header.s=selector1 header.b=oFsEyLDB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.90
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11023090.outbound.protection.outlook.com [40.93.196.90])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 069D1606A329;
	Wed, 16 Dec 2026 09:05:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 069D1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=axiado.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axiado.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=axiado.com header.i=@axiado.com header.a=rsa-sha256 header.s=selector1 header.b=oFsEyLDB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NIpOqJz3oho08M/1iTdYQV2vDgEz0PsR9RnK0ytwqKb0sPMiO7XvvgqukKSGy82GlVseSYWdDJ7ZuvbP5rHLCZrtmVlFaeEt7jMV/2rJ6ikSCdRTdzlFOyG4fpZQI9y2ZHcGlH9zLsuVuYPC5t0VuiLKLyYuQFq2hqRiz8JgGBEDePbkpCWLXCbZZMIBNKaRDrxTp9juhzviL1LNq08Z/azNvTKBxsGjb/+b/nbqnybSqiVu3KYtxTzg1XSTC7pO6Z0rR40Z+T9RTSIEgiinx6EQD6KAnmZNUV3FwVrVyP477/WyKONmobG9/hQJ/R7ekpycoLC6KRKWTDs4c+Hlvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HJwpUlfsvLzzv07byXV1cDFLzpC+Al5KEYkzwPLKU4k=;
 b=dEb2hwJnOSkXPD+z0t79cMd/Txx5bMj3j7PZTAyMR1mnfBZUkvCVacYJquUOHYjxXhSWsKD2uhU/4FetjWE509rBuCz88wL1rysgtsCIPC7xpTvZcozdsSTeIN1RfnF9cH3pxn4NXDfn4uNo9ay3gMXVmsV5Hifuens1V1rH7fGONZhGxBKUjECzxXffwuyH33J23zTfrQBVoq2oSlf2dnv3I+d0G+CuGTSWvMiKW9ZrtZQp8/YbsA7+8yhcaC/mcboObp1KEE9GVpvl2iJtTpaw21+tCIZ+AdeOX4NwXaw2NtJBny4W0wyxhcCEQiFm4PNcef3aIeN/I0IMgafZ3g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 64.62.143.114) smtp.rcpttodomain=amd.com smtp.mailfrom=axiado.com; dmarc=none
 action=none header.from=axiado.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axiado.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HJwpUlfsvLzzv07byXV1cDFLzpC+Al5KEYkzwPLKU4k=;
 b=oFsEyLDBFB3QuQCR1p4j3HF+H8G1VegQlDmmJFu8bEXW5YdOu9D4G/45tQburppCnMVDYPi3a2MfyAaUBFuhUUmb5CGnldUBVSyZ+VO9jozpDRevrBHaltkD4SNrR4nxl4mTMqDbLxToHhBeRuMacF0W4bth0vlvlNc6XmKsMiYCrv38Lt+qQhIjKLiiDldWc7alzu0J0TGPHIrWKp/8NX6rkIj/hzyUeAaMlI1pp5osGnulOsMEIZPoKpSk+bzhAtly/et5ZtpFwbRvxxGgGE+y4j2lgsJ8EpoLnhK7q39O6Vd4g0zbNE5Vrzv4gM0anuQIeG4EfrgJbzrayciqSw==
Received: from BL1PR13CA0097.namprd13.prod.outlook.com (2603:10b6:208:2b9::12)
 by LVUPR18MB988356.namprd18.prod.outlook.com (2603:10b6:408:3a2::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 09:05:22 +0000
Received: from BL4PEPF000003F3.namprd04.prod.outlook.com
 (2603:10b6:208:2b9:cafe::21) by BL1PR13CA0097.outlook.office365.com
 (2603:10b6:208:2b9::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Wed, 16
 Dec 2026 09:05:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 64.62.143.114) smtp.mailfrom=axiado.com; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axiado.com;
Received-SPF: Fail (protection.outlook.com: domain of axiado.com does not
 designate 64.62.143.114 as permitted sender) receiver=protection.outlook.com;
 client-ip=64.62.143.114; helo=smtp.corp.axiado.com;
Received: from smtp.corp.axiado.com (64.62.143.114) by
 BL4PEPF000003F3.mail.protection.outlook.com (10.167.249.7) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Wed, 16 Dec 2026 09:05:22 +0000
Received: from axz-uw1-build-vm02.corp.axiado.com (unknown [10.14.1.22])
	by smtp.corp.axiado.com (Postfix) with ESMTPS id 751ED40BFE04;
	Wed, 16 Dec 2026 01:05:21 -0800 (PST)
From: Swark Yang <syang@axiado.com>
Date: Wed, 16 Dec 2026 01:05:15 -0800
Subject: [PATCH v5 2/2] i2c: cadence: Add support for Axiado AX3000 and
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
Message-Id: <20261216-axiado-ax3000-cadence-i2c-support-v5-2-1bee67d20069@axiado.com>
References: <20261216-axiado-ax3000-cadence-i2c-support-v5-0-1bee67d20069@axiado.com>
In-Reply-To: <20261216-axiado-ax3000-cadence-i2c-support-v5-0-1bee67d20069@axiado.com>
To: Michal Simek <michal.simek@amd.com>, Andi Shyti <andi.shyti@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-i2c@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 openbmc@lists.ozlabs.org, Swark Yang <syang@axiado.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3319; i=syang@axiado.com;
 h=from:subject:message-id; bh=Pn4oOb91Iz99einIRGMX2Wn/xpQUSF0f5qkvWHhPUqg=;
 b=owGbwMvMwCHWlWK8+EozbyzjabUkhmylkMAvrtzutoK87ZuaGAULmgrS17DGXn72QHBb3eYg0
 9JfAvM7SlkYxDgYZMUUWb7qfMs/mat9r3PvylKYOaxMIEMYuDgFYCLJTxn+cETnriwJbw1ikJjf
 90V5V/mdpK60E/Llr0JX/TpqsfT8c4b/ecWqwvML1+TKT+X4V6N6QzlbKCzGLcVIboll7JqZYpU
 sAA==
X-Developer-Key: i=syang@axiado.com; a=openpgp;
 fpr=F52CF66FC96D2BDE89BDA9758A6433A3D4830D5D
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL4PEPF000003F3:EE_|LVUPR18MB988356:EE_
X-MS-Office365-Filtering-Correlation-Id: 100ae779-b176-4873-9883-08df5b53b728
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|23010399003|34070700014|1800799024|376014|7416014|18002099003|22082099003|10067099003|261022075727099003|261021121427099003|261026121527099003|261102123227099003|6133799003|261009223027099003|56012099006|261009221227099003|3023799007;
X-Microsoft-Antispam-Message-Info:
	eRaJPlaHb+kjUgsU7anRy1qCiw5VOrzgCsS5ozksrOob6BDLqrRY0GOaC64KSR0+MJwQOMhKMCo9SkM0Qn2JFX3J7/R00sjOA6noboT2/2iihXNipGQGm/ErghChEbngXjhsuzd4AvZuulrgO83nRRdZpCgJY0wiJGn7htIYZvqB3cCFhFyBkiTHkN3gfFgWTZjFrSppz5Dwvsxxt/9iKUVAupGuT8F14ajuHAWysDQQ/D92PHlNP8b4bs0pJJJiFpBH3bAXfo10YhSZWOi/i75SfcC6VIR63usXlHowqEsg8l/shKgqLDCf4tXPC0C/asPHf0ceXPnOICD1kQ4Ut5qZE+LxsU5nH9/eEL3pEb2FZEcDbnVd6kSxi1c9xEFxrautHp3jLUEXrsW9kYq+hifXIOH8PAtkKQfXyNzokhRv6AbMfTvykwanaFJJHjTAFtiJNI//GEerEAn7JV5BCAuLOg6LUVxnRBqIfa/iJuBE2/xKNY4eP+pUC+qwRYO9nt72mpzFhrbgVgLMMPx8pmPUO8WZv2aX6Bh4L9QjOhKQCfF/hRMKvRh5oGaoTvj7OnW5z/zxpUULpFIYYi1i8CoQGdRJuJRGLz6C6C1GXf/BSdsb+rsoVOYrboOaozmloluYGCVjbj3P1NBlfHegErkWWJ0X0kcsQ0hP/5kDA5xRCG/HENMi5W1ZNWO5NML+RNYyaJQ6oSHIl5FGnPmopw==
X-Forefront-Antispam-Report:
	CIP:64.62.143.114;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:smtp.corp.axiado.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(34070700014)(1800799024)(376014)(7416014)(18002099003)(22082099003)(10067099003)(261022075727099003)(261021121427099003)(261026121527099003)(261102123227099003)(6133799003)(261009223027099003)(56012099006)(261009221227099003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	94HuS5Yup4GoTrH5iaKow16EhQZ/j3LjR7R2FygYUMj0idoOsJWzHSpnTqMk8LC5oRmoYkY+zAWvtwyADmRoPQwftbJbVlXZwD4BOK+v7Iy9J0XnWsRwH6cKGKiFxJwzhAmL12VxcFwqN4AUvZANj+0zCZ8bWkCoYNxzSu5DfH4sVRYNN8E51C7imoS0I22jLmNWScEwxfQGSrts7ZqYGKQCx1bu0Qm74RRjxyUa75nA2QYkOgsRYMDSDz7orO5YAPMesA3kbOqRt0rG5NNl7/D0jJN0meH+1nI6tVm1267Dzh629kUOi1U54ljwzYrDwsk93z2Dc/qLkEWYh4zHXwhQkpbqA77RGKig2tABQoVOU+cGXERY4ArjqGT6qLc3nF+B0otTIxrzIDBlWGRR1Z88ur6LNK3YrAGW5h5ReMMi9pvM52gfxI/LKDOSQhmt
X-OriginatorOrg: axiado.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 09:05:22.1493
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 100ae779-b176-4873-9883-08df5b53b728
X-MS-Exchange-CrossTenant-Id: ff2db17c-4338-408e-9036-2dee8e3e17d7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=ff2db17c-4338-408e-9036-2dee8e3e17d7;Ip=[64.62.143.114];Helo=[smtp.corp.axiado.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL4PEPF000003F3.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LVUPR18MB988356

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

