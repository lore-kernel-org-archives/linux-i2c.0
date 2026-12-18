Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797598494;
	b=ZZ5/FAF6av/prjUNd2WstBDHYYO1fwzFAj/CmgttrhiNt3z4U5kWMu/7Y7J9KpJDpbyb
	 ogFRovNzQh4kZkB2xqG70UPagPSHa9v3QpA+OZPhxfZi9eZFyuC7KzJHCzlxJN0ZvEP61
	 T3obmpPtVVk273CVyT6UzEJ3pm8KpWmsKBLusdSIuZVaxAdJv1XiqqBiMap0sJ20wSdlo
	 m3omt4ZlsEgyK/fLSZKQl9tUYzHGjrLn5M9N3eb0ONX8lHA4/VcAj+32ISOMSIukkzZF/
	 flvqWimIZs5xNCfDw3zytvaPmUvU+A3cm3PST92SwXS2kK/1mbI0rFY6Ko7DIZvxgCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598494;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:
	 References:In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LmWNNeDcQVWIozAa7Ek0UTKfd6wDNkbAK9/yut936W0=;
	b=jIn0uqdn5xU9B62nJQL+t3bB/DftU4gclnRXWWkp/Edjnv8uqSOnE1X25ut/jhuauMjr
	 W4pXmzA+jsOmWOGsib800QR2APGs4XKFrPI740YlT0vMpZZXBOWYcBvHNUJ3akBtMpGac
	 bsmTDMb018LTrU3M1P743o6rGa4TgAP+WYWpv+3FHZ0YebXaJ+vceM40nE8V9gjVLNk4g
	 dyRY1VR8lswq1N+dbnlRy8MkZcbRYIJ8aLwns87xytvJQxbR4363MbWi0etkC3n1KWPiR
	 7L5PjJmCosnrMSE/Y43hGmgAjrU2GdamXtpLV1mMkidSZZzoeJsJRA1rDQypsqSUC/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b="X/Nx4PI4";
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b="Vpiy/rZF";
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 764F7606A691;
	Fri, 18 Dec 2026 12:54:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 764F7606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=X/Nx4PI4;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=Vpiy/rZF
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BIBgb7L3535080;
	Fri, 18 Dec 2026 06:54:42 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=LmWNNeDcQVWIozAa7Ek0UTKfd6wDNkbAK9/yut936
	W0=; b=X/Nx4PI4t9Z6gX2gkNov+V2ZP8354vX1XB84qA7o9VzNTBq9F/3tmVR+6
	eq7VT2irI9fna2DwMnhEVvr63Rdv0ew0MpYE8A85rDU3cxeZxEHyYdTfHkolfSZy
	pnT8zh0YPR0Nu5GX2/mktqNI4n+uNuKfQCN9IW6pPoIXmk3Awp8gF81kf9jyxdYy
	JPm7vmnSMMi41SCW/2BqGN1Ty28cO4tshnCXXFefDo7FM2MVbDmFMIb3dNLSvkyG
	4hbQgPVQ1C6zo5aWUJ/d/cf8PBcTF1wpzPYtC65cG6Lf8IbWCXLvFvVNFHAUNupF
	JK+OzN+rclRSuCWsJiiGiLvrE6QOw==
