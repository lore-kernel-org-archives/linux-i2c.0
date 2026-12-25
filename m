Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.60
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798168027;
	b=aoxuRWgGONVUKTXvI4Z0aAy1ij4p4urnfIP9ONb8EsJW/zINTwlzlM7s2GnELqdhx2C1
	 LyFraDxojgtHrmndtxmiWUqV8zbsBn3sEvEm9FDFqMGXiQFjGQsOSOKKIkX4AwzrX8+/2
	 xJQ31eadOfs2K8X8f4DfOg0VUWHfOkvvASuRjGjSx070yOLI3gxMZ9a7uRmBAHM+j7BT6
	 Q7oqP10oM7Fj/vG3CCRGBiqDvfTaj0MCstSQtNfuT2KrA5/9MsjA3K01L9iI41diNZOAw
	 Y4jnyFyKsxfnS7pxewYFag2QdKonE8i78ahnw5paf95YBOOmzCR2wfApMuLrXmtdGtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798168027;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SharedMailbox-RoutingAgent-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=lyYipw507+C5C7XB3Lp0xzeAIc4B1AUEOOoDY0vVlPA=;
	b=wP65BIAEgSbU6Ggj7lktFJq3+qJq4cA4C8QhphUC7iY5AjRjR8Ndb2DbApH8AcfmfoWa
	 mTflR+/KsigZQzijbQPHp87X0HEg3J6JRH5CwVxBT1eJCADXGQx2GT2NM1kahvV3kwfAI
	 uhTJoj8On5uN7vWwbOXfND9+Ux5y/ZCs9ykbphYjGLu95e+6w4Hwhfu60fjRpn18EAed7
	 1CWITw+Cd95TsJ7pXszGFmoibyEAmb+N7sjIhtkCnk6AxOyQvhws0EW0Q4cUIvRjk0HtT
	 bUbKFTG+RM42uS+sb66TKDpbndoUldoQH3k3AOxQp6xczCpWcc7oAikMIy8E8bRhyoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=fwnYoGPO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.60
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013060.outbound.protection.outlook.com [52.101.72.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AADB6606A31A;
	Fri, 25 Dec 2026 03:07:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AADB6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=fwnYoGPO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=le0AE1BgtepTLCKJFFCiqZqSH89DH7/Wth0R/NYKSODvaoJaUGcuSaR4/HDuapt+wLWDtxckrnnUw68cDRSCJ/ayocUboTRhV0xKBEjq9HJ+9Tr2OdC67xX5NiurenL6bRXjz5aPY7HG+4NW0cNDF1EFyDjPZdUSGksbQzHQxxBJQPzPjWeM+UVTOCZpV9pX5+mlccBgt6PuVVbJtFsOTQCE4EyF0TSdNo1f9BhYbN1MPdbWWl66m4tyAK7pwuHDfMryO+HCKPBuDYvGnsAOwjDOR0Y6ZPl9MY6P9xJkZe7Q7NMsFmiSJ92Ts+AKJyM8hqQWINfdz5K0HKp1lb/mWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lyYipw507+C5C7XB3Lp0xzeAIc4B1AUEOOoDY0vVlPA=;
 b=YNCfdQpKt6CEZiAyx0bTJfyCig2by3HIpw2VB20KrKARZVQP5S4KwzFmeqR0AWHyaruna2A9HJ+b4ITdVaaD38aaFx6Q3qcLKRC2ZFKqglez3EbjblE/QsruCJc6FcRMJQ0bZsUf5WT+e/uPbyfUhMcrl3VZd0ZOrvy15edqkNhPVED17CJ+8HmVZO1gibLBidhYHdtYDBo30vCYHTxwvnVnbyQs1c6U2mA1zkkrOG365aErA3ctF/oMHgN2Hm0OiNfQ2QfuD+YgYJlL+8aD4jGb6gTo6KzX2S1cYxGHZTXvVpgLtsdDFeXl3OCnAh81OdbPoZSciiBhhEchGdHXnA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lyYipw507+C5C7XB3Lp0xzeAIc4B1AUEOOoDY0vVlPA=;
 b=fwnYoGPOsaN0QJoWNrcgnVXWb6BiBAb+pke9CDtu8lkxwsb2H5PZXyIr+kRyTjvHTB0MHXKBYJ1Y9tYHsCas6jy+/PwykdED3CbZNDtiYOoZLpoV/AJaXDkOU3BXcl4Dy3coHXg9b7Fg+iYQ5o61m5czmx1yG621gSA8OayJV7GzgZNXtTjZu3tEhPdkCOQM+oWTPwCKmHYMYvWk+ICdEPKelyr734L/O9IIFzEUBj+j6B07vJrx3rirBPDn1vcKgzYVTlUAtPq+I9QLM5UCuD9tmqRJ+UMZaIMWVW5ta14SjO97AYir0f48I3GprwDwtS5cCYanyNtY7InkWjotoQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM0PR04MB6802.eurprd04.prod.outlook.com (2603:10a6:208:184::17)
 by MRWPR04MB12093.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 25 Dec
 2026 03:07:00 +0000
Received: from AM0PR04MB6802.eurprd04.prod.outlook.com
 ([fe80::dc36:17b6:e5b1:fa51]) by AM0PR04MB6802.eurprd04.prod.outlook.com
 ([fe80::dc36:17b6:e5b1:fa51%4]) with mapi id 15.21.0755.011; Fri, 25 Dec 2026
 03:07:00 +0000
Message-ID: <50f6cbd6-25e0-48d0-af3d-884a487b3e79@oss.nxp.com>
Date: Fri, 25 Dec 2026 11:06:50 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7] i2c: imx: honour I2C_M_IGNORE_NAK
To: Haobin Jiang <lemonoutput@foxmail.com>, Andi Shyti
 <andi.shyti@kernel.org>, Oleksij Rempel <o.rempel@pengutronix.de>,
 linux-i2c@vger.kernel.org
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>, Vincent Jardin <vjardin@free.fr>,
 dillon.minfei@gmail.com, imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <tencent_F0EFC5F395D25F28650064F4175F534BD608@qq.com>
