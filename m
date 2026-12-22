Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.71
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797982966;
	b=bd2Uuumds95YeqI4vk6JWTki+EAyIokaBxHJb8Ufg9o/hMxV7meDSvV9e+YwcuooGPH4
	 yf3gUov3At46UD35ClWRSdy3kiA/A1KPQzayH3hgo7hlJKMKG22dayaPKrnEiBkwsSOAB
	 E7qz0tYCT51SnyNgruDJbs9oNK0M9oqOpXcVGn+C/bqM82vjbVdnfFM+urpDZblbr4xv/
	 q6mfa3QRdztSXtO04zPYA1I2W0BeVxktJ9CRttLxMVu/I76VwnYSGm0O6DZBy5BWohg+D
	 Se037E8cZIWYYbAm3ChSEPIItBnGybcCqmMeEI6Yv2RRFnCeN0hKGdP/NsxVXtQZy9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797982966;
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
	bh=zQogYTSamcY3C6QmSERDFed+WERSAiNJiNeY6eiHxQY=;
	b=q6F7RkNJtYXXN/J4THambSc52iEYi1VDGVqeX3ZB8PpzfQCRNO9/QQbW0ANCYQxD05sT
	 LYYWaLkH+u7sM2oVXCCVssiRlfdDKwqYTw2SUXHaUFzsuHD6QxP0ynybGSlRh07p15VdW
	 6lSZDW015ijLe/Bx4WpsdPEIAaaPldEyavwBN8vGGSpr+ihgazHj3ZxtPhH4wbKy+PFVT
	 uZ0uZ5BrAIy/2BFsfIhauTGoMMA8B1WcvccCaglYDL22zpE/ebEkt/9n6mKlU8F9V9YiX
	 l5u2TZqwUPSRcSxvlkEvT/XXAvEYsgdmiNRxzbfE9CcNaZeOxLnsbZeHhjPkX/3/tcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leica-geosystems.com;
	spf=fail smtp.mailfrom=leica-geosystems.com;
	dkim=pass header.d=leica-geosystems.com header.i=@leica-geosystems.com header.a=rsa-sha256 header.s=selector1 header.b=Yip2pi92;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.71
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013071.outbound.protection.outlook.com [52.101.83.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9043A606A33C;
	Tue, 22 Dec 2026 23:42:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9043A606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=leica-geosystems.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=leica-geosystems.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=leica-geosystems.com header.i=@leica-geosystems.com header.a=rsa-sha256 header.s=selector1 header.b=Yip2pi92
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=J+iTHE/gOOSBz1gyI6QhQ2zfRYGDwfj7Vl/KVWT0SEa0/uBNBwocJNGgRfoJSGSH3QbAF2vDjWa9hjH3mE1Ws5jhFNENpYZPvETOglgya+T1oECStcVRk6UYoqdbf2aDPDClxKbnHatSKD/0Lp93NUV3SUDr6qYk6TGY55jP+IUnsddq3pV/oe4MTpUQtUFMUummEpfM0giJpJjRSfDRpvydTBRxPMwzWqveoDkGak8pShF69MjwxJNn3XNlYJgYGFhP8Bl+4geEjFITcG+ktlJ0bP1QT9iD/wyicTHnXj0d/wZqEBx3quFaZcZzN6KCsbYDoCDPLX9gFoWhzS+H2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zQogYTSamcY3C6QmSERDFed+WERSAiNJiNeY6eiHxQY=;
 b=PDg+aUKVEBNHvJOmhDHLbYjNrHKLtMS2PniutQb5chpGd96f83B8LfTOEFW/wIWJ1k3tZg2xAyIlL/qAE4UH6OLNIVij7yY+JZpaqDrBlWzVJF4Ug+a+mr4DaKenk01poEmMbiUC84PpntLHHceNYtRIz7oRxPEdt5YovWvez97wqfe4ZfNBAYPzkRoUjYj6Ss1jSY3bfqeE5ayF1mZVowWYxvC1Uc3EQ2KiXuucH1v3xZobyLTo5r5dkGh1BHTVBCTw17LTN4Xn8Pn2ErBv8uYc5OvuU/3UJSxS8q6Z/HK/ep8YjyRUb1g3PrbWe8fiqY2wFiOdeoDHL75TQGqokw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 193.8.40.99) smtp.rcpttodomain=vger.kernel.org
 smtp.mailfrom=leica-geosystems.com; dmarc=pass (p=reject sp=reject pct=100)
 action=none header.from=leica-geosystems.com; dkim=none (message not signed);
 arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=leica-geosystems.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zQogYTSamcY3C6QmSERDFed+WERSAiNJiNeY6eiHxQY=;
 b=Yip2pi92gQLEyue/GuQRckaZpo8w50cdqwQk9ESNmfi/by0+o11e396H6MKNLjmUQHDIe2G+L9/gqIhih5RZFOx9KOUD+CdkuaWBjpgtlAEQy4bM4I7geRSpOmtsS71ObGpJ62AZctdvm5yytFJ6C8nlij5VDnw5uYfcE5KTpGk=