Received: from sn4pr2101cu001.outbound.protection.outlook.com (mail-southcentralusazon11012059.outbound.protection.outlook.com [40.93.195.59])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jn26yrt8a-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 06:54:42 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YizHd+r4yfyP35xHZDnPDETp4VBotzCCUVfL7FQw5guZUeT9Oo5t4jQO8kKD/vi/EDt5j+VTO0i8ZssEDHBP8XKSFCYKpdkW4fuzW5RibftcEcZY9uNPu0YWRzd1nt/1+UwTS+ErJoiKd9G/EuXe/GCuYozlg3xWCdcNeCHxUHvsBLV+JZvah6JIN1Tti4qSoBDep/olOlAz8sUd35RHXiTw8ZrUxnEuI8OCHQXV7QejOMwI9ZFtV53cvBRjhXA8y+lhynJRgb4HOum2Z/a/u70gh8AbfxwmpwUCqccBkhBQcG7DAwHDSj6XS79GTfIZ5ydjNYzX9taUiL0SRmYXlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LmWNNeDcQVWIozAa7Ek0UTKfd6wDNkbAK9/yut936W0=;
 b=k/m1JEzdIz/VWIYE41aaXawTzjOcKZ2cXFcKKtQ52gp2GuSvAwP8OyQq8NvRCsVPcZxgMgh49seOIhvoDJIkS21wqSKDygPfskwzJfD9LABCC4MREkkaOoL9Ur1n/CxC8L6pQZXw8u/LeEwBO6gHTYzG+XNxQojSnIywb8uucLEiQe9ornVlR21grGu4zXI6dVkOqP82QpOgbDenmHzCWY0yXj4/eDy8nvGz+SpEnW8WBeKdeV3+Gt7s/QLGWHnjCGgvZfVDctmORN47U8ra640kUwH5B0HdPvD1oLlqkkhwBd1t3JgZhCvsmM2CZL/ciJz624Sm16k5ZF2YJKyUGA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=starfivetech.com smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LmWNNeDcQVWIozAa7Ek0UTKfd6wDNkbAK9/yut936W0=;
 b=Vpiy/rZF6ERzG82UiptoJ0ylhkyEg7X1aqN2ZCtDXGTSD58wyZvNPvb8/2V28Ovccbmszzmg2q0RGUE3byjrh94Yy9luaIcFbmSW28dyaMWW7I5ieBIZ1Tw9EUOWT3484uJZfhkyKeBMSwCo52QkVm3HsPRandmlSrWKhvIoie0=
