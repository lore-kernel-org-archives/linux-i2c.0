Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150239;
	b=Sj8XMOmiZ18XZSDJrzm/efiwD9rFOgcbVMer4fRorxdWT0swZ/ZOETX5cSIxzy6cLmTK
	 HdJEMcG9pBb9JJgS56pmvmPvezLjsmp6uc8WKIA6H3oxrvKg/y7pXUybcIDLL6blODsU5
	 hPKbnp+ULRgxGitDrV9LyUGn5M20hQ5by/XJnZV9ZLqONQPYR6gEv/n1gWOZ0RNcjWrsI
	 e43nJu6I9qg0QsYAMBPMbIFMgfyGfkFrWSMnrlVMw/DZmTdcnrGVj4zRn0tmkbM8329iV
	 wTyRy2WQfJQag3UIYA2tbJFGOJxh8uaPQfJW4Ss4oOcN8iPgcrXrkQWfbvIFHwlqH5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150239;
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
	bh=kBptji39yXRQtHHWdqsB4KEjNXYg7mQiB6alh2D/z7s=;
	b=dCsXa2rCLzTrmgjE8jsxm8uClFGDEQHBnPO9gPyVy1mu9ZrRybh4mWJODeWvC7yPnG53
	 R8/Sidwsh4tvdjqW+Vcqe3YqnMrpIxxLe3qanqlvqJdlV+G1CuqGJk9Qx7H7Rm0/eM4Ds
	 RYJHni6IZ272CjCldRn0IBv/ZuQKxNV9WjuWrSgGe+gVJEKMJyL+OZd6FPzltbGITION7
	 gM4l9LPLtfKCwMInB2/pR7V6tFjV80nSsFSc+/0WBPfiD42tBVKjrZlE68w/XaHy+EtR3
	 UxhLNvO+lvE4BUFCmIq7CEQ18LMgqpL9uU6XKs2htwVTVsBWKQ874IwbO06GYF3AW6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b="diwNdgQ/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.0
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010000.outbound.protection.outlook.com [52.101.228.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BE23606A31D;
	Sun, 13 Dec 2026 08:23:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BE23606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=diwNdgQ/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oXUA7u/P24ZbVVqei7tMS+sWG382BKyX0uPHVL96aXM5qGucOvR7PVqXO9p6yL6gm/a4bJ7Vgz5ak7n7ecOU7VNfTWrvGQ57yTkFudBhJQjef829QB66PB+iSFZKUeprrOADUkcbUqz81SokJXs9gvJqgM+xzElK736Lq9RoL9+PRCQOop90bO2B4ITbDtpeetsNK70NfXihOh9ZfBCG+CTO7SRJ6pnHVhj65q37RSZFYHRtk2XYsdR56pt9bS0EFbfSgZFORrp+joCxgx5+vvSLKuoz1LX9pCWqLbk3+Uf6xa0LzWdoLyiKPuYLdfhIpI4VFzev8NJYADhEW4OMHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kBptji39yXRQtHHWdqsB4KEjNXYg7mQiB6alh2D/z7s=;
 b=qFE9bAvHMJ6T7Iftkfb9wNbi2+3XYCMqcqxC1F40CpFhCYnYNiqVYEMr3TjWxBJW01oY1hWg+85yi+HURd7uKdjsYXUB+asy8rtxyywBwSrrx/8uncEuz572k7lWSjnyUTuJVfMK45goIxoLrnIf5h682HuA0LUGpvEB+FZtUi3McFaN4q0Yw6MXBUhKCUeYKOmIoZgApxRDGP4jEb9Nz51LnsanXxHbMHt/EhhxguwpjJ4OBxEbN4ZCzMcLzDm1NE2iPZIyfzR8CBut8NiCmH7EYMKFH+JvouUB7MbtSp3cUXUaVZt3wiw2XwwRWVn8dHEAvc4AJ3vKUBROi104gQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kBptji39yXRQtHHWdqsB4KEjNXYg7mQiB6alh2D/z7s=;
 b=diwNdgQ/6D+PfrF3oSmBQVc8ODe8xbB8fod8fL11KbLQyelX6/sYnfm3+me82t6cQ/G4jSbtCYUiUFUhoSljtDRuLX0lum5nAelkA1wDCkNSgOSQaINeBt7s7GowqJ/nSg5Ro5hCQrnZngqXW8fvyDl1nQ7uuLwGiDx1cAl+t/U=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by OS7PR01MB11612.jpnprd01.prod.outlook.com (2603:1096:604:247::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Sun, 13 Dec
 2026 08:23:56 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%5]) with mapi id 15.21.0688.011; Sun, 13 Dec 2026
 08:23:56 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: Lingfei Cheng <chenglingfei@foxmail.com>, wsa+renesas
	<wsa+renesas@sang-engineering.com>, Andi Shyti <andi.shyti@kernel.org>, Geert
 Uytterhoeven <geert+renesas@glider.be>, "magnus.damm" <magnus.damm@gmail.com>
