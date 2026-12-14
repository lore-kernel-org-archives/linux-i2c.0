Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.61
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797238711;
	b=e5c2JEEQAgkscsCcO6P8/KtDgygu8PFaBO3GktXtVgvyHsBHz0iBUD9X5xA1mYX0tevv
	 m4Ph1EZqvSQKyv9CZBi3s3g+DuzY+/a6aOKLh6tbCTxGr4PIk4sa4eY9Ucf5hNqWMTGdv
	 QFCWB8ecaALDZJIjm2KZrM62IesSligz3/QdkmO2v9cUHJ5EKg8EH6Mh8qMkOvQhIYMzs
	 0ibyqR8fM25AWbwCEtJhPoTguH939sgjlxxnAf/Or5JB+yUxzjMaljJcD59x06+I++pJc
	 FmQuh54RlUH0cylZP4kAqZmUwH+bQZ4KpqpXNyE6NcNMHSaSpKSt7/WiFLMYTfbE89g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238711;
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
	bh=MWyH5eDNwT4b+6yzMBpYsEaQdKPuJLtvfhGzXOyQS8c=;
	b=5kuUYKpdnpPSU+gJyDtp+emYmCRZZpiB6pY/iritAl/LSTakGrWGgtvMj+2s2EKa6xI5
	 q+k0xR53br+oKnGhRYh22cwg46zV6A64a+N0tLDga/ooGWH3M+JQm8HAaeC72u58+H31J
	 RySLf5a7QJ7n7kdjPnR1LmQ9l7nsx/cLd/LjM0y1sfkvwveA3ktVUD8bZWrfuJgYrS+6I
	 i6hWS6Jfrv3ASPQKAf/9afRvStHluuc50T/riTTrmjWRbCJocY360j3XcGf0l6aoU7xLm
	 caRmb9G1f/w/wd/lrwbdU6kIpz6Fc2gAjkmcDBqFZxP4+zExajtdDXGSVCtckkv5sbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=nDFigoj4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.61
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010061.outbound.protection.outlook.com [52.101.228.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C41606A31D;
	Mon, 14 Dec 2026 08:58:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58C41606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=nDFigoj4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eu+MZgz/qaBfks+hVvifYjaUBiG6IZ1gvy5mPQKJNdIeRtWm3RgWrCULWM30XfNgRht63JICKp8vRuEWekHy9oXqTAvVPAo5HnipTyP+S9j3E6UyD8YcXUBhYdH/cZ6H3Aocfc61hdcgQA1CFV/ZyVTdNL4uGHsl3zpNZNnu4n2RmilOCme7UmPlpXS0HSljNaiKfI1kdsxRmlpMmX88GrmcchrnDT0LHUzJdLuUL0+DzSt+SbK6POVwBnaWh+YfIvFW2Hagi1B2WzhMKCXM0Z0nshNj1f6Q8sKV/wljoZ10hjL+hD7ZmarL3yBA//M/tKViFeFjeOo5sZKKAQbuMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MWyH5eDNwT4b+6yzMBpYsEaQdKPuJLtvfhGzXOyQS8c=;
 b=nq7jorFc06xemFKoAPCtZn1wO5ETysN+z2Zk60yZnwof+CmhMtW7o3vcEJkvNFcGjq+eXdIpuaf/cdfrJQu/9NFdYLi7N0TbTm6RsTuGkkXxdPdA0tIBg+3VCJ8rfGFPO303SO2k7bp4m5w4WKvvSi8bV6SLpQAuYhEi2i5tz7I9vuix+r91xmqXcp9cgIhQO3UN2Bd93Ehu93KUhfxjLYF/RHXwv5J/FvwylbapzdDkXCkY2W0hpi8XFh0GOJ2xU4CFi9ApDayz5NOdLpLwyBEmnTJOr9gUqxENCfhugITXWgNFEYUSD6UT/6c9AiK8/ZYmy45k9aqBEc9G0PBvCQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MWyH5eDNwT4b+6yzMBpYsEaQdKPuJLtvfhGzXOyQS8c=;
 b=nDFigoj4kSbmmCRx2yTxxMIDSKi6sB2QVY8g22wwCND6HteW2F93hwv16f9jsCkG9zJFsaWRXGGKJ2iK3i01L9IWERA+v8ktbxj7cLZExwWTHgPTdmHGZXfDLoFkGiUUXtWvSQkO4o3i2+XMgCo8ozsfJ7NTKnYXF83L7UstV6A=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by TYCPR01MB9602.jpnprd01.prod.outlook.com (2603:1096:400:193::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 08:58:22 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%5]) with mapi id 15.21.0688.018; Mon, 14 Dec 2026
 08:58:20 +0000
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
Thread-Index: AQHdirB/olvuYhMwvESD6uJ+np3pErdaoCpggAFr1QCAADChIA==
Date: Mon, 14 Dec 2026 08:58:20 +0000
Message-ID:
 <TYYPR01MB66033A7B04534933C7C1878C86502@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <tencent_B387E830B62A8F6BDCDECF2E243358B7CE06@qq.com>
 <TYYPR01MB660364578C1D80B1CC34870286512@TYYPR01MB6603.jpnprd01.prod.outlook.com>
 <tencent_0B2EF6E70DD20E0C42475DB414DB81673F05@qq.com>
