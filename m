Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.163.59.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797773894;
	b=1sO7qEs1S+IXh3FxzX0foQ6NhxHvsKLeGSlxSYH/PREBTzfapjTWiEgSBNCapZu4/uM8
	 HMw6+XaoobB+taHJs3km+Ho0H5yblmtM2UYO7CnaQ/kPzlWKUm4Y1rOhj0btFghGJvuPm
	 UQcKxWqb7irmxzttFL+oAkCIsCXJX90Va4PKsG8xiGK4PwhAlROBxYhmED/gxiaH8c8uQ
	 5HO9pZ6/rkkxUnW9AJUqtGwpFWqCU9KAJKTXX/dyvsOmcfnHndSdPb6TmkunZwHJHHEE+
	 lGBwnwZqq+vf8dOCQwLL9AfZT77cxHg2n2cBFTplX/HGyi/XfdIhuLXUEdUfSwi7PvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773894;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Mailru-Src:X-7564579A:X-77F55803:X-7FA49CB5:X-C1DE0DAB:X-C8649E89:
	 X-D57D3AED:X-Mailru-Sender:X-Mras;
	bh=w84vBZrMr9D65XB+ZoGrAwYVnGUjnxFe4pGseGPt8LM=;
	b=lF0dcSkPjXNhVZWZo1LaHUurMMDChjix7dfMbsBPmYtI0LulAd4i3G9qA1tuwP5Du17W
	 KV5B+SEfKF/+hcqGv6A04pTQeFcdL2vpw9KX/BxwwlBGvzxSPciveGAl1wLkOG309zwjz
	 To+0CtWKbAM2szy0SlbudFeQtZGx3LYEFCpHywsBSrHT8zgHSy0CFfbB3OX9qiP8X4yeS
	 mYdCAxew/OjBcVbHbzRx47C8fPyiJCO4N29O1aLO58UkhT7Ix6P7hAbla/66UM0eLuhvs
	 GGdzEY6q2PK2nj41/wQnpGXJBCGJuy4WnY7JtdpQKNbkgc6g421Kqvnco8IonQWNAQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ru;
	spf=pass smtp.mailfrom=mail.ru;
	dkim=pass header.d=mail.ru header.i=@mail.ru header.a=rsa-sha256 header.s=mail4 header.b="Voh/vA7r";
	arc=none smtp.remote-ip=95.163.59.116
