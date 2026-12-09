Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.120
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796795887;
	b=TsSzyQEn8TQJ5oqryyNc2Y2iUqSz0BKfIVSZ1P5lyqfusz+SEZ9nk8x5E5YRABxoN61H
	 KRBVvS7x0w/3se/EDOt0NGmuTAA4gn8N99wibGOjtT6sNbyJIszabchWGSZPB4CbhmI1j
	 iGAvakXutMW2RND2O9AirnjYeBgn2XYkYPqQ7MageyUZoehB+VG/QAL5M75tjLbPQoC4T
	 s2SFUB8Qq48QQGjJwe9Z3MCX+CAZXNvKg3LA/5tl3ng6vzHnTdAT16MT1O+KC959rewz6
	 NOi4LMDFvAclNT5mDX/K6opL4NpqXBJ9U3i7ZyCZKeK4PbdUa2zYf/twWpZnV8Zng6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795887;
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
	bh=gI7ebfQtTL7fg7TZmBWMM0biOQtkqPBPOD3pA0/LuxA=;
	b=FqOUArsdABEFLxhiid7bPmOoKftXBRUVvOEjPctKwigoGtMl5XU7FOFs+Q5fF2oGeRMe
	 HysmQQF+Jlldy459/27b8NqDQkgTZ8M5T0mq88fKIfu1uAsPhahgpiRQhGJ3WJit5E0SK
	 lEnuJ1Vq5iNofACmigNPJPYTm1aDD9eBt0SEHt+IEWDKFJZ6A2ZYTvTlGoULoRpP7MXJJ
	 D2qHZQoa8Oo8KoGw6tv0W2ynCfDQbnRjxKRRHCmMrxhryse0OGOv0iPMFb0/zLvwvq/KE
	 l+oCWwTBLcFmtX7hbEFIGIFCAdp8zbMpdSG0iiw6ZiNe6uY+WMoRiIv6eLCdpd0j5Vw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=axiado.com;
	spf=pass smtp.mailfrom=axiado.com;
	dkim=pass header.d=axiado.com header.i=@axiado.com header.a=rsa-sha256 header.s=selector1 header.b=cHIQAjLx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.120
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11022120.outbound.protection.outlook.com [52.101.53.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A8E0606A320;
	Wed,  9 Dec 2026 05:58:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A8E0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=axiado.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axiado.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=axiado.com header.i=@axiado.com header.a=rsa-sha256 header.s=selector1 header.b=cHIQAjLx
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KIxPWgEpZxecgXV62uzeEc1s/UlCg43TcVSam0vC7lUc261VvSWTIVsfeR3y/teiEX2bTDfDsnavGiNf7/hcDrBl58AIX1CwjlC3sPVJqYP4s3Nu9L7cFMh7WhQFOZiGkJWfaMG+LDAK7Tt9JdIIFLDsaGIDPxnIqbjJEnObCrsZ30dk4acPOLbvSlLaxvKxanE6BfUzB+5EQ34nE2OWHwMhdPnzbm2P2xWN9StY4cPehTY/1kG9m5NRzKP2T73rxiJ0UWRSJXxERbQvkFIxEWr/zDsiVpFDxE3sxGaP1RsUrDMcY1hViU5Gee1FsI8jtHDns5DZptvTu10QO47tKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gI7ebfQtTL7fg7TZmBWMM0biOQtkqPBPOD3pA0/LuxA=;
 b=JjkXU3SnrdibHFaFUM0Ui2Tcoa8mG6xEl4jDOvU0sj+WlQdVxR/aWsu6wRBDdM4qim0WGsncX2utvwC2cqnc9yDYKC1YjyoSrdB2rgJEuqz/suwZysfTqjh9BdTDEritgQ3c6emyBwsexVWUepCY16yCnZkSvp2X81cCQou1CLdsCnyM7UE5nXBBVtUHlh8CBDrHRh82AkbLJDxgDHCiDUxoXtjlBMG8BLA2y0M/kpUFPjb7Q6p2BtAybXLEveXSLza6SNgr442jy3PvR+g9dLnL17GTKB3PkQdauI6acNUbuKt6ynp+El/3R+TM1A30KmJQbqqwXaNp+qzD5lO7HQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 64.62.143.114) smtp.rcpttodomain=amd.com smtp.mailfrom=axiado.com; dmarc=none
 action=none header.from=axiado.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axiado.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gI7ebfQtTL7fg7TZmBWMM0biOQtkqPBPOD3pA0/LuxA=;
 b=cHIQAjLxZQAbWem1TiQMIZjlGqdd0lGys5+XOeSLRGEXvlD8OB2wml1NezBubUhSAZ8zvmE3YVW2SeJo6pWFDoWBQlwj0r/F3I2o3G8gQu9YTGN8S7iV8woXyIIxYLBMYU3BYdpSBfWID/+LbdObvYv+AGpvaYef4J/6ILAnmo+sxXhFxiSV6pMxIJC6vfA7X17enqYNlCmWaTGcYK6wGBKeIAeE4t92/g02/MG4ehbkayoqFDItSsRb4katLnMqGb/BepVmi5sOT21HwNNimSLwldLqL0ZdIYf7HfB7DXhV52cYVDjEub0Ke/Rd3y7fOC/wv4Gk1FR22zt6gagozg==
