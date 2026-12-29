Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.71
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798541166;
	b=4c+2hIlLkmiyJv/38lR1DAtvjbxJa+qNNOBvID+g4FYfbhTEsmZv5wS0eWe1v6iTZ9r9
	 rEVfPPZn+UxjahqUnYBIP6MzWPF/yYHbo+52BuiNEQ11f8T5893478r+pWk3jmLk3lZaU
	 QV7CRAzjki05T7z3bEX1NwFEv4aCh/02aMUlgoFdGhQU8EB70D9+ss4krkpKGEPJ0xxSZ
	 Xa7nwwdnrCkGtFyTJn3l7++wGEbXUclIIqqvb2cVY2zW80hViQ0kDxa2dsGf4yXiNJfy8
	 gKrizIATmuZI6X+aINIIfeaVzVRv4FszA3XT9pslxVMAnJHyNMKoFOiW3kYnFKuBhNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798541166;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ld-processed:
	 x-ms-exchange-atpmessageproperties:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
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
	bh=lMc/G1LHM83lNcDqHAZjSmL0p8D0fSIhXhPN+DmUGyc=;
	b=SojeXPimJKj+cj8eQ5E5Kk8GehzcMp4d2KlZcIk0U7axD4EWa08CbNWUIBzB85Jbtf8x
	 ECGMnnYqYNGz/m7q7vwCPiTOF4FyTIINcs26qoLySLW3H2GKmTyJPMffT75f8VNFBxUzh
	 RNrs/EDW41+P3NilUpWwn0u8gpSWukiHjViolca53Gwjm4wkmiFNl8Z5TxKJARpUl4ZKP
	 zoj6fH6I3J/VNV9RC50Ctssik3I6clw+wjSF/284EQ8DASpHrK5ThbDpPLPGZNH5jQWpQ
	 QxZl1gdanXS57L84SqcI5h5yUKTc4FINC2aZqdKu0G+B/dXk/5JZfzAETeaczuu+nNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=einfochips.com;
	spf=pass smtp.mailfrom=einfochips.com;
	dkim=pass header.d=einfochips.com header.i=@einfochips.com header.a=rsa-sha256 header.s=selector1 header.b=qMOkPesm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.71
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010071.outbound.protection.outlook.com [52.101.61.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66D80606A31F;
	Tue, 29 Dec 2026 10:46:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66D80606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=einfochips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=einfochips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=einfochips.com header.i=@einfochips.com header.a=rsa-sha256 header.s=selector1 header.b=qMOkPesm
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Rk65ZyrWvz2se/s5R7q9nnddbRyqqnfHPuDl1VobqsAZ3Yp9YFSc2frTznSrSggsYU0zGAGriiQklacUzZha1rXORDL2rzQJmoSJzKV8fcI0UMzR1h3x4pKLMD1FPb9R6Omycc2O3b75yKqo/CRf2Fy8vKn5WLD90wkEWrl9NlDtnR3wgkadGVE153GIuW9cGEXMFZtrg3nhwr+5Xf8sJQv8NQY6SjLPvEvfNOOCeTxZHQYU7GzmOo+jDNX+l/OXDS28euhVzIlA67jmr1yrBNLhZJlvnhWE4qt8cCwg6qSv4gGwRQIleJmu66f+XKc7ThNj85gD+C3msBr2ixNJyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lMc/G1LHM83lNcDqHAZjSmL0p8D0fSIhXhPN+DmUGyc=;
 b=XesQZNlHLRDho2sl6gFE5ZVuUCYw/8qhDsaGMW1XTkL3quLlQwy5OnLcWrAqOqTJqJzVtnc7vk1yBMcdYtBJc7JuQXBWhIlRK0zcwNT3FBWUypiv7u5cf3/YUeX9OIIX4d7UZ9UHqwPXSm1TQ/r5cykQZ64DnbevxJFt6BwLIlYyK+dZoUJElYg9SmURtHl0sQLNTj/r3wcuYXC3Tm/FX7aamOcp3pnf5omyUe4klHwEfoCTjsT344/w2tN0Rnzfp9K+xgG/Tx8uLgHGEJu338d7e46gkZkQSyuIpIFwahiSNuQoeG7o/cPAeStu6xdNnKS07+3UDJKgEwFoeLviMg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=einfochips.com; dmarc=pass action=none
 header.from=einfochips.com; dkim=pass header.d=einfochips.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=einfochips.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lMc/G1LHM83lNcDqHAZjSmL0p8D0fSIhXhPN+DmUGyc=;
 b=qMOkPesmnpgH+yNl1ZqA94BlI9rvT2O4D7BynOfmUssRoqSwoBSKcIONVfyaAluhAgUtD7mnOnvnX6WG27zc9pCNPdDjHgwJWjTmrVgTOYS5pxoBV3SMJkxiivLHq/tbt2xm4OwiSDk2FqF3TJEYx0OScKafbG/WnskdwP8RJHc=
Received: from BY5PR04MB7025.namprd04.prod.outlook.com (2603:10b6:a03:22f::17)
 by CH8PR04MB993694.namprd04.prod.outlook.com (2603:10b6:610:2ec::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 10:46:00 +0000
Received: from BY5PR04MB7025.namprd04.prod.outlook.com
 ([fe80::97f1:60bb:2ae8:6f01]) by BY5PR04MB7025.namprd04.prod.outlook.com
 ([fe80::97f1:60bb:2ae8:6f01%5]) with mapi id 15.21.0779.004; Tue, 29 Dec 2026
 10:46:00 +0000
From: Pinkesh Vaghela <pinkesh.vaghela@einfochips.com>
To: Pinkesh Vaghela <pinkesh.vaghela@einfochips.com>, Rob Herring
	<robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt
	<palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti
	<alex@ghiti.fr>, Andi Shyti <andi.shyti@kernel.org>, Mika Westerberg
	<mika.westerberg@linux.intel.com>, Mervyn Pretorius
	<mervynpretorius.oss@gmail.com>, "linux-i2c@vger.kernel.org"
	<linux-i2c@vger.kernel.org>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "linux-riscv@lists.infradead.org"
	<linux-riscv@lists.infradead.org>, Min Lin <linmin@eswincomputing.com>, Arnd
 Bergmann <arnd@arndb.de>
CC: Yulin Lu <luyulin@eswincomputing.com>, "samuel.holland"
	<samuel.holland@sifive.com>, Darshan Prajapati
	<darshan.prajapati@einfochips.com>, Pritesh Patel
	<pritesh.patel@einfochips.com>
Subject: RE: [PATCH v6 0/7] riscv: eswin: eic7700: Add support for clocks,
 resets, pinctrl, HSP bus, I2C and watchdog
Thread-Topic: [PATCH v6 0/7] riscv: eswin: eic7700: Add support for clocks,
 resets, pinctrl, HSP bus, I2C and watchdog
Thread-Index: AQHdgYbbMu6C8yqjyUuTee1f232LqLdz/2Zg
Date: Tue, 29 Dec 2026 10:46:00 +0000
Message-ID:
 <BY5PR04MB70257E7C60C64FA0D2A77F598321A@BY5PR04MB7025.namprd04.prod.outlook.com>
References: <20261201112641.493136-1-pinkesh.vaghela@einfochips.com>
In-Reply-To: <20261201112641.493136-1-pinkesh.vaghela@einfochips.com>
Accept-Language: en-US, en-GB
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_879e395e-e3b5-421f-8616-70a10f9451af_ActionId=2070366a-ae0d-44fe-aa3b-6b17c590c9b6;MSIP_Label_879e395e-e3b5-421f-8616-70a10f9451af_ContentBits=0;MSIP_Label_879e395e-e3b5-421f-8616-70a10f9451af_Enabled=true;MSIP_Label_879e395e-e3b5-421f-8616-70a10f9451af_Method=Standard;MSIP_Label_879e395e-e3b5-421f-8616-70a10f9451af_Name=879e395e-e3b5-421f-8616-70a10f9451af;MSIP_Label_879e395e-e3b5-421f-8616-70a10f9451af_SetDate=2026-12-29T10:41:56Z;MSIP_Label_879e395e-e3b5-421f-8616-70a10f9451af_SiteId=0beb0c35-9cbb-4feb-99e5-589e415c7944;MSIP_Label_879e395e-e3b5-421f-8616-70a10f9451af_Tag=10,
 3, 0, 1;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=einfochips.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BY5PR04MB7025:EE_|CH8PR04MB993694:EE_
x-ms-office365-filtering-correlation-id: 93e24991-f903-4110-e9d3-08df6598ed74
x-ld-processed: 0beb0c35-9cbb-4feb-99e5-589e415c7944,ExtAddr
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|261223233116899003|366016|23010399003|376014|7416014|1800799024|11063799006|56012099006|261009223027099003|4133799003|38070700021|921020|18002099003|22082099003|55112099003|261022113327099003|261022115727099003|261022075727099003|261022105027099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261026130827099003|261026135527099003|261021133027099003|261021123027099003|261021135927099003|261021121427099003|261021130227099003|10067099003;
x-microsoft-antispam-message-info:
 IHdgZU3L1RoZMu56kLwQr7kt2H0THmRh1O6WVcuzkynT9saJ683NThvgdaC6V/OHtapAmgQbEAJpUc6e3wsZb7KkC+J1y8JU/jVSqhcAP8eo44QOIXzTOH0uIM4oiCEOs7wyokzWM23RMrDKhSw/xxYYkyVT5XWEtro30dNswZIaBgEzAoaY65zxs+bxRprtUcM1CjI05T7nWdmwh2RBRGbJYX/wlYGsX2Wy4GAPGSFh/kVruatIQeme2sr7bc3jbZSB24QJGl2MiCSznll2/gzhgB3I+XhQsdV8YWpR4cwac97w1hOx/imElqT1hv10CmVzgvt36CNfZmxKdzuc0ino1WPZtZ2Z6fPQRjdNtd6nVnggWkVkj1asYxh2X9Go8wKZD66Mb7nl7Rm0dt8PFRLLzw2eV1lGSNC2WMDiUB83TWLbuHs5FMGW0rr+jwmXKcGy8Wd/Hsu2gm+MPB0azeMrSQCe9kDTUuchAoxAMtXT4DCDtGT8hwKf4CGbkYwikKTINkQhZgzswYFVFJiLamJGXx33ZIudx3ieNldetjQRifRGRoEZQDhLHXDPPb3pQ6OrSK6wG+9KnVDmwxNZ2ydPseHA3/SZUyGhBFQ8ADqucxicJKqQOdtBzegt2ByBppo+rxjuyWzrghpdJcL+zyIC4zpQ+nlOKyj9Lrrm0019h0tF+5/s9sAs9l+fFfwk
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BY5PR04MB7025.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(366016)(23010399003)(376014)(7416014)(1800799024)(11063799006)(56012099006)(261009223027099003)(4133799003)(38070700021)(921020)(18002099003)(22082099003)(55112099003)(261022113327099003)(261022115727099003)(261022075727099003)(261022105027099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261026130827099003)(261026135527099003)(261021133027099003)(261021123027099003)(261021135927099003)(261021121427099003)(261021130227099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?sbwGnUVykfHzofODkON5ODOFS0RAyx6DOf50msHTkmDboD1IXgshDb7VOKkC?=
 =?us-ascii?Q?BRf22HFs1PkErcA0ufT0JV0ts2MKvVXQAQSmY2wrzRg/ixYV8YOdwd2UvfYn?=
 =?us-ascii?Q?OABy5T5Jl+7J/It8DNzUhtD+xeKyd29QMJuTspi1LCYb9lIHMJZb/LvZiZj8?=
 =?us-ascii?Q?/Hde3gb9YodT4r9Dpu+mgJDtGZiEmGYcZ3vdhxroAGiUFl4Df5xhwk1QneMM?=
 =?us-ascii?Q?jEfm6xWjT3eYAO9fUPXAgG5N1IPN4ziu12q5j0XYpAMiLHcHAZ3DHyIiHzad?=
 =?us-ascii?Q?ztsa+pGEPEdKJYhvsjSW7501/KQhg7m9IQNaphqABtOKg9lVVSgfefF4/cCE?=
 =?us-ascii?Q?4Uo6j8BVVIuJGNXXgNP3u/T8Twb0l3OuRZQ3aQy3vOEu0aZ5KWUXD0DYgQOi?=
 =?us-ascii?Q?1YwGFtezxzTzfQRjGXw+3v01wIVtecqR3gx5vtW64GwLO+LN4ijPNau/Umo3?=
 =?us-ascii?Q?oEAI0nekRTHB1wL2qT8j8ulFFa/jaEy1BiGVNgXMWKu40xwHAdeCndvFvePP?=
 =?us-ascii?Q?ohzfiHDU3Yqr/Zk9xes5s8UHbi+jbLzjX5xcOPzxzG6k7sKECadOqSzW+BU5?=
 =?us-ascii?Q?eVPQPvr/Pq6WQbzPbmDWXVW/6lniPVm0oJf8dh8ULfrZzwZyUtNAJu8KAr/W?=
 =?us-ascii?Q?hyzKvuZdmXj7pQz8a0grECpVcKgC800cyiXesidlVGiRETjKc0wr3TL161qI?=
 =?us-ascii?Q?UzghaqOrIWch8LWS7GPVQAHE6FsUACbYnRoWqjTuo50WmWvJKXnqt7ow+3t1?=
 =?us-ascii?Q?RpPz4xr4ijMGpYDm0IFAy7u9wy1uVGpM0NICgA2S6KKqngbOTYGk5vEZvE3i?=
 =?us-ascii?Q?d5RDxqk/pcCD1Ey4vdl9pRNWiJ4i4IqF25loQSBIjkmh1fUWwV3kXuG+gc5q?=
 =?us-ascii?Q?Pk5Dlbz/ZyStbrH/8jPfC0G3iCjxUjhlezWQR6pWay9iXnBYtrO9UjoMZL3f?=
 =?us-ascii?Q?c5d6Mu3DWGsQzmTn/BPpgENq0+WgrBLv+MBJk2oECs4FFk73BDyzBlRRLksp?=
 =?us-ascii?Q?u3yRINI4w1IbK/Cf0Xf7PF/J5KSBTFu8D32ku6U/WvY6N+PAs275J+zuYUL7?=
 =?us-ascii?Q?n0xjGx2tcfXOiYy/V6mgpFL8r86iOMeKzvYHjxd+S452do7yZPeeGRXeVYiy?=
 =?us-ascii?Q?Z6ku7lxjkKUBdpfBSZ1/yCHK0Xk29hzcaes6tdJTNjcHxO5/hQivOXa4TU6B?=
 =?us-ascii?Q?puoPyRCN7V4VvOktCuEQSNZnvRbwuKjaX6MC8YRnP6r5M0MucL1uSgxVUL4e?=
 =?us-ascii?Q?YIWRZvHC4m1xTZLMzXOIEv8EUhMNcV897p7gGIN4d/h/3G+mdYFSJtKmJ6w4?=
 =?us-ascii?Q?5yAq4XrBFdC1w3SXCLCr8STobXNlUSxtCUYgFP8DdR9vrs3rykxFEYsMJPEC?=
 =?us-ascii?Q?o5dRtEX1UfG2zYnbtJF2y7dIzh5x1I29hHR/an1jZx6kIle2TF5K7PfVdh1n?=
 =?us-ascii?Q?zeXtyzlKLQzp+zTkoW7QlFYJZQKXuUE6Enmh5DV5ZM/b7vOg0sMmxdCb0aV/?=
 =?us-ascii?Q?CeIFmp7W8EBIfdUly1X+wlfowK2eXmkj9AKbPSA2zRkMzmQ8X4e8Q5HbvYpN?=
 =?us-ascii?Q?WkQTdKPVdYgw+JbiNzjpTPCUygV3R9A7akn//LuVYUt2GXBdCLc/fE5FA7/N?=
 =?us-ascii?Q?L71z3jOsEop8S5fVyWed1NUhFg2ZDEIkkh1YpsPe7WUcASDFvTgTHGjmWzAB?=
 =?us-ascii?Q?HkaiwXi04eUEBYpRGQX9NTVWD1nZpGPQbPGATmW0fVoQQ7XEWadXYZXDTgAk?=
 =?us-ascii?Q?OB3S611sUQ=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: einfochips.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BY5PR04MB7025.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 93e24991-f903-4110-e9d3-08df6598ed74
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Dec 2026 10:46:00.2948
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 0beb0c35-9cbb-4feb-99e5-589e415c7944
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 3ZFRuio9aOK4dAT21vayreMTLAiAag5TsHR5dE1uf6H1YoDNwDtrbKrkVqdnwElAiU1Q3QNClIrPHotFmZv2sNd4JYvuj1fPH1/dYdvxyfk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR04MB993694

Hi Arnd, Conor,

We have not received any further review comments on v6.
The only cross-subsystem patch (5/7, I2C binding) carries Acks from
Conor, Mika and Andi; the remaining patches touch only
arch/riscv/boot/dts/eswin/, which we maintain per MAINTAINERS.

Since this would be our first pull request, could you please clarify:
1. Is anything else required from our side before sending it?
2. Should our tree be added to linux-next first?
3. Any requirements for the signing key (kernel.org keyring / web of
    trust) we should sort out beforehand?
4. Whom should we submit the pull request?

Regards,
Pinkesh

> -----Original Message-----
> From: Pinkesh Vaghela <pinkesh.vaghela@einfochips.com>
> Sent: Tuesday, December 1, 2026 4:57 PM
> To: Rob Herring <robh@kernel.org>; Krzysztof Kozlowski
> <krzk+dt@kernel.org>; Conor Dooley <conor+dt@kernel.org>; Paul Walmsley
> <pjw@kernel.org>; Palmer Dabbelt <palmer@dabbelt.com>; Albert Ou
> <aou@eecs.berkeley.edu>; Alexandre Ghiti <alex@ghiti.fr>; Andi Shyti
> <andi.shyti@kernel.org>; Mika Westerberg
> <mika.westerberg@linux.intel.com>; Mervyn Pretorius
> <mervynpretorius.oss@gmail.com>; linux-i2c@vger.kernel.org;
> devicetree@vger.kernel.org; linux-kernel@vger.kernel.org; linux-
> riscv@lists.infradead.org; Min Lin <linmin@eswincomputing.com>
> Cc: Yulin Lu <luyulin@eswincomputing.com>; samuel.holland
> <samuel.holland@sifive.com>; Darshan Prajapati
> <darshan.prajapati@einfochips.com>; Pinkesh Vaghela
> <pinkesh.vaghela@einfochips.com>; Pritesh Patel
> <pritesh.patel@einfochips.com>
> Subject: [PATCH v6 0/7] riscv: eswin: eic7700: Add support for clocks, re=
sets,
> pinctrl, HSP bus, I2C and watchdog
>
> Changes in v6:
> - Rebased the patches to master branch of linux-next tree having
>   latest tag: next-20261130.
> - Patch 3/7: include eic7700-pinctrl.dtsi from eic7700.dtsi (instead of
>   from the board dts) so the SoC dtsi is self-contained, since the I2C
>   nodes reference pin states defined there. Also remove
>   eic7700-pinctrl.dtsi from board dts file.
> - Removed stray new line after aon_i2c1 node in SoC dtsi file.
> - Added "Tested-by" tag of "Mervyn Pretorius" for Patch 1, 2, 4 and 7.
> - Link to v5:
> https://lore.k/
> ernel.org%2Fall%2F20261015125454.1381941-1-
> pinkesh.vaghela%40einfochips.com%2F&data=3D05%7C02%7Cpinkesh.vaghela%
> 40einfochips.com%7Cc926a153cebf42482a7608df4f9dfaab%7C0beb0c359cbb
> 4feb99e5589e415c7944%7C1%7C0%7C639317212095797036%7CUnknown%7
> CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJ
> XaW4zMiIsIkFOIjoiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&sdata=3DQF
> RR3H0Sk2M2iogvmW6Pz5Tr%2BdctbhJBcQMM3oYHlbw%3D&reserved=3D0
>
> Pinkesh Vaghela (1):
>   riscv: dts: eswin: add hsp bus node
>
> Pritesh Patel (5):
>   riscv: dts: eswin: add reset generator for EIC7700 SoC
>   riscv: dts: eswin: add clock generator for EIC7700 SoC
>   dt-bindings: i2c: dw: add ESWIN EIC7700 SoC I2C controller
>   riscv: dts: eswin: add I2C controller support
>   riscv: dts: eswin: add watchdog support
>
> Yulin Lu (1):
>   riscv: dts: eswin: eic7700: add pinctrl support
>
>  .../bindings/i2c/snps,designware-i2c.yaml     |    1 +
>  .../dts/eswin/eic7700-hifive-premier-p550.dts |   90 ++
>  .../riscv/boot/dts/eswin/eic7700-pinctrl.dtsi | 1065 +++++++++++++++++
>  arch/riscv/boot/dts/eswin/eic7700.dtsi        |  256 ++++
>  4 files changed, 1412 insertions(+)
>  create mode 100644 arch/riscv/boot/dts/eswin/eic7700-pinctrl.dtsi
>
> --
> 2.34.1