In-Reply-To: <tencent_0B2EF6E70DD20E0C42475DB414DB81673F05@qq.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|TYCPR01MB9602:EE_
x-ms-office365-filtering-correlation-id: d889a300-ed40-4ba6-6bd4-08df59c06722
x-ld-processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|38070700021|10067099003|261022105027099003|261021121427099003|261022115727099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|6133799003|56012099006|11063799006|4143699003;
x-microsoft-antispam-message-info:
 BHGvWjKP1q00iYaLBHuonI90KmpWaD9tJBAj7n24l4Vn4H+CPJn8FJ42UXqxh3FM7vUR+//CCsW0R75DNc6sV9BHXcHionSqYIWpc7R2pXkzQ9CZfzWVeEZ2HOXoghY5eiEwreJ9da25CroNC2ahfqqvVZDeH1JADUCvmey8PlJQX3M5ldRXYP11Px7S+KyE6ny3cfom9/E9QBGE0dBFb515MvVJkKd9OQJi4FiEOKajtXavhpUYg+9swZa0PtC5sFsUqUlh0Lt3zan+RdgWnH0agxIGt70/AHMWVtujxGx59+iNfgOw78uatADSycOSNxDQU/Mc3Hy8Wzq4FmsEEsAOekx3ZKYAib7gDDZAEkuYPkLPfLnQTpkYVOBsuiwQnHIO84JuWCh//EBwglNuCOr/7MC76wtLjMHaeCSx9Dc925H4R2xnLoV7FAvPnD0RDRDCoQY9V2Mn4N/RLCDlUJpvDz2N91DHjTjKgHfVj1zE9f2BoumCl73T5m736483qgCif2wchuzQkO9crHPU6NZAaDejzdc8VCQ076BTltAxC3OlwZYBQSk+WEnl4B/6n2Ga3vCeioqXH3gyIBymKbZaktAAEqYTO2JemFUhTYsPT6+w2s1DwdJ7vVulS9Lfvh8e8D99a0g54eOxGZKUfO6aKEzWGZ8F717oP5W/QIL/JY2YAKIfVkqN3BDn3NklLKiuXSq8s+4gWQSIq87+cr6tWgKfRfTARINI3oZbp5w=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261022105027099003)(261021121427099003)(261022115727099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?Ym5EOGRUc0RIOTVrMXlzZzljbVZveDBFQ3FHTXdzN2ljRFBmVEhWZnVSc1dv?=
 =?utf-8?B?UC9nS2QxSTN0ZWg3UlVUVGNWTjc4aWh0Nk1rSS9KSFlVVGZWK1F4eUhpbU1D?=
 =?utf-8?B?MktMelNwYUhmRFpPeUN4TUpnNnEvZDhzaWVZbjM2K0hUdFg1Q3pWMUNqYmZH?=
 =?utf-8?B?VmZUTVZRYkNKNFA1MXBmOWMrZTY5OElDdUNuaFgxYmdMN1NVOElYNGZROVpk?=
 =?utf-8?B?YWxqckozQTZ5ckExUzhTS0htSG1QYlU1WXNiSE1sZ2R1Q1lKNTI2WEZHNHE0?=
 =?utf-8?B?ODY5ekxIU1hqWi9TUy9PYUZWNXAyN3pUVEltWnl4OG5Za0V5d2x5OHBzM3RW?=
 =?utf-8?B?MjBnWXJFS2REaUc1cUY5U0FNWENRbFFiTWNXM1h3SmFibC93MlRMdnIySWdo?=
 =?utf-8?B?SHVUTDFZUjhUeklsWlA0eVJYYlRqN1NYSW1pZU14WEtzWGRHU0JHYXUwN2FM?=
 =?utf-8?B?amVTdUsyQ2lBYkd4R2l3WUhRemEwQlo3K0pzVFZkL2s3Q2dWNnIrdTZFWVNQ?=
 =?utf-8?B?UFhGTTVBbTZOUVluZjlHZi9QZUZuckRQVTRkazJvK01KWkEvaVhsb21QcHBs?=
 =?utf-8?B?N2RhbFVqQ1pxM2tHdGZCOFhuUmNmaDFJM2ZIYml1UzllaXlsc21SRDJpcWk4?=
 =?utf-8?B?R25jR1c5c0dtMWtWZWpZWDhPMEdzMjVXSENkcTVYVktYVndYWkVzUEYvcVE0?=
 =?utf-8?B?Nk01K1U3ZjBLNm5PN0Z2U1diQjBjSGFnanVRREdtajZyajhEVGtveFZ6STNS?=
 =?utf-8?B?NVhsTVovVUtqdTR4QVMxblZ5bnRCL3YwdzZtdGxsTEVpWWNWMEZ3Y1IwWEVN?=
 =?utf-8?B?VFY3amdnTmZKVGlVMlpRZmNFanQzRW1BMkF2V1Y5YjViUlBMODRjZGFQY0VG?=
 =?utf-8?B?Sld0cjhWbUdxajBSM2FPUEtpWmI5R0lKTnFhdE9ZOFp0OGl3c1NqQmpheVRR?=
 =?utf-8?B?Q3E3d3E1RTRtUnpOUVkrSVNSZkx5SFRGSlhMT3hIakNyS2N0Y0dZMkNxOU1p?=
 =?utf-8?B?M2FRWE5JOVBMUUtwbTFVV2d2QzRyQ3FCN1k4Yzd0QjN6UVBDME14QjVablRW?=
 =?utf-8?B?a0g0RWVGYktHYm90KzVzL3d1RUpQL3VLWk1sMVhMblNmajU3aGc4LzBrK296?=
 =?utf-8?B?YWhJQ3ltc0hzTVNxUndyMjhReG5aS1dEdnRrL0l6dkJVaW9wai9mSFFzRlly?=
 =?utf-8?B?THBLYkpUbzU5WGgrYk5POVJBd2gwQXVUZXU3MThDSDdxUDhiZW00NjM0ZVFP?=
 =?utf-8?B?UnBLOC96STNVelBMay9CSGZzWk5mL25jWndHTTAzU0h5WGxMbTVaRTBHaWFa?=
 =?utf-8?B?aEY0QU9pc2NrRkVISUFrTkZmWDAyUUpFNGxIeUp3OVF5eHU0eDZjOHpDMXFX?=
 =?utf-8?B?elQxOWYwc29wbXlDbENnaHVXaXdwemRZaS9zOGt3N1UwdSthU0pDamF2NHRs?=
 =?utf-8?B?RER1SFJaZVFHQU41YnBLQkhVcTRvcVBkMEpaRmlsMGNZZ3gvM2tZM0V4ZEF3?=
 =?utf-8?B?T2xjdmpTNVV5QUtRR1JkUTF0ZEo2WUladVd2RXFEMzB0TlpxR1ZhbHozcVo3?=
 =?utf-8?B?Sml2RGt1SERLamJ4STg3eTQrM0ZiNllzbmdBeFMyU213WCtnSlFPM2FKVkNo?=
 =?utf-8?B?NjdtdGZMYUk2L01Sd2prMHpuMGlKZ3ljbXhGU0RTQk1DSktocWhONFZaeXNu?=
 =?utf-8?B?cFM0SmF4Y1lrcWRtYnc5UnpjV0taMC9lQ3VMb010a2laTHFrNjBIZmgwYU4z?=
 =?utf-8?B?STNjSmduTThxckx0WjgxWmdhRjY0b2Y0Z0VaMkxQNFNRSU5UaktTMmlwbFFJ?=
 =?utf-8?B?YU5WRzQ2dzdsTmxTT1ZNZFZXeGRuWnJEODBXT3hQa25YQzUvbHJKOWlWY05L?=
 =?utf-8?B?QjVURkljcW9EWFlLK1IzN1BhNkhtZURtU3JpUEc5d1V4SkhtY3BLblU5SDVH?=
 =?utf-8?B?aWVEWE1Lc1JXOU95MC85RUc0Z3BjektYclJRcjNWWXd2cGpsMWlHeEZtNkhk?=
 =?utf-8?B?aVNOOVlya2ZIbS9BL1BBMDZhbHhjbUdCWkJvQm0yVC9saVh6S3ZkaVIrbDNM?=
 =?utf-8?B?a05zOUJUYTM5RWNjYkd1enRqb21PZm9kTzBoaUJ5U2VXUzM2SnN1RHhkU25u?=
 =?utf-8?B?bS9FbUV4ekl0N21WS2N2V1JsWG10cUNRcGViSmd1L1IzUmI1R1J4d1FZODN3?=
 =?utf-8?B?THZzMldBdjRHaW5HeG9laVNPNzllenVMN29kSDB6Z1lKTjlCWnZUWFBQZGNq?=
 =?utf-8?B?MFV2N3p4VUozaE5ZZ2pFUW1wQWFTM3ZzRDMrNVN3cEpTaVRwdG1HNlU2Vi9N?=
 =?utf-8?B?eG5zRE1TaFl6V2EyYi80QVViayt6ellOZ0RoU1BZdmsyYUFjLy92UT09?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: d889a300-ed40-4ba6-6bd4-08df59c06722
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 08:58:20.8269
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: XxT9TuVH0fad3u3fd9v33woh4tI1WlMAj/JMRkcWZeDVp4DdLIwwGTm9YHMgsdwZIvMRf/zHlIiwfAkq9FeMICxNFxtAbplynTFhYFWpyrg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB9602

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogQ2hlbmcgTGluZ2ZlaSA8
Y2hlbmdsaW5nZmVpQGZveG1haWwuY29tPg0KPiBTZW50OiAxNCBEZWNlbWJlciAyMDI2IDA2OjAy
DQo+IFRvOiBCaWp1IERhcyA8YmlqdS5kYXMuanpAYnAucmVuZXNhcy5jb20+OyB3c2ErcmVuZXNh
cyA8d3NhK3JlbmVzYXNAc2FuZy1lbmdpbmVlcmluZy5jb20+OyBBbmRpDQo+IFNoeXRpIDxhbmRp
LnNoeXRpQGtlcm5lbC5vcmc+OyBHZWVydCBVeXR0ZXJob2V2ZW4gPGdlZXJ0K3JlbmVzYXNAZ2xp
ZGVyLmJlPjsgbWFnbnVzLmRhbW0NCj4gPG1hZ251cy5kYW1tQGdtYWlsLmNvbT4NCj4gQ2M6IGxp
bnV4LXJlbmVzYXMtc29jQHZnZXIua2VybmVsLm9yZzsgbGludXgtaTJjQHZnZXIua2VybmVsLm9y
ZzsgTmlrbGFzIFPDtmRlcmx1bmQNCj4gPG5pa2xhcy5zb2Rlcmx1bmQrcmVuZXNhc0ByYWduYXRl
Y2guc2U+OyBZdWFuZnUgWGllIDx5dWFuZnV4aWVAc3R1LnBrdS5lZHUuY24+DQo+IFN1YmplY3Q6
IFJlOiBbUEFUQ0hdIGkyYzogcmNhcjogdW5yZWdpc3RlciBJUlEgYmVmb3JlIHJlbGVhc2luZyBE
TUEgY2hhbm5lbHMNCj4gDQo+IEhpIEJpanUsDQo+IA0KPiBPbiAxMi8xMy8yMDI2IDQ6MjMgUE0s
IEJpanUgRGFzIHdyb3RlOg0KPiA+IEhpIExpbmdmZWkgQ2hlbmcsDQo+ID4NCj4gPj4gLS0tLS1P
cmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gPj4gRnJvbTogTGluZ2ZlaSBDaGVuZyA8Y2hlbmdsaW5n
ZmVpQGZveG1haWwuY29tPg0KPiA+PiBTZW50OiAxMyBEZWNlbWJlciAyMDI2IDAzOjE3DQo+ID4N
Cj4gPg0KPiA+PiBTdWJqZWN0OiBbUEFUQ0hdIGkyYzogcmNhcjogdW5yZWdpc3RlciBJUlEgYmVm
b3JlIHJlbGVhc2luZyBETUENCj4gPj4gY2hhbm5lbHMNCj4gPj4NCj4gPj4gW1lvdSBkb24ndCBv
ZnRlbiBnZXQgZW1haWwgZnJvbSBjaGVuZ2xpbmdmZWlAZm94bWFpbC5jb20uIExlYXJuIHdoeQ0K
PiA+PiB0aGlzIGlzIGltcG9ydGFudCBhdCBodHRwczovL2FrYS5tcy9MZWFybkFib3V0U2VuZGVy
SWRlbnRpZmljYXRpb24gXQ0KPiA+Pg0KPiA+PiByY2FyX2kyY19yZW1vdmUoKSB1bnJlZ2lzdGVy
cyB0aGUgYWRhcHRlciBhbmQgcmVsZWFzZXMgdGhlIERNQQ0KPiA+PiBjaGFubmVscyB3aGlsZSB0
aGUgbWFuYWdlZCBJUlEgaXMgc3RpbGwgcmVnaXN0ZXJlZC4gSWYgYW4gaW50ZXJydXB0DQo+ID4+
IGhhbmRsZXIgaGFzIGFscmVhZHkgZmV0Y2hlZCBhIGNoYW5uZWwgcG9pbnRlciBpbiByY2FyX2ky
Y19kbWEoKSwgaXQgbWF5IHVzZSB0aGF0IHBvaW50ZXIgYWZ0ZXINCj4gdGhlIERNQSBwcm92aWRl
ciBoYXMgZnJlZWQgdGhlIGNoYW5uZWwncyByZXNvdXJjZXMuDQo+ID4NCj4gPiBNYXliZSBzdG9w
IERNQSBpbiByY2FyX2kyY19yZW1vdmUoKSBzbyB0aGF0IHRoZXJlIHdvbid0IGJlIGFueSBmdXJ0
aGVyIGludGVycnVwdCB0cmlnZ2VyaW5nIGF0DQo+IGFsbD8/DQo+ID4NCj4gDQo+IFRoYW5rcyBm
b3IgdGhlIHN1Z2dlc3Rpb24uDQo+IA0KPiBTdG9wcGluZyBETUEgd291bGQgbm90IHN0b3AgdGhl
IGludGVycnVwdHMgaW4gcXVlc3Rpb24uIFRoZSBoYW5kbGVyIHJlYWNoZXMgcmNhcl9pMmNfZG1h
KCkgZnJvbQ0KDQpUaGVuIGNhbiB3ZSBjb25maWd1cmUgc29tZSByZWdpc3RlciB0aGF0IHN0b3Ag
R2VuZXJhdGluZyBJUlEgaW4gcXVlc3Rpb24/IFByb2JhYmx5IGRpc2FibGluZyBpbnRlcnJ1cHQN
ClNvdXJjZXM/Pw0KDQpDaGVlcnMsDQpCaWp1DQoNCg==
