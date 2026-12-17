Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797488733;
	b=i30357n1y06m4+hB1sBz1XQ+eh1uvUXNropgNU+QHBwju6zAnsDKjtNbd4UJtHUqSDj2
	 Im1UYpFxpAFgVcHMwAIn4L2U3eu9TNVn4R55VlpvD5CzuptvSA7H0jE6YINwzBlq00Ey3
	 dVR2TNKfN9Ls8qoxUtqK41JKKvOS+i/mrwKMXkUVjk/r+Vy81GG95ilM4hxdJzxhcbLZq
	 UjEdiSzzO2BN1nVssv1seJISm73gxZ6OuaeeSW4w6EIIn+6vxJ2gafk0ecl/DdibjPMXI
	 pdLWiKUP2ZE3s+O1XhPrPpNK38mK3snDM7Sp3BZkZnOYCl0Ys2pT4HSdzBjaHDJ5yOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797488733;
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
	bh=hBmFKd/IjhQjeA+s1oIBFmsRjwYy8r3zh+Hyz7+/7Vg=;
	b=yBKBHd9Zg0j9kGlwA5cwBl0do2EnZbY7mNGG/FROPDDme3saomoivI+Xlxqh9eTrYkp+
	 VCpaPiMuRoIhNea5GqlTSWMu85QWBep12TEvaIufDWWO2lXFew+RYZ66nrRvwQ7ML4tlB
	 qjNgAL4LCiAnqQrjKMyVC2KKEJU1FORyUh8c/Fd0ibgpzDtmQvZXi/zXxzO9ebkeH198g
	 zf9CDAMpoLMpqJXbaFwknGk3EjYXZIzOiTfBFT4ewjl5xwGyR5STh6J7+Tv0b8v01kGUs
	 S+BhFrg8rLcxYajfQPPw+Sh0vvpIqCxrW9qFU2PCiX1Sa279n9fDYp3b6fw8zbOGEcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jabil.com;
	spf=pass smtp.mailfrom=jabil.com;
	dkim=pass header.d=jabil.com header.i=@jabil.com header.a=rsa-sha256 header.s=selector1 header.b="h/4U3Gto";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.49
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012049.outbound.protection.outlook.com [52.101.53.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B69BC606A31D;
	Thu, 17 Dec 2026 06:25:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B69BC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jabil.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jabil.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jabil.com header.i=@jabil.com header.a=rsa-sha256 header.s=selector1 header.b=h/4U3Gto
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XTvF5VDRR602aUiH40V93Uu+owapUbM9ArnHkFriVzluz6+5hfufD2YSkEhYfZgyM2l+4rJqUZ4jY3+89csS/LmAm5OXwm9qTpEWR2YwrdsjbcQU6AxJHfi/XQ/pgOv8r4n9tQ0Gn3OnZU2pvtlQcDYHUyv+posNmD1z7rQbWmfi6U+S66/ADON9Okfe/nXZx7oQm3f8nuEXI5ytXx4lJWVAf+8R4gZ2VGOuX/MQPMjw8NGK11mppClMt0Che80y7fRLVyTwD3lEUQSnrVnrfLmHx6TthoPfRz57Q94DLOigx6CT5UMuzfLwvrdGtvFj3j7D6NE+FQFtU/AHJlSMzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hBmFKd/IjhQjeA+s1oIBFmsRjwYy8r3zh+Hyz7+/7Vg=;
 b=k6FKlMLBzPQFV+FkW+6/feAHrG3Dt8L9Lx3aC/DWIN6iXCucHyA+vK+UIu1Kjitqj6G1W+yfWZtGkn8HFvhRd85qZBfy9gArXdyjwOdxZ4LkRAiy1hq+MtaBs3E/M3ccBHJTWssISr+1WMRAywI78j5D1lWu4zXLeRe3hqm+fkCpqLU0O7DwfFbchJUJOxRicUXYQg+uDfv+gBv2wJuAV0oitFqmofwMGXEZ2NAiHQPblLSEwh5eYf6mNBf0vtq+LSwARK4IIXgLWyIKN4aCOgYkWa5oXc9hKH91zsSsXOypv62L3+HppFmwoaNOppFO8JRVLX9df77fOuy2+2hL7g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=jabil.com; dmarc=pass action=none header.from=jabil.com;
 dkim=pass header.d=jabil.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jabil.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hBmFKd/IjhQjeA+s1oIBFmsRjwYy8r3zh+Hyz7+/7Vg=;
 b=h/4U3Gtoq6pG6T1kSbu70GTwJzo6xT8hnKoPNiS/fSZkR6U3tv4JC2pFDaW3nbsIM/oP6JfjJTE4koAvoFSf5IgzQtDgF8bQsHsgXaQBPUUwDdmveKkMxEcP5I8kp20fgpK/hcHZD8ySEpCU4xiPbtRnK25VuQVLfKs4JsyNxmyg3mp55IJr9E1we1WZajYTrXRkIbLrpEv7DvRWLNuF3UDIZVQDzRLK0FrBlQyhUGaITDyQ/ePNTaTf6E50wD/Aa3IeX0ZnFWgPxHwJvpYfiSoQe/NQLNgO/W2vy/syuBblKxiwPYOWo0jVRAKvsrsUggQsM4p04K4z4tQ6b9qosA==
Received: from DM8PR02MB8087.namprd02.prod.outlook.com (2603:10b6:8:1b::11) by
 DS4PR02MB11307.namprd02.prod.outlook.com (2603:10b6:8:2fd::17) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.9; Thu, 17 Dec 2026 06:25:29 +0000
Received: from DM8PR02MB8087.namprd02.prod.outlook.com
 ([fe80::6e40:b3cf:7280:6497]) by DM8PR02MB8087.namprd02.prod.outlook.com
 ([fe80::6e40:b3cf:7280:6497%4]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 06:25:28 +0000
From: Kenny Hsieh <kenny_hsieh@jabil.com>
To: "netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"jk@codeconstruct.com.au" <jk@codeconstruct.com.au>,
	"matt@codeconstruct.com.au" <matt@codeconstruct.com.au>,
	"andi.shyti@kernel.org" <andi.shyti@kernel.org>, "peda@lysator.liu.se"
	<peda@lysator.liu.se>, "andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>,
	"davem@davemloft.net" <davem@davemloft.net>, "edumazet@kernel.org"
	<edumazet@kernel.org>, "kuba@kernel.org" <kuba@kernel.org>,
	"pabeni@redhat.com" <pabeni@redhat.com>, "willemb@google.com"
	<willemb@google.com>, "linux-i2c@vger.kernel.org"
	<linux-i2c@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH net-next v6] mctp i2c: add sysfs control for mux child
 netdevs
Thread-Topic: [PATCH net-next v6] mctp i2c: add sysfs control for mux child
 netdevs
Thread-Index: AQHdjeBpefiZ9NR3eE+k0HRDA4et7LdgwpiA
Date: Thu, 17 Dec 2026 06:25:28 +0000
Message-ID:
 <DM8PR02MB8087A258E80C775EBF4CDECE8E5D2@DM8PR02MB8087.namprd02.prod.outlook.com>
References: <20261214043546.922299-1-kenny_hsieh@jabil.com>
 <179748227951.3147.8957933541790310467@kernel.org>
In-Reply-To: <179748227951.3147.8957933541790310467@kernel.org>
Accept-Language: en-US, zh-TW
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=jabil.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM8PR02MB8087:EE_|DS4PR02MB11307:EE_
x-ms-office365-filtering-correlation-id: d70fb1c0-33ee-4709-9c1d-08df5c068b6e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|18002099003|38070700021|22082099003|261026121527099003|261009223027099003|10067099003|56012099006|4143699003|11063799006;
x-microsoft-antispam-message-info:
 w8ZeuOBifjOYe53G64/ISH2l2Ej3KWzheh/tiHTmuYzEphJA7QvXE1vN+u0GpEMYWpSZ93QuiHuPmT08AvB71sN08dCK914WS8QcIsvlPZKD2oV5Q4DHkWyIMAw8EYMId8SKr18jyfM4F9IQUerpBiG5EU7+hOeI7QqMEbcVBHHJj5y47Yj0/C+61zq+Oz9Uq0ULdXFZ/Oq6XcE8bDv8DuQQAoHzlZ7R3uqkmQ4yqkfWF1BYtRZR+VzAOAX5FcF9v1Cdms8u6PjxutcA1sJlHXF9nzJAEvvxcZDE4ydOds99TGZCV4x8zXOY/GWP1gKkBUf/gz/jPn727xkqPWOrzXvnh8U8r377IPoRBxB5P7h0TvGC3VDOt8KISFAjX0xNTqDg9QAEoD46LuKPX2t9td1R8trAhgGVMleaUprf2cXYo4MX7xAr3Cox2SpZEQ/0ClrEg8mACPiEohFoJMoIvdAWqRayzgXTvHVbUQkS960gR59mtTkwvB6T/6Cv+s2gVRCPfyYaqFV69i3XkvTpaKHbN2z3+pxgJQiCIR5CM6Q3IdFuZ9MtGCWyniouRjG6q38tot1WCWopItdVBq49NYHN5ricKtDtkyyj4q4hpRyfr75CHr7Jq1PKQRfO08S/8pcNgO9KMsN3BBzdOeOwW5qvon8dRXGcEG31I7w5/wbFNgZevbflogX1Idymu8/J/PEBO10xIm9ZqQcGhrgEQjNlS2mxB7WHTx5391ZIZ+Y=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-tw;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM8PR02MB8087.namprd02.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(18002099003)(38070700021)(22082099003)(261026121527099003)(261009223027099003)(10067099003)(56012099006)(4143699003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?SmxpRytnZyszVmFlLzBkTG1vZ1l2YmNKZGQzYmVZRlNmMkpudVJnVDhkcHRW?=
 =?utf-8?B?MHdUN2xxMHVHZ091U2Z0b1pqU2hOODZlNlVmR2JlNEJPS1JXYUNlNTVtZUtw?=
 =?utf-8?B?QnJwQjE1ZjhRTlRzbTU3OWgrV0IzUWJ2eTlNWGMxcmJ0dnhDY25RSExwTnNF?=
 =?utf-8?B?SUVvWVQ2alhxR3Z3SFdxQUc1ekN2cnVXdGFlbnVnSXdmV0ZCNzh5aUxMTk5p?=
 =?utf-8?B?ajVZL3d4azV4MUh2REsyTFM1d1VBK2prbGlyRnk2OGZrNkhra1NSaEMrc05S?=
 =?utf-8?B?dWhNTlFuTjlCZlJKZ01xTjZ5WGxmNGRCcjViN2lUbUk3dkIxK3Z2c1ZYUFBO?=
 =?utf-8?B?cW1LaGFtWGROemdDMFBDcGNlcFM5T1RHVFFIMllzYUo2cmJ5RVNkdXhHVzVU?=
 =?utf-8?B?OFJCMDcxaFhZQnREbTY2N0FERWR4U2tnZmZxNnptL3dLQ2JxM1UyM05XU2oy?=
 =?utf-8?B?S0hMUkwvakd0MVU4dzZncjUrNjFLck1QeHFVc1BpY1YvWWZCZkQxZEM0RGFi?=
 =?utf-8?B?eExnRE0yRTlXMDRIZzNtMkZ0Nzl2N1FSL05xbHBVRXoyU3dLMFBvcnBCUkw3?=
 =?utf-8?B?YUk4ejlsNWdKSnlVd1B2MThPR1B5bCtjQU9YRUdpTW5nYllxQ3J1eVZhVm5Y?=
 =?utf-8?B?Zm5LV3pCRnVWUXk2a1lsZlE4Z1ZJQ25IZURjejdlb2FaMHhUQmJCbE9qUE9W?=
 =?utf-8?B?eTVnREJoZmRGaEUvZlVMMkRpSmEvM0RLempUUnZRRVBxOXF4Nk5kS3VVZU80?=
 =?utf-8?B?SEI5aTcvZFdGb2p5NXZMdE5YU25aSDRieWFJQ1gvckZ3elF1cDVoSFBNKzdB?=
 =?utf-8?B?QnhzQ2hjT0pVZ1BQUldYeHFKL3FHMEpyaFJnMFNxcW94U0UyTjhCN0ppWktT?=
 =?utf-8?B?bmxYVTJsZ3FIM2YzbzhHdW9hZTVtZGcxK3diQkdPUEJCRm1ydHZUdVhuWkJq?=
 =?utf-8?B?OERYTTAvb0hZWG1DZWdqYThPMUl5ZjVqZzk2ZkV0bjA5MGhOaDdtdkIzOCta?=
 =?utf-8?B?ZkpFU2RxY3FqNzVUcVF2QURTVE11WE9XdDRVWmY2SXBUVnRFVzhlcWRKaVMy?=
 =?utf-8?B?OG0vNDI4NklwWnVNT1U0NVF5Y3Z0dEJTdDhINytqeTNvbXM4U2ZGVlQ2NFox?=
 =?utf-8?B?Qys4bFNEV1NvY1ZVL29vUldoMkg2d0s0MkFsUHdLVjJLdjlqMmxoUW5GWDYr?=
 =?utf-8?B?ZEJyQUFCaEJ5Q1Z1S09rOWFucHRxWWdubkxhS3lVTHhvbE9kRzlRS3E0ZWJz?=
 =?utf-8?B?UFZwWkxsSC9iU0M5VVVlaS9kZ3FOdzZETElwa21WVVByT3l6dHJwSmZJVWxU?=
 =?utf-8?B?cVh0QzFwYUpwMS9DcVpOWjFrbEU5cWwwci9mMTcrVmRSclVxTkQxMkNLWW5U?=
 =?utf-8?B?ZlZKaHJFaTNOU1dFSkVXejVyZG9DYU8raWdlQmloWmVCL3lxY2w1TGNWYVN0?=
 =?utf-8?B?cjFqWXRzUUFUNXQ4WW5WdGx4bDk5VUsrejVROSt0NlptcThmZTZaNStMejI1?=
 =?utf-8?B?R2RZQ2k0Sjc5UmNYcGVDdWgwbFVLN3lzNklpYlVpOHdFNlo4cjlaRDYzdVRW?=
 =?utf-8?B?dStMWkhXcUgzK2tqbWpGUVdiVW4vUnBvZlRjU0RlMG1qWlU3cDV1Z1RnSTVy?=
 =?utf-8?B?YVF2L3YrRkN0SlowanJNZ1FXZFc0Qkp0N1BOODY3Q3pTdU5hMW01UWdqV1Yz?=
 =?utf-8?B?Y3laT21UU3hDNUkvZUtPY1N6VWVGTFJKU3BsdW90RXZLbzBZRzF4Q0ZtNWdr?=
 =?utf-8?B?UDB3K0dwZkxaaTIzMEp1M0tReVA1bnZadmJTL2VKU0J6dVVxTW5jVi9IMjFP?=
 =?utf-8?B?d3lYRTJqMjFDcUdYMDBpY1NBU20yVVAweitEclZtZ0FBcUw0L1IzbkxTdStv?=
 =?utf-8?B?Yi96b0NVeWhSdURaWFBScXJNbkRLaDM2MlJUMjhwaC9FcDR4eWFaWkxRTlVM?=
 =?utf-8?B?QjVVRXdqRzhReGlJaE40dVY2RVdveWdFUTViTFYydlQ1cmh6M29TYy9haHpy?=
 =?utf-8?B?RGszT2FxcUt1ZnA2SkNqZnFCTVBIeTJ0UFl0YllEWG5RSHNaTTZKVURNWEp6?=
 =?utf-8?B?U09qR1JrelNUNk9pN0NFUFVGbnFETThUUitnZTkxem9SL0VhU1hSS1MrUDJy?=
 =?utf-8?B?MGkyYk9HemMwU3VQSHpZcldibTZpb0lsc3laSFZzeU56d3VlVnB2WXhQd25n?=
 =?utf-8?B?VkExdWw2a2RCd09GcC80WFh4aFhoRFVLR21jR3lRNHZpWkEzY2hVa0duOXli?=
 =?utf-8?B?M0ZmL0RWYTBLWTFSWEVQQnVmeU5BRDl4cGdzbHpkZmZKMGhxVjdkNndxUTdX?=
 =?utf-8?B?QXYzTlpxRkhsWDRaanlhN0t4dVVNNi9PdGVBOVppa0p5RDZMeE1FUT09?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: d70fb1c0-33ee-4709-9c1d-08df5c068b6e
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 06:25:28.8395
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: bc876b21-f134-4c12-a265-8ed26b7f0f3b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ZsHY47uBzvDcVs8ai7yQzcAvxwYoQnmLTRcuW7WthpYwAZOlTTkYOhOIC7MlyMrb2MrCNlE6ZDZEOf+F+nmrZw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR02MB11307

PiAtIFtNZWRpdW1dIEEgd3JpdGUgdG8gYWRkX21jdHBfY29udHJvbGxlciBjYW4gY3JlYXRlIGEg
bmV0ZGV2IGZvciBhbg0KPiAgIGFkYXB0ZXIgdGhhdCBpcyBzdGlsbCBpbnNpZGUgZGV2aWNlX2Fk
ZCgpIC4uLg0KDQpTYW1lIGFzIG9uIHY0IGFuZCB2NS4gVGhlIHByb2JlIHdhbGsgaGFzIHRoZSBz
YW1lIHdpbmRvdywgYW5kIHRoZQ0KcHJvcGVyIGZpeCBiZWxvbmdzIGluIHRoZSBkcml2ZXIgY29y
ZS4NCg0KPiAtIFtMb3ddIFRoZSBwYXRjaCBmaXhlcyByZWFsIGJ1Z3MgdGhhdCBwcmVkYXRlIGl0
LCBidXQgaXQgaGFzIG5vIEZpeGVzOg0KPiAgIHRhZyBhbmQgaXMgYnVuZGxlZCBpbnRvIGEgbmV0
LW5leHQgZmVhdHVyZS4NCg0KQW5zd2VyZWQgb24gdjQsIHRoZXkgc3RheSBpbiB0aGlzIHBhdGNo
LiB2NyB3aWxsIGRlc2NyaWJlIHRoZSBpbml0IGFuZA0KZXhpdCByZW9yZGVyIGluIHRoZSBjb21t
aXQgbWVzc2FnZS4NCg0KPiAtIFtMb3ddIFRoZSBuZXcgQUJJIGRvY3VtZW50IChEb2N1bWVudGF0
aW9uL0FCSS90ZXN0aW5nL3N5c2ZzLQ0KPiAgIGJ1cy1pMmMtZGV2aWNlcy1tY3RwKSBzYXlzIC4u
Lg0KDQpSaWdodCwgdGhlIGNoZWNrcyBhcmUgcGVyIGNvbnRyb2xsZXIuIEVhY2ggY29udHJvbGxl
ciBoYXMgaXRzIG93bg0KYWRkcmVzcywgc28gb25lIG5ldGRldiBwZXIgY29udHJvbGxlciBhbmQg
YnVzIGlzIGV4cGVjdGVkLiB2NyB3aWxsIHNheQ0KIm9uIHRoaXMgY29udHJvbGxlciIgaW4gdGhl
IEFCSSBkb2MuDQoNCnB3LWJvdDogY3INCg==
