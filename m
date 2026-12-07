Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796664506;
	b=wFAb856nK3Y3WIO0ZJmZ+qcwMzT+0Pgj/TzbYW8jmNSWXga5DHXcmI9EKa4VHv3MB0ol
	 TOXW8y6P6yN2mSzxDszTNsDEIJWLKyR3LnXNXHHcYcCuJtZeMLBv59hvSSQKyllP0YgdO
	 QLud8okd65xSd0hMr00LoTXzHiXsUSPH0MsxXv8dZKr7ZKPzZTtU6+Wp08dVpj1HJyuEx
	 Mg6Ak1HPhNUfg1sZE7PvsNUwZijSqmdDKuaPTUxk/JwVFXAWQdoX3TfPWlC+UL0Bai8ta
	 24Zk3zxi+EvbHFZPXB+Qv9OtJ0lQDkRv+iCc6HUqn4sSJe+SLbZxLr/QocTeqjDqF8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664506;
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
	bh=kPA47WFN4qpUFbNe4HVwfNYXsMqUDewFQ6GEb24EoNE=;
	b=4x1Qr+FnQheuVujqegJNK/oy5jkxrLMNKtRRP5B4hoaJhJPW8fMGYydAw6prvunh9zmp
	 Cxin8MaB8BFSyFwVOMAmc9JZnKCQf/FN9EPYxvMS8hNU0o0hWyx4bTGcID7//NuBsDCB8
	 hhCs6lG+EN858NhK52/BcRIVwgmjwUNSG2BgcCWPlMC7aFv4v6Rj3e5OsKHOnmIWU0aB+
	 yLGJPXU4OFHmvH4gIIzqgF9llNxGaHQZLqNR3qN+3ZEoEa6lQoq8TKXahNUznpjm6cQOA
	 HoRRJ/6GcpUTGGRVcoYK1Vy8SwtKDinAudJrZHLJ1CscJj/PFJZqFjV7fKxsGSVAu6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=GpqEJeOB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.47
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010047.outbound.protection.outlook.com [52.101.56.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E5DF606A31D;
	Mon,  7 Dec 2026 17:28:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E5DF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=GpqEJeOB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ifmshGOWjFuCV5JREbvQL8rSvsMSQS79ddkmebx+JhNAgcX7amYwxjDTdu7rPjnYPEi6paQZe6iW+DgiCr0jXnAXUOmI5bkVbmUp0jCkgaxWNqyHMTjdXavSXPk2ebM+FzKFsj1IlZNuAG54Zpuwkqnd2fLYAdInObVAu3h9mIm0mGxJjVh1MpKl79AAwcRkeHt3S8lhpPtA18BtB7tYzOrK+UOkpXrlLFZ99ZgdSYrr6TGu9qCs2cHcayPqFOQfCJBTBVyZXmv4yuIdl/lhrhTzRCKtKuf71pr3FpwmeqRMdTDAshWjfSK5QYDgthVgJ413+1IlB9nqlG1dTySYBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kPA47WFN4qpUFbNe4HVwfNYXsMqUDewFQ6GEb24EoNE=;
 b=QEPaJ3zmWBecxKQ+PijCIcO5R53VJtJK3PgrJKhHY+vHBNTbgT+XOkLC/RayoMKTuQxCiF3m75pa4udUgEgW82G3WhXSTO74h802c2GwxhVML7CV0ZmTzi2hMFBa7m3nUf/OQ9IZvaxv9QCZJ6nof+mNX2PdBBnHi0SzfIas/6Ok0tFh9NucGo8e2DPoO6rtcj2L2pDW9XH7Xj1sNomDfNm58OgtbNEk3IvE1xHlgWk69p5Q6Z5Ejste1DqM09QR3W1fsmciQYBmJQs82AT5SMR8UniCKh2+6dp7nPAwv7qyEITc4jwyeyUaYy00eufv7atEuvA3NsGGGRQ3gmgKwA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kPA47WFN4qpUFbNe4HVwfNYXsMqUDewFQ6GEb24EoNE=;
 b=GpqEJeOBNtJx9iC7YRClRlH6cHKCISNnViGH5p06h0mIHetbY35w0JC0O7GeRR9AgUDr9GVkRdVLINnDZpFl7Ked3YAbg8FGl28OQOQVD9YUSMjra1AJKJZk/H3XefyKtUkkIlo02XBZ87eh8UAGzS0Io47pjC2CcypLCvRbyDC8HVE8QeQFGBSAIfUm9hqE894ViT9wlFKbLJD/YqNQt+fuFchnWmQ7lyMhncvJFAQtuUzXWG38Vg5c453jqq7hEOki4nmxKk9UUH4TLvkKiYfRDl9YF3lN4U1/tK1g8X7ZBgvqGajItFsqD7fnhPvfjECoD3G2qd6viEjfomDHTQ==
Received: from FT1PR12MB249006.namprd12.prod.outlook.com
 (2603:10b6:170:34::19) by CH0PR12MB8464.namprd12.prod.outlook.com
 (2603:10b6:610:184::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 17:28:19 +0000
Received: from FT1PR12MB249006.namprd12.prod.outlook.com
 ([fe80::d278:a9b8:f37f:6342]) by FT1PR12MB249006.namprd12.prod.outlook.com
 ([fe80::d278:a9b8:f37f:6342%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 17:28:19 +0000
From: Asmaa Mnebhi <asmaa@nvidia.com>
To: Chris Babroski <cbabroski@nvidia.com>, "linux-i2c@vger.kernel.org"
	<linux-i2c@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
CC: Khalil Blaiech <kblaiech@nvidia.com>, "andi.shyti@kernel.org"
	<andi.shyti@kernel.org>, David Thompson <davthompson@nvidia.com>
Subject: RE: [PATCH RESEND v1 1/3] i2c: mlxbf: Fix master GW corruption from
 unmasked SMBus flags
Thread-Topic: [PATCH RESEND v1 1/3] i2c: mlxbf: Fix master GW corruption from
 unmasked SMBus flags
Thread-Index: AQHdeShv0oHu2SabpkSC3TMG4ypPubdR7mFQ
Date: Mon, 7 Dec 2026 17:28:18 +0000
Message-ID:
 <FT1PR12MB2490063BF88BD292906D6200A0D7572@FT1PR12MB249006.namprd12.prod.outlook.com>
References: <cover.1795203929.git.cbabroski@nvidia.com>
 <326154d0c86433d5eef5aa2c4b937dbf2af1d8a6.1795203929.git.cbabroski@nvidia.com>
In-Reply-To:
 <326154d0c86433d5eef5aa2c4b937dbf2af1d8a6.1795203929.git.cbabroski@nvidia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: FT1PR12MB249006:EE_|CH0PR12MB8464:EE_
x-ms-office365-filtering-correlation-id: 766a2686-38a1-49ef-18c5-08df54877c20
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|11063799006|4143699003|261009223027099003|261021123027099003|261021121427099003|22082099003|18002099003|261102123227099003|56012099006|261026140227099003|261022105027099003|261028144727099003|10067099003|38070700021;
x-microsoft-antispam-message-info:
 xBF694tjkXLTiaRtyNk9yNea3JzNnlBlYuVmr8Ie3NkThPsz7hFySdA9qDxWK437LgIEeYm0DG/KHPU2qm3mCLKBHfwK8Lao5ZQnq8y81Qrc4Eyzqb6eP8OLeOwvtRUfjH8ay1FycSmztfQjhdLTIEjVUcUZVXG7r0R1ZMcYszqtcgq/ZBKoH2u41EnmWcAOEbIJ0GD0s5sgXF1NKZ98GlsW8HOLn7qc7VF/ewnzd9KaP2j/rStaUPC86++5ix8ea+IfbwpieK5tBiDB194lgPEzxI00J1UA+MJnfiTWZOtgWLfYX9+cgIIYT17FJYUqakd1AmNReTeBIy6+klCt6432D3D7QOktqxxUzZM0tji5FzCKNgN7fl9NPpYjcGinxFBqpcDPwneucPLd0c4jOfi7ruBx0k4/xDjWECEzeqSfXSpTcsCCmnmsbKTmQxdr2sUM2cc6kYdhaajz+tcDONYJnzjt3htFW53C/vRhKp1knGOPMeZvGmlKlCxh8uWxhlSjTZtMiE3YC+djt5zv9rhuRAtx82jzQ/youJrsCSFVpH+T1bTbMxuY79r2kmyMtDXi42JMHnT7grbHVctvC+z9z5cy/eUv+P/YmYdrwggW5Qs2/n2HszbR9Nfkvf0jFvYujQmiMxOKrVZfQ0CRFTDg/uCRpFoHWL+y9L7ZlTS0mBnhvCwhlF/0yyKBso7qEBTiBFQBecH9hrKgrU/HE/KRpTnLwd8Ulx7YYSw3kqM=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:FT1PR12MB249006.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(11063799006)(4143699003)(261009223027099003)(261021123027099003)(261021121427099003)(22082099003)(18002099003)(261102123227099003)(56012099006)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?5wPeQkqcxfaoOuzS5g2ANWNAsEKLXg+6zsK2TPb3nFFTVadcXBdGVCQyEPuM?=
 =?us-ascii?Q?r5D/OR2cRA/0drnRCcN2ic9cqNQxhY/X9uGrI/Dw97iA+/owFWApmaI1JcbR?=
 =?us-ascii?Q?DhuEl9hydlnx7RPQCnmj/ksB8RozdogbWoF8m8w/tYFMREB9q+XO16qqt2e0?=
 =?us-ascii?Q?Nn5Y7KU3nxEmBzO5VCx7whrlvNjsjnDi4w+l6NlPRwEaJIxWE06mkUkVRoLf?=
 =?us-ascii?Q?s2LCB/+xpePGf4sDoBdiuplvUDxtnbsdK3kxa0DYgAGbg3c/Ur3d05Je832k?=
 =?us-ascii?Q?KvTJk54eYiMCmtwcjmd5VcKbCndQCLYwxshDKggdiaFQEGLQ2ecpfZWb3rrs?=
 =?us-ascii?Q?5BrKkl9Za7sdq+GTBaK5p1dg2PW6qAI6CWfyh35qPMFT44x+dJUCo6t7ViGS?=
 =?us-ascii?Q?PVP1WqUVPk5Ydl+IVJyP8wYsZnKqBTf74fwX5k8b+hB5JYGV+hkeWDIqExS3?=
 =?us-ascii?Q?B8Mw3MPiSOmaGvODp+Shi47n/jNL+NxrKkMAazSw9nSat+PNbLtKf4VJE7c/?=
 =?us-ascii?Q?rgy/ymXhoAPoG3A9CRJJZSondQlesmYK2iVkwbQVruHQ45clHWkUvB/cj9lM?=
 =?us-ascii?Q?xghTWv2OrXZa1TN0nRItuwwCU97yDWtFD6nsGGz0z/kgx27CpwChLlsEVF5j?=
 =?us-ascii?Q?H1A4eZ7iiuIn0QX9cYV89jkiwLwmDSs3nwBVM4DMSrXG6keB1hB2ylh9jB8a?=
 =?us-ascii?Q?zuFR09xgB3BpP8xSx30ke2FCAK8TFothD/qRq51UhjuYN3+bKrsEuQmTE+XE?=
 =?us-ascii?Q?XykUtc9ex2WzWhwEziovbOucO/Mhz6R0VFSlwq/KK+6nqu+Z9rQ8VA2EWQCd?=
 =?us-ascii?Q?n4u7sEc1i+2m/Mf1+B2JtNuWzzi5OcRaQajMq+Hvyw+DL+sEShKfm+VexTHR?=
 =?us-ascii?Q?itECuhi3Ck8WmK2ICh/hnZTU9zgT8EqROaN4cFm1dRkmAknrfqTUWsi7uS5Q?=
 =?us-ascii?Q?pfm8gI9jiLJHgQK/gADtlzrrg9whzd17owHd4RDx37vBVYj9Vt13K8XmzEfS?=
 =?us-ascii?Q?9cdiGfHI65XV641yN29DzeNV31BA8iiGfBAqxz1nbuTGz0TfIKz2ePekwXUS?=
 =?us-ascii?Q?LcrkMKWlf42AIZDU5deS5TXODy7YCFizBxPqueMaLU5foqpoimjoIpaFASpK?=
 =?us-ascii?Q?wGyYNrRuUd1vVAezIeVbRj7rckIxZsIgr0IdARDaOmWcUMoM9xof1XsKmivV?=
 =?us-ascii?Q?32P6gzrybkRNL6JMQYn5ROEk4UWBMN8Jr9Z0j77jTYXXfxzC95xbP+cZL3FK?=
 =?us-ascii?Q?GKHsQbNDANa+LuntFVcdS9Q2Yq6XvS47W/Uzg6LAEKUL796btajaziOc84Nr?=
 =?us-ascii?Q?d6VsG6pxNUdBsWjnSfw5DiEGRc5ErMmtxDDv/wymV+W4RvEBy9l4J7bonCIp?=
 =?us-ascii?Q?9EYpjusdL/lrgVrNhXNm21yWIafT/iYn3oE60rXFK3tBTQGDVK51Sk0J2Z98?=
 =?us-ascii?Q?1ER9Ti2u4ldSu4hna5lUgvYRJOdT+dWQU/SNA0PtzF3MjaEg3eFU5Wam/79r?=
 =?us-ascii?Q?12nvMThyRYX/DRjThTJX6c4o5GlGEB5qud2qxWXg/mesoUO1MyG0Nr+Vsg12?=
 =?us-ascii?Q?8ZBlIlOqvJWXhWemfq5J7aFO5+vHSpCg4Te/G4xTbsNvp+x9JZtuW44133nu?=
 =?us-ascii?Q?bH7ebqU7b+Wh5hZh8F6LA2KK+iUwPg7YHk43LuP1DH/bYOK3ZhPyZzXHj5El?=
 =?us-ascii?Q?8WD+gubm6GUwNsMVEUf32GGrEDyj1XhWlT49qku4YwrBd7hH?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 766a2686-38a1-49ef-18c5-08df54877c20
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 17:28:18.9671
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: R6HbMhW227i7W/wsBu7hrEdtMioXsqyfj0U6ATcHT7kpNh4mUzko4OtXxESmw0BRZ7HhpdOuIfcoAFjj/d8pDA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR12MB8464

Reviewed-By: Asmaa Mnebhi <asmaa@nvidia.com>

> -----Original Message-----
> From: Chris Babroski <cbabroski@nvidia.com>
> Sent: Friday, November 20, 2026 2:50 PM
> To: linux-i2c@vger.kernel.org; linux-kernel@vger.kernel.org
> Cc: Khalil Blaiech <kblaiech@nvidia.com>; Asmaa Mnebhi
> <asmaa@nvidia.com>; andi.shyti@kernel.org; Chris Babroski
> <cbabroski@nvidia.com>; David Thompson <davthompson@nvidia.com>
> Subject: [PATCH RESEND v1 1/3] i2c: mlxbf: Fix master GW corruption from
> unmasked SMBus flags
>=20
> When the MLXBF_I2C_F_SMBUS_BLOCK and/or MLXBF_I2C_F_SMBUS_PEC
> flags are set, the flag bitmask values are shifted and written to the mas=
ter
> gateway control register instead of the single-bit flag values. Shifting =
and
> writing the bitmasks can corrupt adjacent bits in the master gateway cont=
rol
> register like the slave address used in read phases.
>=20
> Convert the SMBus flags to boolean values before setting the master gatew=
ay
> control register.
>=20
> Signed-off-by: Chris Babroski <cbabroski@nvidia.com>
> ---
>  drivers/i2c/busses/i2c-mlxbf.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/i2c/busses/i2c-mlxbf.c b/drivers/i2c/busses/i2c-mlxb=
f.c index
> 432d9588f32d..375cbbce0fad 100644
> --- a/drivers/i2c/busses/i2c-mlxbf.c
> +++ b/drivers/i2c/busses/i2c-mlxbf.c
> @@ -740,8 +740,8 @@ mlxbf_i2c_smbus_start_transaction(struct
> mlxbf_i2c_priv *priv,
>  		 * submitted by the first operation only.
>  		 */
>  		if (op_idx =3D=3D 0 && flags & MLXBF_I2C_F_SMBUS_OPERATION)
> {
> -			block_en =3D flags & MLXBF_I2C_F_SMBUS_BLOCK;
> -			pec_en =3D flags & MLXBF_I2C_F_SMBUS_PEC;
> +			block_en =3D !!(flags & MLXBF_I2C_F_SMBUS_BLOCK);
> +			pec_en =3D !!(flags & MLXBF_I2C_F_SMBUS_PEC);
>  		}
>=20
>  		if (flags & MLXBF_I2C_F_WRITE) {
> --
> 2.34.1

