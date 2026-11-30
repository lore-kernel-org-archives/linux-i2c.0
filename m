Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.39.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796033311;
	b=zG1v9/job2T1H8ZSgxffMmlNJnKLklkKafKYEOpXjECMVy8oY0sqZa9/k3omcTjbwCPZ
	 bdxhSaxKeKdwUUra7VSBBgahIxT2F4g+KeD6cq0S+HZUFRZAAz/QfPKdG32Kexa9jUX/N
	 PwCmbBAo6AJe1f+332dX/vtsMtim2E5GqUKmBvT30hPwN58Zjz73oZ2L2oX0d84RECOyl
	 k0mkSGGPHVWoeq4Sbu/2pi9wJRWPXZLi9BEoXW1Ei0h8EoyCm/s5v/y1i3I1eDGWMUNSr
	 46Kc3LJcsgHJTo7G7XtDI9dzImwFz3cO/X2fGT2gFN9wbU43R1ODWTgbAP4jFbRVnSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033311;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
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
	bh=a261WAORE/VVBfVGLObyOGkN9FOm6Ms6T+oD26Z1Ipw=;
	b=1y0kF/aDA1wpN/Y6JWUPstWxb2QE/u8C/yddWjsgxXQcRtHrU2iRAJ2JF4OueNkr97kr
	 4b2BduKC7Q/xH8eKeXURnmZqc0sJwdxr/5n8s5csLppFRG5/y0fAKkHUwa9r2uPa+32JI
	 nyGH7JrJJ5I5gsspIrU+pdbUTkmZs40PV4RemwMCyvCW4vkkbYuZs9v4WetYEVLGAsVID
	 pOWbqpjwf08z6uORax8QgvzbvPQNnCcQqky6HiGv2rmwhzxkcI/BEOctXLzgnGw0CqpUr
	 fI9tVsTgaCBHAaRn3LmdbSTjeWEzpmkYH4ISAXm8p2qHP8XEVqtt51zK0wWQ4pgD7Mw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=tVncLBiK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.39.25
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazolkn19011025.outbound.protection.outlook.com [52.103.39.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E953E606A320;
	Mon, 30 Nov 2026 10:08:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E953E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=tVncLBiK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oHht32Bjz0va2IGQXyqiOLpG/pVIYdwFsFoDO2LVIjrSQCK/WL/vTKSxZBNIwRqFSkN7X4Sw4JJZQAwgqfR+qsyl07wsGHmNZwKPpB4gGcAGtpha/hOCJe/4JB8dfvfeHK7YiZ5spOMUFg/a9JD3XY0Y0pYicXhFAAZxF5l0ssk+LZCg1Dz4FC7cI3t/L0dB1zCa26T8rZT3n67GDnSmOFjrJGAajO17Pt0lnWsnW8VW6f1PJDovKetaufS7OiXU5bpUMtEyEyN342qg20KvjZVUHufJCOJhbiyYQx2TTXHK7b0EKhShtZblaXz9X5q1kIAg9UYGGcAvWfYOmKTTWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=a261WAORE/VVBfVGLObyOGkN9FOm6Ms6T+oD26Z1Ipw=;
 b=zRqCxH1y61HgXw0OA6gUZ4e0lZKG6GjYwZR7kmtfgkiwEcV1g4rPKqRn5iLpcEoM/Z5fJEmUCphr6qsVuA+DrwjDG2TcEdCe0Z3izhPNx/1kwERjOU0yyCenHOe1za08i6w+JdK9I87qJJwwbgaHDkNNr8G37EhOPePt7xLUcODqgC2QamtHoj39ZoIMdvTVDuoKIJJLu80YtGEqQZPckmT+cDSd11sFKOGQYtQqL4SmkFAgyrSWTY0phxWdY4iUfR0K4MKYwr7D59DgNrJxGOWbP1KRp8V+Vi7rqMEbWJAd0L4AehEcPdap9kJwKlPnlLmuVR2aSqKe8myNTaHVag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=a261WAORE/VVBfVGLObyOGkN9FOm6Ms6T+oD26Z1Ipw=;
 b=tVncLBiKKPTVDopCnCmIPgBT1Z9JB8GCKdZDJlhpRYS4Vdr3Tt41Jj/IHb6IdJ4bu3p7lKwA9X2Mu57NeNQWwoyGc3Uknbca4x3dLkIveCFcnUCob18kWcIAoQ/LKK3xj6WI8fs9E4QRSzii/lq/hT4m+XiTHjG/YXmnydLbjW6bxDqGCSELt4Qiqu/yZz/Xzkak4QTINmj1ORb8U+HycLZ5DzGduq+ba68Tl/bDL834L8eLOllX6hQr2Wud3yCrj7OKQQ1w+bNDv45sh7N3gJtN6zFNEfGChZBTx/xDAeIyutWLJEKtLQo6hL+CJKzFNLT6xtpV92hRMPd3ZhV3gw==
Received: from PA1P192MB3260.EURP192.PROD.OUTLOOK.COM (2603:10a6:102:503::7)
 by DU0P192MB2870.EURP192.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 30 Nov 2026
 10:08:28 +0000
Received: from PA1P192MB3260.EURP192.PROD.OUTLOOK.COM
 ([fe80::4cd9:8fb1:a060:f39e]) by PA1P192MB3260.EURP192.PROD.OUTLOOK.COM
 ([fe80::4cd9:8fb1:a060:f39e%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 10:08:28 +0000
From: Kennedy Cheskaki <kkituyi@hotmail.com>
To: platform-driver-x86@vger.kernel.org
Cc: linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Kennedy Cheskaki <kkituyi@hotmail.com>
Subject: [PATCH 1/6] i2c: cht-wc: Add Athesi RT80 charger support
Date: Mon, 30 Nov 2026 13:08:22 +0300
Message-ID:
 <PA1P192MB32603328C956769A3F243DB8B74E2@PA1P192MB3260.EURP192.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: JNAP275CA0007.ZAFP275.PROD.OUTLOOK.COM (2603:1086:0:4c::12)
 To PA1P192MB3260.EURP192.PROD.OUTLOOK.COM (2603:10a6:102:503::7)
X-Microsoft-Original-Message-ID: <20261130100822.12174-1-kkituyi@hotmail.com>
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
X-MS-TrafficTypeDiagnostic: PA1P192MB3260:EE_|DU0P192MB2870:EE_
X-MS-PublicTrafficType: Email
client-request-id: b36fd65b-d9b8-42d4-aafd-6efac3820eb3
request-id: 1dc3f253-3a6a-4f8a-bbe4-08df4ec9e0f9
X-MS-Office365-Filtering-Correlation-Id: 1dc3f253-3a6a-4f8a-bbe4-08df4ec9e0f9
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|8060799015|19110799012|20031999006|4140399003|260925184616899003|25010399006|39105399006|24021099003|23021999003|24071999003|5072599009|15080799012|5062599005|25031999004|40105399003|30101999006|440099028|3412199025|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?SlaQ5U8ckG7oO92gHL4nxMfZJPviZuYzmWLfnLtZF7PA0aN3AVOQRwtKbAId?=
 =?us-ascii?Q?BpXIjvcOlIhy4a3YkmQsg0UuFAxehhuQCy98Mx7O6Rc+4pD7Xcap0CxRy4/h?=
 =?us-ascii?Q?b2UfubO2PIOSWcu9N9q6P05HYiZkE1VebOMcsO70+xZbzJ45XKAXa1inb+tg?=
 =?us-ascii?Q?9/SDUqPvwOcRpC2MtiecFJQsbxO3FvSI7JroEVmrIhE1pshq9ID9wpYd4hD8?=
 =?us-ascii?Q?T8yVbo7R+b6Y2YZG0EHjXxkpWxM3iKVkP+QK+UT5rIL23FPufWYxeQEf6Ywe?=
 =?us-ascii?Q?nduqEqc6aX30p0AVaX77ZYoKdEI2Sk5652JG3uDPSw5cr+EY8wr5e1e9zpGj?=
 =?us-ascii?Q?nqYFY5cj5w+I9j1LumRBr2NxQrVV1rC/zWByQCm/riaFieShWwYLynXlKU1V?=
 =?us-ascii?Q?Ce/QeU6r0VQjv/4yRk3G0Wb1Jog8swKGoJIy+FfoI/Md/cgOch8JccTZ2pKd?=
 =?us-ascii?Q?MAibfmGriQYVKF0mko943kqfENqoVGk4M5o9EMUK59YO1+7m54UMJYZIyTOc?=
 =?us-ascii?Q?LhALUA4CO9fcZg8O/CZoudaea37n0i9o0nUPvPR+JIf/fF430hoJjHIaI1de?=
 =?us-ascii?Q?V6VKN9DsrD2ZH2PPI4F3aoMWZfPNthZMOYBGPFeUUek1FzEhun5WWiz3CbIG?=
 =?us-ascii?Q?hz6k8v7I2iqFL1C1wzoAwDVW1BAC6Ju4bYDjxySXHaMGzlk0Y8wjJiOYpYR4?=
 =?us-ascii?Q?iDdP1juxPQoMz9YiDgw/+JNN9a9ogcR4kVdA3QYsy2hmbjw3jOdpXNWIItE6?=
 =?us-ascii?Q?QqawJeNhwVlwhHLkhi3ghpbi1VlnZVsujFefQ5ZybOzshhWOcC69ewyrEbnf?=
 =?us-ascii?Q?rSC2F/jhT5Xz3Y536FCPDQOxv7DyM+vEDPa43z0QO5Zq+FpCNJcNIVDp6IYl?=
 =?us-ascii?Q?sfbufdor3ZIMJQl8vLpnhnI4PLPzoZl/vFyarsNJ6iRU+N/FYIS3CSFSUC+2?=
 =?us-ascii?Q?vj70E4nSvfyIeUzHVxl7lWoUllHQ3A3XxDx79NNR6XAA/9NeSZP7kWk2ypG4?=
 =?us-ascii?Q?vsxBGlZp/DgpTKr/vaDr0krMDwwPwApa11Ecwmvt1kEql6b2+0xVcVCcBTkD?=
 =?us-ascii?Q?gNc+w8PJFz/RZ8dFAhXuzd/z955di50IrMRI1hNr3YjYU5+pYwmJ2GTzwsac?=
 =?us-ascii?Q?QVlKrmVHoxN6?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?qIpMUbsLDBjJOENF2Sy43BRBz7kfNR7UMdGWx/Cv/jJkg+CXjFuHiPCnshFD?=
 =?us-ascii?Q?0ZU/9j53stA+1rNDF31dGCY4sJ+plL2fPGhmWcvDG3GwcUC4cQuy3m2IsX30?=
 =?us-ascii?Q?tnIriTVATsqo3kpqyszfuxP+/NIJlYSDo0C5Cq0yrB7C/Z8FBKyraMDaHFtG?=
 =?us-ascii?Q?PW+IUAKB1it/BhoINwDgvkPDk5jwWKNXJR4FbTf7sEw9cnSVNuKM/4CY5g6O?=
 =?us-ascii?Q?Nwe5Hj6ITyLpnkqgAsPOFvOWvyUvSkZBjzxDjIVPsWNQohPHKZ8acPUH/0s0?=
 =?us-ascii?Q?7E9ibOpRxklA6lLma27WesnBT9ovTSCwVZCJ8fkNgiMHtIiX21NcpAGlL3WC?=
 =?us-ascii?Q?/bRllQF6XzwuyxySGh3R5ZERh5l+H2gnBqDRVg/TSBfvpGVylelbgqSaOSUO?=
 =?us-ascii?Q?ARHV3/I/L/bmDl75qQDi46vOt8oMe5tiLnoG4QxZZY7TNTb5kfPPJ3hh9b1l?=
 =?us-ascii?Q?Lk8WM3O/3IuzcKnz774YM0ZIy+8z5fzVhRneoG4SQiFdxV73ciwfODRPYnSS?=
 =?us-ascii?Q?3H0mu4UOFCWgDtPtvLavXG8sz0UF594Zh3NHxsLoeFkJUDl7atJamYGsgT2X?=
 =?us-ascii?Q?N5nCO15RHqiWiaXxOePwQiZfIzS6P7uidG2q8lhdNQqMrE4su7y3sh77YSNj?=
 =?us-ascii?Q?jYLdOpmSlt/VlDp8xicgn41WkW0rci6bhreIMqlVGkTVB1IzDvxQCA4JB0Ll?=
 =?us-ascii?Q?s3RAc7En+SzR8eDsOfrtYJXRXhmBu0JegdOoQxDE+h2msZvoUcA1NrpofyfS?=
 =?us-ascii?Q?yh30515UA0reqeSxsLDBOjT7cXHdIBH3ALPSBAs5fhMXTYTO0vYJQqHxbMVn?=
 =?us-ascii?Q?pDK+RMzgal5K03ADlv1Wea7MBRn2YPv69v4ybh55WC35VIbi2Yogdn3vc+LQ?=
 =?us-ascii?Q?AZX7owyYe1cdl9hi2mfSMfdXwCJoMSAZnO92Twgd81mkUtrYH73ajU5mu+ym?=
 =?us-ascii?Q?ZIKxfkYT1kHh5Niw1XP7kER+iXzhvwFFyIOVk1CdhrZKk1hcXHns4HNHYGRn?=
 =?us-ascii?Q?h8FRaqw6RvfVxrIlVis6zTNYVbktWUQAZ5IcxKrITW0mOpA59hKbEcL/1cpi?=
 =?us-ascii?Q?RxR/Gk9FDf8G4PuXJd5oz18srIariyU9DeoJuRKsNBD5ARwVwwEZ+x+6sTvz?=
 =?us-ascii?Q?KcEBKL4KfQ7AUURh52pd060wpWcMErtsRiAwaYKP+WzndW70AWT3QRNK/IyI?=
 =?us-ascii?Q?Z9kIVWYDt+CAwfbnCc2r2WgfB3ypbzHjxJipyG5Qp4eWPfb1of8+EFLJc6nF?=
 =?us-ascii?Q?ngxV1fwkrjkVd05wW+/Ehwjyw1IYPtSJZlsITFfj4hCeLPOUofJmCfHcGg6X?=
 =?us-ascii?Q?AzWYoU/Q9ZZ7OUckisINV5F6zgjuQxf5++5fE22WKxDOBzIlyZ4WRsTFBVmW?=
 =?us-ascii?Q?cDxxP24lcXOWejWrLGWO1UR18ob1?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-4fb8a.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 1dc3f253-3a6a-4f8a-bbe4-08df4ec9e0f9
X-MS-Exchange-CrossTenant-AuthSource: PA1P192MB3260.EURP192.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:08:28.3389
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0P192MB2870

Instantiate the TI bq24192i charger IC at 0x6b on the Cherry Trail
Whiskey Cove PMIC I2C adapter for the Athesi RT80 tablet.
Signed-off-by: Kennedy Cheskaki <kkituyi@hotmail.com>
---
 drivers/i2c/busses/i2c-cht-wc.c | 28 +++++++++++++++++++++++++++-
 1 file changed, 27 insertions(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-cht-wc.c b/drivers/i2c/busses/i2c-cht-wc.c
index 0f1701b..22bf83a 100644
--- a/drivers/i2c/busses/i2c-cht-wc.c
+++ b/drivers/i2c/busses/i2c-cht-wc.c
@@ -10,6 +10,7 @@
 #include <linux/acpi.h>
 #include <linux/completion.h>
 #include <linux/delay.h>
+#include <linux/dmi.h>
 #include <linux/i2c.h>
 #include <linux/interrupt.h>
 #include <linux/irq.h>
@@ -423,6 +424,27 @@ static struct i2c_board_info lenovo_yoga_tab3_board_info = {
 	.platform_data = &bq2589x_pdata,
 };
 
+/********** Athesi RT80 charger IC settings **********/
+static const char * const athesi_rt80_suppliers[] = { "cht_wcove_pwrsrc" };
+
+static const struct property_entry athesi_rt80_bq24192i_props[] = {
+	PROPERTY_ENTRY_STRING_ARRAY("supplied-from", athesi_rt80_suppliers),
+	PROPERTY_ENTRY_BOOL("omit-battery-class"),
+	PROPERTY_ENTRY_BOOL("disable-reset"),
+	{ }
+};
+
+static const struct software_node athesi_rt80_bq24192i_node = {
+	.properties = athesi_rt80_bq24192i_props,
+};
+
+static struct i2c_board_info athesi_rt80_board_info = {
+	.type = "bq24192i",
+	.addr = 0x6b,
+	.dev_name = "bq24192i",
+	.swnode = &athesi_rt80_bq24192i_node,
+};
+
 static int cht_wc_i2c_adap_i2c_probe(struct platform_device *pdev)
 {
 	struct intel_soc_pmic *pmic = dev_get_drvdata(pdev->dev.parent);
@@ -506,7 +528,11 @@ static int cht_wc_i2c_adap_i2c_probe(struct platform_device *pdev)
 		board_info = &lenovo_yoga_tab3_board_info;
 		break;
 	default:
-		dev_warn(&pdev->dev, "Unknown model, not instantiating charger device\n");
+		if (dmi_match(DMI_SYS_VENDOR, "ATHESI") &&
+		    dmi_match(DMI_PRODUCT_NAME, "ATHESI RT80"))
+			board_info = &athesi_rt80_board_info;
+		else
+			dev_warn(&pdev->dev, "Unknown model, not instantiating charger device\n");
 		break;
 	}
 
-- 
2.56.1