Content-Language: en-US
From: Carlos Song <carlos.song@oss.nxp.com>
In-Reply-To: <tencent_F0EFC5F395D25F28650064F4175F534BD608@qq.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SI2P153CA0005.APCP153.PROD.OUTLOOK.COM
 (2603:1096:4:140::11) To AM0PR04MB6802.eurprd04.prod.outlook.com
 (2603:10a6:208:184::17)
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
X-MS-TrafficTypeDiagnostic: AM0PR04MB6802:EE_|MRWPR04MB12093:EE_
X-MS-PublicTrafficType: Email
client-request-id: 52794c17-4acf-48ef-8ba8-7dc5831aeea8
request-id: ea2fb0f2-8a55-4304-cbe1-08df623424b6
X-MS-Office365-Filtering-Correlation-Id: ea2fb0f2-8a55-4304-cbe1-08df623424b6
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|7416014|1800799024|19092799006|376014|261223233116899003|18002099003|22082099003|10067099003|261021123027099003|261021130227099003|261022105027099003|261022113327099003|261021121427099003|261022075727099003|261009221227099003|261009223027099003|261022115727099003|261102123227099003|261026140227099003|261026121527099003|261028144727099003|6133799003|56012099006|11063799006|3023799007|41080700001;
X-Microsoft-Antispam-Message-Info:
	HEuVmRQT0Eo8oOC2FJlzZi+rkM4UUEGCkKY0KQRTd18/OoP/hrUDX2Co8ZK8SfvmNzmyMhdpyceUczEdxfHTtxauIodtC3+QGV3S7QnBz70gXoyObih/pNzbnEgRF6D7YqLnGgcuETdhDBhHMP/+bQUWSdBMKZTNM83O/42Vr+HaTMSUzozgdO4fOZFFHyGPD9v86i6hhAJx9u6qtyGfU94KNFjOL2uQbvVLaaaCB9RjVSxAnMxDOo+ob0X320Awr9kBu+1M98dAsWG5xuUXDVtuRA047FV9UTZ10+xvFyNCp9CR/BF+w9h9CmFuY+LRnoVI+IE1f0GxS5h6g3xBDKMb0rm2MJfRaBHCAGmw7c5alRXGwSWyqjGjLqVgdbycE4eIVx1lgp0O7+lugxwK1WjSdG16mkZ3T7zGuXOkNFRwFan/woTCikMxNvtO8aVsw3AO13TUP27zONhoK87yknQ4RG4wKZjZZ21lpgQcWTSmMuopPO9A9zpRMWBm8ZmbPgnyVm9JDn2FNWz1MsoKmMLOrphULMeb3+5kwE0LY6zHP/TRK0SMIzY+ZPKf2/tXEAMg5+7X5378k2qzT8HuT9Qu6RrTni1WrJItQEZplOJDjJ2/Q5QNtP+gZ08UK6pHYefDNh4bo/ULVKLmPlMt+QYP1j5hWEJ0WlbXiHpDe94=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(7416014)(1800799024)(19092799006)(376014)(261223233116899003)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021130227099003)(261022105027099003)(261022113327099003)(261021121427099003)(261022075727099003)(261009221227099003)(261009223027099003)(261022115727099003)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(6133799003)(56012099006)(11063799006)(3023799007)(41080700001);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Rjg3Z0RkbHFEYWczSHhTZHJGY1k0R1A1TGluSGFoL0RRR3FWZmtQZ1pyU0FE?=
 =?utf-8?B?eFMyK2V4bFgvVStkY0FsbXN5QU0zSXFKSUNTS2g5VC9aUi80elc3SWpFb0xz?=
 =?utf-8?B?QVVIRkxXQlA5VmlYek5zSklWMnNaUnl2VTdYOGE2bjVTbFo4ek9GdklDd2g5?=
 =?utf-8?B?eDhWVzc4cDRGM0c3bVMvVk00RjNZSHY0OTlJekxscWpyQ2JlK0FVSU9KMU55?=
 =?utf-8?B?RU96eVBza3U4QnJ1VHR0ZS8zODl5bGJVbU4vRVNRbFNPcm5UUVBOK0M1S0p2?=
 =?utf-8?B?eEI3SEt2eUJXWjVxQWxzbmlSbmxlaVNrbHVDQmQweXY4SlF4aUdNYzhNMTV0?=
 =?utf-8?B?NElVMkQxWGJJcHBtUjJjYkpWS3l5L2ZIWVVZNXordnF2M2NyYjRPb0hlUHJV?=
 =?utf-8?B?T1ZjN0hQRFNSU2xMRUJha3FrWWpmOEVWWmsvcm51Ym1jVWhBUWUzQ1BVUjhj?=
 =?utf-8?B?eUVSOXNJQTBOSXVxdjg5ZjBYY1ZJbUpXcHNPQ2k3NGppNTB2dmh1Mkd6b2Iw?=
 =?utf-8?B?WXZVcCt2ZGJBSitlYXRaMXU0Q1pqS3djOC83ZVo0Rm90MDJHM3kxSkV0Ylpi?=
 =?utf-8?B?S2lEcm1tTlJ3MFBqNTduYm0zcDBwNjNIM3kvREtGUUtUQjFybWo1Z3Qwc2pY?=
 =?utf-8?B?cjByTnRzQ1FtSEtZbFRUeHFWb2paKzBoUGlXdzczd0NsdEF2c0paNGJycEky?=
 =?utf-8?B?QWFkeXYxczVTejJrVHdDMTI4TGRxQnBzekRaQVpRNjB4OEJ3bGlpL3psdTYr?=
 =?utf-8?B?UzBlUDdFaDZsdGRmSEtndVc4QUlBVXh5N0dxd2t3TnFsRTNUWVpORmQySXQx?=
 =?utf-8?B?S3FPSUd0WDFVNklQN0RzdXFrRTFDNmxMS0l6SW50cllBdElUSGI1WFZmRy9T?=
 =?utf-8?B?a0tLNndWbnVMenpWcjBUcitRTW5YVHhGbnpnaVhFV0hwU1VvbFJJS2lLeExX?=
 =?utf-8?B?aTltK1BQVS9YTFRETUpGcjZ4QWpUKzZhYitZRWFaT1FaTUFQdWxlbVEvMzJx?=
 =?utf-8?B?ZTUvUWpRWENFNGgyYlNNd3YvU0k0R3pnelllck94QjFBS3dxQ29aS1BnNE03?=
 =?utf-8?B?eUZOK3lhRFFPWWV5aCt1N1djNEw2SnFXTHVTYU41WXdubFFudzFNOWhVV3VS?=
 =?utf-8?B?NUZka0RmWDFPMnpmN29rZ3VuUHhZTG9sckRPUlJBM051c2JyUUJ6RWhEZ3Nk?=
 =?utf-8?B?V3Z2cURmbTAySkdrdmJwaG12NTNNL0RYUEQ5Y1dIRUp6emt3SHpXQzhVcHJI?=
 =?utf-8?B?YTRkTGgwSnZ6RHh0dmFrNHFYdU1ycU9BL2dzVlVuWSt2Qkt4YklKb2JFQnhE?=
 =?utf-8?B?U3k5YXpnUmZKWHlIM2htQWpYYzVjdVdSVGJzbVZSZVlUcEtUVXZDVDFzOG1y?=
 =?utf-8?B?dWkycHh3Z2dYTlMvWEl6Wkd5MzBSSDVwcXl5RFhtcFBnQVV3MCt1NWpVQmpk?=
 =?utf-8?B?YjlzWkFYOEhRU1g1RnJya3FESkM1Zk9xNndZa2lNMzdUT2NkZHBrZDRSV3Bw?=
 =?utf-8?B?YWp1MXRzTCtiR3FBSlBCdnhYcUtEWUNsaDJYMnlpUXlQRWhIN1NZb091d0dm?=
 =?utf-8?B?aXFwTkNBT1NXTmVVUHYzLzZEWmVFSENVV0xrcXdwTDdJL2xTN2NQREdzbVRF?=
 =?utf-8?B?SWVyUFZaY1BwdWt3RDdPdy9xdXZZK1B3ajFzQjh2TWhKeVBqWXQwUG5tbzVp?=
 =?utf-8?B?MUdkZzF3REVQNE50Sk5KaDlNVm5JMmhubGRVclpTL0V6WTdST29PUWJWenh1?=
 =?utf-8?B?eDRPTHQrZTZIOFZYVHRjc0Fyb0E2cVcrcmNOK3VKc0dRaHlHL3h4U0pQNUx2?=
 =?utf-8?B?ZlNhaC9MS0N1STFsVXRaL3krVTZtUlpZd0JYcUExSnRwMnlEZ2FUazVIZi81?=
 =?utf-8?B?OGIwcnowZ1NhN2NGQUdwcjJaZmFWb0JsdTRaWlRLR1BYSjI1eUNpL1cxL1Nk?=
 =?utf-8?B?RFpMZ0dpd3JpbUxENnlsdFVGVkxUYWZFY0VFQWRXN2wyYnZMMkRZbzA4V3k4?=
 =?utf-8?B?MVlJWEd3eVVCVTJROGZPTCthSkd0ejVTVWhya00xSWVkbjJWR1lST2lUQjNT?=
 =?utf-8?B?WElyOGlmb2Fubzg0WTRYL0dzeDdicHJLUW5PUGRqaEk5YTVQUTFVZ3JnWEJ1?=
 =?utf-8?B?d0xUWWVVajBkMkI4Z3JWNlk2VXVZVFN6d0VZdTdkaFV1clVoM0ZNZGp3TWxs?=
 =?utf-8?B?dVZ0RFViZDJiY2Q5OWNZMFA2cmZOM014TTZNcWtLZ1plSGIxN3RCNkZudDd1?=
 =?utf-8?B?b2xEbWJud29tOXVSem9IUUdhTHVRaDBuZWpuOTJNNUhSMFRpWUZrMlp5ZThG?=
 =?utf-8?B?M0ZnZ0orNFZKWVpVa1ZtMFd1anVEV2luaURLampQTnJsTEYrUFpBZz09?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ea2fb0f2-8a55-4304-cbe1-08df623424b6
