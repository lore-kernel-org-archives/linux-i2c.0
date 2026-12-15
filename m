Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797369218;
	b=xTj8/hkzX3DQbyagFuU/U4kTqGvGxjBVRk8PV4BMxFOUOzBY+thN16UsAUmVpUPqHbc8
	 fM6A9ZSnsoyTuKJZtHuTmtJ7dE+tDSjc9AmaND6PWrrOZmxWGQ4Wc7ru8kGhhYsdQbj97
	 jkhHe2ZTxUAhlHhZepywoXEVy1cllTUgF66XeaQQ2JfJgE9DiyvfA8XPB7M2TY74Jy7Jx
	 WJtMCCWjxZkBYn9vb5BlbsLrkvO5WtdId1Jgq1PIaF+QbKl+cA3jYUOQY0O79ocOCDceQ
	 +L3A0pFnahfWgYDtG4aMJ6umcNQY8KNxkhd5kh6LHj5zPuqZwH4y7sAZRvhVQ8SUyVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797369218;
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
	bh=k//U6/6cuC3+Vzaat2Y6gElbWFl19BsvVOgUAXlz44I=;
	b=pjD70afw8lVV9vzjoiWDjs2RsqrXyEOZhiPHb/2d6VUSOv2YUEG5GqyDkHVOXokLYe08
	 TnPGam9vanLL/GWerCqaJYYxa2Szz7U7gQcz9N9RYuZnH7QJZ2tkv1Ztn19Gd3wSLgmaB
	 MhEXx7F4IQjKcCKzp6cXr9enSdIhPRpkR8FqdvM3rnHF0NS6G8Cxqig8SuQGZwak352N4
	 p2aZA9NPj4JOTP/z50og0X/FANFT8JmN2OLUyV46xpWCGk/awHiihbvo2AUYi63Yi1NaE
	 Re80U9ZoBpICGeQKwZ5/LahxUbjMEye7btbr8lQw+Cg2/mJi426ns7OvUQ+ZWWO3SaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b="sI/5Xj8i";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.1
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazolkn19010001.outbound.protection.outlook.com [52.103.33.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25E01606A322;
	Tue, 15 Dec 2026 21:13:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25E01606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=sI/5Xj8i
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jTCv53nkFCMIkPlpdzFklgXuLej9DBB4NAUl4dqKCxKUEE0tIfRyd57ceqiEnW3LNq3NlrQqNNv7HchJMxbhdmYav0Ho0eGp53QKm6k1b/6f1EQf0izKkAuCnSnvxaLhe4R5kWCx93zklKvrlpb4q96I8tljFDFXYrw7FsvjEr57FssMoxJtIZvjEZCeSr0IEOcfQZ/3RWa4wo/WqmQgH70c8O3H3nUBw6v0L1MGWGAEPDxRHgXuSXGN4RrU45gcPUe9y5vAl11pZS7TKb4Ik2/J6+AVXjl7cz57B6J/iyi81zDfAoOG9bXz+aQq2lLDVvEKh/bqiOTPELsAtnKwAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=k//U6/6cuC3+Vzaat2Y6gElbWFl19BsvVOgUAXlz44I=;
 b=uc1GE8OH33NP28YqXYq+h6Yl20jUP6RtVBi39Ykeb29yXHuNxPEZmET+VGIjHREBAc8g0KIOM9ot0O30QI9Eu2MO9xYSBcvk0I/JD5OTFWdhqWZkp3VNrT5xX/YozsVk3vJONnvxFFJIlLDdw65neGRBVEZXW99bkGOaMS3OPvx1GUui8KMqtSNykM7FQVE/2mLicQLlrR/+VVd1/Rg/7a4YFeaoWXcNUbVrKG2IZVL+la6QsOz5rd7O14yi7zy2EeHn9NKjG54kpXXPebsnz8Ple+VOGXbEWQgq330R59UMACOgtCBS5SbrYg9vWRfZ54NW7I89OM32Zv1JverEUA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=k//U6/6cuC3+Vzaat2Y6gElbWFl19BsvVOgUAXlz44I=;
 b=sI/5Xj8iz5MZJCdlsQtiTyf8E4jVbbDq/eKxZXpqJ4aFLDRfZhshCmFCud1bvIoa8MYHFYYIOw7aR/FK0+6fmaaI1nQNMihirUMOOSdM0EWMUSSIxNsCetb7htHRno8sqxdKVblQdSRrsFH5f+4HH3gFRTQQBM4a6pkZoY/Sxyonmrbnug6wybP/L2oC/RoXIG23NikGig0DX0MsizX102lahA0Pa+OX0OsX9pN3vLUMBIh/s3ouxDIFjR2v6TOb8zzFoyccYZjKPM8hMq7oh96cKESvUam6GZPeuylU37XHro0LApqmGDCv2UPXk1/q44bJ+lEu22npJPoPIz4/Ww==
Received: from PA1P192MB3260.EURP192.PROD.OUTLOOK.COM (2603:10a6:102:503::7)
 by AS4P192MB1789.EURP192.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 15 Dec 2026
 21:13:35 +0000
Received: from PA1P192MB3260.EURP192.PROD.OUTLOOK.COM
 ([fe80::4cd9:8fb1:a060:f39e]) by PA1P192MB3260.EURP192.PROD.OUTLOOK.COM
 ([fe80::4cd9:8fb1:a060:f39e%6]) with mapi id 15.21.0688.013; Tue, 15 Dec 2026
 21:13:35 +0000
From: Kennedy Cheskaki <kkituyi@hotmail.com>
To: Hans de Goede <johannes.goede@oss.qualcomm.com>,
	platform-driver-x86@vger.kernel.org,
	linux-i2c@vger.kernel.org
Cc: Lee Jones <lee@kernel.org>,
	Andi Shyti <andi.shyti@kernel.org>,
	linux-kernel@vger.kernel.org,
	Kennedy Cheskaki <kkituyi@hotmail.com>
Subject: [PATCH v2 2/2] i2c: cht-wc: Add Athesi RT80 charger support
Date: Wed, 16 Dec 2026 00:13:27 +0300
Message-ID:
 <PA1P192MB32600499F33732355C63D98AB75F2@PA1P192MB3260.EURP192.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215211327.11875-1-kkituyi@hotmail.com>
References: <3a4455ff-77f7-4c24-b1bb-dc4f9bf07574@oss.qualcomm.com>
 <20261215211327.11875-1-kkituyi@hotmail.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: JN3P275CA0156.ZAFP275.PROD.OUTLOOK.COM (2603:1086:0:cd::12)
 To PA1P192MB3260.EURP192.PROD.OUTLOOK.COM (2603:10a6:102:503::7)
X-Microsoft-Original-Message-ID: <20261215211327.11875-2-kkituyi@hotmail.com>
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
X-MS-TrafficTypeDiagnostic: PA1P192MB3260:EE_|AS4P192MB1789:EE_
X-MS-PublicTrafficType: Email
client-request-id: 45635a68-1de7-4e88-9b8f-494aed172cfd
request-id: 7bafe6c5-2d3a-4539-eef6-08df5af047e7
X-MS-Office365-Filtering-Correlation-Id: 7bafe6c5-2d3a-4539-eef6-08df5af047e7
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|260925184616899003|15080799012|25010399006|24021099003|23021999003|51005399006|4140399003|5072599009|8060799015|25031999004|19110799012|40105399003|30101999006|440099028|3412199025|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?cnY3qx5JaxyvuPX1ycyCH9AQ+3aC/VsklKptQlPnkrl9Z8V5tSYcuXB+2O13?=
 =?us-ascii?Q?HqjhyKXroSOhZPDPenjjGAKoIOd+Wg+OqrhKhdo3SWrYWFOTN4csXoMuMDVZ?=
 =?us-ascii?Q?CG4s/0O05td3WBs258vJt1BNglkqr3x99jeRqQyKdkxo+CsbhWRAAhWd36Xy?=
 =?us-ascii?Q?NUDUbKbXJiGVxWKqACUVag9sO1rWg69pwEbm3mo5OZs58n6Dep9juNye7eXn?=
 =?us-ascii?Q?AiOwK2INE/GOKwzCydqB1S9bKXxjJs188g1ZuGPcu7n2mnpuFLlFX+/Drmpc?=
 =?us-ascii?Q?r5G75F+7jXqwH9CmogET/2T4WCkknf6EA82jKZtZxFedzUwaYVPo7jDTXi+7?=
 =?us-ascii?Q?wWRWmjTDZJnGEQZcbtYYvW2dzmqSbLSYqkN1HNQt/x3uRtPu+DTZxob9SDjx?=
 =?us-ascii?Q?bMQbttcUGTFL93sVwOJoozUZtiFuDjwd7P1/GyxguEB7YhtkMXlCdH2B0YWj?=
 =?us-ascii?Q?k6AgesSMPVqjRAVxD39SZU5hWr2a8QNe2jCjpKwa3PEZhIfNSCebpCy4hdpw?=
 =?us-ascii?Q?OH2yxoDKCIqppF+sDtz+PrN8rKCZT7Cb8Bek3VPXIZeZriIuKm13kikL3AR3?=
 =?us-ascii?Q?hNWpQCaArTvCOlhNC19GgKERryrHiyW8LKKDoF32Cls5lPX6e2vDI4fetYq8?=
 =?us-ascii?Q?oK5OeZl576A/aiMxXT582pXGzWlCYz+CgWMVxWnJGGK7L2ENox8lyotmvP0X?=
 =?us-ascii?Q?4ECJsX1/1E/IQN8X72m1BCkRYQeNUsD+7PhvFPt+rqM6ZaXDIsOBOkQD57jI?=
 =?us-ascii?Q?38s/Veav3HsAbbQuxDrfreXfNZKOudhgeFnZ89HmJgybmQ9A5/ux+zPMv3d+?=
 =?us-ascii?Q?8nZ0ZxuLhFPrly1/OX93Cw/5YST1yTQepq8pZbjIGKU1ZuTDS/C1udt3Fn02?=
 =?us-ascii?Q?hx4WzlIKtBVArtl0XadLeoyNeisH7PomKYkG9Dx8MIlV9plQxFzdrWupo4YX?=
 =?us-ascii?Q?RSbiKtQ1mqyLx8kw8fvDDpLd1IGf3VqumZ2t8XaxWZW+Uo0Zv+Z9nkpWWgNp?=
 =?us-ascii?Q?MyAPbWUm3e7Ai2WB/zwxGMqHYfCREIDXXb/3UI8Ym7dvysE=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?nLHbyYTR9rEWN9dRjxE6ZfEbIv48tDZV5Ym/NR58D8AOeD9QmVDfzUBBOqrZ?=
 =?us-ascii?Q?fMJ/e7Bdr6Gt03vdLMaKHtip9/tEG1nWOy/jTNMkdSXBbvLtAi/T8BvsBqsP?=
 =?us-ascii?Q?LGjc6Ij6MJgoOCc5e3H/2G27Z/mUezkCAA1niIHxBFUmUbNj3siArk+CPMjB?=
 =?us-ascii?Q?ANYjgmZfkDQWZI1lruuvgcmGXG1tUw8+sB39WLMbqGG0EfuLm/RJnVnRr4gv?=
 =?us-ascii?Q?I+9UBlnIE1k42mujnxyY6yG5xb01uA6cFfGyCmuC3dhHr5nrn3zLYs640Ljo?=
 =?us-ascii?Q?NUuy+JCpeOy3Fg/jmiznHLu7s/HhtPkv4BxIjcw9MrWvUHNYAmwnuQ0rcQkv?=
 =?us-ascii?Q?GsrYDP8EMo0Z9M8zOM/DGFWXsRtVRxMWpE3XUe11+++Wf0NgcJjWDWlWLBEt?=
 =?us-ascii?Q?Y5vb8+np4z1UnIwUS4qu6wPvKurdzm6iEOItqpRjwcyVjzWUeo7HfNnMjJx2?=
 =?us-ascii?Q?7+TJ4nZJIrgEmTjaLSWVpJqRtc3sughnyTFqlkr+RotN2+7pgUzKkgwX7q9H?=
 =?us-ascii?Q?2Pk8m0dDUdmtEUTJpzK1oupah8fcYHLoRTjbqc7AuGM26m6bsKa7qgqRSSjY?=
 =?us-ascii?Q?myzA4yIqu4+cct6bfZrGOH2gc72gUqcFEtppdbECr/9sqgFu/7hYwNmt6qX0?=
 =?us-ascii?Q?wQuCt2gOisAoCRCf1UOWWdCKI/CuqfWXksFzwOjEc+OhbqwOxSueZWnQdO/D?=
 =?us-ascii?Q?gj/DOT1SRw1l7RF9NzJEkRH9wN/gZTn3W9ubaYujrnbiQPNxSWDC52jNDdHP?=
 =?us-ascii?Q?f4B9OFQf0fQGtZVkIucZZBicCObu+6/t8UaERibgzu/fvUeT55skDmRn6tNP?=
 =?us-ascii?Q?DK3Cj1yN5LjfuRsERJQ3BbOb3EY05VTQAwc0OCseSI9HizdrJmFWZDslBn5A?=
 =?us-ascii?Q?5Xt9yxU99MYA4P3SsJKSW1NtWtiF2+JrT1cQt6EaNFLHLdxdLEuTNcBnMIFI?=
 =?us-ascii?Q?F4FE3XFvIAzLOi2UkN5AD0bNOsAxekqZDy8Ja5MDAqb/0XXiH1PxioUEowcP?=
 =?us-ascii?Q?TTrxKr/9cyoRk1zS62G5lT8V3gqfe5KszA/Y+NYE3XAbU+pXqkez5xrisW1I?=
 =?us-ascii?Q?biq7Fh49pjNospNN1Oa2Ra3wyBrhSjMyMVgo31ZekgR+HDrsaaLskpig+y66?=
 =?us-ascii?Q?Aqk5G3pqBFzcFlb3Ybx/jiiWsyjEXo8KXyxsAk1mQLIEbx9cmiz9UiINKAOd?=
 =?us-ascii?Q?6FlRnRN3g6DYwZxE1+tBj2jc3Wm2nkddBo/BbrL4K7oskaW7oNZY/jIKtfjp?=
 =?us-ascii?Q?F2qIFdZniET/djtxbGm8oZrxHpevH3XHW4FnTLKZQxa08vCJSxTkBD5fFfUW?=
 =?us-ascii?Q?7pIwQjM8GcErNSWlA41+Ur9YmUNJncSRTZbTD0V1wMz08eZMx/KVtvOHDoqb?=
 =?us-ascii?Q?aVVFIgVrUD35y1IkUi5kJTv62YIG?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-4fb8a.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 7bafe6c5-2d3a-4539-eef6-08df5af047e7
X-MS-Exchange-CrossTenant-AuthSource: PA1P192MB3260.EURP192.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:13:35.8305
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4P192MB1789

Instantiate the TI bq24192i charger IC at 0x6b on the Cherry Trail
Whiskey Cove PMIC I2C adapter for the Athesi RT80 tablet.

The Athesi RT80 charges through a DC barrel jack rather than a micro-USB
connector, so no "supplied-from" ("cht_wcove_pwrsrc") property is set;
the bq24192i hardware defaults to a 2 A input current limit.

Signed-off-by: Kennedy Cheskaki <kkituyi@hotmail.com>
---
Changes in v2:
- Match INTEL_CHT_WC_ATHESI_RT80 from intel_soc_pmic instead of using
  dmi_match() directly in i2c-cht-wc.
- Drop athesi_rt80_suppliers / "supplied-from" since the tablet charges
  via a DC barrel jack rather than micro-USB.

 drivers/i2c/busses/i2c-cht-wc.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/drivers/i2c/busses/i2c-cht-wc.c b/drivers/i2c/busses/i2c-cht-wc.c
index 1111111..2222222 100644
--- a/drivers/i2c/busses/i2c-cht-wc.c
+++ b/drivers/i2c/busses/i2c-cht-wc.c
@@ -423,6 +423,23 @@ static struct i2c_board_info lenovo_yoga_tab3_board_info = {
 	.platform_data = &bq2589x_pdata,
 };
 
+static const struct property_entry athesi_rt80_bq24192i_props[] = {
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
@@ -505,6 +522,9 @@ static int cht_wc_i2c_adap_i2c_probe(struct platform_device *pdev)
 	case INTEL_CHT_WC_LENOVO_YT3_X90:
 		board_info = &lenovo_yoga_tab3_board_info;
 		break;
+	case INTEL_CHT_WC_ATHESI_RT80:
+		board_info = &athesi_rt80_board_info;
+		break;
 	default:
 		dev_warn(&pdev->dev, "Unknown model, not instantiating charger device\n");
 		break;
-- 
2.56.1
