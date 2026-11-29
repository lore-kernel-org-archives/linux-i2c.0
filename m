Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.36.163.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795987584;
	b=fbR/46Nn66cDUoi/Xzrn/mqR+aBv2o66UAc1H1OM5Chy3TKGjUyn5lpfO0eRCpr6EsbU
	 CLMcLMNoUG21Vn70gPbflPK4sAtX9vOF6lgmIZU67Mpp01NTIStzg+YTzGOVBhQlxe2hF
	 hSR+nAgVd8MgMDq4JyO5heBHG829NoQNXfCCKIS+VksMY5hx41p0MklDkT2uZmAuqNcvK
	 JK7TSdAdoQTYG7lv7G0MsaffK4/pCKIvAgO5GA88Dywf8ZdoS+T3Tlkvuj8ZP6ZEoi1r0
	 QxLYkSq2oRHOCAAod/Z5a8TfFYLMR72zroI2WR/e868cKa5VXLtYABNgsy/tIaSxdng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795987584;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:Received:From:
	 To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:References:
	 In-Reply-To:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:x-originating-ip:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-SEG-SpamProfiler-Analysis:
	 X-SEG-SpamProfiler-Score;
	bh=baKklUufMHiFbino410ckuriHk/ImFmtjnQsv4z5+bM=;
	b=QK5rKiPULHodtlWSqtkIWkW+d4m8YeRHqAf1PrU8wke57XimJMfF9POlzocUqrWgngZx
	 HxBt3U204UJmwdquqQ0XJUpR5gAyoeuOKh4XGjBW+htfECt9aHFIlLZmz4inzDcIMZEu9
	 7qyvpqwtWJ/zUGABlc6LLiN4ZEMP4X5PLrO23aziRoFL7ZPEqrg/O7sN4dwkvE5dOpKLq
	 YV/IIjryXZCkkx0ZBOC9bkDRO+TdVFr/hCWxSI842tMTvL4P929NP0zJplRKdSkfUwPKq
	 d+npV5zW7Q26+K7S95A6tlwqY608EfvJ+CleWmxU7KbeeEsCnJrX4qNQ65/e6Sh3gcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alliedtelesis.co.nz;
	spf=pass smtp.mailfrom=alliedtelesis.co.nz;
	dkim=pass header.d=alliedtelesis.co.nz header.i=@alliedtelesis.co.nz header.a=rsa-sha256 header.s=mail181024 header.b=EzEtDKmr;
	arc=none smtp.remote-ip=202.36.163.20