CC: "linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>,
	"linux-i2c@vger.kernel.org" <linux-i2c@vger.kernel.org>,
	=?iso-8859-1?Q?Niklas_S=F6derlund?= <niklas.soderlund+renesas@ragnatech.se>,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Subject: RE: [PATCH] i2c: rcar: unregister IRQ before releasing DMA channels
Thread-Topic: [PATCH] i2c: rcar: unregister IRQ before releasing DMA channels
Thread-Index: AQHdirB/olvuYhMwvESD6uJ+np3pErdaoCpg
Date: Sun, 13 Dec 2026 08:23:56 +0000
Message-ID:
 <TYYPR01MB660364578C1D80B1CC34870286512@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <tencent_B387E830B62A8F6BDCDECF2E243358B7CE06@qq.com>
In-Reply-To: <tencent_B387E830B62A8F6BDCDECF2E243358B7CE06@qq.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|OS7PR01MB11612:EE_
x-ms-office365-filtering-correlation-id: 5bf4bd3e-1069-4a15-ad93-08df58f26e1f
x-ld-processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|22082099003|18002099003|38070700021|261026121527099003|10067099003|261028144727099003|261022105027099003|261021121427099003|261026140227099003|261102123227099003|261009223027099003|6133799003|11063799006|56012099006;
x-microsoft-antispam-message-info:
 Keu1mJ4gHXHSlelxSiwgFz0SSeY+3T6nY3EARcKYxao6zAX9ORJHe9P9OqQz0W44fABJswrd6GQmGfogZ8HrszQX++wNkehdl6yyx8gpohr3mf/xCvEuL9T4s173IvPAgakuJTvvjs3/Lnt7viUvFiccJO1Wn2h2qWTmol2A18JwLJuz9xI0z9tIZlLyTPykooBjChO+TXZ2/vus98rjgE/JY4t2M5IINtvT2jUCObeifK+5uuKadUH7tbPw5P+0eRo7LLvemNh+M24Uq4QFBBFYnmuJ25Xv2ZORyhCo82w4E22ysDgOFZYSsjVu86PUDiMOEjjI58p2nklut7MNfLmogjxPUCT7ZXz5b8CyuBbU/aoAt8DTJVLEhKePFJW0krBTJatzAYhp0McZDQhk4G31IZM1HbjOEie81vMU4K1Jb/hG194qmdowqq2iE7yUTglqbUQbu69epY+inCaJWw5uh5ttz99h45tUMAxZCYT9T///YbDEr4pIXT2bVhtKQa71/76XtvVanbDrbPK3owfw0hMKJVRPj7MWoJ7oZ81q5gu3PlShXkmrhU16t8BwZxIJVD1L6r9GZ80mLckPyOV/EG/hQwqLJJDB20CK0j9rxlpgQ8vva4Y4rQBVaUuQnM7T3ma0fPXPb4uYgxAR9RjzINfWK1HQcmmFGw+/FS3I+fNVwLvNQis7yx89GSoS2dPicnukMaMk1pyqvY/ar+Fn0Z91w960EKI96jRQaB0=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(22082099003)(18002099003)(38070700021)(261026121527099003)(10067099003)(261028144727099003)(261022105027099003)(261021121427099003)(261026140227099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?7mfS+c2RbaLDW2Q3dYyoyZpDwZkC363XjOf3NrG/DN0lpNDA2P4VpF5dpY?=
 =?iso-8859-1?Q?brdJzwS3cgSF63NJuXlGNlu3AZHtPigFDKciSsEybSatGlq1uwHhMAkGhp?=
 =?iso-8859-1?Q?YRzaB9JVwdRQcHCUp+3KwAzbH0AEL5kpTzJ5mLv5Zvu1gnBX2BkGxZsGu4?=
 =?iso-8859-1?Q?M+xpE32pJNgNiRmcx9UQXmsj0yFzQZx47brVt/JrZs3hOhv34iBFrvXpIW?=
 =?iso-8859-1?Q?iN+Jx3a7B+2KIJpJwrbqZpISfy4jzeXAHUN9f1egUpMxqIZfTxQW2/UUhu?=
 =?iso-8859-1?Q?Gyb67CcExoMqmZfNgaOHRcyNCahVTJhYwnabrPdYlySNZ2V7ubHYMLPij0?=
 =?iso-8859-1?Q?hwgnJPNSUA+rCP8t0v5gFrT99lsB/4wGFRIm+8dzLovXvozvYTivfT6BvE?=
 =?iso-8859-1?Q?F3OEiGAB5fNqKfkci676PgsDLDDtpXKoGJHl+ztX0tCHbB6Ix1f9DloDfy?=
 =?iso-8859-1?Q?YsTN2r1Mlk86uVBOoVIrTXBiT8+kbv29htg0q6SBcF3/ajzbJD70rU+LHh?=
 =?iso-8859-1?Q?GipwI1vQRhj6Yz8H3clt7GATKQpJ8RuXUbw+Zz7MUA6MLKp12fT1jwE/4d?=
 =?iso-8859-1?Q?Q77jUlqpVT4R0qY8jtpcTJwCmZ0oQvEVDbXi539CC8Ai3siZss4TAmZDgv?=
 =?iso-8859-1?Q?Kt+wHabT/5CB4jwpcw51liGz23D8Gu2U6Lmpv7C3FA8II4PTVw8J9wq6AP?=
 =?iso-8859-1?Q?1bellLBdJ4ZNrS9smVK+lb6aLJk8KPssjzloaagzhSfV82Nr1PV+YWX4Ji?=
 =?iso-8859-1?Q?LTHeq7iUn0wu89Ud6TixvHUyK9rvklDy9WOKJVm/8ZPPUVLWqapYrLJCmB?=
 =?iso-8859-1?Q?eR0H0jWpeCtssZAfx9jU04q/5NifZrVzExYzoLiJaRsHQG+tmdC6fWSCTa?=
 =?iso-8859-1?Q?yz760KVzf8YgGRPdF6Vg1Gr2+5/u0F7+fooBEI4zoRhhfEobVK58pp4X/3?=
 =?iso-8859-1?Q?5RspyaIe30F9cXI+eSM6B5KDPbodTn2tSn/VjYrq4wndM8lOi4lWeYHo88?=
 =?iso-8859-1?Q?99VyF5QNf3cxwfkSxEn4pE5q5R2UEvZfZbOjCTIE9lsDG7+KhgZ1P08j55?=
 =?iso-8859-1?Q?WTemoUlLl6cLrfuhxvF6dpHngSBTXu1iHlOJ7imIBzxDhuzO3ueosS6pW6?=
 =?iso-8859-1?Q?m743/aZNas8fVD0mY/W60Xhgn8w6p5jZfhwKl8/nXuYsahamHUeOUiJE0L?=
 =?iso-8859-1?Q?Weyf3aVr/3KRKIRN9wusPEi4TbDrfTuhmrBTsHOxOw9cUR0gjDG7j6NZVI?=
 =?iso-8859-1?Q?wO0WaMll229SDFoXaj47Ok6AxBbjbNxLA4lpasjzxR0gQFQtSv6T7glsvI?=
 =?iso-8859-1?Q?G9VEra/PsfxircRzH4fgF4BhcJ9tHRUcaZH2KIxjzqUhGJYOH9IUfBO4+8?=
 =?iso-8859-1?Q?IED5SrCxwpERWgoPzpLabzcg1RppyFTA98JiPo5RiHMItoDqO/4pJ4oRd6?=
 =?iso-8859-1?Q?/B0KwLmXWU5oCZh6BCKOCIiphbzc1TPczmMQW6tteI5UzB9pmCUPQ9VGz3?=
 =?iso-8859-1?Q?6GXngudKXtuPKMp38n2KLZt3rMztyp19IvQFge3efNjYRs+aa8ztlzqY6k?=
 =?iso-8859-1?Q?oXDXhyLlXAAnj08MN45uXe67ORjeVA1+IGqABV419N/su6xntp9wiWlpUh?=
 =?iso-8859-1?Q?e0u7o75FPsNLz7kqVI9EuCTJJhD8OVun1dv7mwqRzBTcnRI2IyNHW0Zb39?=
 =?iso-8859-1?Q?Oh/RreQQ48AJRrKYlg1mWSd6P5jJBnP8Wa3Jfoxn/RQ/IK5nMgevJlHY6u?=
 =?iso-8859-1?Q?xySbHPYOp2aAd01xCTicBeSAUVyewi7WmndGqZCJ8Pdz2C39Hok5yhE2oM?=
 =?iso-8859-1?Q?fJmedK6oUw=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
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
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYYPR01MB6603.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5bf4bd3e-1069-4a15-ad93-08df58f26e1f
X-MS-Exchange-CrossTenant-originalarrivaltime: 13 Dec 2026 08:23:56.2685
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: NOdceRKoTn1Msazd5kgXYLtwwnsFcVdPDRxYFugrHRxW4Qv4zqcPa2WrrgdqCg0P66thn3fjKEsfTt8sE9KgT4pVIXrFpEaMzq/pPHtd/Aw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS7PR01MB11612

Hi Lingfei Cheng,

> -----Original Message-----
> From: Lingfei Cheng <chenglingfei@foxmail.com>
> Sent: 13 December 2026 03:17


> Subject: [PATCH] i2c: rcar: unregister IRQ before releasing DMA channels
>=20
> [You don't often get email from chenglingfei@foxmail.com. Learn why this =
is important at
> https://aka.ms/LearnAboutSenderIdentification ]
>=20
> rcar_i2c_remove() unregisters the adapter and releases the DMA channels w=
hile the managed IRQ is
> still registered. If an interrupt handler has already fetched a channel p=
ointer in
> rcar_i2c_dma(), it may use that pointer after the DMA provider has freed =
the channel's resources.

Maybe stop DMA in rcar_i2c_remove() so that there won't be any further inte=
rrupt triggering at all??

Cheers,
Biju