X-MS-Exchange-CrossTenant-AuthSource: AM0PR04MB6802.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 03:07:00.7478
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vwxjrNSRRzd0F+y2foGQxWlbuV+c9WY9USUTtV3czSRAhoH6lxgGpYOX/4K/08BL/+Cypza0JUtN/9zfXMP4Yw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MRWPR04MB12093

Hi，

LGTM. Thank you very much, Haobin!

Acked-by: Carlos Song <carlos.song@nxp.com>

> The driver rejects I2C_M_IGNORE_NAK with -EOPNOTSUPP. This prevents
> sending wake-tokens that need to continue after an address NACK.
> Honour the flag in both interrupt-driven and polled PIO transfers.
> Keep these messages off DMA to avoid DMA stalls.
> 
> Allowing the I2C_M_STOP flag preserves existing behavior and
> backward compatibility [1]. Reject flagged zero-length reads before
> START with -EOPNOTSUPP to avoid an existing receive-path overrun [2].
> Unflagged zero-length reads are unchanged. Tested on an ALIENTEK
> i.MX6ULL mini board [3].
> 
> AI assistance: GLM 5.3 assisted with driver code; GPT-6.1Sol/Codex
> assisted with test plan and submission text.
> 
> Link: https://lore.kernel.org/linux-i2c/392c76a6-1ba5-4bc1-bfba-524025359042@oss.nxp.com/ # [1]
> Link: https://lore.kernel.org/imx/sashiko-outbox-187010@kernel.org/ # [2]
> Link: https://github.com/JHB11Hinson/i2c-imx-ignore-nak-test # [3]
> 
> Signed-off-by: Haobin Jiang <lemonoutput@foxmail.com>
> ---
> Changes in v7:
> - Rebase onto 95793dd6f77d and rework the commit message following
>   Carlos Song's review; no functional change from v6.
> - Link to v6: https://lore.kernel.org/linux-i2c/tencent_D0E2628A4AA62FB8B265B2A28BBFA9566B07@qq.com/
> 
> Changes in v6:
> - Clarify the I2C_M_STOP comment; no functional change from v5.
> - Rebase onto f7813d226107; the base driver is unchanged from
>   123cffeca4a3.
> - Rework the commit message and review history following Carlos Song's
>   feedback, and document AI assistance.
> - Retest on an ALIENTEK i.MX6ULL mini board on the new base.
> - Link to v5: https://lore.kernel.org/linux-i2c/tencent_E6D69775D91AD9FE45C994B3755CB1452506@qq.com/
> 
> Changes in v5:
> - Reject zero-length reads carrying I2C_M_IGNORE_NAK before START,
>   following Sashiko's review of v4.
> - Link to v4: https://lore.kernel.org/linux-i2c/tencent_877C99956190215D644EB959DF1663542A0A@qq.com/
> 
> Changes in v4:
> - Rebase onto i2c/i2c after Vincent Jardin's series was merged as
>   c2867bb0fa1d ("i2c: imx: add I2C_M_REV_DIR_ADDR and I2C_M_NOSTART").
> - No functional change from v3.
> - Link to v3: https://lore.kernel.org/linux-i2c/tencent_342A87BFCECA70C9982E68A79AAD878B6909@qq.com/
> 
> Changes in v3:
> - Rebase onto Vincent Jardin's I2C_M_REV_DIR_ADDR and I2C_M_NOSTART
>   series; move flag checks to i2c_imx_check_msgs().
> - Keep ignore_nak=false in the DMA write ACK check and leave
>   I2C_M_STOP unhandled for compatibility, as agreed during review.
> - Fix spacing, disclose AI assistance and record v6.6.44 backport tests.
> - Link to v2: https://lore.kernel.org/linux-i2c/tencent_E6A52FBBB25132C90B8E296FEB96E2C8CA07@qq.com/
> 
> Changes in v2:
> - Honour I2C_M_IGNORE_NAK on reads and force flagged messages to PIO.
> - Reject I2C_M_NO_RD_ACK; leave I2C_M_STOP unhandled for ov2659/SCCB.
> - Link to v1: https://lore.kernel.org/linux-i2c/tencent_0D2E46A782AC418BC52A1BBF04CA1AC98E09@qq.com/
> 
>  drivers/i2c/busses/i2c-imx.c | 37 +++++++++++++++++++++++++++---------
>  1 file changed, 28 insertions(+), 9 deletions(-)
> 
> diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
> index 38d15a8253c7..e91c0fb2573f 100644
> --- a/drivers/i2c/busses/i2c-imx.c
> +++ b/drivers/i2c/busses/i2c-imx.c
> @@ -611,9 +611,12 @@ static int i2c_imx_trx_complete(struct imx_i2c_struct *i2c_imx, bool atomic)
>  	return 0;
>  }
>  
> -static int i2c_imx_acked(struct imx_i2c_struct *i2c_imx)
> +static int i2c_imx_acked(struct imx_i2c_struct *i2c_imx, bool ignore_nak)
>  {
>  	if (imx_i2c_read_reg(i2c_imx, IMX_I2C_I2SR) & I2SR_RXAK) {
> +		if (ignore_nak)
> +			return 0;
> +
>  		dev_dbg(&i2c_imx->adapter.dev, "<%s> No ACK\n", __func__);
>  		return -ENXIO;  /* No ACK */
>  	}
> @@ -970,11 +973,15 @@ static int i2c_imx_unreg_slave(struct i2c_client *client)
>  	return ret;
>  }
>  
> -static inline int i2c_imx_isr_acked(struct imx_i2c_struct *i2c_imx)
> +static inline int i2c_imx_isr_acked(struct imx_i2c_struct *i2c_imx,
> +				    bool ignore_nak)
>  {
>  	i2c_imx->isr_result = 0;
>  
>  	if (imx_i2c_read_reg(i2c_imx, IMX_I2C_I2SR) & I2SR_RXAK) {
> +		if (ignore_nak)
> +			return 0;
> +
>  		i2c_imx->state = IMX_I2C_STATE_FAILED;
>  		i2c_imx->isr_result = -ENXIO;
>  		wake_up(&i2c_imx->queue);
> @@ -987,7 +994,7 @@ static inline int i2c_imx_isr_write(struct imx_i2c_struct *i2c_imx)
>  {
>  	int result;
>  
> -	result = i2c_imx_isr_acked(i2c_imx);
> +	result = i2c_imx_isr_acked(i2c_imx, i2c_imx->msg->flags & I2C_M_IGNORE_NAK);
>  	if (result)
>  		return result;
>  
> @@ -1016,7 +1023,7 @@ static inline int i2c_imx_isr_read(struct imx_i2c_struct *i2c_imx)
>  {
>  	int result;
>  
> -	result = i2c_imx_isr_acked(i2c_imx);
> +	result = i2c_imx_isr_acked(i2c_imx, i2c_imx->msg->flags & I2C_M_IGNORE_NAK);
>  	if (result)
>  		return result;
>  
> @@ -1248,7 +1255,8 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
>  	if (result)
>  		return result;
>  
> -	return i2c_imx_acked(i2c_imx);
> +	/* I2C_M_IGNORE_NAK messages never take the DMA path. */
> +	return i2c_imx_acked(i2c_imx, false);
>  }
>  
>  static int i2c_imx_prepare_read(struct imx_i2c_struct *i2c_imx,
> @@ -1267,7 +1275,7 @@ static int i2c_imx_prepare_read(struct imx_i2c_struct *i2c_imx,
>  		result = i2c_imx_trx_complete(i2c_imx, !use_dma);
>  		if (result)
>  			return result;
> -		result = i2c_imx_acked(i2c_imx);
> +		result = i2c_imx_acked(i2c_imx, msgs->flags & I2C_M_IGNORE_NAK);
>  		if (result)
>  			return result;
>  	}
> @@ -1400,7 +1408,7 @@ static int i2c_imx_atomic_write(struct imx_i2c_struct *i2c_imx,
>  		result = i2c_imx_trx_complete(i2c_imx, true);
>  		if (result)
>  			return result;
> -		result = i2c_imx_acked(i2c_imx);
> +		result = i2c_imx_acked(i2c_imx, msgs->flags & I2C_M_IGNORE_NAK);
>  		if (result)
>  			return result;
>  	}
> @@ -1415,7 +1423,7 @@ static int i2c_imx_atomic_write(struct imx_i2c_struct *i2c_imx,
>  		result = i2c_imx_trx_complete(i2c_imx, true);
>  		if (result)
>  			return result;
> -		result = i2c_imx_acked(i2c_imx);
> +		result = i2c_imx_acked(i2c_imx, msgs->flags & I2C_M_IGNORE_NAK);
>  		if (result)
>  			return result;
>  	}
> @@ -1612,8 +1620,9 @@ static int i2c_imx_read(struct imx_i2c_struct *i2c_imx, struct i2c_msg *msgs,
>  	return ret;
>  }
>  
> +/* I2C_M_STOP is not implemented between messages; leave it unhandled. */
>  #define I2C_IMX_UNSUPPORTED_PROTOCOL_MANGLING_FLAGS \
> -	(I2C_M_IGNORE_NAK | I2C_M_NO_RD_ACK | I2C_M_STOP)
> +	I2C_M_NO_RD_ACK
>  
>  static int i2c_imx_check_msgs(struct i2c_msg *msgs, int num)
>  {
> @@ -1624,6 +1633,12 @@ static int i2c_imx_check_msgs(struct i2c_msg *msgs, int num)
>  		if (msgs[i].flags & I2C_IMX_UNSUPPORTED_PROTOCOL_MANGLING_FLAGS)
>  			return -EOPNOTSUPP;
>  
> +		/* The receive path cannot handle zero-length reads. */
> +		if ((msgs[i].flags & I2C_M_RD) &&
> +		    (msgs[i].flags & I2C_M_IGNORE_NAK) &&
> +		    msgs[i].len == 0)
> +			return -EOPNOTSUPP;
> +
>  		if (msgs[i].flags & I2C_M_NOSTART) {
>  			/*
>  			 * NOSTART continues an already open frame. The first
> @@ -1711,6 +1726,10 @@ static int i2c_imx_xfer_common(struct i2c_adapter *adapter,
>  		use_dma = i2c_imx->dma && msgs[i].len >= DMA_THRESHOLD &&
>  			msgs[i].flags & I2C_M_DMA_SAFE &&
>  			!(msgs[i].flags & I2C_M_NOSTART);
> +
> +		/* A NAK'd byte may not generate a further DMA request. */
> +		if (msgs[i].flags & I2C_M_IGNORE_NAK)
> +			use_dma = false;
>  		if (msgs[i].flags & I2C_M_RD) {
>  			int block_data = msgs->flags & I2C_M_RECV_LEN;
>  
> 
> base-commit: 95793dd6f77dffe55ebc81c06df5880a5af88126

