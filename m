Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796664475;
	b=kmyd7aT6LYEknzN7BVhs5HFqBmLIoPm/lWdMRn6wPSYxupaFDlp9watzo9jkMx4ia3jV
	 4wKo1Ou4i7Tspl/uxsGWbNNtcTL4svP7I7p7yXjmaEUOycmHFlmO7LjEizc7Y07+KqoxV
	 40BtlDli6bB87mue/ptS4qBuU41Y18bbRhPkv80R4sWT6Aiyd1/X0VtrmyryGzcbjyGWC
	 jcoNhNO803fOGhDVF7lWbU/XgYlvV/J1QYdlizkR52LXG85SkttdFCeKNxLOuruWcvLS4
	 XEMm5b+6+rbJSFpt3RnfEwdAorvS3KRnOEqCW2G+iIVepGhzquRkPDRAUmkbslbgclQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664475;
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
	bh=/z1hRWxDIAvuZJUKvMn17/PGRBHncEaAeg//8idrcYE=;
	b=YoJzSChwVPyT3uLWC9ItXM7I2+Fn4d9vR7vc2yZtZ5u3yqatVmKueOktKo25cxL1IbTY
	 0KynQok2r2LTKppkJDzew5NTCjva8K/R6SbUkIA3h/fWRbUy/R5PHoMqylGXkEB3BHv2Q
	 Z3NLT8GQX5/k38ldVjNdGwIyqeIyaQ7M0/5kl8BsNXOidNIXU+mgxh1myhPbvMue7Cr5q
	 +mzjEp20DGBttTV5Rsu5V0b5PRS5KA0LumEoetSMoMaOPXMf2h7KA6U3C/d9pVUOQ4h1/
	 7dyINCAdBBfqs1JY3R8bn5Z15RzyfqR9dPdjF7mhdLJrMakts4XMP5dzOcGGY1/90Sw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=EYsYQPlr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.33
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010033.outbound.protection.outlook.com [52.101.56.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEA2F606A31D;
	Mon,  7 Dec 2026 17:27:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEA2F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=EYsYQPlr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ADbr6zxIni0wJqPNtObru/3uVAkvCAcB6AQapx/nPW78qqFIfDp0ymJIoobr/wXLK8HOY4eTVzDcz4q00/nkmdMhJewin3PJSWLuUmDm8texIdBUg7WVDt8RhBIwmT9LZtIv8vuUFScGL0dyWdhFyiXb1tFSZbhUqZ8c2zqNd+zanDF6iE6a7Hj/77/OGiihc4npUneAUIB4SJaafKzT6CZB0418GDpqYhlF7tbFigKlekAEHgVlIa/OtsRLSB56Wb4UwmTlcusPwRbhFZ+63Tdk3z5F3CSFlO76einoQyOmMhmvISp7r/gXMCNB3MBTTE60DRJSXXwyxFPXPZ447w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/z1hRWxDIAvuZJUKvMn17/PGRBHncEaAeg//8idrcYE=;
 b=YgiHVamyD7d1zwhQ0cN6mejbuJZlbJNpc45C8UhSP/o8HDDSmP+AHad/NvLCSxnsXc6FuoPwGNryIfk0VH6pz+T3yIX4SCqVQucmszhZ1PNcxqG6Rb0WgyrgoQepEZtoMrxVbrlxGfz0R/tjbvhpZzSY9cTossP3qdWljhVjGdGJrfkyMQlN+cgJ20VQ2JZiX1FaIb3cFdodTIRRHSVCJ7m9OIJNuj1P59lTT3i8RswR4+QSabVOJETT2cqEkCrS4yING6G4cb6796/goH7vc4iGmlEOicL4wZD3SzTVIlyPXvrzk3EHKDxQqnsE0XXU1BITD6A9uLTOi1zhsHdFwg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/z1hRWxDIAvuZJUKvMn17/PGRBHncEaAeg//8idrcYE=;
 b=EYsYQPlr9sN0G4hhld+4jRydLGqn3doWJ0j+b76CoqRLR66awzLSnSl5sdUEqhHt6f8jNACaw449CmM+pWyw5zqXGN9s7SHDkOQOFLVOxi20QNy+TvJL7L1qsfdsnSDm4xCs0bS5NHXqUWBhqs+bX/DY7HxL3QFcxS+T5zdF3MeXBipkN05PMk9KyItfv37c/VXg6oDVJ0yuqCDxvHYDDUxVpyQsrSwoPGbRl6ERaUDJAA9K/JgJus+xq/dwteSYAA6eSyZhLCQgptOJKTSuSu2LqTD0NVVU3/dcachP+yUnOKCaVo3ZdTRR6M9xETEQjBnl8UibyyHvDDhg1o9+4g==
Received: from FT1PR12MB249006.namprd12.prod.outlook.com
 (2603:10b6:170:34::19) by CH0PR12MB8464.namprd12.prod.outlook.com
 (2603:10b6:610:184::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 17:27:51 +0000
Received: from FT1PR12MB249006.namprd12.prod.outlook.com
 ([fe80::d278:a9b8:f37f:6342]) by FT1PR12MB249006.namprd12.prod.outlook.com
 ([fe80::d278:a9b8:f37f:6342%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 17:27:51 +0000
From: Asmaa Mnebhi <asmaa@nvidia.com>
To: Chris Babroski <cbabroski@nvidia.com>, "linux-i2c@vger.kernel.org"
	<linux-i2c@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
CC: Khalil Blaiech <kblaiech@nvidia.com>, "andi.shyti@kernel.org"
	<andi.shyti@kernel.org>, David Thompson <davthompson@nvidia.com>
Subject: RE: [PATCH RESEND v1 2/3] i2c: mlxbf: Use GENMASK()/FIELD_PREP() for
 GW fields
Thread-Topic: [PATCH RESEND v1 2/3] i2c: mlxbf: Use GENMASK()/FIELD_PREP() for
 GW fields
Thread-Index: AQHdeShzcdOai4XWdUupcbdI6M3J+rdR7kCw
Date: Mon, 7 Dec 2026 17:27:51 +0000
Message-ID:
 <FT1PR12MB24900630FFCAA888158E4C4B91D7572@FT1PR12MB249006.namprd12.prod.outlook.com>
References: <cover.1795203929.git.cbabroski@nvidia.com>
 <d172bb034b5bb4667893af81e6beee1302171656.1795203929.git.cbabroski@nvidia.com>
In-Reply-To:
 <d172bb034b5bb4667893af81e6beee1302171656.1795203929.git.cbabroski@nvidia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: FT1PR12MB249006:EE_|CH0PR12MB8464:EE_
x-ms-office365-filtering-correlation-id: 462b9480-fdfc-4d50-4b60-08df54876b86
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|11063799006|4143699003|261009223027099003|261021123027099003|261021121427099003|22082099003|18002099003|261102123227099003|56012099006|261026140227099003|261022105027099003|261028144727099003|10067099003|38070700021;
x-microsoft-antispam-message-info:
 +l3+5uPUGvcsYSDTwrTbhRnYFgExp6HyJyviGEjW4eiC68KBNDcK/Fn75TNL0IkrEFqYDv9/E9g6zFF0i9ErLZ3jkbY6pwUxw9CVuKZbLyZVQmXHslfW9eA//Xg4gjNQMo2CvSmgv6nN9bNms9+CXuhXN6NlUjH1fLOCo73uaVtSIbCg4Q2Rs/6DPEGRHD+275/avB5wYXw6jS854LbL2gK/nxpnwr+QjenkpywqzOsgsjUistkMleCiS937fgwNqkf5xbXoe87CyNPQs0iaKKcXuMS99d55iJoc5V0UujVff+cPsZCWJ0B4oeT57phIuTx4cZGIsKra+SNe317KVt9T3II4glEsVf/WuRrqq24uUW3zwxyoOCPlqRXXd4PMnYP9Gl8T+oSZ+c9WkZjrqRqaFW2cseDieTDz1azDfqh3e3XXYTUAUzcnY9g42Lom70NCw9asUsnCUxD+MdqjObrasqCMtOtlpYUbJEryRzAXfoxiah5VUXahpjjs7oUTlTO/R1f/42p/7FBCYTA9uIwLLiCeE0GGE7CGEIjQwneRlsD4vTyswSRBCD/IIdRfHtrB8ikTKzSrFLi9NMujvH+uqoqtiR1IXh7l0ddCSXlz7Nbn6TfZq7EgNer/eg76itlo9095Yoh8GWp5/OIPOhehCUPXJnG2Jt4IQ8YjAbVvqN322WCR2ZgkQKSQbjpsjAR1ZWTNM83pMhS5BsYmnpWePWLE8Qf1f3vTPwHirNY=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:FT1PR12MB249006.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(11063799006)(4143699003)(261009223027099003)(261021123027099003)(261021121427099003)(22082099003)(18002099003)(261102123227099003)(56012099006)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?8JcIYXDpcs5Ll1Ff5juuoOZ3WjxLIPF5Y8EyHdKx7zdjyZ//ps6rYZNZqu0O?=
 =?us-ascii?Q?+6OHeYHk1FmG28W4wQlxhZGL2V9v0wlE0B8b9qP9jnVi8qytk2Q0H/+AeLl5?=
 =?us-ascii?Q?/uMaEWFiwiwkbffHr2IHdzbkT5yi+GUiuHXmBYSLP1tXQPpdOA3QKO3zqa4V?=
 =?us-ascii?Q?C/L/yrZs4XB7dORqTImBHgdBBzXV8oel1x1QtVDsMKrzZUzLyldQyl7wKUz1?=
 =?us-ascii?Q?lpdmPA3R0nQ3rzNyJl8rSrbO1ldvKP8NGmAZLquwRjanvGKCyi32yNuVcOr6?=
 =?us-ascii?Q?4cdPw2l/HtRuUnUCrw2RJa5/cRPoCAeaB4uMRnWjrK7Uenc/pQvgGXvEYzvG?=
 =?us-ascii?Q?MatN1YAnhwZWNHuKIwPJ6MA5nLZX9Jfpj9K90rLl6T9Q1Mz5Az/S5RKdTWFM?=
 =?us-ascii?Q?Pm3aLmnx276q+KgI/x+tDVo9GrYu8xrP/yONgfdEVo6hRoYnFOsdkJR/s9mm?=
 =?us-ascii?Q?nAaH3jeaGmvtUIofQHVJaJZRqxJZoKzwm7VB6dLi+wKXVjLoNIg5tV0mn8hV?=
 =?us-ascii?Q?zM1jh8MeHLWRMDCAKGcC9/3322DRPpkeJYTesCpZKJSBbuZuSvhlpu5BOt54?=
 =?us-ascii?Q?+wLuytsAnbnL2we2aH0iaYxxLSBzZIZe+XO4om9iIMxsPLopL1DfM00IFwXD?=
 =?us-ascii?Q?w8eJtla7H3mQvwETKjHSXO5+LbJUUjKi8VDz3XreMb1EiYtrY9khWL9kTb32?=
 =?us-ascii?Q?V2c6tCOT8L/hkHW/hSm1+6QKQ/TYGf6IoIrBdOkUbmx+SM3YrHLSs6b6hAqp?=
 =?us-ascii?Q?C/NHOkCdqwf6yqWLRBDn5NbYfOil5FOL2FCNOJxopu9jv6gmGIw2pZg7FBB6?=
 =?us-ascii?Q?QlpLtKelfQEw34pq90/438oGiNnDt/gPnfN2h1tM8Pj/OqAGmb1+Peh3XNfX?=
 =?us-ascii?Q?vVcInpT7FxH8XsafgIgTJ17tWoISGYuW1NsN1H051cd6DHcFlr5cPK8TpjIz?=
 =?us-ascii?Q?7kePjiX6Ou7q4fEiL74QEOci//qPMr4xA/iD/xLk2MGLnDwcEyNOaqS+ypiv?=
 =?us-ascii?Q?d997mRw4q4PSrNp6ktKRtioIdsaKY6MDjDR5H8hVSQRo+5kZJhoJEIdIETnq?=
 =?us-ascii?Q?m5OOHND3yCsAdXGh4L3eNWwHUE0iDAMEvUls/1Y5wAFWYsiKXL8bCkUbmP9k?=
 =?us-ascii?Q?fisbva9Tan6UxQbAtT2EP6QZ1aauuNHYXIUlqC7e+W23aKNkNXWVTFn2J697?=
 =?us-ascii?Q?OkRk8sBLZxO9AtN4y9PNKwCXOQDfDxMkJJzi9kQLH2vpjMN0ZFtPWU8wm+Ax?=
 =?us-ascii?Q?ubGDIwnv1ne9bH5OaLHLit/nHAXUt7DILzqTY6+51pi0eYUh8ShWmpMWuWIX?=
 =?us-ascii?Q?3ntwFBEr35kI7lOQvjScZxaIXIYxiddSM1rDUBu2JanEzMugKJDCkZtNhGgJ?=
 =?us-ascii?Q?r53tpfKSF+qzzkRSY9eOnkjb3Fucg5sNTwxTYIuXDDCVqI1YCJ5IElmJcJ3H?=
 =?us-ascii?Q?WHLNCyk7XfjQiVKsiEXBscdlOxF7Sr6b+92+kU8oTrQDxtLAM2ZS/ZW5Vuka?=
 =?us-ascii?Q?D97X4PIE7Ckdt9c4eOP5X/KAeaVtV3r+0hg04wFX8dhRZHpXEETNt7b5pmns?=
 =?us-ascii?Q?uQbVe5ztEHu4DEoj8kWvWBaI+zqiaMtzsNxnDMcMFSGfw3nKyDU0fq8/M7Xk?=
 =?us-ascii?Q?V4nKw02GZr90kbt7j7lBsccy7WXbfFUtvRrFDKQp7thVzb/3w1Ls644MrRMk?=
 =?us-ascii?Q?X3pdkEcyMbdWKJazXm681mAc+s/N/OUhQe7B59SSu7hrO0xp?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 462b9480-fdfc-4d50-4b60-08df54876b86
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 17:27:51.0967
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: LvBevREglQEkgkl1T5a9U8iioWgZMINmsQbwwEeLRLmDJBrw2m55b6fKdTJajNQ6rN5z0tzW2/bhC76Ltc/7YQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR12MB8464

Reviewed-By: Asmaa Mnebhi <asmaa@nvidia.com>

> -----Original Message-----
> From: Chris Babroski <cbabroski@nvidia.com>
> Sent: Friday, November 20, 2026 2:50 PM
> To: linux-i2c@vger.kernel.org; linux-kernel@vger.kernel.org
> Cc: Khalil Blaiech <kblaiech@nvidia.com>; Asmaa Mnebhi
> <asmaa@nvidia.com>; andi.shyti@kernel.org; Chris Babroski
> <cbabroski@nvidia.com>; David Thompson <davthompson@nvidia.com>
> Subject: [PATCH RESEND v1 2/3] i2c: mlxbf: Use GENMASK()/FIELD_PREP() for
> GW fields
>=20
> Replace the explicit shift amounts and rol32() calls used to build the ma=
ster and
> slave gateway control words with GENMASK()/FIELD_PREP().
> This makes the field widths explicit and matches the style used elsewhere=
 in the
> kernel for register field access.
>=20
> Also change the single-bit master GW PARSE_EXP and SEND_PEC control bits =
to
> be set with a plain conditional OR instead of rol32(), since moving a boo=
lean
> into position via a mask is no longer needed.
>=20
> Signed-off-by: Chris Babroski <cbabroski@nvidia.com>
> ---
>  drivers/i2c/busses/i2c-mlxbf.c | 30 +++++++++++++++++-------------
>  1 file changed, 17 insertions(+), 13 deletions(-)
>=20
> diff --git a/drivers/i2c/busses/i2c-mlxbf.c b/drivers/i2c/busses/i2c-mlxb=
f.c index
> 375cbbce0fad..22874ec4b45a 100644
> --- a/drivers/i2c/busses/i2c-mlxbf.c
> +++ b/drivers/i2c/busses/i2c-mlxbf.c
> @@ -219,7 +219,12 @@
>  #define MLXBF_I2C_MASTER_BUSY_BIT         BIT(30) /* Busy bit. */
>  #define MLXBF_I2C_MASTER_START_BIT        BIT(29) /* Control start. */
>  #define MLXBF_I2C_MASTER_CTL_WRITE_BIT    BIT(28) /* Control write
> phase. */
> +#define MLXBF_I2C_MASTER_WRITE_MASK       GENMASK(27, 21) /* Control
> write bytes */
> +#define MLXBF_I2C_MASTER_SEND_PEC_BIT     BIT(20) /* Send PEC byte
> when set to 1 */
>  #define MLXBF_I2C_MASTER_CTL_READ_BIT     BIT(19) /* Control read phase.
> */
> +#define MLXBF_I2C_MASTER_SLV_ADDR_MASK    GENMASK(18, 12) /* Slave
> address */
> +#define MLXBF_I2C_MASTER_PARSE_EXP_BIT    BIT(11) /* Control parse
> expected bytes */
> +#define MLXBF_I2C_MASTER_READ_MASK        GENMASK(10, 4) /* Control
> read bytes */
>  #define MLXBF_I2C_MASTER_STOP_BIT         BIT(3)  /* Control stop. */
>=20
>  #define MLXBF_I2C_MASTER_ENABLE \
> @@ -232,12 +237,6 @@
>  #define MLXBF_I2C_MASTER_ENABLE_READ \
>  	(MLXBF_I2C_MASTER_ENABLE | MLXBF_I2C_MASTER_CTL_READ_BIT)
>=20
> -#define MLXBF_I2C_MASTER_WRITE_SHIFT      21 /* Control write bytes */
> -#define MLXBF_I2C_MASTER_SEND_PEC_SHIFT   20 /* Send PEC byte when
> set to 1 */
> -#define MLXBF_I2C_MASTER_PARSE_EXP_SHIFT  11 /* Control parse
> expected bytes */
> -#define MLXBF_I2C_MASTER_SLV_ADDR_SHIFT   12 /* Slave address */
> -#define MLXBF_I2C_MASTER_READ_SHIFT       4  /* Control read bytes */
> -
>  /* SMBus master GW Data descriptor. */
>  #define MLXBF_I2C_MASTER_DATA_DESC_ADDR   0x80
>  #define MLXBF_I2C_MASTER_DATA_DESC_SIZE   0x80 /* Size in bytes. */
> @@ -288,7 +287,7 @@
>  #define MLXBF_I2C_SLAVE_ENABLE \
>  	(MLXBF_I2C_SLAVE_BUSY_BIT | MLXBF_I2C_SLAVE_WRITE_BIT)
>=20
> -#define MLXBF_I2C_SLAVE_WRITE_BYTES_SHIFT 22 /* Number of bytes to
> write. */
> +#define MLXBF_I2C_SLAVE_WRITE_BYTES_MASK  GENMASK(28, 22) /*
> Number of
> +bytes to write. */
>  #define MLXBF_I2C_SLAVE_SEND_PEC_SHIFT    21 /* Send PEC byte shift. */
>=20
>  /* SMBus slave GW Data descriptor. */
> @@ -643,14 +642,19 @@ static int mlxbf_i2c_smbus_enable(struct
> mlxbf_i2c_priv *priv, u8 slave,
>  		command |=3D MLXBF_I2C_MASTER_STOP_BIT;
>  	if (read) {
>  		command |=3D MLXBF_I2C_MASTER_ENABLE_READ;
> -		command |=3D rol32(len, MLXBF_I2C_MASTER_READ_SHIFT);
> +		command |=3D FIELD_PREP(MLXBF_I2C_MASTER_READ_MASK,
> len);
>  	} else {
>  		command |=3D MLXBF_I2C_MASTER_ENABLE_WRITE;
> -		command |=3D rol32(len, MLXBF_I2C_MASTER_WRITE_SHIFT);
> +		command |=3D
> FIELD_PREP(MLXBF_I2C_MASTER_WRITE_MASK, len);
>  	}
> -	command |=3D rol32(slave, MLXBF_I2C_MASTER_SLV_ADDR_SHIFT);
> -	command |=3D rol32(block_en,
> MLXBF_I2C_MASTER_PARSE_EXP_SHIFT);
> -	command |=3D rol32(pec_en, MLXBF_I2C_MASTER_SEND_PEC_SHIFT);
> +
> +	if (block_en)
> +		command |=3D MLXBF_I2C_MASTER_PARSE_EXP_BIT;
> +
> +	if (pec_en)
> +		command |=3D MLXBF_I2C_MASTER_SEND_PEC_BIT;
> +
> +	command |=3D FIELD_PREP(MLXBF_I2C_MASTER_SLV_ADDR_MASK,
> slave);
>=20
>  	/* Clear status bits. */
>  	writel(0x0, priv->mst->io + MLXBF_I2C_SMBUS_MASTER_STATUS);
> @@ -1887,7 +1891,7 @@ static int mlxbf_i2c_irq_send(struct mlxbf_i2c_priv
> *priv, u8 recv_bytes)
>=20
>  	/* Prepare control word. */
>  	control32 =3D MLXBF_I2C_SLAVE_ENABLE;
> -	control32 |=3D rol32(write_size,
> MLXBF_I2C_SLAVE_WRITE_BYTES_SHIFT);
> +	control32 |=3D FIELD_PREP(MLXBF_I2C_SLAVE_WRITE_BYTES_MASK,
> write_size);
>  	control32 |=3D rol32(pec_en, MLXBF_I2C_SLAVE_SEND_PEC_SHIFT);
>=20
>  	writel(control32, priv->slv->io + MLXBF_I2C_SMBUS_SLAVE_GW);
> --
> 2.34.1

