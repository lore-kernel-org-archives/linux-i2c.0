Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797243575;
	b=mbziVTNvbxQBhx72hfItOUWYPZ2WQGEF57I6ZHz0uXsjOgtWqiY+HUeszTpn0aSpMoYN
	 2JX8nwNn3aepui0Qcsmcvwa9a5eqxTArURjD81/VYs6pmsDeT0bS73Z28wZm7g9thDH7v
	 KYOWonsXSTtHSadz40cXcte6361VqOmiFxxgne8tTK2Rn+Y1clom2nxe+JLjZ68H9QJMA
	 oPNl7bu+wWHB+P2IPcT+kKpTslbu0SiH//DYUSMCEGwZtsLvvlUIxHfF5ahmQjEMpsqOf
	 IpFDdmvC0KJXGHhjeXhB9xOZHD7XHSGKYjEEkyflNIA06YkjH070Saa1rwGhGoDu6ig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243575;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ld-processed:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=srWjtmMV6bIlrMUAbjMd11yvgp5ASk/N1wcPANINQmw=;
	b=n2i3Uu13WWChYib0n2rfY6ce5AsG+67rZiBccY2Yfbah3R8qah4launTI2Q06Xaga/N1
	 jUHD7Y6SB7HN3gD4Ugge/12gHayA+p5AT/Er9O5DZsQsG2mBa3u7Y2roRtzfwCjvcY+ax
	 wOxt+5z33QOX+NQP4U2FTnmBPfbvOouwHBa1Z4luXqFkIqGhaGoDKduGNUUiSiFD7gKBc
	 6G8Bbcd4c0wjDPRUIueCXxfE9hqNOdhO6T0LsnEJM6xGeJgDdO9MJg5bfJM5llY/FCck3
	 a+H3qyGrVee0AXargZoUdrkv9eVpK51ziA8LsmWOeu5NG2Uta42LlC4AoBNYhJFSwTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b="EKGc6/7g";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.70
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011070.outbound.protection.outlook.com [40.107.74.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ED37606A31D;
	Mon, 14 Dec 2026 10:19:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ED37606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=EKGc6/7g
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HLN6XooIt9wfN0HP97NwhThThh6JzDZ0OwK0/yb3N5c0CPQxoImeLXozpabUb2ISyd1FwME0nG5UNpbw7zcHBwqCdLyuimwaiPCxsiSRGEoEvLS77lFNre5vgYIMfcsBp0JJfEqib3y3/sxdiB2goxt3BlyQdZ98Ug9TSZzSiIADnyiF5k6tVHS3PsfE/ScOqnUpoRYzxi19IDtQb16JEazHuUh6gXU0x7Z3bmj1Hi+eBbSpKVdXKm89q/1qBo9Q//Mi/Hb17MDjgGp6YWMDBANq1rrrTA//lCqeIenK2sk19TpCRVfdPaGlkPNLB0cbz/FQfhOTTDzcsMTVAqZX7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=srWjtmMV6bIlrMUAbjMd11yvgp5ASk/N1wcPANINQmw=;
 b=ZqPy6OHui8ybfm30Ff8A31nqoQZd27vRXx6cpNjn0bLTSZzjF2rEzw9an7eR1zgnY/LiDrQXlQcozNxNw1arftlE0VohPx9WC+TSG75UYm43YfWJ7uoCwMQjDGnNqzrO4FQGLLFPP2PRNsnboKfkaH7jr3LYpNmq1RCzAO4HQBsxD2Ki1JbAQXkjwUVysIbvZaJ34SdcdsDmN6LCQg06KAcSr03h6eQPlc/iyZ8myYdaFfoPaah11mgz6JI6N9iSmqNiT/xOrGl8Z6/+ObksS0aDFVFy9VJCkBMmv8f3dTnUmiSc1uKOd/CGwnVLrAhNTghG1xpx2cqZq1r5Up7fUQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=srWjtmMV6bIlrMUAbjMd11yvgp5ASk/N1wcPANINQmw=;
 b=EKGc6/7gyVwshOGhlHlZWKNYbEM/ahZxnusI70A6eXy8bApHYDWOd4mFWvsQ71r9pVoZqjw7fmg58G+/a4OGvfXmh9QteejRci73UIC68hT/xO+29puX3PtwC52iLdDXOQhKdcgxb2YixAx6GM9lRVRVKXtcpK7eQql8OoaPhFk=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by TY4PR01MB15708.jpnprd01.prod.outlook.com (2603:1096:405:2d2::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 10:19:30 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%5]) with mapi id 15.21.0688.018; Mon, 14 Dec 2026
 10:19:30 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: Cheng Lingfei <chenglingfei@foxmail.com>, wsa+renesas
	<wsa+renesas@sang-engineering.com>, Andi Shyti <andi.shyti@kernel.org>, Geert
 Uytterhoeven <geert+renesas@glider.be>, "magnus.damm" <magnus.damm@gmail.com>
