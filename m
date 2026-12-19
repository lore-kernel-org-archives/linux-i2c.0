Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797682093;
	b=cAEz8/OvSCUJ0+jOCi1kuTia2ZlW8ljywYheCGneJzzLiq+sR5LHT1R9gf0kGLOLGRlf
	 Ez5Tfyi4YlifXIDA7+ZSAkBW3iETjthxi5fvzZEMIYjdGeKYuoOYZbzHcCRFxqFNOjS0H
	 uyvbbLuWDzKngbEtRyYTFnQzKU6jFVggyOnGImijAZMX0eiHLmNoqDATd25aOUvCScpKG
	 FVUP6EpMlLMUJt0nQYlDn6gYKU72TwY79NJwAOuhxUKhNJs4mJMrS73eJ507Bp249LIdS
	 EdKi8kLsfgzoKbplX8XUMCzs284Bnc7JAIQSN+jtt6ABjsM8DPo1KZ20RrEt6Sk9EJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797682093;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-publictraffictype:x-ms-traffictypediagnostic:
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
	bh=QYuaPvoO5YAG9/p0Nkftwccg9eLJvFcKS5XnaReUIKM=;
	b=fUK6Z827CLRpHE+w+1HY1mIaHfCnRzfXN5ym1FHxg/bRrpi1kDRRUsSLqiIQo8kdWJze
	 3iZj8nDByVo/1hbI7dtw+3RN24uyEJSch5SqFDNeHXBqSuGr7qHo6gdcRD3e97tDp0+E0
	 Qr+8u8by83nQ+797rrkqKFrVkj7ebw98w9rVMGIrhP94jdhehaeL9mqmdVxW1UWBCZA3Q
	 BKQnraqnyYXvxEqQDwdLmm3HI2vxMhPHwSB2UZVqZ0wf3gVFguCLFUsiAssN+85R82xws
	 0sh1SkY6fto4FemMfFsFDNy/E4/VBiGqoAATkJ4Ud//3g0NaDZrKSKuaRD6ayeYjcGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=yfLXK6PT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.63
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010063.outbound.protection.outlook.com [52.101.85.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A620606A32F;
	Sat, 19 Dec 2026 12:08:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A620606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=yfLXK6PT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=J9/o5x7gNupISaCRAPepLsRLlFhA9CwQIsWKNr8+VICEgH+wQwSrFB6UFhe2+HcBXQmHRA2yhl08UInlqqdi2ho/6EvoAiFmUrK6WHiDfpqZveR0P8Rj5ABBFltGFU/CtJ7LpQqFm8v1HtykkK9nPQwk/9+Y/UL60ULkerDDuioqctnNiGg7AxexgEsjRTqPluqXJFYFExLaHA8BZx3pWlw+7s9PMbQ3JYfpA6z5YVujkl38fAPNEUSQHhWe5wcDCc7GR0MEoXZlrLeHp5BVYq816ZFcPVvgUnNYt0pz7hR3yHnJXiNbAOqaexcqS4iOOYGdA1c5dGxl21Y7EjpVAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QYuaPvoO5YAG9/p0Nkftwccg9eLJvFcKS5XnaReUIKM=;
 b=SjqIlozexAOG+m3qm95Z3F0c5X51ch076q1eFvAeJgV5rqO4t3wGKPqJKeQI5zRWMsbkXObQc6mRthmDQeDgPj/n0WBhoRVVtO6ZfVKrkjQpB+JFxQ0Iyf2j2RdVU5saFctOPypk+Gy2FYym83n7DuJCExC0gd4AipGSK38Y9pc8zBVsGhrDDdjiqJekIyiET3XBWqZOE4/18vTR1fyyCEU/Btig8XPLFPlu6kydlR6i1LB0rCLKhQYqsEFfH/RFEMeVWNYUVQ8cGsNHJsO/N7DiLT3o/D9PZCcdfLOkGQj5JUs6Qcv3gRoASkl7xgusEd7Hfxtn6cRW+y5qNHXnwA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QYuaPvoO5YAG9/p0Nkftwccg9eLJvFcKS5XnaReUIKM=;
 b=yfLXK6PT40vQiaAYU+9CxQwLdzBFqcHwv1S4vALlBnayALzUSs9sAN6PO+kKXcNU1GNoLYBnm0Fi436h1AMZiNdEF8hpI7BkOk63cA/18GjRfKYh40re1u6f5WJuAsOyNfpjUFCdwXjEK5JhIgLIycVqLdAJby0f5kDFqcXzgzo=
Received: from LV5PR12MB9828.namprd12.prod.outlook.com (2603:10b6:408:304::19)
 by DS7PR12MB6167.namprd12.prod.outlook.com (2603:10b6:8:98::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Sat, 19 Dec
 2026 12:08:10 +0000
Received: from LV5PR12MB9828.namprd12.prod.outlook.com
 ([fe80::f132:7e75:fd38:8685]) by LV5PR12MB9828.namprd12.prod.outlook.com
 ([fe80::f132:7e75:fd38:8685%5]) with mapi id 15.21.0709.015; Sat, 19 Dec 2026
 12:08:10 +0000
From: "Datta, Shubhrajyoti" <shubhrajyoti.datta@amd.com>
To: "Simek, Michal" <michal.simek@amd.com>, Thilo Zirnstein
	<thi.zirnstein@gmail.com>, "andi.shyti@kernel.org" <andi.shyti@kernel.org>
CC: "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-i2c@vger.kernel.org"
	<linux-i2c@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v5 1/2] i2c: i2c-xiic: fix clearing of bnb irq
Thread-Topic: [PATCH v5 1/2] i2c: i2c-xiic: fix clearing of bnb irq
Thread-Index: AQHdjUy1Jyc6Li7vzUClIreVbWDLdrdiiguAgAG+JrA=
Date: Sat, 19 Dec 2026 12:08:10 +0000
Message-ID:
 <LV5PR12MB982871B49F2F3C164DC7BD52815B2@LV5PR12MB9828.namprd12.prod.outlook.com>
References: <20261216110032.351321-1-thi.zirnstein@gmail.com>
 <20261216110032.351321-2-thi.zirnstein@gmail.com>
 <949fb2e7-9aea-456b-968c-41d31eb64e32@amd.com>
In-Reply-To: <949fb2e7-9aea-456b-968c-41d31eb64e32@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-19T12:06:36.0000000Z;MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD
 General
 v26;MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LV5PR12MB9828:EE_|DS7PR12MB6167:EE_
x-ms-office365-filtering-correlation-id: 3ee41224-d49b-45a6-a4dc-08df5dc8bfd1
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|18002099003|22082099003|38070700021|261102123227099003|10067099003|56012099006|261009220027099003|261028144727099003|261009223027099003|261009221727099003|261009223327099003|261021123027099003|261021121427099003|261026140227099003|261009221227099003|11063799006|4143699003|261022105027099003;
x-microsoft-antispam-message-info:
 WR2t8MNKOs0mYwJrG0+iX1jfvDkmxxBWWXkoQPMxtUh4gTDV37z7j0u7e6eFuN3wrixEC96KcuzWgV8m3viBnDcG0z+cDk6T+cszOXlhHhK08iZgLEW8KSrmS5pHAkXhTlfzLQAgUREi4Ka94IdEI5WcODbTtz09L9OTeYu3jLKte0LHOxwommVZHUD5z9NFKC8rRWkCo5Ax2gP+7+f3Bu2gV1ry9KJzWtMbH7nOFHtCt+Bkp4xI4LSFbmnfxHB4X52gC3/3c1cYrhb21fmQ0pSW7NnAwJwDIpqzAcW7hd5uFvXfw1y0WMdiCmuF1+umBa4WGaHPYHjsW0U+IdMbYHndIh2tLTJDErDaYOyaVOslj06POan8hOSy1nWa7rFfWVivgN4B34aUQTcBO2V0oWyC66dyu2fhqHvFnW57gy1VoDQCpxdrl+5g8gy6MwL0QYCvc0SQL3MqjN0t4c4IGNKy88XjFTfU5k7yONjnCLiUcWa/91PEEyowQG0/S/DgM5ekaluV7kBsLFmqfdhWY5jErpS245ewe0dR8/SJQJOYiL/gs7m3o/cnE4P+8YyJn2BoDPlxmuy5GDzAA2x9Y3FjSjW7OqXecCdKReQLCRuCF7BB6IsOhiqhPC9y8Cp7N6vLenOvSwEGBlbI5W4rbuFxfLE/xu5r1WtuHen2oOqMKJQshrXqltxQHwNxtAbekM2jgJkU+ao+vIUpAfEUybYf0Tuvq9X5RTSoEFk+Ifw=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV5PR12MB9828.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(18002099003)(22082099003)(38070700021)(261102123227099003)(10067099003)(56012099006)(261009220027099003)(261028144727099003)(261009223027099003)(261009221727099003)(261009223327099003)(261021123027099003)(261021121427099003)(261026140227099003)(261009221227099003)(11063799006)(4143699003)(261022105027099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?aTJiYTd1STF3eFZCMldaY1BUVUVBQk9JRXRqdDhnc0hVMXVxUENpczVHaytw?=
 =?utf-8?B?L2J0K0F4R1NGOVVuek9KQ1AzZTVEYzIxMzZLejhKbGZMcEh4Y0gxekFiMkZ0?=
 =?utf-8?B?MXZxL1NXZUdIa2lNa3RQYnlRNTQxY1ZqbnJvYk5XL0g4d3pNeTZNOFMyQTlE?=
 =?utf-8?B?S3FWeEU3N3RpYUw2a2JWZ0puUWtmZUd0V1A5NjdXTjVEd2d1ZWoxSS9sZGRI?=
 =?utf-8?B?VXRaN0EyVlBuZ1JabjRPeHFhdndWL3ZJUzBIYUlWcjZOaXIzdHg2ejJBUTB2?=
 =?utf-8?B?MEFzUDVyeGw3cWxDUXBVUlI0S2VseHVpTTlJazRwUC9JeURtMzFmcDhkNWJt?=
 =?utf-8?B?ZHpXZUxWMDBmMy93cDFFWVlCQ3ZRb1JiYXhnd0ZCZW5UalR2SjdITkxOR3NK?=
 =?utf-8?B?eTNjMmVVQ2IxZ0NHczdSZDdHL3dwQmNCd2RMaW1OWFdUcjBVQ0hVYU1IekhN?=
 =?utf-8?B?YURuSE9iZVJQYWh5VjRDVjhydUQ4ZEVvMElGQ2czeC9SaitzSFBxVGJCN0lB?=
 =?utf-8?B?NGNvcm1RcHJTZy9WOUNscFFRRXlvYVBnRGhGbFVWR3gyUmZOVHhUOS9TQlE4?=
 =?utf-8?B?aFNWZVVoSWNQMXBGZmlPWjNPdG0rQU9yTjZucmJxREsvc0MyeStGN0ljOU1H?=
 =?utf-8?B?dmMyOFB5WmVtZjBHOFZqUmdCNFJtTWZwdlZPZ3pyV2cxWHg2NHQ4NGRndUpy?=
 =?utf-8?B?U3ZFOXRTMjFEcXB2bXhPeWdYc1hoVUF5STRJOElxRFQrRGJxOE1xaS9DODcv?=
 =?utf-8?B?dkZnVm9EMTFCbDAwbzNGdjlPaGZGZElNNDhCMUFHTDFWWU5oNkREQWlhUE1Y?=
 =?utf-8?B?dDFHZzBLejZFU0xoRmFZSGREQVVrMjljN004a3F2ZG9yeisvaElTNm5WaVY5?=
 =?utf-8?B?cXhtbGVGUUZ6bEs0ZmhhKzFEd1pHc2thVExiSlg0VE42ODdkbVJkYUJ2bXQz?=
 =?utf-8?B?czVmYXVVZHBSUnZScXZESDJhM2xOMzRrb2dKWDJ4U0dyYWVCc0tmMlhMb2l4?=
 =?utf-8?B?SnNSd0QwTHIyd0hDY0grSmx1QzF5YklDZkE0b1JJb0FGdElGeXJzTFhCdVlo?=
 =?utf-8?B?cXU2dEM4TW1NQm5hcU1QR3lxL1JVMUh0UFhLQXRLL2VsNCtJVnBGTUpNZmRC?=
 =?utf-8?B?bWl0b0dpSnpqaWRjWWsydzR5RW5ackFhaUt3ajVyaEluRFBLeFp4VzdLYlhy?=
 =?utf-8?B?UnhweCs4SEZoZHZZRkw4VzZ5ZFI1bkNUcEVqdkFSb0t3c0I3TENHWlR6Q2w4?=
 =?utf-8?B?N2IxRkFwbEM0djI0d2UwRmxCRzFYZno4Ylk0R3RGNUxtODdCVzNsd0ZCcWdD?=
 =?utf-8?B?TlQ3RWd4S1Z0c1VaNUJIWEk2RU52K1NSdmhkRFJ0aFRDbitjRGVxQnhXaGMy?=
 =?utf-8?B?RjAzMWs0STF1YWJHdGtQRmsvalYrQzhiVFoyK2dYZkZTRnBtSm0xZDFhVkp0?=
 =?utf-8?B?a0RsZlBNTURWZHhQMFpIcitrYUJqSXdVTnZ3SzF2Rnltanl6WlhlVVRPenV5?=
 =?utf-8?B?MGNuODVDa3JGLzRHR2NQMm9YUjRCSUhXZ1FKWTdmMUlUaDZCb1FKOVY1c1hD?=
 =?utf-8?B?akpSY3pBcElndzBsaTFCcFB1QnNRbHlrbFdVZHREU1FNNERyWlQrUmhvR1VK?=
 =?utf-8?B?UWNaZng2TEhzYmNZbGR5YTZrWVlRdkdyYW90VWVza0xxK0czUmV6Zi9jckJB?=
 =?utf-8?B?QS9iMGZZa0lKc2hJNWdsQ1YrbE95VnQ4TDNJandrWW9EVStLVGVTSUc4b3Za?=
 =?utf-8?B?eGtraUFuUDMwdlNLNkRac3ZlY3JPY1ludVF2eTdzR3JzdUI2K3JlN0FGYmFB?=
 =?utf-8?B?ZzFTNldVMGs2blJQVTJ4aHMxUkhPeDN6NHJSRkw0OUJWcTZkR2JDcjJqZkFZ?=
 =?utf-8?B?a3VrdGl1UVRYRGMyZW9sbWRIWFFGcUp5R29hc2pYTjlpbkxVVUhCbW5zM3Zt?=
 =?utf-8?B?OEJ5NmFsNWVGUHk3bVJaVHFEckU2ZlpEaUEzYjBjckE1ZzU0cThKRXpmSlFH?=
 =?utf-8?B?cC9nY3ZpQmh5TlBUMEh4RUJYVXpFZmFLWURkNDYyZTZJNjVUQmoxSDhZUzJr?=
 =?utf-8?B?aEFGKy9IaXlPWlg3YXpyVzRpemR3WW5obW1CaW9EYkFDRm12Y3NBTTVORGFE?=
 =?utf-8?B?NzVKV0JrOVQzQUFjeWdyMXJodHMrSGhMbUMwN05MelpyUjg3Y2hRMzJDWnhI?=
 =?utf-8?B?S2RGTitQSTl4cm4vR0Q2VHdCcVIzYXlzZWtPVS9EY3IrRWZNMG1vR2NERUMz?=
 =?utf-8?B?L2NEWUZCUkRSb1RYUWE2RkhJU2dJME1OVHhtaFZpSzgvbytudXM1NEpFSTBk?=
 =?utf-8?Q?SiBkMcbtRK8jEATiXh?=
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
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV5PR12MB9828.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3ee41224-d49b-45a6-a4dc-08df5dc8bfd1
X-MS-Exchange-CrossTenant-originalarrivaltime: 19 Dec 2026 12:08:10.2445
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Hb90CppOo8TtBwvmvKpY5NcsnNeCq0f/ZQXmoGADCuIY5apTPcR0Qu+PKceZs45obKYDxFVFY7nafuVJ0zAi2A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6167

QU1EIEdlbmVyYWwNCg0KPiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBTaW1l
aywgTWljaGFsIDxtaWNoYWwuc2ltZWtAYW1kLmNvbT4NCj4gU2VudDogRnJpZGF5LCBEZWNlbWJl
ciAxOCwgMjAyNiAzOjAwIFBNDQo+IFRvOiBUaGlsbyBaaXJuc3RlaW4gPHRoaS56aXJuc3RlaW5A
Z21haWwuY29tPjsgYW5kaS5zaHl0aUBrZXJuZWwub3JnDQo+IENjOiBsaW51eC1hcm0ta2VybmVs
QGxpc3RzLmluZnJhZGVhZC5vcmc7IGxpbnV4LWkyY0B2Z2VyLmtlcm5lbC5vcmc7IGxpbnV4LQ0K
PiBrZXJuZWxAdmdlci5rZXJuZWwub3JnOyBEYXR0YSwgU2h1YmhyYWp5b3RpIDxzaHViaHJhanlv
dGkuZGF0dGFAYW1kLmNvbT4NCj4gU3ViamVjdDogUmU6IFtQQVRDSCB2NSAxLzJdIGkyYzogaTJj
LXhpaWM6IGZpeCBjbGVhcmluZyBvZiBibmIgaXJxDQo+DQo+DQo+DQo+IE9uIDEyLzE2LzI2IDEy
OjAwLCBUaGlsbyBaaXJuc3RlaW4gd3JvdGU6DQo+ID4gQWRkIGEgZnVuY3Rpb24gdG8gY2xlYXIg
dGhlIGJuYiBiaXQuIEl0IHdhaXRzIHVudGlsIGFsbCBwcmVjb25kaXRpb25zDQo+ID4gYXJlIG1l
dCBiZWZvcmUgY2xlYXJpbmcgdGhlIGJpdCwgb3IgdGltZXMgb3V0LiBUaGUgbWF4aW11bSB0aW1l
b3V0IGlzDQo+ID4gc2V0IHRvIHRoZSBtaW5pbXVtIEkyQyBzdGFydC1jb25kaXRpb24gaG9sZCB0
aW1lIGluIHN0YW5kYXJkIG1vZGUsDQo+ID4gd2hpY2ggaXMgdGhlIHVwcGVyIGJvdW5kIGZvciB3
aGVuIHRoZSBibmIgYml0IHNob3VsZCBiZWNvbWUgc2V0Lg0KPiA+DQo+ID4gUmV2aWV3ZWQtYnk6
IFNodWJocmFqeW90aSBEYXR0YSA8c2h1YmhyYWp5b3RpLmRhdHRhQGFtZC5jb20+DQo+ID4gU2ln
bmVkLW9mZi1ieTogVGhpbG8gWmlybnN0ZWluIDx0aGkuemlybnN0ZWluQGdtYWlsLmNvbT4NCj4g
PiAtLS0NCj4gPiAgIGRyaXZlcnMvaTJjL2J1c3Nlcy9pMmMteGlpYy5jIHwgNDAgKysrKysrKysr
KysrKysrKysrKysrKysrKysrKy0tLS0tLS0NCj4gPiAgIDEgZmlsZSBjaGFuZ2VkLCAzMiBpbnNl
cnRpb25zKCspLCA4IGRlbGV0aW9ucygtKQ0KPg0KPiBTaHViaHJhanlvdGk6IENhbiB5b3UgcGxl
YXNlIGNoZWNrIHRoaXMgcGF0Y2g/DQpJICBoYWQgcmV2aWV3ZWQgdGhpcyBwYXRjaC4gSSBhbSBm
aW5lIHdpdGggdGhlIHBhdGNoLg0KPg0KPiBUaGFua3MsDQo+IE1pY2hhbA0K