Received: from BN0PR04CA0053.namprd04.prod.outlook.com (2603:10b6:408:e8::28)
 by CH2PR18MB6421.namprd18.prod.outlook.com (2603:10b6:610:282::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 05:58:01 +0000
Received: from BN2PEPF0000A992.namprd04.prod.outlook.com
 (2603:10b6:408:e8:cafe::49) by BN0PR04CA0053.outlook.office365.com
 (2603:10b6:408:e8::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 05:58:01 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 64.62.143.114) smtp.mailfrom=axiado.com; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axiado.com;
Received-SPF: Fail (protection.outlook.com: domain of axiado.com does not
 designate 64.62.143.114 as permitted sender) receiver=protection.outlook.com;
 client-ip=64.62.143.114; helo=smtp.corp.axiado.com;
Received: from smtp.corp.axiado.com (64.62.143.114) by
 BN2PEPF0000A992.mail.protection.outlook.com (10.167.248.134) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 05:58:00 +0000
Received: from axz-uw1-build-vm02.corp.axiado.com (unknown [10.14.1.22])
	by smtp.corp.axiado.com (Postfix) with ESMTPS id DF6144186B58;
	Tue,  8 Dec 2026 21:57:59 -0800 (PST)
From: Swark Yang <syang@axiado.com>
Date: Tue, 08 Dec 2026 21:57:57 -0800
Subject: [PATCH v4 1/2] dt-bindings: i2c: cadence: Add Axiado AX3000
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
Message-Id: <20261208-axiado-ax3000-cadence-i2c-support-v4-1-88e9e6f020f3@axiado.com>
References: <20261208-axiado-ax3000-cadence-i2c-support-v4-0-88e9e6f020f3@axiado.com>
In-Reply-To: <20261208-axiado-ax3000-cadence-i2c-support-v4-0-88e9e6f020f3@axiado.com>
To: Michal Simek <michal.simek@amd.com>, Andi Shyti <andi.shyti@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-i2c@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 openbmc@lists.ozlabs.org, Swark Yang <syang@axiado.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1084; i=syang@axiado.com;
 h=from:subject:message-id; bh=Ni09+r/uPeL5YL4dyMkafFAAiTtRO/jQhmL9LLqQcbo=;
 b=owGbwMvMwCHWlWK8+EozbyzjabUkhmyJt8/1T1db8KayfXm859OxR2IhLHYa9670qZ0+ISHGe
 8Ge2exJRykLgxgHg6yYIstXnW/5J3O173XuXVkKM4eVCWQIAxenAExE7igjw9zS1aIHveKnblm6
 pz24K2aKhOPD7RcjPQL3HyqRjrpw4jAjQ7ebkr2Bw7XCuKzQveejbTidDkZNf54pZVx6saekdqM
 iGwA=
X-Developer-Key: i=syang@axiado.com; a=openpgp;
 fpr=F52CF66FC96D2BDE89BDA9758A6433A3D4830D5D
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A992:EE_|CH2PR18MB6421:EE_
X-MS-Office365-Filtering-Correlation-Id: 980bebf0-777f-4d21-6119-08df55b961d4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|1800799024|23010399003|7416014|376014|261009223027099003|18002099003|22082099003|56012099006|10067099003|261102123227099003|261021121427099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	5GsvWmUF3NewBDMndChNoiDMU0E8AjvFf5+JUreRAuXqagVqxf8cs/9Mi9UPTqYW4PqhCvsCukBBZaBNktgyyRxuOiKNsgJRRUAnqoUarM3g8N44VaMFQx4lSNKFIba4AOx8ZzntX+LA5bfAp2Mci0KuMQQLYHp7AZUH9KcvvOGQUILw7TA5Ut/qZWYDg1fZudRHv5VOOpxGj5oxX5vY8hiJgGlN5+Jit3J1Ih2GEex3F0oGzeToIIOpHNkl/xnLmuAwxJsXRnYEfF8IXDhyHD0GQTXjsL2PEvsa1MzwQk5wBFoAaOu3doln7h0177xwpVtSIqKEM85TsWBGulvREKfuRRb0vTA9R5UOWc1LZYhtwP79xjA4z5IcpuAdpM3ItyubWa1QFoqFOLHWKVK53mnnbxq4fGJoF+GoXykVXCaehbeCfo9toWwb2RH52wwI/92nM+fXPfynUgfrwDJ0ZPHiOolVTjG6W661ZeHrFFf+y6GAEndjM2wS6OfqJKMo6Yv0jAo/VERu/YLga1ofUeRRjsUJ6rA+8TMxHQkQhF2mL9fMY5opRnOK9VlpYF/jY93Jjelq8QKvt/74oif06gmhXRRbQTHozXoA1i/XkuJ+oUnC1IUi5/DVimp88w0/HiuyOHddkTmp/PjNCTmcGnPDPZZboIdEXKWzMwTFizBnbKM++NR+AyLrlQye71cSSqqt71ZR/900LTX0KyT7oA==
X-Forefront-Antispam-Report:
	CIP:64.62.143.114;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:smtp.corp.axiado.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(1800799024)(23010399003)(7416014)(376014)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261021121427099003)(261026121527099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	rapOsF1UutX1zse/f9UthKElRXykauB7ImpRokFmTlrPZ1NaVguRWKf+Jn54nlMOCdU46foWgbjvYLiYWTmczRAWSrdXjVKMGxGeO+sa9yHo9aCtMjNYll7BhUaKqwoMFYlvASG89NyewZCc/THIcoaMTDoYjUeuRvUme6UosxsgUFcpWE/6ZGaH2itapETxNqXPX3ngodnWOnI2hVatF1KIW6WNuwLbssQQsP3hSJZfgYSQ/oDIWbbh+t5ZmnbunIedgkAkRsIVABnFOX/E5JIDec21oLlIHoZp0MGxDP4Ok4qPUCtT7x9pdNSWqkrPUBwBvio621C2ATSoCw4PgAfdU6wgR9Mdczt2mc05xE0W2BzMGeO72jUUBOpqM35KxiHJSQA4vu3TEzUpi+vb5JtnzneXX544FlozjHJtC47X1sdWvTBJF2tV+rYyUpJ8
X-OriginatorOrg: axiado.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 05:58:00.6766
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 980bebf0-777f-4d21-6119-08df55b961d4
X-MS-Exchange-CrossTenant-Id: ff2db17c-4338-408e-9036-2dee8e3e17d7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=ff2db17c-4338-408e-9036-2dee8e3e17d7;Ip=[64.62.143.114];Helo=[smtp.corp.axiado.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN2PEPF0000A992.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR18MB6421

The Axiado AX3000 SoC integrates the Cadence I2C controller.
Add a specific compatible string "axiado,ax3000-i2c" to support
its hardware features, including SMBus Quick command capability.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Swark Yang <syang@axiado.com>
---
 Documentation/devicetree/bindings/i2c/cdns,i2c-r1p10.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/i2c/cdns,i2c-r1p10.yaml b/Documentation/devicetree/bindings/i2c/cdns,i2c-r1p10.yaml
index 4dc69d54f75d..a850b9e3e2cf 100644
--- a/Documentation/devicetree/bindings/i2c/cdns,i2c-r1p10.yaml
+++ b/Documentation/devicetree/bindings/i2c/cdns,i2c-r1p10.yaml
@@ -18,6 +18,9 @@ properties:
       - enum:
           - cdns,i2c-r1p10 # cadence i2c controller version 1.0
           - cdns,i2c-r1p14 # cadence i2c controller version 1.4
+      - items:
+          - const: axiado,ax3000-i2c
+          - const: cdns,i2c-r1p14
       - items:
           - const: axiado,ax3005-i2c
           - const: cdns,i2c-r1p14

-- 
2.34.1