CC: "linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>,
	"linux-i2c@vger.kernel.org" <linux-i2c@vger.kernel.org>,
	=?utf-8?B?TmlrbGFzIFPDtmRlcmx1bmQ=?= <niklas.soderlund+renesas@ragnatech.se>,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Subject: RE: [PATCH] i2c: rcar: unregister IRQ before releasing DMA channels
Thread-Topic: [PATCH] i2c: rcar: unregister IRQ before releasing DMA channels
Thread-Index: AQHdirB/olvuYhMwvESD6uJ+np3pErdaoCpggAFr1QCAADChIIAACkAAgAAMo6A=
Date: Mon, 14 Dec 2026 10:19:30 +0000
Message-ID:
 <TYYPR01MB6603A9BAE197C9D5D095A9A686502@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <tencent_B387E830B62A8F6BDCDECF2E243358B7CE06@qq.com>
 <TYYPR01MB660364578C1D80B1CC34870286512@TYYPR01MB6603.jpnprd01.prod.outlook.com>
 <tencent_0B2EF6E70DD20E0C42475DB414DB81673F05@qq.com>
 <TYYPR01MB66033A7B04534933C7C1878C86502@TYYPR01MB6603.jpnprd01.prod.outlook.com>
 <tencent_6D7E6620BBC07E744045EFB08D793CE2BC09@qq.com>
