Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797982964;
	b=PMZ9h68Yrwp2d2mUruptHpc9cX9uODrm3Wz7MI6n6KHagdgHB1T43vP9NaIgU5a5TB/z
	 MJDDfMdiP0ByWFAFLnwSIRYjLUWxzAQ15zGM0Sni9l3DeT91ykVbHRcrANMnU4QuXIODn
	 SR8WjyKFqRk7m1rsOEHeSSnmkOLcBHDLRFqinqR8Vb21vogNU/c7fVqi1GnmU0p6QfyVF
	 EcG2vVG0H9eGm16FR8JQHoxw3fS7mUu9UvsHSapeWQg/aODJGQltIZaCpnj2TI7KhW2Hl
	 6vP+3qhjCIYgFfR8YH+piBF8usMZdqkKmAZT7oBJRJ+x/fRE2pXl8A8cXSTo8xkPmpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797982964;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-OriginalArrivalTime:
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
	bh=eTghRKpTTsSbWvi+K8YtUH31wbu3ta6VaUKP/54NoDQ=;
	b=blnIsdUDrJeOqvoSyAJTsSq1MgwyIGa1+gelsrK+j6MyKFTB/i73rGvUQv/1qvTacmUt
	 R33/1l/S7cd//SrCkiv8pHLhtEn2aSaXklSww9v6T2tfFoB8koW608auoXBYG+IIWFYue
	 4wNiuDyR9diIboojwB+H49aV1dNyFC5J4S5AVGftKYqItRdGFVMAfXkCAPl7QTfYCa7e/
	 rN3CTrHnOmkXKHF/VlQQM4ZS9Rajw0KhwdFcjtO58v/DJIkuQnJRivUD1ARtxj0qu92s5
	 9n+LpqSpTVVfBz7A4IleHQOdr9K5Yu4Gb4F+gGnpfXb5okGvDevYnitCtd/KhnMZNGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leica-geosystems.com;
	spf=fail smtp.mailfrom=leica-geosystems.com;
	dkim=pass header.d=leica-geosystems.com header.i=@leica-geosystems.com header.a=rsa-sha256 header.s=selector1 header.b=PqhMyOzz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.12
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010012.outbound.protection.outlook.com [52.101.69.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E4FA606A31A;
	Tue, 22 Dec 2026 23:42:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E4FA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=leica-geosystems.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=leica-geosystems.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=leica-geosystems.com header.i=@leica-geosystems.com header.a=rsa-sha256 header.s=selector1 header.b=PqhMyOzz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hpaSN44e7szEoJN5sxcMdyA/uRAAhdA8L6kV8SoIZ2twvbdGUWEKonSs+qqmAhOeKTyavwvYU2q8eDzjGYVLb8KkFe49R7p7Fsbw9AjlzyCqlBpMFvAfcRYsNuml+YQI6tts3B347I/31efBGuOzO6Csm1phy+veAJAjh1fx881KDxT/yg7PJMxxNc+lpTgDc0HjpAd8TCVtp/IC0EWvO2pyDqk9AWI3EeLfiwkyu1P0BKHyU9y8FbKZzRfuPb6QCKCm0EsoJYgEfmNLKbUl4EsyhkhVWcBbjjqoSycoAa3XQgqWJLaoVhpHQedtcJJfxv6FG4OT07V4bXQ+R1huAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eTghRKpTTsSbWvi+K8YtUH31wbu3ta6VaUKP/54NoDQ=;
 b=WyIgNG56+RBJocv6cIGAvvHXvMAsA2/kqUkXGIPLpCVvik2SOIxnLjiZWqMrFPySf4kcaKHP8nVfcG9K3wSNvsZffFxLR8JHMmc/hPgNM/ugzeJTaFI+shrpK67XacCIv68VEQhUzDFyHUkdnF14UszOW+sru3JselO3dyXklZpF1aJrfHhm20Pku8XiWxFHvgctFigxY+4873BFZFnqZVCqRN0A3liuCQXUQCaWKSclsjFDblpnsz77NPQcsNjRE6MnTyKJ8aINgTVV8knO7+Xop2o7DW1HiTG9N+dz/Wbnw0pJL5Z0F1cBKNwomvkJYiQ3xKc3OqliJaVJp9ycaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 193.8.40.99) smtp.rcpttodomain=vger.kernel.org
 smtp.mailfrom=leica-geosystems.com; dmarc=pass (p=reject sp=reject pct=100)
 action=none header.from=leica-geosystems.com; dkim=none (message not signed);
 arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=leica-geosystems.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eTghRKpTTsSbWvi+K8YtUH31wbu3ta6VaUKP/54NoDQ=;
 b=PqhMyOzzfTu3+YmfwHzxBXS8AsvUR+SKrQFGTWh239gTR+uqKuHpgIg9SjjCOPK+XAi6YMD5dHYczJIReJULlO5J87bSricqJwZKMgXeshj/M/8nGGr3JOjGa+OWEtcnN7fJOFO7Fi6EtvETzGZv5TUJlTKh6QLSJvp01XQYNwg=
