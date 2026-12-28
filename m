Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798425659;
	b=03e4FjgDjvV5QsHyEUXindyOxuXfYdAm27Oa0/2IjaHTXrFd1f7Xv0Icx/fXn/Rit6qv
	 m4CNkYilO6ZZ4iy1SCJtbZsIegFR6u/2MkgEsfdQLxC6yuWWqmf8BzptrQebXrEgj1/Wc
	 6k8E2wKDy1tit2bUVNeEcQK3IKvRRVk5doom3uqGeUUQ86Y+E5DudgvMuqyZ3PCCQ+3J4
	 lBs40MncrPcIzDLHpqY0jLdQBN0oLBq1kn8fXWtT3P/S+dBoWvbwW3qnS2+CJ7XqUyiEI
	 8ohift+jCi68ic1PQcVt/hCeoQmgyPincqIRR6evw5Bq66aVeBqRgrJhPY+bhI2bCRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798425659;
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
	bh=0l1Jzx5UVtidUBqKy94y8jbzNUyNCPCh3wHsKHciuiQ=;
	b=eVILNfEW6Vr2EDkPI/rx4Zo+uDU6t8vPWblx8k6kiiY+mz5qEOP/fBKKtItU+Y149XXC
	 N/viC53IFKkY+hbQqs52N/pmF+QqQXGGUbffAGa9EnXyASVUaHxtV+XjAn9lYalpSJEyn
	 fsn8GBdgxcFs0MTH12q5Rop/fxircP/WMsKebG7QnCjSSEvtJWfRHrD6IQ+R11O4ikzzz
	 ocRewC2a2+ocJGDbc3saKS1rTVZ8K0HoqZW8UjUgJ9dWlAaQQG+wwzpn2nZYxAi+UZyCY
	 FLuBs55wnNNJ8Uge8c4J3+H02nzRyNRY3HlIzsrbZbyJLWMt8Rg0cPdRPDeuqfq/lHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jabil.com;
	spf=pass smtp.mailfrom=jabil.com;
	dkim=pass header.d=jabil.com header.i=@jabil.com header.a=rsa-sha256 header.s=selector1 header.b="oMZTKM/i";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.21
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010021.outbound.protection.outlook.com [52.101.61.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DEBA606A689;
	Mon, 28 Dec 2026 02:40:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DEBA606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jabil.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jabil.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jabil.com header.i=@jabil.com header.a=rsa-sha256 header.s=selector1 header.b=oMZTKM/i
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=axHy+ZM6KrMzcEDpIrehrtnsGgZCA/LkpYZUf1uhYW3UiB7h3NKMBV2XDbznCGp1NpJyMNAem6q8o2XcfrKAHLSwP69Dn10SQXWsRdQvv2ScMxnpwKj+mzkZiy57MMEcuFLu3YRynyllOIpW1Gb/Jq6FAGcCe41H0ULVOv25WXTwoXEeJHhhgUJXqesGOAsLcQMVhVEgri7B6xvtRb7OAJGAXwvhuqf1q7X6URwIHn1WA078N3hrazuJdOhLEETGuIAndOv1IJvZGY7gEiWyRdp4JREBMbYv6evbnO4vuHxHJVkxpeR+XOMZq5VZqw9i9QlC0esmGEeZ0R4+pSPhDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0l1Jzx5UVtidUBqKy94y8jbzNUyNCPCh3wHsKHciuiQ=;
 b=dQccB/Zv7+FOfWe3Y4H4pp7yR+tI7RIVAfYNooV0ncTtRdGGajXIYxz44uan1TY3S7U4SbsdbYTW99mYIfzXatKG0JwPg+BDqwGiv2M27LQu6zoCz4F1SekPiSjmE24fIfgnM90Yew+p8bPAwCPjK5lbcvdctC7wJcHvEQvYpBFa4XRP9E5aFI/L2ZfxxcaXdr32n7Jj/fJSvrywbKke9OBgDzmo0Zs30ddyv6giV36Q6CLtqABBdsAqmizC6D5PAnv8OqneezMBGYL+919jv945y9hhgoCCoL6F9Hg2JjSXpwGi1arisjjfW/ONx0IVu4hSFUbtgOI/XkloDo91Cw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=jabil.com; dmarc=pass action=none header.from=jabil.com;
 dkim=pass header.d=jabil.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jabil.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0l1Jzx5UVtidUBqKy94y8jbzNUyNCPCh3wHsKHciuiQ=;
 b=oMZTKM/iIZv9c3/mkdbZo4JDqUXeciyNr/N5cEpkocQ3JeBVcW0OzqnlhzgePLFLDnDTUr/LyIKa/0zenImGo3l55rLRtAaoly0svIGotLE46CTJLYu0HygDRziwTRlhrQSlawV+9ZSoFI3axrFE4fHAjPFhZtzUdW7HUSlgN32lETwUoFOIQr8z2nyLJalo74y2KFceNRET8WKvdbBiB/aZ9pDmc8B2SC28gdWdgJEmYkEdcwTjxbUP62FR7RzxBXRMUUAzCqp3DbY3OlKlGNJ1X907/B1Neuro/7oKrKD0A7dvITj6buTAg3YcVBgxIkjLmRB/PtKX3HvThZ72NQ==
Received: from DM8PR02MB8087.namprd02.prod.outlook.com (2603:10b6:8:1b::11) by
 PH7PR02MB8977.namprd02.prod.outlook.com (2603:10b6:510:1fb::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 02:40:56 +0000
Received: from DM8PR02MB8087.namprd02.prod.outlook.com
 ([fe80::6e40:b3cf:7280:6497]) by DM8PR02MB8087.namprd02.prod.outlook.com
 ([fe80::6e40:b3cf:7280:6497%4]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 02:40:56 +0000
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
Subject: Re: [PATCH net-next v7] mctp i2c: add sysfs control for mux child
 netdevs
Thread-Topic: [PATCH net-next v7] mctp i2c: add sysfs control for mux child
 netdevs
Thread-Index: AQHdk4HbW/RKpQiEU0+T6zSGAF9dWbdxwjtw
Date: Mon, 28 Dec 2026 02:40:56 +0000
Message-ID:
 <DM8PR02MB808785F9994004A682D1B74F8E22A@DM8PR02MB8087.namprd02.prod.outlook.com>
References: <20261221083509.162474-1-kenny_hsieh@jabil.com>
 <179810137864.179043.5098738201634974812@kernel.org>
In-Reply-To: <179810137864.179043.5098738201634974812@kernel.org>
Accept-Language: en-US, zh-TW
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=jabil.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM8PR02MB8087:EE_|PH7PR02MB8977:EE_
x-ms-office365-filtering-correlation-id: 981af2f6-9da9-43ba-b018-08df648bffa1
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|7416014|1800799024|261223233116899003|11063799006|4143699003|56012099006|38070700021|18002099003|22082099003|261026121527099003|10067099003;
x-microsoft-antispam-message-info:
 sZmEFjp9Fk7W2uG6K27cz89Ybfptce8PabNROlzKCqIOgIB+GDUuzaA4xcEj1pw1sVyUog2tvETNwF27/81auAPmTH4LIs/iqm95hwrUTjK5ZhfegH/WJi1uAogEoOVSb/jN3moc8SNx0KgXOCd9hHgU5ZBUegSnx4J6FEZDlhle8jEJUimhqJ/2D3+LjqZiTWZu5zpLWGtV49uTWZlf4ezneQuwqvNKvHQMP8nIGidYcEyshuuVrMkv/Vb0BLSG5abYIR/R5r1LbZeY9aI6+Ld5x0EQ3LoU6VbCI9QoD1BVdJWk9j6FtQhu5TiM7+Kub+yBbRDeFYmVpmd/ZV+af2crZ+IXT7JpXfn4eN6Kf7UXm1u0iXav7ecisCoDQs9bcrM3W1LkySbIUnXgs8TR1W2HMlo/HiJoV91UFp7v9hku3ebYacK+tG1ImK/HYdK1HqtHSUFgW7O5PNDlOlqyP/vimN2Ua4Njh0EMoZPxkt+66gRYoPndkoSlJfvVvPQUaIZ1SP5Uiu6f5F+nWyFSIr+CePH3gQvCnRoBZ7Ix1nMQihqpbQrhQ+ybE1yFnq6dHSlu1Bc66hSV2EoHgPv+uoIJoUBVv4K3dp5mQWCKEAaWxkKxZs+4X9bhAkqPDe1ULFiXKEuscpIaWjSPStAUkP1UF8ufxC8yGQu22tW/SxTYWbt0xUrZ0ldr11kVf2XEGcgK4gXr6HohFXTrjnfJVHzqlYeH6PDh+PXaleBfl/s=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-tw;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM8PR02MB8087.namprd02.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(261223233116899003)(11063799006)(4143699003)(56012099006)(38070700021)(18002099003)(22082099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?K0s2dk81UXVJVzlUeHE3VFJkSGJIeXpCYUQ5djFabEsrT1YzOVBsSEUxSlNo?=
 =?utf-8?B?MGhwTkJDOG4vL3BDVjV2dTJRWTF2ay9pb0pZTnlRd1RoZFhTTnowcXRxaitn?=
 =?utf-8?B?R3pKQ1Y1NWVSWExkcy94d2xpYm1tM2VqdWdWTVJhK3dIZ2ExbXBHNDhYZG16?=
 =?utf-8?B?ZU1QYUpFOGpKUkhpQU42M0FGUS9NUnAwYWs0aWlFRStldk0xQ1R3b01ZalFj?=
 =?utf-8?B?NVlvN25GRTc3bGNjNG02azIzRStFdGcyTzVXWERKOHlSM2E3UFJ6SngybzJQ?=
 =?utf-8?B?S0RXdmFobW00QkE5aytHeE9hUFRxZmdRb1hRNHZkTUVkU0c2Qk1rWGc1bXYx?=
 =?utf-8?B?eVFZajFwcVlzVG1JSlhkTWdORzlwaVpLS0N3VkJ0Sm9wWHkxQmh6NHcrdUhz?=
 =?utf-8?B?Y0dqUWtoWlZjTVpBOWhBTVVSWmVNQVFDaHlJcEJDdi9MbWVMblphMHZ1a3dL?=
 =?utf-8?B?dUprYlMyK1ZXT09rSWJNUWdxSEJodDNkSzN0ZHIxbCtsdVNpZm5iM0kwc0I1?=
 =?utf-8?B?SDJ1dnhmWnUrYXd3OTRCQjRqY1NNOXoydDAyNzZkdFNHUlgzb0pNSGNRdXQ4?=
 =?utf-8?B?Wlp2Q0R4eEVmYTVWaDlWeVF2M2lkS1BHZGV0U2I2Q0I3TGJzNmRKYzNTWXVq?=
 =?utf-8?B?U01XaWNuRG9JcklYeFc5a1c1cWhvYmVld2NKT2pPczNUYlJ5SjE5MUcwTGgv?=
 =?utf-8?B?b2h0eXFzR1hXQzlHR3F1dmg4elZaSEJveFF1dFJzcGJIcFN3Yy90bmpYek1p?=
 =?utf-8?B?dnlPK3AwZ0VkVXhoZHdpUFIvZ2ZOMCszbHRLMGNYdDkzSjlSeW5QQjg1bG1s?=
 =?utf-8?B?SEY3d3Z1YTJ6Uk5yN0ZFV0I5dW5pdnlCSzgrV3Z3SHJhZTc1ZmVzZUFkQWY5?=
 =?utf-8?B?YUplbXo2ZzQxRVhtcUM2U1dxTU5CQmtIN3hOYmdNc0J3bit2L1QydjJaTU5H?=
 =?utf-8?B?ZDdIazFHUllPQzNuMVlIUTlHaTNjQnhBUU5kR0d6V3BEYnVGaVdKRDdQSTVo?=
 =?utf-8?B?RThJNHZ4Y1JITC9hbWRodHM3QTZuRnh4RmVZN1QySGVGSXlQdno4cGNlUGFX?=
 =?utf-8?B?WVpVRHdrSjhycjlnaUVTV0dNa205Q0ZiaElSVHhnOWd1VXF2K3JvZ2lFRHJ1?=
 =?utf-8?B?K2ZqSkJXWk9mWlhvcUdPQVdpczdWemVOdzZ2MG93c2tWelIzUmpUWHd4RHhu?=
 =?utf-8?B?SEUzRXVLRWF4M2RkaEpnSld6NU9rMGZ1MHROeUpBRVlJU3NMc1BIcmd6cmZK?=
 =?utf-8?B?ZjdrSUxLeUp3QnErRnJlcDBRSHRhWDJkU1FsMkJ2MGxtNjdpemhLbjZCY3Aw?=
 =?utf-8?B?MUM3Z3ZXT25uTVV4SmVTSHN6MUF4eStKTnNva3BRblFzS3dXNmUrZ1d4U1Y5?=
 =?utf-8?B?YXZDVGpBZGhyMTRqZEdNL0pmUldMM2c0aDE5ekNaUkpxRGRvODZiaFFXOG9F?=
 =?utf-8?B?cnhCNEwvMzc5TmNDZnh5OGlHSDdPeTZDekwyUitUQzBZWkZmeEdFVzZqUno1?=
 =?utf-8?B?bHV1cmFCNVdJOURkTWpKTzNDUHlOR0IxVTExYXZ6blM0WW0xWWZ0RDRDdHN1?=
 =?utf-8?B?blRhQ2tzbk5ZV0d1Znlzb3Y5UUJIMlF6bmw2aHBYQU9TTlF6T2o5YllCUzhi?=
 =?utf-8?B?dEJLdjZtUEg5bHM0REs3d0w1dXEzV2tjVzJyM3JzamZaRlBFWFdjd2RpNDNv?=
 =?utf-8?B?c0ltR0Z0RjhKWVNCWkpYWVozUEMxV1V1TngyRk1yTFZWcTl3WnVPTkxlZUJJ?=
 =?utf-8?B?d3hHUmsySDdiM3NRYlhvZUc0Y0c4R3ByZ2F6QmMyUUpOMlNJZDRFNGxaRGJO?=
 =?utf-8?B?eU02Q21OUGlTZEZDSXV2N211Qjc1OGt6RVFhSkprVXNJeXlwWWUwbHVINGg2?=
 =?utf-8?B?RmxhaG16L3JvVTNYdm9PdzNYTXhxVnExdUlqWWV4VXB1YzlJUHpYbzJrVndQ?=
 =?utf-8?B?dTE0L2dJUCtsRW5udlhLNTRrUTY4eXZ1TWNKcWhGTG00VHpnTzBzWlEwNjgr?=
 =?utf-8?B?azJ2bjZMNCtMYVZzT0t0MTMyQ0ZFR3BOQTQ5TDlpWjVSZ2J6UUlPUCtkZm1P?=
 =?utf-8?B?QXJwM1VaaXJKbWFUL2dpd05TMTluQ2Z2c0xTWVRtTThJUjNxWERiWThlVmRO?=
 =?utf-8?B?SXFsL295REJjWGpQU09CTllOY0NTZFQzdzNhSEpKTk1HNGZtNXhYWGFGNnNn?=
 =?utf-8?B?QjdMdXk5dTNuSDRFMUFmOHpGYk9PaVNvYnRQQStUOU40TjVzWEIrb0h4eXA4?=
 =?utf-8?B?VmVkTFpqeHNqTHBlb2UwU28xdldTcWlaUnRVM3FZellnSUdXRFdUbDBlZ3Y0?=
 =?utf-8?B?K3dOT1hRampoOXNnV3MyUWl5UlVOT0ZlbERLa0N6RXRURWxwK0FIUT09?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 981af2f6-9da9-43ba-b018-08df648bffa1
X-MS-Exchange-CrossTenant-originalarrivaltime: 28 Dec 2026 02:40:56.1632
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: bc876b21-f134-4c12-a265-8ed26b7f0f3b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: w2pMBTo0iAzJNWf4LIw3ESylRJcgNv9u67BpdaabIECWYoFj1knQ13PyNKFkND85/u6MDR4TI4Wy6+uDt1PsmA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR02MB8977

PiAtIFtNZWRpdW1dIFRoaXMgcGF0Y2ggZml4ZXMgcmVhbCBidWdzIHRoYXQgcHJlZGF0ZSBpdCwg
YnV0IGl0IHNoaXBzIHRoZW0NCj4gICBpbnNpZGUgYSBuZXQtbmV4dCBmZWF0dXJlIHBhdGNoIHdp
dGggbm8gRml4ZXM6IHRhZy4NCg0KU2FtZSBhcyBvbiB2NCB0byB2Ni4gVGhleSBzdGF5IGluIHRo
aXMgcGF0Y2guDQoNCj4gLSBbTWVkaXVtXSBBIHN5c2ZzIHdyaXRlIGNhbiBjcmVhdGUgYW4gTUNU
UCBuZXRkZXYgZm9yIGFuIGFkYXB0ZXIgd2hvc2UNCj4gICBkZXZpY2VfYWRkKCkgaGFzIG5vdCBm
aW5pc2hlZC4NCg0KU2FtZSBhcyBvbiB2NCB0byB2Ni4gVGhlIHByb2JlIHdhbGsgaGFzIHRoZSBz
YW1lIHdpbmRvdywgYW5kIHRoZQ0KcHJvcGVyIGZpeCBiZWxvbmdzIGluIHRoZSBkcml2ZXIgY29y
ZS4NCg==
