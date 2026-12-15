Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797331384;
	b=ZE5IBe8JAlCcUppC6NJ5rOopPVB/0a7KLSpLFD3Dlc2cJpmN+BhdIsrd+83s2Q+ba2RE
	 XAdxEG7HQbdnQT05Lk3v8tcFe0oG8bwa6eQhY/mUikmagPd5lCyL07ZYc8Oh9JFYZnzSW
	 f+kCt2c/GBkYjNopGN8Wg20KhTuR/eKfyYcPYtcmLbYUTYZUhEqbfbl/eYt5AIJTbt9ZX
	 bUgYWYVf1GmDY6u2YyH4+avKJqhYdMtQ/jH900gKRDoj6K5SZVC+nRvF08qHCcdlitHCe
	 fB+dIXQGrJpKGhBdRRDofLXIxPqh5SURSvZ2Vl0wtibBT/rRPFmG+hbhTkIGrmN8Mig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331384;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:From:Subject:To:Cc:References:Content-Language:In-Reply-To:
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
	bh=J4mA+1oqUXJli9k22NhlBPBSbXDX5+EBXsyHsVvw3MI=;
	b=iIAedVJjHyXbbJv9xvkiZ31ImEGo1Q4vwwLguZ/5/C3ZsFjTU6IUVQxQGtbMbm4v2TIR
	 oFxCbF0hAFAHN8vCQ0Ln7Kn7lf8IRcOnmLYlCVhc8KEKb6QeBJZK+5+kT09ppaz9BwLIo
	 pRUqLAcR6QJfrtLDlh0gktR4vjOmwJLqsffL+pfcZmBHjBl0LdI7WVj641a8VNc1j9QTg
	 NJ4i6CzWbb078TrDr6bz9z+a/oOl9t6ogFcKLUBMhzMZAbZhfo5W+7ooD5tjF4rVg6Jh7
	 ssTq0w18EeRpIuxzYJVBZ+5hGNViMN/0DXl2htlEONjzF5PD3uguzHrzub6BV03v8qg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=B6l6F0vN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.43
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012043.outbound.protection.outlook.com [52.101.66.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FDDD606A31F;
	Tue, 15 Dec 2026 10:43:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FDDD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=B6l6F0vN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=y+g1kuSjY0tQEeBdcJUYR5KjZ0aJ1xeBp3jB4APAz0sUJcfktNrXa6QvUzfGxvbo8OqQEuqNWT6minQ3QcgZqoHjv9O6RgdjYBT1wO54+O7cgJ2og3t9EwqvjmxJB4q/9LqFiREH/ZKLmlI6cnpbrY+jz5cOttVQyleWv0CTE9IKg4OhkK84iT/04AGOWGA+vBOE4Icbyuaj2vdePub6tcuCjHv5b82zzw6uIUJHX6+ojrG8Hxofjb2+ChwVFxG04WdtZZcakNlu4J7xcSCy+lyMdNnmeiDn7oq4hZG6In8hnJQ1LISb5U1MQmwj5ufMpFBI88QawHsi9MZafil7UQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=J4mA+1oqUXJli9k22NhlBPBSbXDX5+EBXsyHsVvw3MI=;
 b=XhoKybcJZPw9OBi2CK1U9Q2UbwKKxQW/SCg4aQwImMVmcUsOj5VQN3w2ylikIrNJKmqLxIGFvWHOqUw+KMwOvwWw6rqvAGpOM6Gsz1Uqc02GGfSBZeXItWynqTY1GvabOWXSjOdTTCQDf8yLlv6v4G4Gu12w3kRe/g+qP+uAYhYGWvhIaTHmjckrJGO7rbbsOHZt7p6M+5qK+MqGElrEIOIol7dNRvr/qib8IenShuOAXH3C3mjxJlnh/BzkyAg7AtZX6I/jzIj1wwk1p5KLg8ydD6iGAB4QB/3kqdkuOwbc0tlUBRaQIkKMmwjXpXB208GwLzf4NpYnlmz46uNhsQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=J4mA+1oqUXJli9k22NhlBPBSbXDX5+EBXsyHsVvw3MI=;
 b=B6l6F0vN6+2/HipWbFRf99j2Qq/HYnUkntUSYV+eL+dSHKKkbMpnSEZOqWGqjx9Dho+WzuAAjkxgHQE1DuBysx+dCEx8MGPJgLfeQ02bS5uXyjBlgT4ZR2tO6Rfke/pShKA00nFVBAAsTDd2vzudQMWiMGBy0ag5IMlW4dG5P8FcKXqjam6VxxXhi5M86BU/94Dj+VFn89L/2CQLKH7V0Mnd2IcVuFvZrL/5ilzz1mBPZF/cMazTRrRrs2/RAbOo/aRGSGcPEsL6XWjrdUvlnWqVuMfBO7+UarSuSsdqir2JsZ68+toEjlvJYHSCSR15nEg3PabZo7bTQBz2hWnjtw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM0PR04MB6802.eurprd04.prod.outlook.com (2603:10a6:208:184::17)
 by GVXPR04MB226016.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 10:42:56 +0000
Received: from AM0PR04MB6802.eurprd04.prod.outlook.com
 ([fe80::dc36:17b6:e5b1:fa51]) by AM0PR04MB6802.eurprd04.prod.outlook.com
 ([fe80::dc36:17b6:e5b1:fa51%4]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 10:42:56 +0000
Message-ID: <03207004-70c7-4c5f-be96-ba58a0f684cb@oss.nxp.com>
Date: Tue, 15 Dec 2026 18:42:46 +0800
User-Agent: Mozilla Thunderbird
From: Carlos Song <carlos.song@oss.nxp.com>
Subject: Re: [PATCH v6] i2c: imx: honour I2C_M_IGNORE_NAK
To: Haobin Jiang <lemonoutput@foxmail.com>, Andi Shyti
 <andi.shyti@kernel.org>, Oleksij Rempel <o.rempel@pengutronix.de>,
 linux-i2c@vger.kernel.org
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>, Vincent Jardin <vjardin@free.fr>,
 dillon.minfei@gmail.com, imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <tencent_D0E2628A4AA62FB8B265B2A28BBFA9566B07@qq.com>
Content-Language: en-US
In-Reply-To: <tencent_D0E2628A4AA62FB8B265B2A28BBFA9566B07@qq.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SI3PR01CA0005.apcprd01.prod.exchangelabs.com
 (2603:1096:4:296::13) To AM0PR04MB6802.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AM0PR04MB6802:EE_|GVXPR04MB226016:EE_
X-MS-PublicTrafficType: Email
client-request-id: ab27a11a-ab00-426f-903f-0d295e9ced02
request-id: 9e475e5c-918f-4790-441a-08df5a982df3
X-MS-Office365-Filtering-Correlation-Id: 9e475e5c-918f-4790-441a-08df5a982df3
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|7416014|376014|23010399003|1800799024|366016|56012099006|11063799006|6133799003|3023799007|22082099003|18002099003|261021123027099003|261021130227099003|261021121427099003|261102123227099003|261009221227099003|261022105027099003|261026140227099003|261022113327099003|261026121527099003|261009223027099003|261022075727099003|261022115727099003|261028144727099003|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info:
	ONKjZKPVNhmrziqQyMpl/uI+sfRKV11QzFb8lI0pIqpIPjvjXQ65EdlraLxjHpuuN2Xo6SyxK7h8IDJuFrtsQvtOMuXZnJB4gEIl4JcmKqiWZgh2jnZ+sEoMjrU7l56VopCbmNKxsib9y1mcxV0ZBfr3KRCVWzsMccbu9tYaNrQiYI4RrNOZ8UCJKN8bnuXK8/sKu6f0KPRRn5SYDVESxazM7DXovyeU2kiOrRWQTlAxTscHSxIPnur8jw1ptHt8URYojhb1ZO534Xnf18Wsp4kPC91NbHHNgGUntm2dmQUxey8FMciieVvPHFoC7mHVsP13h1JlC0uS6CBN6+I67+SOGdJqG/8BVexSsky+xsF/8stqHh8F+oJcq5H2kGD6c3KLuWN/iHYMRZUKXaPCmwd2/vp/zAF14NZMLjuLEJOdSRQVIaKrtYyD76j6g2pvfjKerlMb48NLvMFHWjkEfDqveIhqES8tHpe37T3BprO9rjeAhauSUIS2t0uAg5yTznzVblo3EPOWU0cwv2TqJu0xeWjemmfzyuItTefikAsC8896xNHEwg1cMAF5qG4EpumvnE8lLipyvM8IOuhVzPRXGiS/tJDZOOvdHi5rklHQU5Jdmd9r2czsHhRMInqQPAMPZ5dirVGusKeLS/Zmy4SGMKHOGxbQuynmUoYpydQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(7416014)(376014)(23010399003)(1800799024)(366016)(56012099006)(11063799006)(6133799003)(3023799007)(22082099003)(18002099003)(261021123027099003)(261021130227099003)(261021121427099003)(261102123227099003)(261009221227099003)(261022105027099003)(261026140227099003)(261022113327099003)(261026121527099003)(261009223027099003)(261022075727099003)(261022115727099003)(261028144727099003)(10067099003)(41080700001);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?d0ZmTHNZTkpNNldVVjdZbUNRS0dmMDZHenNCQXExMFY5c2pYSDV0VmtiYktL?=
 =?utf-8?B?cUZVMlVnZ2F0czlGSGw3NmVXRzdTNHZoSU1YcWJpTW9GTmc5RHNEZjhUZ3FC?=
 =?utf-8?B?RUZ1eDQ2ZUMvWnd2NnNnMjNORHNIVXhnWGcrYVBpbnNuVmZqbzUvZTF3b0JB?=
 =?utf-8?B?SkJ3MitzdThmOWNwMXdlSTVrYU5ZUWpSb3NVblJidk1nSDlPbUdJUXJkYjB3?=
 =?utf-8?B?b1VNdTd2Z0VJLzV3TDJkWHRiMVRpRVpiTHhrUTZjTk1hKzMxeEMvM3ZBQmdh?=
 =?utf-8?B?cmVMVUkxYndwajRicEpXMk1ORVVzNG1GYVh2RW9YTmZtR0Y4WXpGLytjcW9N?=
 =?utf-8?B?U096WDZyclFUMmlGczZ1Y2w4dkFjS0xtSkdKWllRbnlITzk2OGN4dFM5aVE5?=
 =?utf-8?B?cDRtV0dvYWFkdURuUkRTOXdvVG1Ld0g0cFJwQ3QxL1JHaGZlNnV5d082cVNG?=
 =?utf-8?B?WnR6WFdRSUxwaTJzb3p0WStxdFREQ0R4dTRzUkZiZWtTNWtRdnRXRW4vTTJB?=
 =?utf-8?B?ZHdXVjlyQXIzaTEzdmpScG9wZHBneVlUV21SRUt2TnlXWTV3cmY4a3lTbWJW?=
 =?utf-8?B?V3o5R1JqRDB6bDZKclNqSTdRRmp6OWQ5NERLNHg0Q2RLRXlUVmRPcFM2bExy?=
 =?utf-8?B?UE93c2d3VVVWekE5eC9ydVgzR24xV2pnWHZUTE9QcFM5Zkt2RjZKVzdFMHpO?=
 =?utf-8?B?aXR5LzEzZWRrQ2JTU1YwWTJPTkFQVUNCdDJINktTZWVYZnJGeVlRSHlCb1R6?=
 =?utf-8?B?ZnNIdzJUeXNnZEdWNEl4dkJOQjQ1UTFTdDEvOVgrQjdEaHl0QnhSMWhCU2RW?=
 =?utf-8?B?R3FONXVhSXdEZVlOb3JCQ0tQdCtJcGlDZnpkaUdUTWp4eGZWaGpSbWppU290?=
 =?utf-8?B?ZG5DSGZaV2tXcnBmMlpQQkhmc090MnRUYjYvaElxOVpTNWdHbFZnMmlnK2lL?=
 =?utf-8?B?bmNUSmYxZmZNSVBtTnE5eHpERzV5NE1QUGxmanYvL2pSc1owQXBZMWx6eXJ5?=
 =?utf-8?B?dU9zRmliT3ZSVEI5dENBOWJLeWtoQjdKaXNQdUs1czhId2p5VmdyRThRSEVn?=
 =?utf-8?B?b1QvMm1pbXdKcHRTbXJBV1N6N293WXNhb3pkc0FMaGtqeEMybmU5dDVEL1VX?=
 =?utf-8?B?L2E1b0VWUVQyMmp2WHIzaElOcllkaU9CL0lqOVBtN3ArQTB2VXAvVXlCUVA1?=
 =?utf-8?B?YXhnY3F1M0w4VGlMbittakVpajRwRjZFNGdOM1ZoamJxSnlHYWMvUEwwSnhZ?=
 =?utf-8?B?eVVDNFZHWkZoSWsrN2dDaXhmVENlcUQ5bXpGM2xzaW9MYUF4OWFpZ0VRMEhL?=
 =?utf-8?B?aDMyb3N1ZXgzZm9iNytvWm8xYTRMREgyWE9FQ00vUFptZ0JoRXAvZGxSRldZ?=
 =?utf-8?B?RXBqczdCRFF2aTk3VmdlWC9VQ2tPeUJweFBSakdteUVlSmlDblRiUGpNMUhV?=
 =?utf-8?B?WDBjcGhCblUvdEQ5ZC9PMER5M3I3eEFuWkkvS2Z3Sk1CSWloNmJEMnRHcE9m?=
 =?utf-8?B?N1RFbWtZWWdadTJpZllvZUExWnFKUVp1OXEyM1d6c0VjWmFmTHBFZHU0bzlH?=
 =?utf-8?B?Y1ZiVmVVL2hhOGVad3loZTBKbXoyZWNPVmtaM3ZpcDU4ZGZyYkpkSmpOWnlV?=
 =?utf-8?B?SWlYVHZzdW9tSTJ4M2UvKzVjcHZyL25nNnRnblUrd0QxNWR4Z21MN0NYaXBl?=
 =?utf-8?B?ZnF3SGkvejVVRmQ0R3FNaVJ3UVB6RiszeGhLWWxLUUcvKy82SGM0SVFDMmdG?=
 =?utf-8?B?QkowRmZSR3E5OXZOa1dvRFNsN3g1bVBvK1NJZzE5bERGMFNjTDY5SXUxYWhv?=
 =?utf-8?B?RTZpUGJZRXBBZzlhdVZyNGtCTlBXVFBKOEhEVlBMVUN1c1IycUIxT1I0L2Nm?=
 =?utf-8?B?eHhFQ1FNQTE5MFFwYWF4bXFFM2FibWlFdDJWQ3RReGpNalR4bFRQU24yV0RT?=
 =?utf-8?B?bFc5cExYcEJ1UUowNStBazJEVU1makZmbnN0ajRkejMyWStpVGJXWmNBS0NG?=
 =?utf-8?B?ajVyVG9pODZaNE4wdHI3bFZrOU96N0tjcHRTQXhDRFlpMW14RjE1eHJPVFhP?=
 =?utf-8?B?U3Yvbkd3U3lub3J1NDhrUXlGbE1wRFF5Wm5wUXpTNGYzVTIrclRtcmdlMG4x?=
 =?utf-8?B?YklDeUVYSHNNQXhKUVhsTUZMbHRwanNkMUtoYXVPSThOaS9GK0FBU0lXZlZK?=
 =?utf-8?B?UC9HeW84Lzd3Z3UxRkVTOTNBZDEwNDBsdVlTY1dNMGdqT3lyWUowbk1UaHp2?=
 =?utf-8?B?STVIckpDVVZQcHU2L2g3eS96VEl6T1JIWWQraXc4MTQyMGVzcU9LdHMrZWwr?=
 =?utf-8?B?cTdjVGlwY0dhV2NVSFE5THA3MDNwcWgwUk1mdjZHN1Z5WjU4OVdIZz09?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9e475e5c-918f-4790-441a-08df5a982df3
X-MS-Exchange-CrossTenant-AuthSource: AM0PR04MB6802.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:42:56.6816
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qfD3w9zK8wEM9U8HDZAIlN2cVjdnVBWAeUDgLcCM55TUS2lucGj4KRCNzB6hqMbFe/ZFGuQNSrs+t6GXAYKRYw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB226016

Hi，Haobin

Thanks for the update.I have a few suggestions for the commit message.
Feel free to use the wording at V7 patch:

> The driver rejects I2C_M_IGNORE_NAK with -EOPNOTSUPP, preventing
> NAK-tolerant wake-token and SCCB transfers. Honour the flag in PIO
> ACK checks and force flagged messages to PIO to avoid DMA stalls.
> 

The driver rejects I2C_M_IGNORE_NAK with -EOPNOTSUPP. This prevents
sending wake-tokens that need to continue after an address NACK.
Honour the flag in both interrupt-driven and polled PIO transfers.
Keep these messages off DMA to avoid DMA stalls.

> Restore acceptance of I2C_M_STOP for ov2659/SCCB compatibility [1],
> without implementing STOP between messages.
> 
> Following Sashiko's report [2], reject flagged zero-length reads before
> START with -EOPNOTSUPP to avoid an existing receive-path overrun.
> Unflagged zero-length reads are unchanged.
> 
> Tested on ALIENTEK i.MX6ULL mini with this patch on f7813d226107,
> using /dev/i2c-0 at 100 kHz and unpopulated address 0x60. The test
> kernel reports 7.3.0-gf7813d226107-dirty (patch applied but not
> committed). Logic analyzer CH0=SCL, CH1=SDA, sampled at 2 MHz.
> 
> On the same patched kernel, an unflagged 3-byte write returns -ENXIO
> after the address NAK (9 clocks); with the flag it completes (36
> clocks). A flagged 4-byte read returns ff ff ff ff (45 clocks), and a
> flagged zero-length read returns -EOPNOTSUPP before START. Captures
> and serial logs are in [3].
>

Allowing "I2C_M_STOP" flag to preserve existing behavior and maintain
backward compatibility[1].Reject flagged zero-length reads before START
with -EOPNOTSUPP to avoid an existing receive-path overrun[2]. This patch
is tested on i.MX6ULL mini[3].

> AI assistance: GLM 5.3 assisted with driver code from the author's
> problem description; GPT-6.1Sol/Codex assisted with the test harness
> from my test plan and polished the submission text. I have reviewed
> the content.
> 

AI assistance: GLM 5.3 assisted with driver code; GPT-6.1Sol/Codex assisted
with test plan and submission text.

Carlos Song

> Link: https://lore.kernel.org/linux-i2c/392c76a6-1ba5-4bc1-bfba-524025359042@oss.nxp.com/ # [1]
> Link: https://lore.kernel.org/imx/sashiko-outbox-187010@kernel.org/ # [2]
> Link: https://github.com/JHB11Hinson/i2c-imx-ignore-nak-test # [3]
> 
> Signed-off-by: Haobin Jiang <lemonoutput@foxmail.com>
> ---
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
> index ccf08cd63..623503dda 100644
> --- a/drivers/i2c/busses/i2c-imx.c
> +++ b/drivers/i2c/busses/i2c-imx.c
> @@ -612,9 +612,12 @@ static int i2c_imx_trx_complete(struct imx_i2c_struct *i2c_imx, bool atomic)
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
> @@ -971,11 +974,15 @@ static int i2c_imx_unreg_slave(struct i2c_client *client)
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
> @@ -988,7 +995,7 @@ static inline int i2c_imx_isr_write(struct imx_i2c_struct *i2c_imx)
>  {
>  	int result;
>  
> -	result = i2c_imx_isr_acked(i2c_imx);
> +	result = i2c_imx_isr_acked(i2c_imx, i2c_imx->msg->flags & I2C_M_IGNORE_NAK);
>  	if (result)
>  		return result;
>  
> @@ -1017,7 +1024,7 @@ static inline int i2c_imx_isr_read(struct imx_i2c_struct *i2c_imx)
>  {
>  	int result;
>  
> -	result = i2c_imx_isr_acked(i2c_imx);
> +	result = i2c_imx_isr_acked(i2c_imx, i2c_imx->msg->flags & I2C_M_IGNORE_NAK);
>  	if (result)
>  		return result;
>  
> @@ -1249,7 +1256,8 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
>  	if (result)
>  		return result;
>  
> -	return i2c_imx_acked(i2c_imx);
> +	/* I2C_M_IGNORE_NAK messages never take the DMA path. */
> +	return i2c_imx_acked(i2c_imx, false);
>  }
>  
>  static int i2c_imx_prepare_read(struct imx_i2c_struct *i2c_imx,
> @@ -1268,7 +1276,7 @@ static int i2c_imx_prepare_read(struct imx_i2c_struct *i2c_imx,
>  		result = i2c_imx_trx_complete(i2c_imx, !use_dma);
>  		if (result)
>  			return result;
> -		result = i2c_imx_acked(i2c_imx);
> +		result = i2c_imx_acked(i2c_imx, msgs->flags & I2C_M_IGNORE_NAK);
>  		if (result)
>  			return result;
>  	}
> @@ -1401,7 +1409,7 @@ static int i2c_imx_atomic_write(struct imx_i2c_struct *i2c_imx,
>  		result = i2c_imx_trx_complete(i2c_imx, true);
>  		if (result)
>  			return result;
> -		result = i2c_imx_acked(i2c_imx);
> +		result = i2c_imx_acked(i2c_imx, msgs->flags & I2C_M_IGNORE_NAK);
>  		if (result)
>  			return result;
>  	}
> @@ -1416,7 +1424,7 @@ static int i2c_imx_atomic_write(struct imx_i2c_struct *i2c_imx,
>  		result = i2c_imx_trx_complete(i2c_imx, true);
>  		if (result)
>  			return result;
> -		result = i2c_imx_acked(i2c_imx);
> +		result = i2c_imx_acked(i2c_imx, msgs->flags & I2C_M_IGNORE_NAK);
>  		if (result)
>  			return result;
>  	}
> @@ -1613,8 +1621,9 @@ static int i2c_imx_read(struct imx_i2c_struct *i2c_imx, struct i2c_msg *msgs,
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
> @@ -1625,6 +1634,12 @@ static int i2c_imx_check_msgs(struct i2c_msg *msgs, int num)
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
> @@ -1712,6 +1727,10 @@ static int i2c_imx_xfer_common(struct i2c_adapter *adapter,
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
> base-commit: f7813d226107618bac34f311bd613b658215f2c6