Received: from gate2.alliedtelesis.co.nz (gate2.alliedtelesis.co.nz [202.36.163.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BD81606A31C
	for <linux-i2c@vger.kernel.org>; Sun, 29 Nov 2026 21:26:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BD81606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=alliedtelesis.co.nz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alliedtelesis.co.nz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alliedtelesis.co.nz header.i=@alliedtelesis.co.nz header.a=rsa-sha256 header.s=mail181024 header.b=EzEtDKmr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alliedtelesis.co.nz;
	s=mail181024; t=1795987581;
	bh=baKklUufMHiFbino410ckuriHk/ImFmtjnQsv4z5+bM=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=EzEtDKmrGl5hFDwxx+1AN2qfgV/oFw5zjY0iQuGwFF4r2WleYqGIREBHJXB8SR9jg
	 /Mp819XCviFFhm/fAAe/AnZhSUW6YBDYIYlxavg1d9IwtK1aOta+ykcblD3cWzs3W9
	 bQIBsZhb0yW4VTIGTAkfgIQDzlV2lAzlQZl7cqWJzuyKP3vWBFuG9lZHbLrLnJJdl6
	 8gZZ2/Mab1de7T2XkrkI0iyEsUz903EFj3tWNWLcZ8fJ7hKuma7n4/G87l3STj0VAn
	 OKi4U+DKi+Y2JDVTt011g4TVtob7iCK6UUe3CpaaU0YWnK6nI1ENF+t5nFVmTncmZD
	 23+eWFCV3iSMA==
Received: from svr-chch-seg1.atlnz.lc (mmarshal3.atlnz.lc [10.32.18.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(Client did not present a certificate)
	by gate2.alliedtelesis.co.nz (Postfix) with ESMTPS id 125122C0593;
	Mon, 30 Nov 2026 10:26:21 +1300 (NZDT)
Received: from svr-chch-ex2.atlnz.lc (Not Verified[2001:df5:b000:bc8::76]) by svr-chch-seg1.atlnz.lc with Trustwave SEG (v8,2,6,11305)
	id <B6b0c987c0001>; Mon, 30 Nov 2026 10:26:20 +1300
Received: from svr-chch-ex2.atlnz.lc (2001:df5:b000:bc8::76) by
 svr-chch-ex2.atlnz.lc (2001:df5:b000:bc8::76) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 10:26:20 +1300
Received: from svr-chch-ex2.atlnz.lc ([fe80::a9eb:c9b7:8b52:9567]) by
 svr-chch-ex2.atlnz.lc ([fe80::a9eb:c9b7:8b52:9567%15]) with mapi id
 15.02.2562.057; Mon, 30 Nov 2026 10:26:20 +1300
From: Chris Packham <Chris.Packham@alliedtelesis.co.nz>
To: Stephen Howell <howels@allthatwemight.be>, "linux-i2c@vger.kernel.org"
	<linux-i2c@vger.kernel.org>
CC: "andi.shyti@kernel.org" <andi.shyti@kernel.org>
Subject: Re: [PATCH] i2c: rtl9300: set sda_num before registering adapters
Thread-Topic: [PATCH] i2c: rtl9300: set sda_num before registering adapters
Thread-Index: AQHdgD9vSnq2tU7U/kqYYs5wcvXsZ7dEth+A
Date: Sun, 29 Nov 2026 21:26:20 +0000
Message-ID: <a8fdf55c-7c58-4096-bddc-18baafcacc92@alliedtelesis.co.nz>
References: <CAFfD0u3qvKpSntMzhLqs-K9ppoUbFNkxG1gVUX8NBqYvpvpv8g@mail.gmail.com>
In-Reply-To: <CAFfD0u3qvKpSntMzhLqs-K9ppoUbFNkxG1gVUX8NBqYvpvpv8g@mail.gmail.com>
Accept-Language: en-NZ, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Content-Type: text/plain; charset="utf-8"
Content-ID: <CF340E66B8F1194CA7FA9943DA679906@alliedtelesis.co.nz>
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
X-SEG-SpamProfiler-Analysis: v=2.4 cv=Hs/VGFTS c=1 sm=1 tr=0 ts=6b0c987c a=Xf/6aR1Nyvzi7BryhOrcLQ==:117 a=xqWC_Br6kY4A:10 a=drD7vYo3kbIA:10 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=avUbIRl0I-MkJMr_vLMA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-SEG-SpamProfiler-Score: 0

SGkgU3RlcGhlbiwNCg0KT24gMzAvMTEvMjAyNiAwOToyMiwgU3RlcGhlbiBIb3dlbGwgd3JvdGU6
DQo+ICBGcm9tIDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAgTW9uIFNl
cCAxNyAwMDowMDowMCAyMDAxDQo+IEZyb206IFN0ZXBoZW4gSG93ZWxsIDxob3dlbHNAYWxsdGhh
dHdlbWlnaHQuYmU+DQo+IERhdGU6IFN1biwgMjkgTm92IDIwMjYgMjA6MDA6MDAgKzAwMDANCj4g
U3ViamVjdDogW1BBVENIXSBpMmM6IHJ0bDkzMDA6IHNldCBzZGFfbnVtIGJlZm9yZSByZWdpc3Rl
cmluZyBhZGFwdGVycw0KPg0KPiBydGw5MzAwX2kyY19wcm9iZSgpIHNldHMgaTJjLT5zZGFfbnVt
IHRvIDB4ZmYgYWZ0ZXINCj4gZGV2bV9pMmNfYWRkX2FkYXB0ZXIoKS4gUmVnaXN0ZXJpbmcgYW4g
YWRhcHRlciBwcm9iZXMgdGhlIGNsaWVudCBkcml2ZXJzDQo+IHRoYXQgYXJlIGFscmVhZHkgcmVn
aXN0ZXJlZCwgc28gdGhlaXIgZmlyc3QgdHJhbnNmZXJzIHJ1biBiZWZvcmUgdGhlDQo+IGFzc2ln
bm1lbnQuIHNkYV9udW0gaXMgc3RpbGwgMCBmcm9tIHRoZSB6ZXJvZWQgYWxsb2NhdGlvbiBhdCB0
aGF0IHBvaW50Lg0KPg0KPiBGb3IgYSBjbGllbnQgb24gU0RBIDAsIHJ0bDkzMDBfaTJjX2NvbmZp
Z19jaGFuKCkgc2Vlcw0KPiBpMmMtPnNkYV9udW0gPT0gY2hhbi0+c2RhX251bSBhbmQgcmV0dXJu
cyBiZWZvcmUgaXQgcHJvZ3JhbXMgdGhlIGNsb2NrLA0KPiB0aGUgU0RBIGFuZCBTQ0wgc2VsZWN0
aW9uIGFuZCB0aGUgU0RBIG91dHB1dCBzZWxlY3Rpb24uIFRoZSBjb250cm9sbGVyDQo+IHN0YXlz
IHVuY29uZmlndXJlZCBhbmQgdGhlIHRyYW5zZmVyIGZhaWxzIHdpdGggLUVJTy4NCj4NCj4gT2Jz
ZXJ2ZWQgb24gYW4gUlRMOTMxMSBib2FyZCB3aXRoIGEgYnVpbHQtaW4gcGNhOTUzeCBleHBhbmRl
ciBvbiBTREEgMC4NCj4gSXRzIGZpcnN0IHRyYW5zZmVyIGZhaWxlZCB3aXRoIC1FSU8sIGFuZCB0
aGUgZXhwYW5kZXIgc3RheWVkIHVuYm91bmQNCj4gdW50aWwgaXQgd2FzIGJvdW5kIGFnYWluIGZy
b20gdXNlcnNwYWNlLg0KPg0KPiBTZXQgc2RhX251bSB0byAweGZmIGF0IGFsbG9jYXRpb24gYW5k
IGRyb3AgdGhlIGxhdGVyIGFzc2lnbm1lbnQuIE5vDQo+IG90aGVyIGNvZGUgcmVsaWVzIG9uIHRo
ZSB2YWx1ZSBiZWZvcmUgdGhlIGFkYXB0ZXJzIGFyZSByZWdpc3RlcmVkLg0KPg0KPiBGaXhlczog
YzM2NmJlNzIwMjM1ICgiaTJjOiBBZGQgZHJpdmVyIGZvciB0aGUgUlRMOTMwMCBJMkMgY29udHJv
bGxlciIpDQo+IFNpZ25lZC1vZmYtYnk6IFN0ZXBoZW4gSG93ZWxsIDxob3dlbHNAYWxsdGhhdHdl
bWlnaHQuYmU+DQpSZXZpZXdlZC1ieTogQ2hyaXMgUGFja2hhbSA8Y2hyaXMucGFja2hhbUBhbGxp
ZWR0ZWxlc2lzLmNvLm56Pg0KPiAtLS0NCj4gICBkcml2ZXJzL2kyYy9idXNzZXMvaTJjLXJ0bDkz
MDAuYyB8IDcgKysrKysrLQ0KPiAgIDEgZmlsZSBjaGFuZ2VkLCA2IGluc2VydGlvbnMoKyksIDEg
ZGVsZXRpb24oLSkNCj4NCj4gLS0tIGEvZHJpdmVycy9pMmMvYnVzc2VzL2kyYy1ydGw5MzAwLmMN
Cj4gKysrIGIvZHJpdmVycy9pMmMvYnVzc2VzL2kyYy1ydGw5MzAwLmMNCj4gQEAgLTQ3OCw2ICs0
NzgsMTIgQEANCj4gICAgaWYgKCFpMmMpDQo+ICAgIHJldHVybiAtRU5PTUVNOw0KPg0KPiArIC8q
DQo+ICsgKiBObyBjaGFubmVsIGlzIGNvbmZpZ3VyZWQgeWV0LiBBZGFwdGVyIHJlZ2lzdHJhdGlv
biBwcm9iZXMgdGhlIGNsaWVudA0KPiArICogZHJpdmVycywgYW5kIHRoZWlyIGZpcnN0IHRyYW5z
ZmVycyBtdXN0IGNvbmZpZ3VyZSB0aGUgY29udHJvbGxlci4NCj4gKyAqLw0KPiArIGkyYy0+c2Rh
X251bSA9IDB4ZmY7DQo+ICsNCj4gICAgaTJjLT5yZWdtYXAgPSBzeXNjb25fbm9kZV90b19yZWdt
YXAoZGV2LT5wYXJlbnQtPm9mX25vZGUpOw0KPiAgICBpZiAoSVNfRVJSKGkyYy0+cmVnbWFwKSkN
Cj4gICAgcmV0dXJuIFBUUl9FUlIoaTJjLT5yZWdtYXApOw0KPiBAQCAtNTQ5LDcgKzU1NSw2IEBA
DQo+ICAgIGlmIChyZXQpDQo+ICAgIHJldHVybiByZXQ7DQo+ICAgIH0NCj4gLSBpMmMtPnNkYV9u
dW0gPSAweGZmOw0KPg0KPiAgICByZXQgPSBkcnZfZGF0YS0+bWlzY19pbml0KGkyYyk7DQo+ICAg
IGlmIChyZXQp