Received: from AM6PR05CA0035.eurprd05.prod.outlook.com (2603:10a6:20b:56::14)
 by AM9PR06MB7858.eurprd06.prod.outlook.com (2603:10a6:20b:3a7::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 23:42:41 +0000
Received: from AM7PEPF00000051.EURPRD83.prod.outlook.com
 (2603:10a6:20b:56:cafe::86) by AM6PR05CA0035.outlook.office365.com
 (2603:10a6:20b:56::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend
 Transport; Tue, 22 Dec 2026 23:42:41 +0000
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
 15.21.779.0 via Frontend Transport; Tue, 22 Dec 2026 23:42:39 +0000
Received: from aherlnxbspsrv01.lgs-net.com ([10.61.228.61]) by hexagon.com with Microsoft SMTPSVC(10.0.17763.1697);
	 Wed, 23 Dec 2026 00:42:37 +0100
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
Subject: [PATCH 1/3] dt-bindings: i2c: add NXP SC18IM704 UART to I2C bus bridge
Date: Tue, 22 Dec 2026 23:42:35 +0000
Message-ID: <20261222234237.4193143-2-johannes.schneider@leica-geosystems.com>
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
X-OriginalArrivalTime: 22 Dec 2026 23:42:37.0997 (UTC) FILETIME=[207AF5D0:01DD926E]
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM7PEPF00000051:EE_|AM9PR06MB7858:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 6671fc0d-6823-4904-1c80-08df608543f7
X-SET-LOWER-SCL-SCANNER: YES
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|56012099006|11063799006|13003099007|3023799007|22082099003|18002099003|261102123227099003|261026140227099003|261026121527099003|261028144727099003|261021121427099003|261009223027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	iotbcvvGzQhGMhF6rah3zhalbAL7HavYJ2Tx/uw5MapCIjX/T9TE2u7O5cPS6U9vA6gRG3aRKlExiBtPZGPBEogp4fyrNY8T0826Bn+Ob0R/agYdt7lFFXtoZ0TJZfTtRch+/rOqEHiEr4D+qpEYRhJNHsv141K/xkmzugPAP7Oznz8a/F3WF9KkkmK+TJQjDEA5iSYbSnmmXHsDvlogHOnJqxkZ3B+SEInPU7zkGnr5nwiuPo+Kdz1mu0nGodCLmCEdwV1uRNDybG2AT+00Lzvtot37XUbCJuuhbKPYsO52+VNcJ3x1Q5G72zEtcXy9JfkA9/sTfYJSYL6tjS3S6ylLSuAVVjvrAxU/XouRLu+sFFX0ZhkHOkCIARQKZ6GSFUooQBvbN7vDdY8g8uB40KE0wEImwykGWTuHiq/DPFuAyfqo5Rv2rUGg5uOjoofXoM4RYzPzxb5xGbDkC7uXyfJ4cLxCdPzYzrfzUIr7Pd5nUhOgnE6CYy3CoOm+ebMPamiHHWgxS2irHPxJVr4ojU7kNf/vwUNwgUku5A+r0tjP09kNZgHOZuKyG0rVP3SUrPE9yc/zQJTwyyo5tCpvMUmkmUuibqLicVW3wItQ5q8uxsXirdL6m8OJGdxu1vbmN5DY92NS/oB6EezQ9oVu6A==
X-Forefront-Antispam-Report:
	CIP:193.8.40.99;CTRY:CH;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:hexagon.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(56012099006)(11063799006)(13003099007)(3023799007)(22082099003)(18002099003)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021121427099003)(261009223027099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	J4qdytLE3ikNQ6of+VHRyEmginTC3GqogoGml7wv1YEkwAMnqe92vgHBsrFLtVHFXsbV89e/5GEBEAIO6ZzyAzuvPmBD9sn8pC1C77MEpBFozBwwwDhmry58tky/W+rSTC5ArNCS3xjXuGpprq7TOf/rBAevlqo97RT3aogclNvAKFFm0MW6l7U6XE+P4tbJadFDvv3mp5JkbQ04mfWgNm97fM1mS04XG+uDyd5VoXjywNdXKtaU3mJ/SbEK4V15gs9jKa0FZR+qg0yreUOsHV2Ii2XbdGK+yT+LFZRZ9mm/djdYGdF2uUDAzAS33Zx5jWnF6FvZe9Wt+aoBnK8s9TJEk7UWmw9AGz2j2Hjlfso6541azkU6FsMsvvrXZShpE+HCyJAWEX9MjFgT56uwLHKewiTvccFNxgaRnhiPH/X5UJ6RKMOuocOqCcpmrCUA
X-OriginatorOrg: leica-geosystems.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 23:42:39.6133
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6671fc0d-6823-4904-1c80-08df608543f7
X-MS-Exchange-CrossTenant-Id: 1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a;Ip=[193.8.40.99];Helo=[hexagon.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AM7PEPF00000051.EURPRD83.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR06MB7858

The SC18IM704 is an I2C bus controller that a host drives over a UART
with an ASCII command protocol, and has eight GPIOs, described as a GPIO
controller. It is a child of the UART it is connected to.

max-speed is the baud rate the driver switches the bridge to after
reset; without it the bridge stays at its reset rate of 9600 baud.
clock-frequency is bounded by the bridge's divider range, 7.4 kHz to
375 kHz.

Signed-off-by: Johannes Schneider <johannes.schneider@leica-geosystems.com>
---
 .../bindings/i2c/nxp,sc18im704.yaml           | 75 +++++++++++++++++++
 MAINTAINERS                                   |  6 ++
 2 files changed, 81 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/i2c/nxp,sc18im704.yaml

diff --git a/Documentation/devicetree/bindings/i2c/nxp,sc18im704.yaml b/Documentation/devicetree/bindings/i2c/nxp,sc18im704.yaml
new file mode 100644
index 000000000000..1fe86978e57e
--- /dev/null
+++ b/Documentation/devicetree/bindings/i2c/nxp,sc18im704.yaml
@@ -0,0 +1,75 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/i2c/nxp,sc18im704.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: NXP SC18IM704 UART to I2C bus bridge
+
+maintainers:
+  - Johannes Schneider <johannes.schneider@leica-geosystems.com>
+
+description:
+  I2C bus controller with eight GPIOs, driven through an ASCII command
+  protocol over a UART. The bridge is a child node of the UART it is
+  connected to.
+
+allOf:
+  - $ref: /schemas/i2c/i2c-controller.yaml#
+  - $ref: /schemas/serial/serial-peripheral-props.yaml#
+
+properties:
+  compatible:
+    const: nxp,sc18im704
+
+  clock-frequency:
+    minimum: 7353
+    maximum: 400000
+    default: 100000
+
+  max-speed:
+    description:
+      UART baud rate to switch the bridge to. Without it the bridge stays at
+      its reset rate of 9600 baud.
+    enum: [9600, 19200, 38400, 57600, 115200, 230400, 460800]
+
+  reset-gpios:
+    maxItems: 1
+
+  gpio-controller: true
+
+  '#gpio-cells':
+    const: 2
+
+  gpio-line-names:
+    minItems: 1
+    maxItems: 8
+
+required:
+  - compatible
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    serial {
+        i2c {
+            compatible = "nxp,sc18im704";
+            max-speed = <115200>;
+            clock-frequency = <100000>;
+            reset-gpios = <&gpio1 5 GPIO_ACTIVE_LOW>;
+            gpio-controller;
+            #gpio-cells = <2>;
+            gpio-line-names = "OC_FAULT", "AL_PWR_EN", "LED",
+                              "HW_VER2", "HW_VER1", "HW_VER0";
+            #address-cells = <1>;
+            #size-cells = <0>;
+
+            eeprom@50 {
+                compatible = "atmel,24c02";
+                reg = <0x50>;
+            };
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index e73a0dd44097..b4374d8cf786 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -20487,6 +20487,12 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/extcon/extcon-ptn5150.yaml
 F:	drivers/extcon/extcon-ptn5150.c
 
+NXP SC18IM704 UART TO I2C BUS BRIDGE DRIVER
+M:	Johannes Schneider <johannes.schneider@leica-geosystems.com>
+L:	linux-i2c@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/i2c/nxp,sc18im704.yaml
+
 NXP SGTL5000 DRIVER
 M:	Fabio Estevam <festevam@gmail.com>
 L:	linux-sound@vger.kernel.org
-- 
2.53.0