Received: from CY5PR17CA0058.namprd17.prod.outlook.com (2603:10b6:930:12::20)
 by PH0PR10MB5546.namprd10.prod.outlook.com (2603:10b6:510:d9::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 12:54:39 +0000
Received: from EA8PEPF0000000C.namprd05.prod.outlook.com
 (2603:10b6:930:12:cafe::43) by CY5PR17CA0058.outlook.office365.com
 (2603:10b6:930:12::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 12:54:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 EA8PEPF0000000C.mail.protection.outlook.com (10.167.249.235) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 12:54:37 +0000
Received: from DLEE206.ent.ti.com (157.170.170.90) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 18 Dec
 2026 06:54:16 -0600
Received: from DLEE212.ent.ti.com (157.170.170.114) by DLEE206.ent.ti.com
 (157.170.170.90) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 18 Dec
 2026 06:54:16 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE212.ent.ti.com
 (157.170.170.114) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Fri, 18 Dec 2026 06:54:16 -0600
Received: from psdkl-workstation0.dhcp.ti.com (psdkl-workstation0.dhcp.ti.com [10.24.51.24])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BICrwah3554166;
	Fri, 18 Dec 2026 06:54:12 -0600
From: Aniket Limaye <a-limaye@ti.com>
Date: Fri, 18 Dec 2026 18:22:46 +0530
Subject: [PATCH v6 3/5] i2c: dwc-adv: Allow clock rate to be specified in
 match data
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
Message-ID: <20261218-tda54-upstream-i2c-v6-3-3d9453e0ba9c@ti.com>
References: <20261218-tda54-upstream-i2c-v6-0-3d9453e0ba9c@ti.com>
In-Reply-To: <20261218-tda54-upstream-i2c-v6-0-3d9453e0ba9c@ti.com>
To: Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
CC: <linux-i2c@vger.kernel.org>, <devicetree@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, Aniket Limaye <a-limaye@ti.com>,
        <gehariprasath@ti.com>, <u-kumar1@ti.com>, <broonie@kernel.org>,
        <s-jain1@ti.com>, <andriy.shevchenko@linux.intel.com>,
        <lianfeng.ouyang@starfivetech.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797598438; l=3626;
 i=a-limaye@ti.com; s=20261015; h=from:subject:message-id;
 bh=6fTctcUm+apn6YMwFcWomYmnggV9jHn47P8YsGTqy0U=;
 b=c2cFaAoDosx4qvBYXc49yyZ3YrBn/Y3LD4uZHG9Y2nLuty37D1eIiqJQkCbr7c6BHSA+O9lic
 TltuNMzSapLADDBREoSPjGAI+yhqGBOHNOVY8c/fpvHHluEV1aMWHee
X-Developer-Key: i=a-limaye@ti.com; a=ed25519;
 pk=n08rZiCmdy5/1c6+3QoI+fu2cHoQt9cw7543u1YgAyw=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EA8PEPF0000000C:EE_|PH0PR10MB5546:EE_
X-MS-Office365-Filtering-Correlation-Id: 5b0136df-9467-49b0-b2e5-08df5d0612e9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|23010399003|36860700016|82310400026|18002099003|22082099003|261028144727099003|10067099003|261021123027099003|261022105027099003|261009223027099003|261026121527099003|261026140227099003|261021121427099003|261102123227099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	Wlc+tlGj6avYImzxt0TyYHkFGjxrzTpYx4TF7WkSHShO2AktZZWBKXKBZy3+TVY4VLIOBsfAZZSpecsP2fE28JxiCKLPA9XOcjHoVkQ0NIT6VgQeurHLg1GCItajjq8cYIZOjg4KMANZfh5X12CsEuwGTglEvzUpZkCstLUdUCrO5qXMBDb10QSluwkFT258xmvhg2+4vevnVLETLrI/ycOeum0khvXx53OHdfMbzZamoLHzTHpjI8Lj6a0ghY56472Dt7AmCOmOEreqWNSGRrvZXEzdQS41R9NCVAbDBFvi8xuz+fGsQ8lL2ITJERmCOrJVrUS6iVounYgtfWfEC4yAWka9PVKRhVyUG72Bccqvolm4WGIw/0eEmcJ8kfD6Y0W9AVmiv3WcWt+YaGq5WfZQkptMsJxWVYaIZPYirkzR/vYHawsfexY2QhlGJvjW6iqqCuQ5AZEsqym67m40HedxdXGNxN61uU42xp7c2hhlPVgA2Ff8I/13+8l0DwjaMXc132uU8CnaN0Esj3cyKEHYNII77CExy5f6/RgIqC9MPMz2MTXMdtF+WrRF1orPf6jLUWRFw8yZJ7A/j1E6hAQKh0MSalMCqLmFMUBf5zyUZYuEt69PXJb5jJigU3qz1eryqHVe7ibQEMbhVzxgLg==
X-Forefront-Antispam-Report:
	CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(23010399003)(36860700016)(82310400026)(18002099003)(22082099003)(261028144727099003)(10067099003)(261021123027099003)(261022105027099003)(261009223027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261102123227099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	3iJL9VQdxTbT801ZvVSN/17oIGJYTTZvwXl0oZ0olRAtEe+c1ElvGUs9A8qwSAueM++PXb42CmfVP2kGfZ9NCIa/Qbnea5RlaicjGIQp2olkjvep4XfnpvUfzFqdDILA5527N+vvLay5fNzaaKhFN6/YCEY5vyurUNQmKHz4ZzgHeuO08dKZ8qM21C9FXCofa0z/IOG+W/gwjkc9aEQoXUMlrRBpQADjNkD3w6lItGVDc1HIu2sAqRb8IQSNU1qYRm3fA47HRHI6L+mFCE0NtGogw8cvj/Ix7eJfWQtFFDpGP+1bx84s+wmAA8IiikrtnBPVs1k0dyfUKffKmeLwWD/5HlSOqSTmQsrnEGhiMHrEwtNG6AhEddPI/G7MMJ3h2ugiQ5GSbFUAebx29MtaqcQLAl2X8Ikzav4eRy70XLi+xPlTStZxx9NE5FwKjryO
X-Exchange-RoutingPolicyChecked:
	L3ds1bJe2/oX0tlZiSYo35LHODj00UxpFK9esEC3LTcDlBlVbMI4NmrEEp1arJkJD8EKV6InatQNOzIw6+9zAQi0LNaFoc8OItIIpN8O22nwHSUsV4FZ08z5QVIkNUqU++Mgt/pVVUNi6U8ASaI4o25Q5KLRvgTQJBPbYliS+sYf5ryLW/W/+/EetOMTkV0lvATVVOXVXOBbf0fOTBrMLulBwS1qTQ3rncDsj4sHGdQsLMlTrRAzlUQW8K3n+nFIIiiJptwIYoga/qdWLSKC2VISQ25ZGhdk0BeTHtAirk6LF6COzcPvW7CnHc/7AL7cyNjAsisq//S0lltzGRlA2Q==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 12:54:37.7119
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5b0136df-9467-49b0-b2e5-08df5d0612e9
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	EA8PEPF0000000C.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR10MB5546
X-Proofpoint-ORIG-GUID: 8nyFupVAQxCjdxLO-VvnEqoxXkqV85rV
X-Authority-Analysis: v=2.4 cv=OvfaWC/t c=1 sm=1 tr=0 ts=6b252d12 cx=c_pps
 a=kKSmHeP+WC7M7nWjYtsSRw==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22 a=VwQbUJbxAAAA:8
 a=sozttTNsAAAA:8 a=IVnwP99G2Qypf45ScTsA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MSBTYWx0ZWRfX04DQvxYPuMdR
 vn+9GjoJ9Wj/hixI2dkOXSHM/eCzs+r4aiezV3f8p2F7slx1OkPvZKkpvP4aqwfKJThhLhYwM7X
 BBxZ+3GRdNcdhN6EGp14mGbS8z43xz4MfA9dDiK8P/H4UPFhkTzfb4SWKO2IHxN87TH1Zhjvbzn
 JWqa7nDNkoKe9UG0B+1Z/P0CuY6ejBIfbR9fec47/whF2pWo9df2MVnTyUnELBHeyz8qCDJ6UD6
 6rQpxKoVjFqrP9hqMeSph90nyVltZYToqcpQaUew0K8d1zTAazLaIz/YrdEX8QJNSCLptbhAams
 uUQSFWMMVxM89TgfWzOXd5lvfOe1GliqDbLWE9RbZyyhtAvpkrk0RCg8BeZpqD0wqIxxDXmyepe
 dtT6wHHthpqWy3/T1P/nfS6Th7v/eaJld+tbWVz0EJcOrEl3+DWwZnpRZRO/UAPKdhTBYLgWZ6x
 oL01dX8uyIEaxznxZRQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MSBTYWx0ZWRfXweNkQiq7ev0t
 AyiWIrRN1Q+IRjjwisfLPybDOcri9BFqdvMXOD/jclL3GcncaEmaY9e4T/6wZateEM8iD2go/53
 GswxOcCvv09N+U16iUW3/Y/Xd1u2wI0=
X-Proofpoint-GUID: 8nyFupVAQxCjdxLO-VvnEqoxXkqV85rV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 priorityscore=1501
 adultscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180051

From: Mark Brown <broonie@kernel.org>

ACPI platforms do not as a rule use the clock API to control clocks so we
cannot use the clock API to find the main clock rate for the device.
Instead follow the practice of other drivers and allow the rate to be
specified as part of the match data.

Handle the case where a system for some reason specifies a specific clock
rate in the match data on a platform that has a controllable clock by
attempting to configure the clock to a specified rate, assuming that there
is a good reason for them to do so. Since the clocking of the device is
quite flexible don't make a failure to configure the requested rate a
fatal error, we may still be able to do useful work.

Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Aniket Limaye <a-limaye@ti.com>

---

Link to original: https://lore.kernel.org/all/20261210-i2c-agi-v1-1-619a45558b36@kernel.org/
---
 drivers/i2c/busses/i2c-dwc-adv.c | 32 +++++++++++++++++++++++++++-----
 1 file changed, 27 insertions(+), 5 deletions(-)

diff --git a/drivers/i2c/busses/i2c-dwc-adv.c b/drivers/i2c/busses/i2c-dwc-adv.c
index 26deb0382d69..b04a6bd75fa5 100644
--- a/drivers/i2c/busses/i2c-dwc-adv.c
+++ b/drivers/i2c/busses/i2c-dwc-adv.c
@@ -235,6 +235,7 @@ struct dwc_adv_i2c_dev {
 	struct i2c_timings timings;
 	bool hs_loading_400pf;
 	u32 sda_hold_time;
+	unsigned int clk_khz;
 
 	u32 ctrlr_cfg;
 	u32 ss_hcnt;
@@ -264,6 +265,7 @@ struct dwc_adv_i2c_dev {
 struct dwc_adv_i2c_match_data {
 	u32 tx_fifo_depth;
 	u32 rx_fifo_depth;
+	unsigned int clk_khz;
 };
 
 /* IC_TX_BUFFER_DEPTH and IC_RX_BUFFER_DEPTH range from 2 to 1024 */
@@ -404,7 +406,7 @@ static u32 dwc_adv_i2c_scl_lcnt(u32 ic_clk, u32 tlow, u32 tf, int offset)
 static void dwc_adv_i2c_set_timings(struct dwc_adv_i2c_dev *dev)
 {
 	struct i2c_timings *t = &dev->timings;
-	u32 ic_clk = clk_get_rate(dev->clk) / 1000;
+	u32 ic_clk = dev->clk_khz;
 	u32 sda_falling_time = t->sda_fall_ns ?: 300;
 	u32 scl_falling_time = t->scl_fall_ns ?: 300;
 	u32 t_high, t_low;
@@ -1284,11 +1286,11 @@ static int dwc_adv_i2c_probe(struct platform_device *pdev)
 
 	dwc_adv_i2c_configure_controller(dev);
 
-	dev->pclk = devm_clk_get_enabled(device, "pclk");
+	dev->pclk = devm_clk_get_optional_enabled(device, "pclk");
 	if (IS_ERR(dev->pclk))
 		return dev_err_probe(device, PTR_ERR(dev->pclk), "failed to get pclk\n");
 
-	dev->clk = devm_clk_get_enabled(device, "ref");
+	dev->clk = devm_clk_get_optional_enabled(device, "ref");
 	if (IS_ERR(dev->clk))
 		return dev_err_probe(device, PTR_ERR(dev->clk), "failed to get ref clock\n");
 
@@ -1296,10 +1298,30 @@ static int dwc_adv_i2c_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
-	if (dev->timings.sda_hold_ns)
+	/*
+	 * If we have a clock rate from match data and a controllable
+	 * clock assume there's a reason for that and try to set the
+	 * rate.
+	 */
+	if (dev->clk && match_data->clk_khz) {
+		ret = clk_set_rate(dev->clk, match_data->clk_khz * 1000);
+		if (ret != 0)
+			dev_warn(device, "Failed to set clock to %ukHz: %d\n",
+				 match_data->clk_khz, ret);
+	}
+
+	if (dev->clk)
+		dev->clk_khz = clk_get_rate(dev->clk) / 1000;
+	else
+		dev->clk_khz = match_data->clk_khz;
+	if (!dev->clk_khz)
+		return dev_err_probe(device, -EINVAL, "unknown reference clock rate\n");
+
+	if (dev->timings.sda_hold_ns) {
 		dev->sda_hold_time =
-			DIV_S64_ROUND_CLOSEST((s64)clk_get_rate(dev->clk) / 1000 *
+			DIV_S64_ROUND_CLOSEST((s64)dev->clk_khz *
 					      dev->timings.sda_hold_ns, MICRO);
+	}
 
 	dwc_adv_i2c_set_timings(dev);
 

-- 
2.53.0

