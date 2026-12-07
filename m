Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796663664;
	b=rCkbMTvbk285TEwfkjRc3lOyHD1oPChkMJ1QsLf3x5wV3VjUUI0b5Vzj9mFvnxTu4NW0
	 R4a10bri4CJbP6vYlfZ1eHFFmkafmMmGvmSqf0PgKhIPkIAaUkNJdMhOEGyOsqKLf/qgO
	 iC5CQ7ntnjOAgc2bLFBSIHa6ec93YpplTdBze8S40/PPBvoIRDWwK1dwx18a2jTqKeS3d
	 oAnNJgzYOtGAGeyP8l+GNZJtGmqJpMgb+kvNcEpEoVig8DSaivSdPv8xxdg+EQBuSIvJR
	 KDypwHLG852td1rlRYDTcN4iGHk/bAKjeiRVxTBq3oBnzUuistoXXy+3r7un93gP8CA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663664;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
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
	bh=xNpu1BzPj2q7P2265QeSuYRBQRZ0p13yEVIX7d2t9As=;
	b=fWFvbZj5cJAGVecU4stc8O1AmhQFim9hTeODEfJu4QbbD9Auqu4y5JtxNHe1WpMrsV7E
	 /A+FEeGkAsIn9C9dy5dgSM7Gq2/DY3Ttu3pv/4CqNTu1oDCpomjjBNbqrQWEpICqR7ZAV
	 bD4hIXTMyJcp0YMgSHcabhTPs3M/PT0V69SRzgHc3G/Dm2iXSl+n60X2GyKdpoqFZjL5M
	 eQQZzZ50g61zAs12Nmqau0jp/DY5MnVvUru6OTpZF8OZINSI5XbVE2aFusoZZ5JWUjgOH
	 +/ACKqgx4Z62Ue8Q5fWOfQ5VAwMRMFdM1zG03IiRJncvCauoJYzPisRRkqivBFM768A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=M4Y2nSNO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.17
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012017.outbound.protection.outlook.com [52.101.53.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 853CF606A326;
	Mon,  7 Dec 2026 17:14:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 853CF606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=M4Y2nSNO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TZlwumCQ6UeBG0XDiCvzxjPZp796qc8YvpZrIFlvxHF4CjUEmjGbv+yp8h6JT+DOtGQ8S5PyTpdD+NIx/bvkW5t17ZsIshD9R9Fv6e+6sVfFiTMK1KlHrFPCUsXov9rstsSJamv6sj3K/sAyqSlhrPSC+ECEqVsmbyWTnowa2aF45xnBew1ganQy9Ku8xRL4rIWqnjxo4gXpNwF7+JdYR90AJiGss7Q1U+TMUAmWTcnwoaVlUZZ/IKEbgFe9kzjp56Axxb1BT4w8AOnNOLek6+vwiaJOEQeaAduM5ryv/wTIizN+oXx+AOcN68zKOQhnGDaJHj6NX4QML48m6N9L2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xNpu1BzPj2q7P2265QeSuYRBQRZ0p13yEVIX7d2t9As=;
 b=y9qkT59FngH4Zjov9+J5l8rgdMUoYSnhdmgaguO7SgxZReDchE0uOLclNfUEMvwxZENAs5ErqLcB+7BUxmZhX+kA+gTANrnTZQJV5yKNVAeA/TnMKaNEfUv4X8uAgOKrPMDlZX2xCkQXHecJ2mjhZtlQFgPb6iyS+PH7C1y2P21UjdoRaQXstdYnRFSvO7gcFLmu0Uvbd3mhZrpzMUFDCvWSzPSWX0QRsqvuODxaKg6NOKXIY2p85/Y69ktBCDV6r+Ab1y1YBTZM900OX2rkfQmPXuuBtPCh4wa2oMzcKowLem85WOsiNWLvVUvHZgMHj/HCpimNdMNDKXQFs2YuGw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xNpu1BzPj2q7P2265QeSuYRBQRZ0p13yEVIX7d2t9As=;
 b=M4Y2nSNOOvgY8lSSOAFeW3RxdrFr9ASsczFE1s7z9+3+jR/D4V/Ot2is3ELBNn86I6EGYBb+hgbeZuhgtZ6pKx6M5SP5CcMtLnHUkpnXFn820CauWjwnoOMnqVkXGX6FcHX7Xt3IKMIYjRbvj318vBNCjq5YeYjrUWFFCaoNQ0gctDwrCfRLQfUOgUVxKdUK3d9y0uVfN/e1zt9kBpnnowbW+Ijw2oZz3q17IuPVsSaHGXH+3bPc1vE5uqdlQ0YAHi+E7SEoq8aH936KmgqTB3BTEi4gg0Soeofw2IXx/HG34ciTr78DZsgs7lkByUIuBcU1CnoYeSRkWGdKvyK5fQ==
Received: from FT1PR12MB249006.namprd12.prod.outlook.com
 (2603:10b6:170:34::19) by CH4PR12MB972801.namprd12.prod.outlook.com
 (2603:10b6:610:51e::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 17:14:18 +0000
Received: from FT1PR12MB249006.namprd12.prod.outlook.com
 ([fe80::d278:a9b8:f37f:6342]) by FT1PR12MB249006.namprd12.prod.outlook.com
 ([fe80::d278:a9b8:f37f:6342%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 17:14:18 +0000
From: Asmaa Mnebhi <asmaa@nvidia.com>
To: Chris Babroski <cbabroski@nvidia.com>, "linux-i2c@vger.kernel.org"
	<linux-i2c@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
CC: Khalil Blaiech <kblaiech@nvidia.com>, "andi.shyti@kernel.org"
	<andi.shyti@kernel.org>, David Thompson <davthompson@nvidia.com>
Subject: RE: [PATCH RESEND v1 3/3] i2c: mlxbf: Remove unused slave GW PEC
 handling
Thread-Topic: [PATCH RESEND v1 3/3] i2c: mlxbf: Remove unused slave GW PEC
 handling
Thread-Index: AQHdeShzGyGEPeCLCkyTELS1a/350rdR6ndg
Date: Mon, 7 Dec 2026 17:14:18 +0000
Message-ID:
 <FT1PR12MB2490061A3BBEFF789FC86B373CD7572@FT1PR12MB249006.namprd12.prod.outlook.com>
References: <cover.1795203929.git.cbabroski@nvidia.com>
 <0c59e563f999e2c9c5bb41d62856d45bf7907526.1795203929.git.cbabroski@nvidia.com>
In-Reply-To:
 <0c59e563f999e2c9c5bb41d62856d45bf7907526.1795203929.git.cbabroski@nvidia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: FT1PR12MB249006:EE_|CH4PR12MB972801:EE_
x-ms-office365-filtering-correlation-id: bdb7f414-9fad-4fa3-ceda-08df54858753
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|4143699003|11063799006|261009223027099003|261021121427099003|261021123027099003|22082099003|18002099003|56012099006|261102123227099003|261022105027099003|261026140227099003|261028144727099003|10067099003|38070700021;
x-microsoft-antispam-message-info:
 hkJpkyxOj8YWdge0IKEYt0nf3BlJJlREM1rFXayfgDtsTtYttj1F0d/WDcr37Ivy2ogJIyUT871YCoFRp0us/55N9FMqtvbz3HRFqANMvAWzfUTfl6iWCRoc3xx6TzKJa0SOWpttS3dT2r2RU/4MZHaKIeT9eUKn9pxbGKmQSi0HENjAdCRaqQbeOYr2Ohn4jEZm+bil5AU7BMCxHFZZdGcn41079oWZgwI2iY/GUto9bEAVAIHrTWyuq361YGhiG23oF0mT0gA1PhTySHvxPL8Hjvn1q2JQVlMRYqwoWYrS363aOOFLpCXhuEkT+FGO0+hdk56daFxC7V0rbKNk4LS+3w3ou73ZoZAzZW5MlMCF/dKHjk+UImtDZ23OEpL3oZX/lUv0Y2d36wKr74y3qMEGunbrXaxowWyv+qgsVMdkLpEySzZNjSeqf0IO4CJVytLJIBdpeVicwAzmIlsFZmbOYXa2xMPwM9WetCt1jp1+0Um7KO2kPY9ZtJ5XyIkFBx24+tMtnyJorFaFwwBq1tjsYcGZuTz2ZwsZ0+Jg1ylnA/N9islv/5Yc6vuF0+DUM0HjJ9x+KC/sFdAGtHqCo/VSUFLrwhHh5FjJ8TVSJiFltX7qw5abI7r8lEb9AVikgxr5J9dLniFYhyvP+0L5/rP0FfrTrmfteYf8BZ/tWTSOVID9clr2ZohAGwxztwlrUwflR14tMLlpnyudgDDf1bLfQc9pVA+N/swk+qyTRO4=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:FT1PR12MB249006.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(4143699003)(11063799006)(261009223027099003)(261021121427099003)(261021123027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261022105027099003)(261026140227099003)(261028144727099003)(10067099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?GDsxJpr3/mnp5puPENid4jHUPrnYz35L7XoPL85F2hujj1lQMpg7havsE99i?=
 =?us-ascii?Q?z/r+woxf0HXcQLP1HC/6U7xGw6me3j+xNdOIiiE1dhfxo9jdYgmig0seoh/C?=
 =?us-ascii?Q?M5WrezzsO1hMFHOYo/S0Y6uVyLGLGQUEU02JdmHqPy+6H6MEmwvnnJFQLEhQ?=
 =?us-ascii?Q?9Gi5/uDyhVbsY7UeaNLI4e5kR9iuUQyTrcPgpTt7WWJNxtAW3aWLVw0n28wH?=
 =?us-ascii?Q?hjyMYklWvuXMnrw0E7pXRb31AScaL53yPtJ1R5YHijfyoXaLuZHK5OJ9CSAb?=
 =?us-ascii?Q?+YcWeLDDKVZllrIOhHYIBUGDYfo6rBJC0zBq0hGvHVbfwdGTFFtwMhAEllHU?=
 =?us-ascii?Q?bz/17cxTdm/emT2dCTvx7fzv4gLul5C/cJjulHnIjsB0QzkdZFEF6zpUBbem?=
 =?us-ascii?Q?rmAPLbc870zrPGukeEJaxKUJyZFKLN/F03mkmlT6Ketwmj1Wtn72A+CJA5wr?=
 =?us-ascii?Q?5ozBt9l1lv+y/TFg1DsKtnLIRRbANBnGS42iNBqNJ1V9ha7rq6u+Tv2LH8Dr?=
 =?us-ascii?Q?aEFT4p+BW7ggxN0WTWy6VmQ+eCTQJ7ujY47Ww8BoW0sm02REVmnT0JUZMeR/?=
 =?us-ascii?Q?GG6XkywTeCQLf74hwgDn8xr4rI+Gx6A8XAkLTXE07jI7idfxeulg5f09csWR?=
 =?us-ascii?Q?GzpWJrZ48tyXb1AcIpNd49+1c/1CC58l3+yL2bwCAKne1xLf77c7Str4nvj4?=
 =?us-ascii?Q?qVY89wMc2iB5vjaUUtqXlb9hc3FZa48cyCWtv59UlTbdsTakYDBrayv7sE9G?=
 =?us-ascii?Q?d031HyUR0gskJ7wJwc4tkJMJG8oEH8qU3rLmpoFSZcTfOWQR3VsKYdYWgEwg?=
 =?us-ascii?Q?UqFVXCuCAE/+wgmE7MSeyvvs1iF6lJRbNmFKClkOnHaL0UqzAAHCtU1J6xUc?=
 =?us-ascii?Q?iGZ2Hh81VRkWTAI1UDNHIlUteShuyHUqMb4FjNTOUyw6i55QGEnKGkiKWgZl?=
 =?us-ascii?Q?6WJktlM067e/AWhrqrBMF5qaGXg3KTW5pyaSpTISwQpFoWvhbAEj2FwwZV+n?=
 =?us-ascii?Q?QNM671YskmcGNLd5Way72v9Wl5ED2MduJmQilBH1qK7E17fYwcFv+4zlfRH7?=
 =?us-ascii?Q?yBMy5643oldfIfnf4nvQG88VrL7uRvQR+bCBwhkSB6WX/UcDTPkDidTU7DVp?=
 =?us-ascii?Q?GC4TZgBcOpAU3cW7ueWVotJLtJkTf/b+Mw9cl/uLK61r9kSoxH71VGaFq77p?=
 =?us-ascii?Q?XqylgFauR/LcXvoLm9sQ2+4IBq6akPKpGAFzLIqgr8f8NRXddeZEyoiRElq+?=
 =?us-ascii?Q?55C8yEs/eU+y3aF/1KiIj86BcewWjz/ljoxTFKNWsnInO/T+PuCWC22b3hXS?=
 =?us-ascii?Q?EfV4UIePA5d/mtYZwiiLas2pzjb3WMffhWQvyw1jpRn4cCKYCIQdrWxqtPvZ?=
 =?us-ascii?Q?5VRFUX8QBNSkXCceHYE/ZdSv+jg7+5zlOOeqwdrMzOTR5FuwmX95bImmL8tM?=
 =?us-ascii?Q?p1aLqb8Af20kAqIpFhpafVlGQxtTyZp4HIT02vgzJmE7FcfeEf7xVLj+C7bW?=
 =?us-ascii?Q?Jftnf3+t+JXov3FuzuXLThKPJSVnkZaLb7a0KewIzzzW5t5O1DynK88ov3XW?=
 =?us-ascii?Q?KWb1aKY7567r1wGKu4cx0CLxV+6PG2bpGMV2KHJdw3nVv1V+jyJZ6Kkv2l2T?=
 =?us-ascii?Q?lQLA7d5pUivhqm3Sm2OGJZFuLJbccOBIQTLzK5FhGfKjsUvdOrnF6N+YMM+n?=
 =?us-ascii?Q?Lv5YCHDxIY3n9T2NgqbBGI8ont9eKtZBxUZrkfcQQ2IAeQ6n?=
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
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: FT1PR12MB249006.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bdb7f414-9fad-4fa3-ceda-08df54858753
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 17:14:18.7075
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: B8MinWSEzox98MWWsZgGj2bihxgx9Ng9L5Up+wE3buWoUxnrivnEKjrOgiS9/96r1SXS5rs7oeiISCV+V45qQA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR12MB972801

Reviewed-By: Asmaa Mnebhi <asmaa@nvidia.com>

> -----Original Message-----
> From: Chris Babroski <cbabroski@nvidia.com>
> Sent: Friday, November 20, 2026 2:50 PM
> To: linux-i2c@vger.kernel.org; linux-kernel@vger.kernel.org
> Cc: Khalil Blaiech <kblaiech@nvidia.com>; Asmaa Mnebhi
> <asmaa@nvidia.com>; andi.shyti@kernel.org; Chris Babroski
> <cbabroski@nvidia.com>; David Thompson <davthompson@nvidia.com>
> Subject: [PATCH RESEND v1 3/3] i2c: mlxbf: Remove unused slave GW PEC
> handling
>=20
> The slave gateway control word write always cleared its SEND_PEC bit, sin=
ce
> PEC is not supported on the slave path. Remove the dead pec_en local vari=
able,
> the corresponding register write, and the now-unused
> MLXBF_I2C_SLAVE_SEND_PEC_SHIFT definition.
>=20
> Signed-off-by: Chris Babroski <cbabroski@nvidia.com>
> ---
>  drivers/i2c/busses/i2c-mlxbf.c | 6 +-----
>  1 file changed, 1 insertion(+), 5 deletions(-)
>=20
> diff --git a/drivers/i2c/busses/i2c-mlxbf.c b/drivers/i2c/busses/i2c-mlxb=
f.c index
> 22874ec4b45a..e330a0dc5505 100644
> --- a/drivers/i2c/busses/i2c-mlxbf.c
> +++ b/drivers/i2c/busses/i2c-mlxbf.c
> @@ -288,7 +288,6 @@
>  	(MLXBF_I2C_SLAVE_BUSY_BIT | MLXBF_I2C_SLAVE_WRITE_BIT)
>=20
>  #define MLXBF_I2C_SLAVE_WRITE_BYTES_MASK  GENMASK(28, 22) /*
> Number of bytes to write. */
> -#define MLXBF_I2C_SLAVE_SEND_PEC_SHIFT    21 /* Send PEC byte shift. */
>=20
>  /* SMBus slave GW Data descriptor. */
>  #define MLXBF_I2C_SLAVE_DATA_DESC_ADDR   0x80
> @@ -1821,7 +1820,7 @@ static struct i2c_client
> *mlxbf_i2c_get_slave_from_addr(  static int mlxbf_i2c_irq_send(struct
> mlxbf_i2c_priv *priv, u8 recv_bytes)  {
>  	u8 data_desc[MLXBF_I2C_SLAVE_DATA_DESC_SIZE] =3D { 0 };
> -	u8 write_size, pec_en, addr, value, byte_cnt;
> +	u8 write_size, addr, value, byte_cnt;
>  	struct i2c_client *slave;
>  	u32 control32, data32;
>  	int ret =3D 0;
> @@ -1887,12 +1886,9 @@ static int mlxbf_i2c_irq_send(struct mlxbf_i2c_pri=
v
> *priv, u8 recv_bytes)
>  	mlxbf_i2c_smbus_write_data(priv, data_desc, byte_cnt,
>  				   MLXBF_I2C_SLAVE_DATA_DESC_ADDR,
> false);
>=20
> -	pec_en =3D 0; /* Disable PEC since it is not supported. */
> -
>  	/* Prepare control word. */
>  	control32 =3D MLXBF_I2C_SLAVE_ENABLE;
>  	control32 |=3D FIELD_PREP(MLXBF_I2C_SLAVE_WRITE_BYTES_MASK,
> write_size);
> -	control32 |=3D rol32(pec_en, MLXBF_I2C_SLAVE_SEND_PEC_SHIFT);
>=20
>  	writel(control32, priv->slv->io + MLXBF_I2C_SMBUS_SLAVE_GW);
>=20
> --
> 2.34.1

