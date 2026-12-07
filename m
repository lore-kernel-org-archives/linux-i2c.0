Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796622532;
	b=sRhrX1aeeSuQyi6qqHcUgCoF7u2YU0QeAlPTnBOH28ftx0NIfH7UpxiUJj5TESN/4a2w
	 KC/gnfqsM+M9LxX6sCqzFPie1uK3YofwlRj3TU1HzxPtpAJrRMP7MaUxEnU4NXpaNqxI0
	 dr1Lvls3yf+b0pzcxhL7v89Zhz6Dv7ZBk91ZbCBnTXqnxSedKJqrx5qVLha5KSUgTt2jc
	 q60ulo3bSBOdAQfcqXa58TzuXeqYci/diaJsVXvVcO7Pvvz5kyNrOESsaB9+yqsehhfFa
	 mNKl9S/YsvERoCHOOZWGIZC5SvbyIVifWj1N6oOlSIoh8uOHnx7S+wEL2cN1oplEWng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796622532;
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
	bh=IfTy/LWDK53rvV6XwYDin6L9eYKnv7PTEcif1k21BR0=;
	b=kyy+X7rQdZwYvSdV50XHeY4L0tW6kp9CJZOP92fQhtG652m0gkaSqyjfMjwTpt4IhYDC
	 oxmubZVqBEzpRiUTGVI/692MZ+C8JRUk0z025cbNESm72KyF/TuBpASRjeKhqsinYJZQa
	 ZllXf6F5v04PVTRmvJa+jKiiFqYzFFemR7ZKiG33532eNHLaGqry8iqXn1Ok9iP180I6j
	 gVEDxNnS2w1ZC1kceb6u2r7Mj4is4zsUkDL9tVg1qZ7J+mtCMNjybBOsfGWNpgqQzeu4k
	 wpS9tGbMEYj/YoSntN/rQeGGpy+34gU3p5q9Lt3zJI5yh8M6YWkTx9Pj+r7/wLjwHkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jabil.com;
	spf=pass smtp.mailfrom=jabil.com;
	dkim=pass header.d=jabil.com header.i=@jabil.com header.a=rsa-sha256 header.s=selector1 header.b="kV8/Dasn";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.0
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010000.outbound.protection.outlook.com [52.101.85.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC205606A337;
	Mon,  7 Dec 2026 05:48:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC205606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jabil.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jabil.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jabil.com header.i=@jabil.com header.a=rsa-sha256 header.s=selector1 header.b=kV8/Dasn
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=R6JE9RMGb/z7fvh4YhP6nFEGIXDahfuhnk5i1YKMAWr8BKQjQr7F/4DjhQFC62ah2fO6p158RLCqyLq6CBteWgjpiwzaxHv071EzF3dvGr3uImBpvZvJTrUZ5EAsaWcys30V1IcNUfQhxYoaVnIw9Wr3NnnZGhd5xKC/vQpHUTSj7ZwtJN/y5/ie5oyRazg2HHz+VpPt/o3/hSGBcI5GlGL6s2StqdP5/8RQkHM2SXXvJmQP+lTbq1ORMb7d3a5lw2XHdlksgIFa3h5mjMM2x8I5hzaEB+l+tjGMldJKKmvGBOVABSieESyIcFunFcahzpYR39yaXpidwTXwxCHctw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IfTy/LWDK53rvV6XwYDin6L9eYKnv7PTEcif1k21BR0=;
 b=P2S2aC3fQZF28ihXOdGYtOGF7zk7fW4XqPCFJxJpYPdfeQS0yuRPx3D+CBIL/efdTc6v6dA/GoXU029F4gqEG3nMFs6fsE5F+CzV+Iaz9C0kOaXzKUdRQ8gEq7vWUv1P5r3N+6YCA4GMfyRZiQ6yM+cbqdRUUWKfEMCxsnO9ToY6C6M45lk6Ur9Za2JoHIhw2oD/bCGQ0/EbUq1cPDnWa5vS8QbUdEXZa10WwkB6yQDVOdF6Bxa3sjc2FabP2WWXJPz12zdopTJ+k+5E/cP6HjmQJkVSOJg6dRNS7ey13m60br+iVD75SwIcBQ/Me+t+8Lf3BlkS7dqK0SNnL0kR2w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=jabil.com; dmarc=pass action=none header.from=jabil.com;
 dkim=pass header.d=jabil.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jabil.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IfTy/LWDK53rvV6XwYDin6L9eYKnv7PTEcif1k21BR0=;
 b=kV8/DasnlVcHWuhgPKMG7DYamIkFN+qDLUEze7lqTe2pzoLZHTYDU6sH/RDtvni6OPX974GZwizodUDLsF5wu2MhRbkPpRNeN7NOnCiAq7cPqIKpYMWklgvaVtHnb/puQeyU/VK1YjSBstaOJ680BPVD4aBOVSOdu8kqEqYmGcyDDWULF48XHP7MsquVt4DSqncilOhrVqizYFGVK+pT90ZdbysBRCEgPqUQtiU1VqP3W1BJoHSEEoBJANqCNndvWDYQMhFClhAHudvpdjRe6Q6S4AwT7MOPZtme4WN903coXmKIcXfvj3UgQYr3+ddf58wD7vGDLYmEhZ6qZ6Phsw==
Received: from DM8PR02MB8087.namprd02.prod.outlook.com (2603:10b6:8:1b::11) by
 BN0PR02MB8221.namprd02.prod.outlook.com (2603:10b6:408:153::6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Mon, 7 Dec 2026 05:48:50 +0000
Received: from DM8PR02MB8087.namprd02.prod.outlook.com
 ([fe80::6e40:b3cf:7280:6497]) by DM8PR02MB8087.namprd02.prod.outlook.com
 ([fe80::6e40:b3cf:7280:6497%7]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 05:48:50 +0000
From: Kenny Hsieh <kenny_hsieh@jabil.com>
To: "willemb@google.com" <willemb@google.com>, "netdev-bot+sashiko@kernel.org"
	<netdev-bot+sashiko@kernel.org>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"jk@codeconstruct.com.au" <jk@codeconstruct.com.au>,
	"matt@codeconstruct.com.au" <matt@codeconstruct.com.au>,
	"andi.shyti@kernel.org" <andi.shyti@kernel.org>, "peda@lysator.liu.se"
	<peda@lysator.liu.se>, "andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>,
	"davem@davemloft.net" <davem@davemloft.net>, "edumazet@kernel.org"
	<edumazet@kernel.org>, "kuba@kernel.org" <kuba@kernel.org>,
	"pabeni@redhat.com" <pabeni@redhat.com>, "linux-i2c@vger.kernel.org"
	<linux-i2c@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH net-next v4] mctp i2c: add sysfs control for mux child
 netdevs
Thread-Topic: [PATCH net-next v4] mctp i2c: add sysfs control for mux child
 netdevs
Thread-Index: AQHdf6/Mbidr06d+p0+SVtGE2ooZg7dMJ88AgATNGIA=
Date: Mon, 7 Dec 2026 05:48:49 +0000
Message-ID:
 <DM8PR02MB80873A15ACD0D0442A605EFA8E572@DM8PR02MB8087.namprd02.prod.outlook.com>
References: <20261125025411.986998-1-kenny_hsieh@jabil.com>
 <179592208656.3146.6280669830648235309@kernel.org>
 <willemb.875d5a1a4520@google.com>
In-Reply-To: <willemb.875d5a1a4520@google.com>
Accept-Language: en-US, zh-TW
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=jabil.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM8PR02MB8087:EE_|BN0PR02MB8221:EE_
x-ms-office365-filtering-correlation-id: 8918c424-f024-40a9-e488-08df5425c4b8
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|7416014|23010399003|376014|1800799024|5023799004|11063799006|4143699003|261021121427099003|22082099003|18002099003|261102123227099003|56012099006|261022075727099003|261022105027099003|261026140227099003|261026121527099003|261028144727099003|10067099003|38070700021;
x-microsoft-antispam-message-info:
 NTVWWW4ZZ40wkz1gpquetjtjJMhNNgiIGOlXPBBttO2BbpiGqwADcg763jNuHfYGZQlIlAJhbiA8iF0PG0iXrhEsEXTPenEI7U28C27zvNFcRyRM7xnq+NQh83pPjzRZ2pu7+jsmfqEHPElpxWaP+2ecvIVBvFpHvQUw3lucfdoyRKkB+E/u48Ic5760XmgW00styqgsOWACAWDewGjHGV9U0AVPHaAoRUwpTnKV1ztv5Wu0nnPMZorMxYCn5+04ELLA0S3ejaNm5unf/fcJBuJkuu4Hq1kEixWIRzAaz0h7FdrBv0dnDt9Hn8VG/M7ZfE74I+1vptk2CxvowQ/JAE+FiT9boXqw8UXFAIrlgEA7xR0Fx59hKPrC1r43a+lSAItR+xByRr3uE6h6+oScH2U5/wwBwDaMA+qDrg6n9EmtUf7ZArbjWQahP2vHdd2wk48X8dw2sB0+ylD0JqSPIGl0sdts6OcQW/2YrXE/PR6hLnqVg82ob/3ns1Q6eoM3mtBn3zpTgdnvXZ08Rc1wNdTjYS4rNkrHeeEFjSrPJqkAawpmZe10pcO4kZikf1/IEJdgQ1jHFdu0VtT+bwiBVxvkXLo/X8HsCZnahTMkmi/KbMOpgh1T7opT7pgdyNQIYMoBSV7aPCyzEtqKm/rnXxymkRuE5vckQnyabz+dxdzioNE5xMyB4Ogf7iNxXe94U4SW9i+c34ml+4RORZhZe8zD0eMtKNdBE719iWSpbG4=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-tw;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM8PR02MB8087.namprd02.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(23010399003)(376014)(1800799024)(5023799004)(11063799006)(4143699003)(261021121427099003)(22082099003)(18002099003)(261102123227099003)(56012099006)(261022075727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(10067099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?VGJjUFlDQmNFMkQ1N25ybk5MUUdNeUJSVHY5WVpaUTEzNGUwUnFFYUNNNThN?=
 =?utf-8?B?SjkxUER0QTgrWXVaYS9YeEJ4TStFWUN2cWp1UkFTdkQzRUgwMlNNSDhQSTIw?=
 =?utf-8?B?SHlwWjl2MDFIa3lHOVhIWE1sSkxCYjZqMjZ0TDU1SzVhckRLeG5rWlFHMWNw?=
 =?utf-8?B?RDRzRW96ekJtMU12OWtJamsra1FjTysxRkpxTTl6VVJPa0R1ZlNWalFjdDlM?=
 =?utf-8?B?c0RXcGhiT2FYNHRFOXhnSDRJTHhKWU5yem9mZ1cwcUlybHZraU1rVk5YNUhV?=
 =?utf-8?B?Yy8vVXljZjdPRndMd3VuYk5PT3piRFN5K1VkNmtXdkx1UWhxWW9CSW9WaGpT?=
 =?utf-8?B?YnRDUDZUTlZVc1dUOHB3dU96cWoxZEl0K2hQUTlJWENST2pRVCs1Z0ZoV0dq?=
 =?utf-8?B?VGtYbDlsaWpGWGxIekxLb3VjVko4ekphYWR1QnNLWjlJODliMjgzVmgyT05h?=
 =?utf-8?B?bFlNdE5wUURleU9jOWZCTHZtZVhJU1ZraTZkMzlOU2lnVUU2ZWZHb0ZQcFR6?=
 =?utf-8?B?c0YyQTZPeldPbkdjcWVQa0QwZTdvZU5PeW52UmhDTXNXVDhGR2QvVW13VGFN?=
 =?utf-8?B?dlYvUHlldVR6UHhQbTFHL2JHaG1OU29XdCtjZHJ2S2NIY0FXdlpuQXFZUjdM?=
 =?utf-8?B?SEtLU1c2ZFN6d2hnVVFmNmUyVGI3bTkvMXNJM3FSL09HVkxTQUMzb1hPSUtP?=
 =?utf-8?B?KzhNYmljZFFSZTVMa0pENjZ4VUdpUGNyYW1SdHRsZHJQUUpXU2lKL3hQSW0w?=
 =?utf-8?B?ZklxK1czVDhMWkVOOGVqaHVhcCt6TUMyRDZza0JhMzE3R004N0lGM1BOcGVp?=
 =?utf-8?B?cU5lc3RHclZGVHRRV2NFWFJNWmNnZ05UQUJHbnNhc2NkakM4dTNzYWc1bzBx?=
 =?utf-8?B?RWExZ3BYRXBaYUlSMEZabyttWWxIYmM0OGpaQ1BzcmswOUhVeHVNRjV5QkYx?=
 =?utf-8?B?QUpJQU80V0dEV1F0UE12UEJqQ1h4YzJmcEwrWDdtamNQcmtaRTJHQ0NueVRi?=
 =?utf-8?B?T21RZmszbVhoanp5U1gyRjNmTDJxZ1RaNTFueUxibDRzTUFaZThNV2hMU09v?=
 =?utf-8?B?cjhSS09wTXlzQlF6eitQTnNqbDAxVTVHcXJTYlVOMzB1enZzQ3RyVzJPamlS?=
 =?utf-8?B?WnRwaWZzYmFtM1RCRDN3OUlTMjhsVEhuQUlmcStLT3V0ZjVNQWw4QTJLUk83?=
 =?utf-8?B?Qk1vZ3MvQlI5WHcyMXFON2pySjhRNTBoMHNEMTJUQ21neWdlWXQxdzA2b0l3?=
 =?utf-8?B?V09JSWd4dG8zRnlvV3N5ekVTUjQ5a0NFWFFoWElZOVJGYUhWUi81UkV3eXJz?=
 =?utf-8?B?Y3MvZVZmeXBvM1Y5dnU3TnZaVWNxTENUQ2xvTXZ5TWhBQVdJdmdPUCtneUth?=
 =?utf-8?B?VDZMRjRzZ2toNWZGcjVQM2tZaTJkTUpjcWJHU0pYdGpJQ3UzMm9jRG1ja0M0?=
 =?utf-8?B?c0pXOEVrK05NaURCVUF3U01Ud1JJWTZvRW5NZW1jY0czV2pRekV4SjBzWXhz?=
 =?utf-8?B?RDhRR0RTL3hwNnBybzliZmh1dVlNNEVGNTRVRGNreHBLZUZNcEVHQmVhanl6?=
 =?utf-8?B?NU1HMXZtaGJFTC9NSzl4TnZsbUhWS3lOODErcHM2L281VkFxZXVKTEkyczVr?=
 =?utf-8?B?UGFwVWRuTFQwdzZEZ2hoQ0VTc0d0Q0Vlbm5VOUlMVG5CWm5rQlM0NTVFeGRP?=
 =?utf-8?B?bWVTZncyRkQ1d3BEZlNOL05Ya1BOSXpjeDIxNmwza08vNkhJZmFEcDRlalVu?=
 =?utf-8?B?Z2crenZFTmpTSzNzUzdzSHROaURKKzFsT05Pd0Nxc2luVmFpa3dmRmk2U2g3?=
 =?utf-8?B?cFZxc09rNmt4OVYvVS9vanR3Q1VnSW5JSk1zOXlOSW56OFF0VVZaSGIzM0hH?=
 =?utf-8?B?cDFCcVVTUEwyckk5SnhiT01yQnRMVGplcnZjN1YrNVovOE1UUlJiNitMWVJm?=
 =?utf-8?B?c0xSRW55VU93TWYwbTNVQW9VWFhpL1ltWXFWRXNlMVV3UmRYSzEyUGxTdzZv?=
 =?utf-8?B?Yjdtd05icEJ6TFQvUXR4ME56N1pDS0RhOWcxeTB6bzcyTk9RSWVubkxvSmdO?=
 =?utf-8?B?eXZqbkJ1aUZlQ0M3VUpaNXc0T2xTT01SVjJCWHNxaUVMdHREc3pVOWZ1TnZH?=
 =?utf-8?B?S29POHlHUUN2T1ZaclVOeDVMdTdHdjVJcXZPU3J1eWtseThtTDhJNS9PTkZP?=
 =?utf-8?B?eHRNVzZQTDVRcGRReUVXNm5LOFh6SnBFejRaSXJpWDh6UWZ0QTArL21tVURO?=
 =?utf-8?B?NXp2MFdFbzdCKys4emdIajhBUXFYOTUyb3lnK0Z3eEMrR2pzNnczK0w2U2ND?=
 =?utf-8?B?dWYra09oZ0NmdE9TQkM2MkFiZzFJSlJ0SmJMaERBK0dVVmQ2ZGFzUT09?=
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
X-OriginatorOrg: jabil.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM8PR02MB8087.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8918c424-f024-40a9-e488-08df5425c4b8
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 05:48:50.0345
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: bc876b21-f134-4c12-a265-8ed26b7f0f3b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: BlPJ+CoblUK95QxkO4l32i8+rZnzZ9XBSOgxlUuvU9t4SCPMRpB0+ynKgVzBF16EN5gZYdY4e7H3sYopmxDPOw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR02MB8221

PiAtIFtNZWRpdW1dIFRoaXMgbmV0LW5leHQgZmVhdHVyZSBwYXRjaCBhbHNvIGZpeGVzIHR3byBy
YWNlcyBpbiBleGlzdGluZw0KPiAgIGNvZGUsIGJ1dCBpdCBoYXMgbm8gRml4ZXM6IHRhZyBhbmQg
aXMgbm90IHNlbnQgdG8gbmV0Lg0KDQpSaWdodCwgYm90aCByYWNlcyBwcmVkYXRlIHRoaXMgcGF0
Y2gsIGFuZCB0aGUgZmluZF9kZXYoKSBjaGVjayBhbmQgdGhlDQpSRU1PVkVEX0RFVklDRSBjYXNl
IGNsb3NlIHRoZW0gYXMgd2VsbC4gVGhlIGRvdWJsZSBmcmVlIGZpeCBmb3IgYQ0Kc2ltaWxhciBy
ZWcvdW5yZWcgaXNzdWUgd2VudCB0byBuZXQtbmV4dCByYXRoZXIgdGhhbiBuZXQsIHNvIEknbGwg
a2VlcA0KdGhlc2UgaGVyZSB0b28uIHY1J3MgY29tbWl0IG1lc3NhZ2Ugd2lsbCBzYXkgdGhleSBh
bHNvIGNsb3NlIHRoZQ0KZXhpc3RpbmcgcmFjZXMsIGluc3RlYWQgb2YgY3JlZGl0aW5nIG9ubHkg
dGhlIHN5c2ZzIHdyaXRlLg0KDQo+IC0gW01lZGl1bV0gQSBzeXNmcyBhZGQgY2FuIGF0dGFjaCBh
IG5ldGRldiB0byBhbiBJMkMgYWRhcHRlciB3aG9zZQ0KPiAgIGRldmljZV9hZGQoKSBsYXRlciBm
YWlscy4NCg0KVGhpcyBwcmVkYXRlcyB0aGUgcGF0Y2guIFRoZSBwcm9iZSB3YWxrIGhhcyBoYWQg
dGhlIHNhbWUgd2luZG93IHNpbmNlDQp0aGUgZHJpdmVyIHdhcyBhZGRlZCwgYW5kIHRoZSBzeXNm
cyB3cml0ZSBvbmx5IGFkZHMgYW5vdGhlciB3YXkgaW4uDQpIaXR0aW5nIGl0IG5lZWRzIGRwbV9z
eXNmc19hZGQoKSB0byBmYWlsIHdoaWxlIHJvb3Qgd3JpdGVzIHRoYXQgYnVzJ3MNCm5hbWUuIEEg
cHJvcGVyIGZpeCBiZWxvbmdzIGluIHRoZSBkcml2ZXIgY29yZSwgc28gdGhhdCBkZXZpY2VfYWRk
KCkNCm5vdGlmaWVzIHRoZSBidXMgd2hlbiBpdCBmYWlscyBhZnRlciBidXNfYWRkX2RldmljZSgp
LiBJJ2QgcmF0aGVyIG5vdA0KZml4IGl0IGluIHRoaXMgcGF0Y2guDQoNCj4gLSBbTG93XSBUaGUg
bmV3IHN5c2ZzIEFCSSBkb2VzIG5vdCBkb2N1bWVudCB3aGljaCBuZXR3b3JrIG5hbWVzcGFjZSB0
aGUNCj4gICBuZXRkZXYgbGFuZHMgaW4uDQoNCkknbGwgYWRkIGl0IHRvIHRoZSBBQkkgZG9jIGlu
IHY1OiB0aGUgbmV0ZGV2IGdvZXMgaW4gdGhlIHdyaXRlcidzDQpuZXRucywgYW5kIHJlbW92ZSBk
b2Vzbid0IGNoZWNrIHRoZSBuZXRucy4gT25seSByb290IGNhbiB3cml0ZSB0aGVzZQ0KZmlsZXMs
IHNpbmNlIHRoZSBjaGVjayBpcyBjYXBhYmxlKENBUF9ORVRfQURNSU4pLg0KDQo+IC0gW0hpZ2hd
IFRoaXMgcHJvYmxlbSB3YXNuJ3QgaW50cm9kdWNlZCBieSB0aGlzIHBhdGNoLCBidXQgdGhlIG5l
dyBzeXNmcw0KPiAgIHBhdGggbWFrZXMgaXQgZWFzaWVyIHRvIGhpdC4NCg0KVGhlIGRvdWJsZSBm
cmVlIGlzIGZpeGVkIGluIG5ldC1uZXh0IG5vdywgYzUwMjMxMWY4ZDU3LCBhbmQgdjUgZ29lcyBv
bg0KdG9wIG9mIGl0Lg0KDQpwdy1ib3Q6IGNyDQo=