In-Reply-To: <tencent_6D7E6620BBC07E744045EFB08D793CE2BC09@qq.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|TY4PR01MB15708:EE_
x-ms-office365-filtering-correlation-id: ab330fb0-fb45-4eab-7948-08df59cbbd73
x-ld-processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|18002099003|22082099003|38070700021|10067099003|261022115727099003|261026140227099003|261026121527099003|261022105027099003|261021121427099003|261028144727099003|261102123227099003|261009223027099003|6133799003|56012099006|11063799006|4143699003;
x-microsoft-antispam-message-info:
 dp5oKWHoe2ogMAkNKDuo9E5UZB5SYwPbSac7ZsjKG7yhUfHQrVDhU2R+yGxSiRMwaas7rZn7i7NQhN0pn54unariKh/4OOgIxD6x3h6L2cBKsEclpwOiyvUE0wK+SyWfw2g1FqY4q90kfydn5TSOkvax64sfV9JvdyifJpZ4d8JQphSoOPcGvOvegT+7cQy+W9HiYMqP2Fmjq9T/lqmGhQ8N6FUXrPpNMyiWRVxix6SgbFHqUF4adp8W62tPPKuBqSg5RZahnOta1Ijvcl2UAu6EeW0S7iickFUZXJXZ/aNx7EC6dHD0jx6OIyk7Wt+cAh2K0hGg8fTgqTHdnYnl/Cdob7ZHo6/3wrfm8vBNYMSWvWbYrBREP1YZ/0wT6OoNQNotMFv+2+R3ZHwt6Va/Yr/NrR9jEVs0cqYu6ncRMJ8G3BbpgmGIUoWIMl6zVX9xoulNrlPlMK062rdAO8wDgWhf7Aucl3+xtwvUU3FkeqFbhMUJtK4EJk9a4c3VUSZrf5Xdmld2qR1l1QWuYl+QlH1Dv3Ve7XYp2YY3BIH9UudNY7NJiE3v8Jjq0VEaZuigKRwBjlcei7BtCnQV991/K+NnGHFCsRxVQ6KFncaKRY1Xly8qRwiClbvw+woTn6VA5JwUo5LU7dqxDG5TIwVmymfZr7zt381EVcGeja6kJCWGjHCBuE+CAXQaD7ysjVCm5jOaJFhkg+WQjC2vEVRsQicVHC1tjLjoC3NjKFPV60U=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(18002099003)(22082099003)(38070700021)(10067099003)(261022115727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021121427099003)(261028144727099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?dFVGSzRqbUhJSXhoNUx6b1RJYWZTVlhqSlcxRVZZNEwwK0J2b1hmNTI2Tyty?=
 =?utf-8?B?Y0xBU1g3cTFhOVFaU1ZIaWQ0Wjd2KzN4VFlLTXp6UUw4a0pKSENFMFN1SkZo?=
 =?utf-8?B?MlY2eVZtTndvdEh0bmJHZzhSY1kzc0tLdUVhdUVxdGZvMWhzdGM3NkpqdDhM?=
 =?utf-8?B?V25TbERIeVU1RXRJSWY2NlVsSjVuT3ZWWUZ6akhIaFlkQ290M1hDbk9JK3N2?=
 =?utf-8?B?YzFtbkJUemREVkowai96VkpZSWI4YncyMXdPNlNYQ0hvOVdQVDNGbGp2dDhv?=
 =?utf-8?B?dndWQXFrUm9ad1J6czQ1K0QrckpRQnFFMUUyYzZTNkV4QStWNmNha1RwM0VM?=
 =?utf-8?B?czh4VjJVcm9uMkk2dUNMaFFFbXZrK2h3SUZJZXhWUDJZajByT3BoL2dPVVpU?=
 =?utf-8?B?dWxUNkY0ejlSTWRtOFppUmthQnQxdm9Ra3VRcmJKZWMxZElaL3pzd0ZlVzBX?=
 =?utf-8?B?eC9aUFNpMjhpeXFsdVA0N3lOK2d5enB6YlAydEgyeDlVRVZLNWthSm04WFpO?=
 =?utf-8?B?VWxmWkRjSmFiR1ltMkc1UUJYcEdNMDErcS9RS2F5VlRsMWRpcmF2Qi96VWhI?=
 =?utf-8?B?MVhWU1FTZEpOUklVVy9ISGtsWXovTmZzdlM5a3dtcnVUM2xzUXpqN1huZmdu?=
 =?utf-8?B?QnAvNmVyNlVvSzhzbnNDNGdHOXFjQ1hPaXdOaXRUQmwwcldCbjhMUTQ0RS9y?=
 =?utf-8?B?b203YkRXaERSNytmKzdFSXFENXVYWHJTUGtIVXBDTHhzQ3ZDREhSazRWSmtH?=
 =?utf-8?B?OXhXeHgwZmdWSVFRa1k5MTF4SFJFN1VNQUZIZGJwOEdWRzRVdjNzMUs4RFZY?=
 =?utf-8?B?bXR0aTRlekdGalZ0SWNNcWJrd21tZFM1Q0ExODU0dC85SXJzY2swWHp2ZW5j?=
 =?utf-8?B?Q2pTTW1VUTExcUttaFVjUG1KcUFsNFlUMFAvZE01SzIzK0Y0dWNidUNsQXpj?=
 =?utf-8?B?eG1qSHBrdlRNRHgvc0doR2JkSjNGemFQVTRHbGg0U3cxQXZ5MDd2YU1BRExK?=
 =?utf-8?B?ejRHaUtRTnVtTHMydzlVTkJoNlZuSkNqbVJhWGQvRElyelR5by9BUTNzSkhr?=
 =?utf-8?B?RnhHcElvWnBNRFRrNkVxbDlzRWk5cVR6UlRPbERSQldaMytZVnUvTVNSTzhV?=
 =?utf-8?B?N1BIM1BqNlZIMTNzK1RGYWFIb0Q4N1B3dkl2dHlqUnllS1ZCUEVnS3hydWMv?=
 =?utf-8?B?dkJ6aTdlL3J6NUtzUE5pU3RTbThzQjc2U0FRRldXRmRiKy95Sjhya1RWdnJQ?=
 =?utf-8?B?Y3B0V0kwa0xLdVZHTHdkaVRlWkxDR0ovVFJGazRDOFMwVWJvYnpuOUZQY1c1?=
 =?utf-8?B?YjBoUk5sbGZncU15Mi9uMisvejFrRExxQmk4WlkySzU5cGswalBRWHdqN2VI?=
 =?utf-8?B?dXNnQWcweHc0QXFnQ2lha280WS9KcitCODRSNjRvOUpXQ0xhazg3emRkbE51?=
 =?utf-8?B?akcvM3VFVkFHVFE0anNGN1VDT01SOEd5SWVScHJIcXpPRHJpVmxldDV2cXV2?=
 =?utf-8?B?SldtZis4S3E4MXpub21wNjlWZHhQcE1LS082RnRYUVQ2dldvL3hRSFdCckJq?=
 =?utf-8?B?K0xwQnRoN2t1SXFvSEtpd1FFa0NtZUdIMDlMUGxIUk52Z0svMkJVcjZ3NHAr?=
 =?utf-8?B?OXNteUgrRnhWdGZlNTdnY3lFOVMzQ01YbFlCQkZNcUE2amZ4QXdVOUQ3d2xw?=
 =?utf-8?B?Y084VGZ3TlUvNnR4cXdVRjdYd0xuQnFtVTVyS0RIRXJUNG9kMGFCN2VyUUVk?=
 =?utf-8?B?Y0FPVWFMSHl0U0dybEVKcUd0azFuQzdMQ1YzVTB0SG9RUjFJdCs3c3VyRGpv?=
 =?utf-8?B?SUw2dWdtejJuOWpBZ3c1L3p2QnhUY3RmQWNVdzZOVlFkNm9WUmEwRmdxNWo2?=
 =?utf-8?B?cUxqVE5LT25BQzc1VDZpeTZJNlpBTHNVY0N0MjNWL0toRXFNVkJmZmVubXJM?=
 =?utf-8?B?ODE1QmZ0OWIrVGNZSGFCclhGeEZiVURFWnlTa0VYRG10d04rMmVyZmxGcDB6?=
 =?utf-8?B?c0tkV0M2ME4wdzQ3V0JiWjg1TlcxSXZiU0M2NERMODhqZWpNa211UW1GNGVV?=
 =?utf-8?B?bFpINHBTU295TDNoWmlVNVdpWHFjMWtyTHowS0JoT3V3ay9uYjJKa1NuUmdq?=
 =?utf-8?B?ZiszdUVUZ0hoWXphUUZJc1pUOXllcmRYWkxjd0NMSTNTT0FNNS9lVTY1dFJq?=
 =?utf-8?B?Y0o2R0lQZ29FbU9Xek1XeEZnck9zaFFjVkNLcWFQY1VneVhvYmdtYldhUGVM?=
 =?utf-8?B?RHBEVDA2VWFPalhhUzhRblE2cmVKcHFJTCtJME13Z1BHQ2dXMXN1d1k0TVpq?=
 =?utf-8?B?YTRMd3JMNDZIM0R4Y3BOMFkyRXZmeFJXQk1Yb3pNWUt6QXFHR1VFQT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYYPR01MB6603.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ab330fb0-fb45-4eab-7948-08df59cbbd73
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 10:19:30.1494
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Y+Z5E3bM0SCQMvfSOYiPCreCHFnjvzihTKR7yIvxDQOZmMjRGr+YuP9EdJEkoJRVBH54+TWmuE2cwVtdfvgQX/ZGTkA6ycj/CftLJu4wA5Y=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY4PR01MB15708

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogQ2hlbmcgTGluZ2ZlaSA8
Y2hlbmdsaW5nZmVpQGZveG1haWwuY29tPg0KPiBTZW50OiAxNCBEZWNlbWJlciAyMDI2IDA5OjMz
DQo+IFRvOiBCaWp1IERhcyA8YmlqdS5kYXMuanpAYnAucmVuZXNhcy5jb20+OyB3c2ErcmVuZXNh
cyA8d3NhK3JlbmVzYXNAc2FuZy1lbmdpbmVlcmluZy5jb20+OyBBbmRpDQo+IFNoeXRpIDxhbmRp
LnNoeXRpQGtlcm5lbC5vcmc+OyBHZWVydCBVeXR0ZXJob2V2ZW4gPGdlZXJ0K3JlbmVzYXNAZ2xp
ZGVyLmJlPjsgbWFnbnVzLmRhbW0NCj4gPG1hZ251cy5kYW1tQGdtYWlsLmNvbT4NCj4gQ2M6IGxp
bnV4LXJlbmVzYXMtc29jQHZnZXIua2VybmVsLm9yZzsgbGludXgtaTJjQHZnZXIua2VybmVsLm9y
ZzsgTmlrbGFzIFPDtmRlcmx1bmQNCj4gPG5pa2xhcy5zb2Rlcmx1bmQrcmVuZXNhc0ByYWduYXRl
Y2guc2U+OyBZdWFuZnUgWGllIDx5dWFuZnV4aWVAc3R1LnBrdS5lZHUuY24+DQo+IFN1YmplY3Q6
IFJlOiBbUEFUQ0hdIGkyYzogcmNhcjogdW5yZWdpc3RlciBJUlEgYmVmb3JlIHJlbGVhc2luZyBE
TUEgY2hhbm5lbHMNCj4gDQo+IA0KPiBPbiAxMi8xNC8yMDI2IDQ6NTggUE0sIEJpanUgRGFzIHdy
b3RlOg0KPiA+DQo+ID4NCj4gPj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gPj4gRnJv
bTogQ2hlbmcgTGluZ2ZlaSA8Y2hlbmdsaW5nZmVpQGZveG1haWwuY29tPg0KPiA+PiBTZW50OiAx
NCBEZWNlbWJlciAyMDI2IDA2OjAyDQo+ID4+IFRvOiBCaWp1IERhcyA8YmlqdS5kYXMuanpAYnAu
cmVuZXNhcy5jb20+OyB3c2ErcmVuZXNhcw0KPiA+PiA8d3NhK3JlbmVzYXNAc2FuZy1lbmdpbmVl
cmluZy5jb20+OyBBbmRpIFNoeXRpDQo+ID4+IDxhbmRpLnNoeXRpQGtlcm5lbC5vcmc+OyBHZWVy
dCBVeXR0ZXJob2V2ZW4NCj4gPj4gPGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPjsgbWFnbnVzLmRh
bW0gPG1hZ251cy5kYW1tQGdtYWlsLmNvbT4NCj4gPj4gQ2M6IGxpbnV4LXJlbmVzYXMtc29jQHZn
ZXIua2VybmVsLm9yZzsgbGludXgtaTJjQHZnZXIua2VybmVsLm9yZzsNCj4gPj4gTmlrbGFzIFPD
tmRlcmx1bmQgPG5pa2xhcy5zb2Rlcmx1bmQrcmVuZXNhc0ByYWduYXRlY2guc2U+OyBZdWFuZnUg
WGllDQo+ID4+IDx5dWFuZnV4aWVAc3R1LnBrdS5lZHUuY24+DQo+ID4+IFN1YmplY3Q6IFJlOiBb
UEFUQ0hdIGkyYzogcmNhcjogdW5yZWdpc3RlciBJUlEgYmVmb3JlIHJlbGVhc2luZyBETUENCj4g
Pj4gY2hhbm5lbHMNCj4gPj4NCj4gPj4gSGkgQmlqdSwNCj4gPj4NCj4gPj4gT24gMTIvMTMvMjAy
NiA0OjIzIFBNLCBCaWp1IERhcyB3cm90ZToNCj4gPj4+IEhpIExpbmdmZWkgQ2hlbmcsDQo+ID4+
Pg0KPiA+Pj4+IC0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQo+ID4+Pj4gRnJvbTogTGluZ2Zl
aSBDaGVuZyA8Y2hlbmdsaW5nZmVpQGZveG1haWwuY29tPg0KPiA+Pj4+IFNlbnQ6IDEzIERlY2Vt
YmVyIDIwMjYgMDM6MTcNCj4gPj4+DQo+ID4+Pg0KPiA+Pj4+IFN1YmplY3Q6IFtQQVRDSF0gaTJj
OiByY2FyOiB1bnJlZ2lzdGVyIElSUSBiZWZvcmUgcmVsZWFzaW5nIERNQQ0KPiA+Pj4+IGNoYW5u
ZWxzDQo+ID4+Pj4NCj4gPj4+PiBbWW91IGRvbid0IG9mdGVuIGdldCBlbWFpbCBmcm9tIGNoZW5n
bGluZ2ZlaUBmb3htYWlsLmNvbS4gTGVhcm4gd2h5DQo+ID4+Pj4gdGhpcyBpcyBpbXBvcnRhbnQg
YXQgaHR0cHM6Ly9ha2EubXMvTGVhcm5BYm91dFNlbmRlcklkZW50aWZpY2F0aW9uDQo+ID4+Pj4g
XQ0KPiA+Pj4+DQo+ID4+Pj4gcmNhcl9pMmNfcmVtb3ZlKCkgdW5yZWdpc3RlcnMgdGhlIGFkYXB0
ZXIgYW5kIHJlbGVhc2VzIHRoZSBETUENCj4gPj4+PiBjaGFubmVscyB3aGlsZSB0aGUgbWFuYWdl
ZCBJUlEgaXMgc3RpbGwgcmVnaXN0ZXJlZC4gSWYgYW4gaW50ZXJydXB0DQo+ID4+Pj4gaGFuZGxl
ciBoYXMgYWxyZWFkeSBmZXRjaGVkIGEgY2hhbm5lbCBwb2ludGVyIGluIHJjYXJfaTJjX2RtYSgp
LCBpdA0KPiA+Pj4+IG1heSB1c2UgdGhhdCBwb2ludGVyIGFmdGVyDQo+ID4+IHRoZSBETUEgcHJv
dmlkZXIgaGFzIGZyZWVkIHRoZSBjaGFubmVsJ3MgcmVzb3VyY2VzLg0KPiA+Pj4NCj4gPj4+IE1h
eWJlIHN0b3AgRE1BIGluIHJjYXJfaTJjX3JlbW92ZSgpIHNvIHRoYXQgdGhlcmUgd29uJ3QgYmUg
YW55DQo+ID4+PiBmdXJ0aGVyIGludGVycnVwdCB0cmlnZ2VyaW5nIGF0DQo+ID4+IGFsbD8/DQo+
ID4+Pg0KPiA+Pg0KPiA+PiBUaGFua3MgZm9yIHRoZSBzdWdnZXN0aW9uLg0KPiA+Pg0KPiA+PiBT
dG9wcGluZyBETUEgd291bGQgbm90IHN0b3AgdGhlIGludGVycnVwdHMgaW4gcXVlc3Rpb24uIFRo
ZSBoYW5kbGVyDQo+ID4+IHJlYWNoZXMgcmNhcl9pMmNfZG1hKCkgZnJvbQ0KPiA+DQo+ID4gVGhl
biBjYW4gd2UgY29uZmlndXJlIHNvbWUgcmVnaXN0ZXIgdGhhdCBzdG9wIEdlbmVyYXRpbmcgSVJR
IGluDQo+ID4gcXVlc3Rpb24/IFByb2JhYmx5IGRpc2FibGluZyBpbnRlcnJ1cHQgU291cmNlcz8/
DQo+ID4NCj4gDQo+IFllcywgSUNNSUVSIChhbmQgSUNTSUVSIGluIHRhcmdldCBtb2RlKSBjYW4g
c3RvcCB0aGUgY29udHJvbGxlciBmcm9tIHJhaXNpbmcgbmV3IGludGVycnVwdHMsIGJ1dA0KPiBh
IHJlZ2lzdGVyIHdyaXRlIHByb3ZpZGVzIG5vDQo+IHN5bmNocm9uaXphdGlvbjogYSBoYW5kbGVy
IHRoYXQgaGFzIGFscmVhZHkgc2FtcGxlZCBJQ01TUiBhbmQgSUNNSUVSIGluDQo+IHJjYXJfaTJj
X2dlbjJfaXJxKCkgY2FuIHN0aWxsIGJlIGluIHJjYXJfaTJjX2RtYSgpIHdoaWxlDQo+IHJjYXJf
aTJjX3JlbW92ZSgpIGdvZXMgb24gdG8gcmVsZWFzZSB0aGUgRE1BIGNoYW5uZWxzLg0KPiANCj4g
U3luY2hyb25pemF0aW9uIGlzIHdoYXQgZGlzYWJsZV9pcnEoKSBwcm92aWRlcywgYW5kIHRoZSBk
cml2ZXIgYWxyZWFkeSB1c2VzIGl0IHdoZXJlIGl0IG5lZWRzIGl0Og0KDQpUaGlzIGlzIGRpc2Fi
bGluZyBsaW5lIGludGVycnVwdC4gV2hhdCBJIG1lYW50IGlzIGRpc2FibGUgc291cmNlIGludGVy
cnVwdHMgZnJvbSBJUC4NClNvIHRoYXQgdGhlcmUgaXMgbm8gd2F5IGl0IGNhbiB0cmlnZ2VyIGlu
dGVycnVwdC4NCg0KQ2hlZXJzLA0KQmlqdSANCg==
