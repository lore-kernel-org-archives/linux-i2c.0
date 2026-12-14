Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797222442;
	b=M2k0ugWR5LkhFIF30AQGn7kKOjgX6s0vs6NJ6ihdBMq9+uJVNZemJh2t90u9D1FWmYbI
	 uFCCOp/GqEqQl1tThTxvRGcaDD5tYn2wenY4FkPEZ9XHooE2UyGfgKw29yezzUD8vYDtC
	 8nBfv+5jEGMU5vh1DUKGZ58Drc0HaoCgYaZXyZ7wj1IdSekd2yRnMYtmhhs8UlTRMMeMU
	 GjfIZQBVYd2XfT4DxM8FnZ5nGSLKT8Apggghog8eVCbh+L79EPAuKL9gdD9fIa6LzjEtL
	 Dpd17hrZ+v5a45JNtndA6WezISMQ+GqLB8G4CxZNLqSs+cQ/rJXSYxMEji0jIYyrhYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797222442;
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
	bh=Q45qvwQ5exG3lHG6xMFP9/okCGApEW3bs51o/qPQWnw=;
	b=mhRZA0jMTeYpr/tw1zEmb0vwrb6VmgW/crMUIB1Z+vB7LOfsFv9aP90DDcAHdJ5KAqif
	 qIQOJRkfEfF3pW/FIIRVJDvVihd4uokKz2SVNl82FQt8hwxANH2A5k7iZmUuKUK18OZ7O
	 qMP7+iJ26+jpNhRorcMTP9L1Blo7PKs7bWJyEii1OaYRd6mQbbkwOn1hHF4PluTY9z+i+
	 z/p4nZNOr3+pdkXJqZjkj1sCzz8L+CuRkGhiiuE9NP/k+li0o8oXMZLdSzr/4YttsYLQ8
	 CakrHo4PxNfGJDZamNdh2htoX/mQlayTF/myPzU/iVM6dTk81GBDIAkKFABf+I2SqnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jabil.com;
	spf=pass smtp.mailfrom=jabil.com;
	dkim=pass header.d=jabil.com header.i=@jabil.com header.a=rsa-sha256 header.s=selector1 header.b=ksW7zyLR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.5
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012005.outbound.protection.outlook.com [40.107.209.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC9F2606A31D;
	Mon, 14 Dec 2026 04:27:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC9F2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jabil.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jabil.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jabil.com header.i=@jabil.com header.a=rsa-sha256 header.s=selector1 header.b=ksW7zyLR
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dvWiYdtarx+3/eSYR0Db8di3QAvIGW60cFoffG0nhhp9cnApZUiewCsGCiNjRQBVlJFhBLhdXMz5dHFsBdUWdTGiI/zc+q2FilJU/wceJ2OoBiJYe8UbF2na6EdsLQ/JWMrk9BAzH3lvsw1KlLu57BCTRm3SAYLDiEuCRksVaEdJQ5E6EIfshoWWt58T5ika8KhAkNJbaNJKzE7l6NrK3uyVDAM7zlZV1b1TSqCzRqErvMOVgReD+2Ul4pw/DOC4awk4/PHp4MaH3FCicq1dAIryknCkwzZGSzM5C4kfoT3neG53G8CO6iCeaQ/LRtFQtjwPctsvKs6VxllMpsy81w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Q45qvwQ5exG3lHG6xMFP9/okCGApEW3bs51o/qPQWnw=;
 b=m9f/N/0JccJVU2cvotBw3wLNPDVzFkfG86bkoC2hkRhnvZKe3CuZ9pVq8JhlxES+INB7u1ZZHQ1t7Ceq9nwQ1mULPJ9p3hjI2VcQ4AmvfYQfHIYZ2iLb1gAExfRUNBOXJeahHivEwR0rKyUSM5iVxmjOqQhh9KOitnbelYVFlDjibgRnEffM8uuer0kLS8fo/RIkVsdYeJNIr79X0BO8/lSHBwmyjrNm0ggR+L1yvzV7wMuQursZ4NMklZGC+zgTy9UYseKbJyf8OcPiUko0QWZR6or7L46i0MJAjUiFat98wH0+Xoa8WNKLE7tKAzrqt42komYrjLqXo+Hl/RfzNA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=jabil.com; dmarc=pass action=none header.from=jabil.com;
 dkim=pass header.d=jabil.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jabil.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Q45qvwQ5exG3lHG6xMFP9/okCGApEW3bs51o/qPQWnw=;
 b=ksW7zyLRDOWeDxSrtlqex+F7isrbQQIfugSWJ2GtlXPSUhXtv/EQNkFmQCfDgIyzMYYa4b4hCcB6YXI8+R5dyexrR0eoQ8P1dIPtfqQkmO+5gN1mL5EC5tLGb1pz/EfpyCwT/Bm1BaIMkXjtYS2WcZ6pA3XnYQomPjFosjHI6AF0hKxAl5ChzYT6hw7FSZ38Nva49pNsQBVqrLiOimaCGWioyPqvuZtH9xC0m433wse1C3ztM8ArxclrGcHLsyBvT4Uxuu3VvCNOtGKkaSmVwcf4Swi1iAfJqaOhfHIMPCQhctgHbCYhUsou5XNhWCoKOm0opMGFNm9XZ/MutBissw==
Received: from DM8PR02MB8087.namprd02.prod.outlook.com (2603:10b6:8:1b::11) by
 LV0PR02MB11622.namprd02.prod.outlook.com (2603:10b6:408:396::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 04:27:19 +0000
Received: from DM8PR02MB8087.namprd02.prod.outlook.com
 ([fe80::6e40:b3cf:7280:6497]) by DM8PR02MB8087.namprd02.prod.outlook.com
 ([fe80::6e40:b3cf:7280:6497%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 04:27:19 +0000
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
Subject: Re: [PATCH net-next v5] mctp i2c: add sysfs control for mux child
 netdevs
Thread-Topic: [PATCH net-next v5] mctp i2c: add sysfs control for mux child
 netdevs
Thread-Index: AQHdiRiSyaKdsL1eEEOT29XMklFOx7db8xLw
Date: Mon, 14 Dec 2026 04:27:18 +0000
Message-ID:
 <DM8PR02MB8087DDEDF870766B266A08CB8E502@DM8PR02MB8087.namprd02.prod.outlook.com>
References: <20261208023659.2221949-1-kenny_hsieh@jabil.com>
 <179695664700.3148.9497385110733348777@kernel.org>
In-Reply-To: <179695664700.3148.9497385110733348777@kernel.org>
Accept-Language: en-US, zh-TW
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=jabil.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM8PR02MB8087:EE_|LV0PR02MB11622:EE_
x-ms-office365-filtering-correlation-id: 5ffed955-5170-47af-5a3d-08df599a8a52
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|376014|7416014|1800799024|56012099006|11063799006|4143699003|38070700021|18002099003|22082099003|261026140227099003|261026121527099003|261028144727099003|261022075727099003|261021123027099003|261022105027099003|10067099003;
x-microsoft-antispam-message-info:
 +Q1h3Lpv1Beo4LwJ3CSb/dwBTeanPMc/UjNdxGA1NdtwoXULgdemvp8dZ214FFzy+bcagEOcGSVz2iYe75ba26eAx6JScGXEiacgOefA3/6q8xSDjMsoY24+D7Nfn3NztyzqtdsR40KWhY62qMxNhCuvoiRkoXJRRTXCtc8IXSRCEPNMfrPFKLP4/CdvBn9emmUzCD2zIhjNjqocufjRyVeVreRieOa6ZWShFyiGs6iDOxdUzQlo9jDUbbXAJHCxvxRyNozxGE5A7TaD25J8b2LUkrpH1DziSX2ApgkG+Puq1ll3FCL0bkPIz6SP8BOren03qMd4MhQQ2zl5Zy94gpLyBOXok+4P4dHBXZSbbZoSU3w9E1FvKGJgTGwn/ZWunf+aZ+FSws1GJl9xk7AgFRurIWz2Nu2UdEx3Kf9bS7JIx0KmK1WktfdwiEWgO3H47OXntxoSGf3umoGOshAYj7RdaMiyPmy3m6HkizZdi7vMmWBaS8RHF5SA2oaYRWYyk9nN8JnKLsH1PEtgp8abhDJqVwIeF/2d9YKzU3cbNiimIVZRSmKekvEFRkRLELRCMIOqjIEFq8et61H9mJ8kUw1HYTHg/Bihx7WHEGWTJNsSVaBcVSlRcVthQRxMWa+WA8owzhaGghhW3+Phl+8aCbMNIlpm5NTdNIMIEAOEoonjMMcWSjrqYicidz0C8q2/Aq19qwKuCT5zBvX7HSwLow==
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-tw;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM8PR02MB8087.namprd02.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(7416014)(1800799024)(56012099006)(11063799006)(4143699003)(38070700021)(18002099003)(22082099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022075727099003)(261021123027099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?Sy91aWxlNDZUbEdnY0pObzJLc1k2OUg1aVpTOUIzTTljTDJJYnk5cVppRk9j?=
 =?utf-8?B?UWNHYngvOHp1MHRsdTBzS1Y0dDU1YXd6cXpQcnJOQzhvdUkzbnRwQ3Q4Yi9I?=
 =?utf-8?B?cG9sRnZvWmJoNkZUaUpOWHhIN3AzSzZtRXFqM0hzN1JuNllwbEVOMnU4SmNk?=
 =?utf-8?B?aWYyekw4S3k4bktHdmtGejU3VWpQZEhPMnNOWU1vWHZQUW5FK2lyY2gwVlRM?=
 =?utf-8?B?V2JuLzBYQitRUnVlbUxQeWdDNTY5UnNCQnpOY1NwamNyR0wycGZkWmtuaCtO?=
 =?utf-8?B?MFNpdlM5ZW1EZ3R3Sks4V09BY3VGd2VFUERBcm5YK1hkSHlWMWQrQzU5SDBJ?=
 =?utf-8?B?ZVFrUU4xVnZ4OUxZalZ5NWYwYTd5a3RDbC9hNkhZM3BPKzUxQ2U4RnpDQkhS?=
 =?utf-8?B?bnQzWmhlbGMyTTUwbUFvMXhmVnpjeVBqUDlGQUhNNGtMUGxha2NoSnFrMVVY?=
 =?utf-8?B?and6RjhacElkWHdEU1duNTBPMTErUmpNTXJWd3JPbDdmWElJdGRvdVcrTXFI?=
 =?utf-8?B?U0wvUFV2OGUzcG9PY0JuRks4Y3hPbVhQakVwNGtJendJOUxJK3ROaThTSElF?=
 =?utf-8?B?TzcrSFhtTXpqSGF6Y2xVVkRiMzljalhMTGpybzBBNkpBWXB3b2lSL2hqOXUw?=
 =?utf-8?B?bTZZRDRRdjBuUFkwQStPSjlCZ2Z1d0V5UGRiUzBxQTkrMUNvNkFOQm5jR3Jl?=
 =?utf-8?B?amNiSGQ4R2Jya2tGZ2lBUko0OVlWdVM3Tkk5bXM1UlBuNEszd2RYekhERDJt?=
 =?utf-8?B?dmNJWlp0VVMyNnBuZzZjaUVYMFd4eHA4Wk9kYVNuekVJeTRkQ1dnRUFmOU15?=
 =?utf-8?B?TDNBSjJ1N1pxTkNZS2NlUThZdHh5eGlCK0JNUHRVK29XY1g5MG9BbXp3QjI1?=
 =?utf-8?B?Qmd3bWgwM3NnZTRQR1Z5SzRERHlHUXM5ZDZDUEdKS0VoVUkvV2F3NXJ6b0Mw?=
 =?utf-8?B?dG41c1RFa251ZU1zaUtVSG8wcVdZZWVHMXNONlcwdnZ5V3NQNVBVUUMzeWFJ?=
 =?utf-8?B?clE2UlJ6WUN1ZVlvVVlDK0F5NEFlTDBKc0htLy93MXBROTl3L2MvUmpXWThz?=
 =?utf-8?B?ZmZPSkJHZVlSNjZnM1BNdUcxMEVpSW5kQkE3ZmRzcVNYWWZVcEhSYW1RRGlS?=
 =?utf-8?B?UGZmUE1TUktGQzZwZGoyWUc1WEtDVSt1bjhmMDRxUGFtdXAvQkpqVnRFYm5y?=
 =?utf-8?B?cExJajgwZkRvbkcxOUNHK0hFbXJ3ZTdrdzE2RFB5cXcwYW5vTitXSXBUMDZo?=
 =?utf-8?B?RzI3RjZrdjk0eGxwckJFS0trNldEcjBraHBRSW9LY202S05maXQ4dE8yRVFZ?=
 =?utf-8?B?eU93ZHlDNlg4K203S2tEcXR5c1FaR2cvNWZjRXB1T24zZm81ODJlOHRmb3Uy?=
 =?utf-8?B?cDZ3UUUvbWQwd3cvdEg0SGNpSU54ZHhhbzlzM0dPL1RVUkpRVDI1b2ZFUFBN?=
 =?utf-8?B?WWMvV250NGFsays5Y240ZU1pQXlPeVFXWUNDeVpJS2x3akE5NVlKTGY1WVNn?=
 =?utf-8?B?NnVLMVdUa2w1MUIrQXF5Y1VqbXpQUitINnpkOE9Cb0V0bzFXSnFMb25iYTQ1?=
 =?utf-8?B?cVEvWVlObmszalNmcWt3bFpnYTNKR040dWtYeGJiT0VnY0F3WnVNNDlQQU1p?=
 =?utf-8?B?RXUxQlJZNmtKdkd0czdVTVMzWk83Um5iV3E3NCtKR2hwUVVqSEVjYnFNM2hE?=
 =?utf-8?B?cTl6bEJDcXk0NHhZWi9JSWNTclo0aHhVV0pqUjBtVVRjSnJJUkhKdUc5UVM0?=
 =?utf-8?B?aUJ0Y2h1c2lnWXlac2ZrUDM0UzZqd3F6OG5ma29JUHcrTTMzSk9nZFpDK08x?=
 =?utf-8?B?TEJ5WkVUaUZsN1J5ZDB1aE1GckZzTWlCRE5jaTBPY0NkVEdjRDY2aFVjUjFB?=
 =?utf-8?B?L2VTL1lCSTNYTXplMWZjbHN2aEZ0Q0graHdhVmwzcWt5TlNNWFNQcWoySXM1?=
 =?utf-8?B?Z1dZWUpDZ3lMVjM3SXEvM0xIek4zaUF1eWJFWlZuY3JVYXNQMW5ER2IxZkZm?=
 =?utf-8?B?b1p4bjVVN3RGZ0ZlS0d0VVpCVkE1OGQrdG9VcUY2dTMrK2JJZUxPQkI2bS92?=
 =?utf-8?B?Rkt6T1ByVUtoUVFqZUwyMnYzMHBBMUxTL09FUlNURVlaT1BrZ3Q5MTcyUXlW?=
 =?utf-8?B?V1RBZXFJbmJ0VXlZNXBGQkxnVXZpd2krWWVheDZ1OHM5MzAyS3gvWTlIM05L?=
 =?utf-8?B?eGhmMVNBczZPWlh6dy8zTm5tRDRYRnlGeVBmbGxJeDhJZjVzSmFHZkFpV05S?=
 =?utf-8?B?UTJPUjZkQ2g0Qzc5VjNZaVl6bGJuNjZ2V2l4VUVYVE5EUjdLem1TN0p0U3Av?=
 =?utf-8?B?Vks0KzE2RWFPakdtbVEzbS9PZURFTU04OXUzbE50a2lmdTZDTGlIZz09?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 5ffed955-5170-47af-5a3d-08df599a8a52
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 04:27:18.9061
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: bc876b21-f134-4c12-a265-8ed26b7f0f3b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: xNBuKSBq4FANc8sGnghFLaYRa9Jx2t33GSrjTcT+B/thTKF/seZcc7nzeZRPYZ2FQWBl2D0HVrVv7dGzxzuqWw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR02MB11622

PiAtIFtNZWRpdW1dIEEgbmV0ZGV2IGFkZGVkIHRocm91Z2ggdGhlIG5ldyBzeXNmcyBhdHRyaWJ1
dGUgY2FuIGJlIGxlZnQNCj4gICBiZWhpbmQgd2hlbiBpdHMgYWRhcHRlciBpcyBkZWxldGVkLg0K
DQpSaWdodC4gdjYgY2hlY2tzIGV2ZXJ5IGNvbnRyb2xsZXIgb24gdGhlIHJvb3QgaW4gbm90aWZ5
X2RlbCgpIGluc3RlYWQNCm9mIHN0b3BwaW5nIGF0IHRoZSBmaXJzdCBvbmUuDQoNCj4gLSBbTWVk
aXVtXSBtY3RwIGkyYzogbWN0cF9pMmNfbW9kX2V4aXQoKSB1bnJlZ2lzdGVycyBub3RpZmllciBi
ZWZvcmUNCj4gICBpMmNfZGVsX2RyaXZlcigpDQoNClJpZ2h0LiB2NiByZWdpc3RlcnMgdGhlIG5v
dGlmaWVyIGJlZm9yZSB0aGUgZHJpdmVyIGFuZCB1bnJlZ2lzdGVycyBpdA0KYWZ0ZXIsIHNvIGl0
IGlzIHRoZXJlIGZvciBhcyBsb25nIGFzIHRoZSBhdHRyaWJ1dGVzIGV4aXN0Lg0KDQo+IC0gW01l
ZGl1bV0gbWN0cCBpMmM6IGFkZF9tY3RwX2NvbnRyb2xsZXIgcmFjZXMgZmFpbGluZyBkZXZpY2Vf
YWRkKCkgb2YNCj4gICBhZGFwdGVyDQoNClNhbWUgYXMgb24gdjQ6IHRoaXMgcHJlZGF0ZXMgdGhl
IHBhdGNoLCBzaW5jZSB0aGUgcHJvYmUgd2FsayBoYXMgdGhlDQpzYW1lIHdpbmRvdy4gT25seSBh
Y2NlcHRpbmcgYWRhcHRlcnMgdGhlIG5vdGlmaWVyIGhhcyBzZWVuIHdvdWxkIGJyaW5nDQpiYWNr
IHRoZSB0cmFja2luZyBsaXN0IHRoYXQgdjMgZHJvcHBlZC4gVGhlIHByb3BlciBmaXggYmVsb25n
cyBpbiB0aGUNCmRyaXZlciBjb3JlLCBzbyBJJ2QgcmF0aGVyIG5vdCBmaXggaXQgaW4gdGhpcyBw
YXRjaC4NCg0KPiAtIFtMb3ddIFRoZSBjb21taXQgbWVzc2FnZSBzYXlzIHR3byBvZiBpdHMgY2hh
bmdlcyBjbG9zZSByYWNlcyBiZXR3ZWVuDQo+ICAgdGhlIHByb2JlIHdhbGsgYW5kIHRoZSBidXMg
bm90aWZpZXIgdGhhdCBhbHJlYWR5IGV4aXN0DQoNCkFuc3dlcmVkIG9uIHY0LiBUaGV5IHN0YXkg
aW4gdGhpcyBwYXRjaC4NCg0KPiAtIFtMb3ddIFRoaXMgcHJvYmxlbSB3YXNuJ3QgaW50cm9kdWNl
ZCBieSB0aGlzIHBhdGNoLCBidXQgdGhlIC1FSU5WQUwNCj4gICBtZXNzYWdlIGluIG1jdHBfaTJj
X2FkZF9uZXRkZXYoKSBwYXNzZXMgdGhlIHdyb25nIGFyZ3VtZW50cy4NCg0KUmlnaHQuIEV2ZXJ5
IGNhbGxlciBjaGVja3MgdGhlIHJvb3QgZmlyc3QsIHNvIHRoZSBtZXNzYWdlIGNhbid0IGJlDQpy
ZWFjaGVkLiBJJ2xsIGxlYXZlIGl0IG91dCBvZiB0aGlzIHBhdGNoLg0KDQpwdy1ib3Q6IGNyDQo=