Received: from AM6PR05CA0003.eurprd05.prod.outlook.com (2603:10a6:20b:56::47)
 by AS1PR06MB8513.eurprd06.prod.outlook.com (2603:10a6:20b:4df::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 23:42:39 +0000
Received: from AM7PEPF00000051.EURPRD83.prod.outlook.com
 (2603:10a6:20b:56:cafe::6f) by AM6PR05CA0003.outlook.office365.com
 (2603:10a6:20b:56::47) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend
 Transport; Tue, 22 Dec 2026 23:42:39 +0000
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
 15.21.779.0 via Frontend Transport; Tue, 22 Dec 2026 23:42:38 +0000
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
Subject: [PATCH 0/3] i2c: add NXP SC18IM704 UART to I2C bus bridge
Date: Tue, 22 Dec 2026 23:42:34 +0000
Message-ID: <20261222234237.4193143-1-johannes.schneider@leica-geosystems.com>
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
X-OriginalArrivalTime: 22 Dec 2026 23:42:37.0981 (UTC) FILETIME=[207884D0:01DD926E]
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM7PEPF00000051:EE_|AS1PR06MB8513:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 7c4d2145-6147-4860-5eec-08df60854325
X-SET-LOWER-SCL-SCANNER: YES
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|18002099003|10067099003|261009223327099003|261009220027099003|261009221727099003|261022075727099003|261009221227099003|261021121427099003|261009223027099003|261022105027099003|261026140227099003|261028144727099003|261102123227099003|261026121527099003|6133799003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	d99ZtvnxhPQsjGl5rmb5hInPblqDCKatUQN+DZshMBhtXZYxbBFrWEr+PKj/o+FEGNfH1MpWUKCkhW3XDwMrEORK33HHEFvMF8gSucmZqSbCTSaLS0//IqeTpEcgZWwb6uH0LNF6c4O3WWN7r+fyxfKbLwBmzZZ9OAc96HmS/MzsEZTe04cBCpk/khGBvlxJnIpXPff/ecl3H/YA8XlFCq7dg4hgggW7eyT1xdgRB77CtEVZq8EhYMNNM+93OUkvt8QxZVoTm/16vj3h2dV97q5v7gSNguIEiD5+dv0eh6jzgASlIqMq1C7AU971vAJgg4kMCk2U/LYi4ssJwb9UGzD9cbxsW/L4tyhR4imk5dp5x7ZqI9WHip4debFfSzaT4NORXIMZjMlg3k33LWdoz+QYSg2GzDSPAE/kw9wU7JJJytnLJKsaTY191edMsOIqmuM4Tx7XFInE9bQE/qJHALOWW1RFQDn23XmSkEYEdgoxmlT9XxLd882sRDSY6WzDPd8QQQ4VqmqHW8rWk6WBgohQcMP65o+EjZyj6pua0zhWG17GG5WPGL6pJ7996hkYghfWSlLrw52fbl8U/bbfOYa6StFgERw13XbP35mu0jlerssH2CBRR0s7hV4TVbIYoL0r0UWxFIzgs1aTyu0NnEm0EB6i2f5anDDoJsyQFaHpMNyihQPA5lodc/F4o0TLE2mzyjEzo5+qv2kMcDqITA==
X-Forefront-Antispam-Report:
	CIP:193.8.40.99;CTRY:CH;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:hexagon.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(18002099003)(10067099003)(261009223327099003)(261009220027099003)(261009221727099003)(261022075727099003)(261009221227099003)(261021121427099003)(261009223027099003)(261022105027099003)(261026140227099003)(261028144727099003)(261102123227099003)(261026121527099003)(6133799003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	6yZY2rN7M1o/wsFBrTXudV8osUtx8a/KTYlrwB7A7ygLWB6R8/K4nnhUcVQ2xTybAdMl6sAXYl5YViG/XmBHYgpEZiQ5OtR/b5Aa7igIOlvGBnsq+mHS8NoQ+wersVn09Ex2DuiNwLsXOFqFwGuOnZ0u+p6UIjma+2QNunkOgSMNz63ZT9uXTOXZHMygz7I1FFRWcT/vpHr0bVaX7WR04pWqhBrhME37ZSG4efucTJIa8Zccr30L1ftNxaOa4xS9H1H5WQX2cIMfjl7hvpiAnc6zW/DIznknzwvqYpZ2fRdRVQpnhc8O2JMO98bdFEe2UZuFmX1Xg+M+EqIMzfMhh+Z7gqwR0eEojePgcWYHXRVWkV+ATQO//+H4SN9VMkrA6yOXOP4retKhQCjJxL3EYFzHl92bUPSg011c4bEQsWD5cAvVTtQ3c4AjeHPbZbgp
X-OriginatorOrg: leica-geosystems.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 23:42:38.1942
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7c4d2145-6147-4860-5eec-08df60854325
X-MS-Exchange-CrossTenant-Id: 1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a;Ip=[193.8.40.99];Helo=[hexagon.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AM7PEPF00000051.EURPRD83.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS1PR06MB8513

The NXP SC18IM704 is an I2C bus controller with eight GPIOs that a
host drives over a UART with an ASCII command protocol. This series
adds its DT binding and a serdev driver that registers an I2C adapter
and a GPIO chip.

The bridge limits what the adapter can offer:

- A transfer goes out as one command frame that must fit the 256-byte
  FIFO: reads up to 255 bytes, writes up to 252.
- The length field is one byte and cannot be zero, so there are no
  zero-length messages and no SMBus quick command.
- The datasheet only documents a repeated START after a write, so a
  read must be the last message of a transfer; anything else gets
  -EOPNOTSUPP. SMBus emulation never needs more.
- A failed transfer returns only the status byte, so a NACKed read
  waits for the full reply timeout. The timeout is derived from the
  configured rates; a NACKed read takes about 40 ms at 115200 baud and
  100 kHz.
- The bridge has no interrupt output, so the GPIOs have no IRQs.

Tested on an i.MX8MP EVK with the bridge on a UART and a PCA9632
(leds-pca963x) behind it, on this base and on v7.3.9 with the series
applied unchanged:

- 255-byte reads and 252-byte writes read back without corruption
- -ENXIO for an address NACK, -EOPNOTSUPP for a read that is not last
- 100 consecutive write/read transfers without error
- GPIO get/set, single and multiple, concurrently with I2C traffic
- module unload and reload with leds-pca963x bound

The same tests ran at baud rates from 9600 to 460800 and bus clocks
from 10 kHz to 400 kHz on v6.16 with the series backported. The bridge
takes longer per written byte than the bus clock implies, from 0.09 ms
at 115200 baud and 400 kHz to 0.9 ms at 460800 baud and 100 kHz, so
the write timeout budgets 1 ms per byte.

The driver, the binding and the commit messages were written with
Claude Code (Claude Opus 5.5) from the datasheet and from measurements
on the hardware above, and the tests were run with it. I reviewed the
code and the results. Build-tested with W=1 and sparse for arm64 and
um, checked with checkpatch --strict --codespell and dt_binding_check.

Johannes Schneider (3):
  dt-bindings: i2c: add NXP SC18IM704 UART to I2C bus bridge
  i2c: add NXP SC18IM704 UART to I2C bus bridge driver
  i2c: sc18im704: add GPIO support

 .../bindings/i2c/nxp,sc18im704.yaml           |  75 ++
 MAINTAINERS                                   |   7 +
 drivers/i2c/busses/Kconfig                    |  12 +
 drivers/i2c/busses/Makefile                   |   1 +
 drivers/i2c/busses/i2c-sc18im704.c            | 660 ++++++++++++++++++
 5 files changed, 755 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/i2c/nxp,sc18im704.yaml
 create mode 100644 drivers/i2c/busses/i2c-sc18im704.c


base-commit: 0662b78f24f4917e5ee43cb7a8e976e92c3a686b
-- 
2.53.0

