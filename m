Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.46.83
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797369214;
	b=f7vSL+wuW5RqbS/LMXH+TxN/3fJN060lFBCJAUOuJWwK7D8duuyT5bM2A9f6visJfAAh
	 OZ+cFyRC3K/+AcG/vNwrOTNq8Cf6UTgiuGsAWnK1aG5XQBQVBE+85ZUphpsSv8qg6NxVf
	 UHpJQjIh2U3QFpRGcmDVK8Dju7eyS9Fu4RTgF4RcnQ3KOgLf13qWXP4Tn7sx9TJ+iReK0
	 1r09xpevCBgkc2XgnmcdWXNUFT8TlWUWmKtZAcFx7114aHWgpbszvkcYqiq8tT9yYK8x5
	 D4gQ90HxBdzfVd4BrYnu899Rug43GGCHsQ4geqhjlQK5AZoyyIRKKCSLaB0ZmjNp8UQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797369214;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=DxFCyzgtZ+n6ZwvYdow6f194CX7RZbmjyMzwep6AEiQ=;
	b=eB/9e8/rQZqtX03KvdILBe1iwlJA31SlO2W3zgDRqH9f76tqLcCkradcC2OZPJYXK8uy
	 zrrN7QvURUP1bEI2dZGcYlT+YUam2AIhWcoc412csg8kcKdzL7UygPq+pqvVz2a1FRfE9
	 P4W04yJsFCZ/l8819i96ecqE5Df/mEldTluCwKVlxXvB7Rc98cOsdY5Yit69o7W/5eUXl
	 E/kmrRJd2ZUKnhlvF4/zyF1IkGzsXx0QQoWnvuLGishbvHNUYEGv5/haJrHBtTzPyWPmH
	 1Hhstgb0x0k7bLXS9LImqjanke0t7OLYVqChGP02wY/cFmb/0SVzRaIhvKEgg1879/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=lJrnx9At;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.46.83
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazolkn19013083.outbound.protection.outlook.com [52.103.46.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20063606A31D;
	Tue, 15 Dec 2026 21:13:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20063606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=lJrnx9At
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RekSaWFBVIEqP1Em+BUayViMhfLcj2vQtEVsEQHBG4j/TzDqbWL/LNpzlboazBrKRXoW1FQULH7pWJahlHa4XRg5P81S/6DefOqZpUT43qr7W2oj9vPIySQYpuN3erbGTNQt4qkyYVhOrVw/taHCh/FQiA9mA2XQaJPRvtW+xFSzMideyijJ7Jpcq/k0EeYnycdEZd/3r2au3Y5KekyNGdE927bLRLOhrBv0GUrag03eJi/KSEVuCh7olu89TIKbLPOx5l6peWUZsmjp3GNllikHSHEBPmHKo+D4N8REv/23vGax90AAUeaJrx4c4jjhpci5cr875/I7lhwLjZRTPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DxFCyzgtZ+n6ZwvYdow6f194CX7RZbmjyMzwep6AEiQ=;
 b=xJguJWnXufvz8QDwzR1TrTZTz/FEVvG3q7DYZBK7LwTPU5XQkWKnIQe7hQwypkjy5xa8E2D31f8bfD3LKfNC/7vOcpytaVr7cn+9YYuqa9nGW8qgLbd2gu7S1Zvo0RxMNrVuFSzuWvPws0mvY5/TCUif6qADURYhXt3e9xtnrz2h3JyWiMbjQCCZBIQVgsLJb34cK7Ve+9wamEJuBAK/J0ZXyxDKRZ+Do3xPvl+Oyp9jFzGxzf9Ox1lF5zU8blcPBpR6rOzAAf9QR8npseuWKtYQ/p/ihPRz0X1bmU5rCam0C79XCnN6/LIT0LXir4zkOPLN/4ZCfQUwK/bZNxrmNA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DxFCyzgtZ+n6ZwvYdow6f194CX7RZbmjyMzwep6AEiQ=;
 b=lJrnx9AtJXMxzokLLtl667jQN4eayt7AIbGtsO4AWdHGz/NSfMP3ZJBmNrpUmEy1gs3KUuwOnHYbrMjnIzwirsaDlsKdMCFrnM5iYz6dk54kHhHbeMBUHQZK/vZEwNIMHP3PftU3f9hWwOelEdH3OzR6BDdLVhphu6XiPFlD7ADqs3o0/o1lVR1PeG3Zo2CcrCLmN+JyjNuqNOeWiyg7KPENXrhv4eBplQM7smoU+78fKT9IphNUgn/2UZElg2h0YQGvTQBRyxVRfGBvxuphcBSSrMieNUp3ma6/mkVRkxFOFzTWsc90BU1BYfOWXBwWUgrvqxzsUWLP4LQ5zn011A==
Received: from PA1P192MB3260.EURP192.PROD.OUTLOOK.COM (2603:10a6:102:503::7)
 by VI0P192MB2407.EURP192.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 15 Dec 2026
 21:13:31 +0000
Received: from PA1P192MB3260.EURP192.PROD.OUTLOOK.COM
 ([fe80::4cd9:8fb1:a060:f39e]) by PA1P192MB3260.EURP192.PROD.OUTLOOK.COM
 ([fe80::4cd9:8fb1:a060:f39e%6]) with mapi id 15.21.0688.013; Tue, 15 Dec 2026
 21:13:31 +0000
From: Kennedy Cheskaki <kkituyi@hotmail.com>
To: Hans de Goede <johannes.goede@oss.qualcomm.com>,
	platform-driver-x86@vger.kernel.org,
	linux-i2c@vger.kernel.org
Cc: Lee Jones <lee@kernel.org>,
	Andi Shyti <andi.shyti@kernel.org>,
	linux-kernel@vger.kernel.org,
	Kennedy Cheskaki <kkituyi@hotmail.com>
Subject: [PATCH v2 1/2] mfd: intel_soc_pmic_chtwc: Add Athesi RT80 model
Date: Wed, 16 Dec 2026 00:13:26 +0300
Message-ID:
 <PA1P192MB3260AF733D90400F8124AC3AB75F2@PA1P192MB3260.EURP192.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <3a4455ff-77f7-4c24-b1bb-dc4f9bf07574@oss.qualcomm.com>
References: <3a4455ff-77f7-4c24-b1bb-dc4f9bf07574@oss.qualcomm.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: JN3P275CA0009.ZAFP275.PROD.OUTLOOK.COM (2603:1086:0:70::9)
 To PA1P192MB3260.EURP192.PROD.OUTLOOK.COM (2603:10a6:102:503::7)
X-Microsoft-Original-Message-ID: <20261215211327.11875-1-kkituyi@hotmail.com>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: PA1P192MB3260:EE_|VI0P192MB2407:EE_
X-MS-PublicTrafficType: Email
client-request-id: 3a60314c-fd76-4bb6-93bd-b0108d5d6c4a
request-id: 0ebe4ef6-129e-4b2f-903b-08df5af04557
X-MS-Office365-Filtering-Correlation-Id: 0ebe4ef6-129e-4b2f-903b-08df5af04557
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|25010399006|4140399003|24021099003|19110799012|8060799015|260925184616899003|25031999004|5072599009|23021999003|15080799012|40105399003|53005399003|30101999006|3412199025|440099028|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?+Sy4YCOmz55Ubo31ua2LeIhLADpJ3U+mE4/k/PxXTtxJPOLP4vnDHBHYABCI?=
 =?us-ascii?Q?5vVtfUT/YPsh+SMIkh3KpX40+jEdlIrrAiRknhCKkPXj1ESFjW4q/uqaxbCr?=
 =?us-ascii?Q?7HahvDDjLvzGVDVkAlQjAQm6PkzOtiPebDPTV/Lb07pw2HIOIVF7NwCewvOw?=
 =?us-ascii?Q?D0HCtodNQ2LsH/ng6VHmmUo01AslQ79GWcO1nHgCLWYDLiAW04hSo5LBi+3y?=
 =?us-ascii?Q?hGYtxLhgroYw3qHvqkOj3m7SUKtNZe9vmvDakUX0ry1NdD/DbqUZWunIin+5?=
 =?us-ascii?Q?CTJ+H8S2Gg2pl/QXyod4pmXd6WTYyTB/31NLLijMQH2KQk1LmXWlgr18v+8u?=
 =?us-ascii?Q?lB1x7ul5tYPYABax3ES5gkRYrZwq72simhjPuvdHQIY9ccl9dG+K4s0KaSvd?=
 =?us-ascii?Q?dmTELKEB5xozt923InvWOcIGzxkrUGENoSXy1GpOTFVEyBXo6v/fpDQIIa6I?=
 =?us-ascii?Q?YjAn8HtogZjpUpnWAhpRGNteahHATmx5RvmnsxtdYrBedMohmJchmBOdZ9e4?=
 =?us-ascii?Q?cd5omoHNM2mjq2NDf1stZmQT9acyqB5xARyawJB90C2bucJ1Jn4DimalAHI1?=
 =?us-ascii?Q?d1WblkrkqtKM7YatId8PjaRXifFOx1k0VE2WY01vjyeTJ/kBbl7cNRkhkwRj?=
 =?us-ascii?Q?UyjdBBbHuVNZ1JB6CZk/DXN+XQfIkSdq5sZCcfX8R1Qwpi3X6oEIkAi5rcLB?=
 =?us-ascii?Q?QihIXzXpuqZItPAnvmG6fGkUInLxW8o8U7A69eF764xqJpDESdRv7Kl1LfvI?=
 =?us-ascii?Q?LDrshP7OqrRMTWpD3SB2TJd7jEChqtjTkVvG2YhU2O9HRhgXr4lbMFmNU1+d?=
 =?us-ascii?Q?pcjSBUdeVEnoIea0Q1t6NRuCiKGPaQJHMg6hcrRu+bJBY3KZwnamFnFz8Rql?=
 =?us-ascii?Q?jHXCgGJSn8Z+NFPcna1BD6SBSg5PVIb3zF7wzWcrLR/adsPM1hzvBJ9Og4kC?=
 =?us-ascii?Q?QBLkq4oimA9Rshygb6wtAG1Ct/rkD9aWLWG734mZ+zvVKSd0foyu42xheb0n?=
 =?us-ascii?Q?tN2/JPJeSiZZYHuUBLZzdH8Kj3vVUgu8LcricsBwfnbOVTY=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ApwUhF6UBRyxwVbvflFa0VT0pgr5l+zGl+xq0lcxSO+wYfQRNey08kjd3Og5?=
 =?us-ascii?Q?wXs6ybgGPKf/R3HhalWobMDfSoK2RmvvCDpUhxPlhSRLxCsOY3ndBwi5+tuT?=
 =?us-ascii?Q?jPTErVbwZRnzaioECUd6T5cV/nS3U+0S6c5Sg9sjrwj9eNR6ed5garj4pz0V?=
 =?us-ascii?Q?SaDeilXVB8jivsku7lCqO3VV959/rx4XOsQ2jGBlQoW8tmWCb3NV/4tTvVva?=
 =?us-ascii?Q?Ye4bTed47gQlcVc937126zoSL53Y8gV06I+r/PSziTMqqhLoLkEfPXqncfTh?=
 =?us-ascii?Q?1It5WZBUZEkXqPX6r+SPzQUVJyDbQ/DvQaFOO8uvw6qmo0+rQd8VfPADxxcu?=
 =?us-ascii?Q?Btp+0HrMx25CXgTklu0Fde5zlkYOPubCvCU/yX20NPMTtS81+dr1PSWzxghl?=
 =?us-ascii?Q?o2eJhoMmnMldRYImzg5ro3Pz9PT/cTgO1IZb5SvIFfx0Ubkh7XysKTsvAX2o?=
 =?us-ascii?Q?2CFwQ22UQS4vCOdZM8sgBOTxhSKiFIyffbWd5kXaijPKFtwwKAroGjN+ocVd?=
 =?us-ascii?Q?9MVjYmuJi3R+AkN0rTKJyAumhjshWNZZR7CW6a11DFCGTLW9Bpbl7ghbV+gl?=
 =?us-ascii?Q?rcpDPmzxiOhhimyhuN1fY3EgCBqHRV01moEiX8jnnB4jFaq0t4r5poj4nLOn?=
 =?us-ascii?Q?u+9h6oEIZOIXZjG/UBo34LhSRKiWgJ4L2AT5RiJLJmwlQPL+k7LMxdWOXGem?=
 =?us-ascii?Q?ybYd+Cc6tWPpFGuyr+0zeDgsSmpo40qlA6qmvNJPiP7rwPy1SHerglauu7FN?=
 =?us-ascii?Q?JF9MSrUUOsQxU+7tkfcsRl1lPhJ+6DJoOe7UZCRss8MIpWtnEDrt5D+L+ivb?=
 =?us-ascii?Q?d7AWmUW2O1FtupEQW7G1LC9OmEN9OFfMVtKWYX6ZQdSXWUaBDxYCbZplpoTG?=
 =?us-ascii?Q?9coZINQXKBjoORAvIKmtWncMGvqwu5bBezPuh7m2MTKXdUx68zr536Hk8cqj?=
 =?us-ascii?Q?rP0a3S13B6g4VPzm+hRafvqLCUhiOdhg61aEXJvaoYTNhs1CEzrt1+O3YyqY?=
 =?us-ascii?Q?skLlVn5lf1fAYLZvhCjhBVlVCVySzEIRFg71/+Vex7Q/NEXYoRrgfxa4jcA9?=
 =?us-ascii?Q?ru6Vfu64AFn8ml7YJlCMlzCqde1Q9XpPZ5zLLCedrtifO9O1cnzZHUXR1Est?=
 =?us-ascii?Q?shGRiSPGNdRhMVZAQAsB6Wy2C9elubDV736dUrPOezbbj/k24EthiXWpdERX?=
 =?us-ascii?Q?MOIdesE3gd0GtXChSnvYPLe76sflZqSSDyYNafHGDKve33cGqx+7XqgT2xnp?=
 =?us-ascii?Q?EWcdnlo4IOsKo1KwFqaqazpwhk5qOqV1c5MwT68LnZ64e/dcndWHhl63eIJ7?=
 =?us-ascii?Q?ECUqvCWogY0KUotoQ4zkGWAk9pUt+BjdyyAw0x/hmd7mWfl1T2GxvM7ZPaew?=
 =?us-ascii?Q?wt4WyOwZ40YM/iwE0RwUyFebywUz?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-4fb8a.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 0ebe4ef6-129e-4b2f-903b-08df5af04557
X-MS-Exchange-CrossTenant-AuthSource: PA1P192MB3260.EURP192.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:13:31.3717
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0P192MB2407

Add INTEL_CHT_WC_ATHESI_RT80 to enum intel_cht_wc_models and match the
Athesi RT80 rugged tablet via DMI in cht_wc_model_dmi_ids[] so drivers
such as i2c-cht-wc can identify the board without duplicating DMI checks.

Signed-off-by: Kennedy Cheskaki <kkituyi@hotmail.com>
---
Changes in v2:
- Split MFD model enum and DMI matching into a dedicated patch as
  suggested by Hans de Goede.

 drivers/mfd/intel_soc_pmic_chtwc.c | 7 +++++++
 include/linux/mfd/intel_soc_pmic.h | 1 +
 2 files changed, 8 insertions(+)

diff --git a/drivers/mfd/intel_soc_pmic_chtwc.c b/drivers/mfd/intel_soc_pmic_chtwc.c
index 1111111..2222222 100644
--- a/drivers/mfd/intel_soc_pmic_chtwc.c
+++ b/drivers/mfd/intel_soc_pmic_chtwc.c
@@ -180,6 +180,13 @@ static const struct dmi_system_id cht_wc_model_dmi_ids[] = {
 			DMI_MATCH(DMI_SYS_VENDOR, "Intel Corporation"),
 			DMI_MATCH(DMI_PRODUCT_VERSION, "Blade3-10A-001"),
 		},
+	}, {
+		/* Athesi RT80 */
+		.driver_data = (void *)(long)INTEL_CHT_WC_ATHESI_RT80,
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "ATHESI"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "ATHESI RT80"),
+		},
 	},
 	{ }
 };
diff --git a/include/linux/mfd/intel_soc_pmic.h b/include/linux/mfd/intel_soc_pmic.h
index 1111111..2222222 100644
--- a/include/linux/mfd/intel_soc_pmic.h
+++ b/include/linux/mfd/intel_soc_pmic.h
@@ -19,6 +19,7 @@ enum intel_cht_wc_models {
 	INTEL_CHT_WC_XIAOMI_MIPAD2,
 	INTEL_CHT_WC_LENOVO_YOGABOOK1,
 	INTEL_CHT_WC_LENOVO_YT3_X90,
+	INTEL_CHT_WC_ATHESI_RT80,
 };
 
 /**
-- 
2.56.1