Received: from send277.i.mail.ru (send277.i.mail.ru [95.163.59.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A462F606A31A
	for <linux-i2c@vger.kernel.org>; Sun, 20 Dec 2026 13:38:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A462F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mail.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mail.ru header.i=@mail.ru header.a=rsa-sha256 header.s=mail4 header.b=Voh/vA7r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mail.ru;
	s=mail4; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:
	To:From:From:Sender:Reply-To:To:Cc:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive:
	X-Cloud-Ids:Disposition-Notification-To;
	bh=w84vBZrMr9D65XB+ZoGrAwYVnGUjnxFe4pGseGPt8LM=; t=1797773891; x=1797863891; 
	b=Voh/vA7rm132cjiiQA7NZe/HyERxxnQtJX5lhSBHIMdchKq5OzpQQdl/CyskNU9N8kpeh1TIa3Y
	DSJMevAXYkthi95RArDY2IWGxYTn55+8bWrBeKtVOocWCLUG7xBxkMcX72OCxpBJuKYjFjcnzNGq4
	hTQrBACqIZj8aUE5j2v7ApduDrvnzqSlebOtNF/HIXJtVwuigcOO+PuIlcrYuhjz/ZuAgWsGbKJR3
	TTQ6VSxFKeHtUeBq5ZDVwPZd/yZkUhE7f3xTjECq1YoLLRisRVWNT25l0CrX21tmBIKszQ93b+JBi
	DxKa1PyW77QkMqAi9NZvVGw+AnuiE91ijG9g==;
Received: by exim-smtp-65745dc9c-bx24t with esmtpa (envelope-from <misha.zavertkin@mail.ru>)
	id 1xfH6x-00000000FmR-0cDI; Sun, 20 Dec 2026 16:38:03 +0300
From: Michael Zavertkin <misha.zavertkin@mail.ru>
To: linux-i2c@vger.kernel.org
Cc: Chris Packham <chris.packham@alliedtelesis.co.nz>,
	Andi Shyti <andi.shyti@kernel.org>,
	Rustam Adilov <adilov@disroot.org>,
	Michael Zavertkin <misha.zavertkin@mail.ru>
Subject: [PATCH 0/3] i2c: rtl9300: fixes for RTL9607C
Date: Sun, 20 Dec 2026 20:34:57 +0700
Message-ID: <20261220133500.2803010-1-misha.zavertkin@mail.ru>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Authentication-Results: exim-smtp-65745dc9c-bx24t; auth=pass smtp.auth=misha.zavertkin@mail.ru smtp.mailfrom=misha.zavertkin@mail.ru
X-Mailru-Src: smtp
X-7564579A: 646B95376F6C166E
X-77F55803: 4F1203BC0FB41BD93DAE91CE2E8A0448D1EC31424608839A4B7950CDA697F8A4182A05F538085040C260F4C1D88D7ABF3DE06ABAFEAF67052328314F365FF51ED90A4AAFAC0F5C1190F08FC34D31E8A7
X-7FA49CB5: FF5795518A3D127A4AD6D5ED66289B5278DA827A17800CE7548C33FFD72831AFEA1F7E6F0F101C67BD4B6F7A4D31EC0BCC500DACC3FED6E28638F802B75D45FF8AA50765F7900637ECAF4C2CEE0D0B2F8638F802B75D45FF914D58D5BE9E6BC1A93B80C6DEB9DEE97C6FB206A91F05B2159615E9C0E997462E070BE324C7D3C44F012BC2B072CC33BB0A4F435E46E6718B35066C979671628AA50765F79006370BDB19F53EE528DD389733CBF5DBD5E9D5E8D9A59859A8B6E323A604FE95ED09A471835C12D1D977C4224003CC836476EB9C41850244470149FD398EE364050FB28585415E75ADA9B1CA5D0BF4193578B3661434B16C20ACC84D3B47A649675FE827F84554CEF5019E625A9149C048EE9ECD01F8117BC8BEE2021AF6380DFAD18AA50765F790063735872C767BF85DA227C277FBC8AE2E8BD19AF6E1CF24C7A775ECD9A6C639B01B4E70A05D1297E1BBCB5012B2E24CD356
X-C1DE0DAB: 0D63561A33F958A56EDB2A4CB522425F5002B1117B3ED696CCD038405921FE94A13BD6A4B0E00B96C21EFC0AA0C58C2ABFBD89AD4F5B216C1E618B5D5F965AFDA359038F01FFAF82B2D1C9E48B6DC60AE2A7E19323554B12787CBDA4B9FA07AC20D46E907A3CB9F14EAF44D9B582CE87C8A4C02DF684249C2E763F503762DF505830FD47C92F6C63
X-C8649E89: 1C3962B70DF3F0AD73CAD6646DEDE1918E10F71CB4DF9F9677DD89D51EBB774225B6776AC983F447FC0B9F89525902EE6F57B2FD27647F25E66C117BDB76D659E3FF12B38CD62E00873A73B81B6095311CEB6A7703D11054BB5BD72D2DD6CAD1128C9346B9B7448BB8341EE9D5BE9A0A8291BD143B461B97987432804B26E162360D5CA9D300A3589350E1BD188BD56E4C41F94D744909CE2D653CA06E969CEAC4926F5095E487D6D64CFEF34022E96A964550E41902C4E4
X-D57D3AED: 3ZO7eAau8CL7WIMRKs4sN3D3tLDjz0dLbV79QFUyzQ2Ujvy7cMT6pYYqY16iZVKkSc3dCLJ7zSJH7+u4VD18S7Vl4ZUrpaVfd2+vE6kuoey4m4VkSEu53w8ahmwBjZKM/YPHZyZHvz5uv+WouB9+ObcCpyrx6l7KImUglyhkEat/+ysWwi0gdhEs0JGjl6ggRWTy1haxBpVdbIX1nthFXOcIETfglQORZ0zpDET4ZrlAo0bq3TDyw5v+G6YiroYwrPq4q5Z3PxM=
X-Mailru-Sender: FD65D7C492470CAEFC004948BDCE4E7D370D408379F62987BC5A20191D90C84FCB1A1CE71218D5F5C26059F3965CC99BF767ED260C4F5E398B67290C0B8F2C0D0ACA136676B1AD1C82BADC8C81B40964835B6B713A4867D9C77752E0C033A69E3453F38A29522196
X-Mras: Ok

The RTL9607C SoC doesn't support block transactions (like
I2C_SMBUS_BLOCK_DATA). To fix that a few changes for the driver in
general was done.

AI was used only to split fixes in separate commits.

Assisted-by: pi:qwen3.8-flash
Signed-off-by: Michael Zavertkin <misha.zavertkin@mail.ru>
---
Michael Zavertkin (3):
  i2c: rtl9300: drop duplicated data length checks
  i2c: rtl9300: move algorithm and quirks into driver data
  i2c: rtl9300: drop block functions for RTL9607C

 drivers/i2c/busses/i2c-rtl9300.c | 37 ++++++++++++++++++++++++--------
 1 file changed, 28 insertions(+), 9 deletions(-)

-- 
2.55.0

