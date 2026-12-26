Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.163.59.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798295256;
	b=TGDRF5iY+e4EH3PZE+p8FC6uzFIUSxVHlCRpYQna+o2jJJDfunjqAHueuHBe4tnjxeTN
	 raJZXXjHB60KK+o+JffHiExsi1JHclbsJ3HsZclXAj7MU3OG+Qs1HWpOOKdppXVZTYtee
	 HSaDIfpkbG1Q+QQpxo1O328bT83/rI2w6mpURIjRF5NRtB40Qgcb0YeUWEaSFzJG2avUd
	 eo5FIOwNKLNDlsYnqNSnD7/cLOXx0iAFYWEJiXuPY4vmCvTxaqcAo1smi7G1Zj3vFG7ex
	 lFFnDovhUljkvxhn1/JYochLlxsxMUxzsVDb4couc1QWo33LN60FeWmN2OtNaPuPTng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798295256;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailru-Src:X-7564579A:X-77F55803:
	 X-7FA49CB5:X-C1DE0DAB:X-C8649E89:X-D57D3AED:X-Mailru-Sender:X-Mras;
	bh=jQ8a44+FW3c6xhONZK5sOc7rRwJwviLZ9wjmaUBtKzE=;
	b=E8S2Hay2aThfDodZ/egpskA14kAAV2dOEeqZnj2jhnTj1Cd/Izgkja0FL3J573Ya4txV
	 3FxPPfd82MYsqQqbzslLmdi41vXvDSX1hTgL8AtesEBRHpz8nipkkp8HjL6ef47Dq7ebG
	 a70NJ2o2TdZ8h736KewM0PsbtG0f5hlwOb7FtoBlO9QnWoH/GF7MHXiX9MKDXSBeMJq2f
	 LduSeR+cGUe5dpAt6AAQ4lyHVa6sAMFpVRcCmEp6xw56cOnKQe/WBYMR6Pa69TZaRsDLK
	 DvF3Du9UmoJefVb8Xnz3GD442Qomx88pguQC/+KB16sDu6/+3bIlU8f3W39N4OqVWeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ru;
	spf=pass smtp.mailfrom=mail.ru;
	dkim=pass header.d=mail.ru header.i=@mail.ru header.a=rsa-sha256 header.s=mail4 header.b=Nj+gbqyv;
	arc=none smtp.remote-ip=95.163.59.36
Received: from send197.i.mail.ru (send197.i.mail.ru [95.163.59.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1485606A32A
	for <linux-i2c@vger.kernel.org>; Sat, 26 Dec 2026 14:27:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1485606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mail.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mail.ru header.i=@mail.ru header.a=rsa-sha256 header.s=mail4 header.b=Nj+gbqyv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mail.ru;
	s=mail4; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:From:Sender:Reply-To:To:Cc:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive:
	X-Cloud-Ids:Disposition-Notification-To;
	bh=jQ8a44+FW3c6xhONZK5sOc7rRwJwviLZ9wjmaUBtKzE=; t=1798295255; x=1798385255; 
	b=Nj+gbqyvlIRL8k/wCsAnfHJwi/05gM6WVMxp5sVHrqhXgJM2uKfMl4Aws2Z0alVMjOo9rCqQzzA
	lFEqWxAUPplTZVwjGxPI2t3ZwZukGrUs2kcj2RHGfqGSdpMJa0ORw6GAHl4WogZgmJqAzbQ4hrgI5
	ZdEYmQBSwYuWzH8306i5U6SMETPeV+9KhDxh3w/nXD2GXBJEmKGlv3kxeeZkCAyFhIGaWcLIBLv+W
	XHEdxzaeF08WTBd7AeZE2QEN8yU7Yr0Iv8o+LWczujwT6XVextBdw30fNumGYazHFcVZI4T1cTzY3
	H+GgRXkB0mNEImwJQ+SNwnhBAtdq1K5x239g==;
Received: by exim-smtp-canary-30-798dd88865-bt7kt with esmtpa (envelope-from <misha.zavertkin@mail.ru>)
	id 1xhSk9-00000000JkU-0Vru; Sat, 26 Dec 2026 17:27:33 +0300
From: Michael Zavertkin <misha.zavertkin@mail.ru>
To: linux-i2c@vger.kernel.org
Cc: Chris Packham <chris.packham@alliedtelesis.co.nz>,
	Andi Shyti <andi.shyti@kernel.org>,
	Rustam Adilov <adilov@disroot.org>,
	Michael Zavertkin <misha.zavertkin@mail.ru>
Subject: [PATCH v2 4/4] i2c: rtl9300: access only the data words that are used
Date: Sat, 26 Dec 2026 21:27:08 +0700
Message-ID: <20261226142708.231086-5-misha.zavertkin@mail.ru>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226142708.231086-1-misha.zavertkin@mail.ru>
References: <20261226142708.231086-1-misha.zavertkin@mail.ru>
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
Authentication-Results: exim-smtp-canary-30-798dd88865-bt7kt; auth=pass smtp.auth=misha.zavertkin@mail.ru smtp.mailfrom=misha.zavertkin@mail.ru
X-Mailru-Src: smtp
X-7564579A: 646B95376F6C166E
X-77F55803: 4F1203BC0FB41BD9770EFDC1F02A81D070F31E94EEB0AE61C1CC9122E404E8ED182A05F5380850409DFAD516681972ED3DE06ABAFEAF6705A1B6FF899803916CCABAE9467011B3E3AD54EEFDFAD90B03
X-7FA49CB5: FF5795518A3D127A4AD6D5ED66289B5278DA827A17800CE7353CFE866E745C13EA1F7E6F0F101C67BD4B6F7A4D31EC0BCC500DACC3FED6E28638F802B75D45FF8AA50765F7900637F88016AB904663428638F802B75D45FF914D58D5BE9E6BC1A93B80C6DEB9DEE97C6FB206A91F05B204C08F9FCF7ADDF02E070BE324C7D3C4EFE65BEACAB9B803BB0A4F435E46E6718B35066C979671628AA50765F79006370277CA7F994D7EF5389733CBF5DBD5E9D5E8D9A59859A8B655AC6754D1393D37A471835C12D1D977C4224003CC836476EB9C41850244470149FD398EE364050F140C956E756FBB7AC5236E9430F51F07B3661434B16C20ACC84D3B47A649675FE827F84554CEF5019E625A9149C048EE9ECD01F8117BC8BEE2021AF6380DFAD18AA50765F790063735872C767BF85DA227C277FBC8AE2E8B4E4EA94BC0D253D575ECD9A6C639B01B4E70A05D1297E1BBCB5012B2E24CD356
X-C1DE0DAB: 0D63561A33F958A50113ED66E8021EE95002B1117B3ED6967087621BB54886D0C81EEE05487B0209C21EFC0AA0C58C2ABFBD89AD4F5B216C1E618B5D5F965AFDC17F2030349B6B04B2D1C9E48B6DC60AE2A7E19323554B122E763F503762DF50FA333FB242F5A7694EAF44D9B582CE87C8A4C02DF684249C2E763F503762DF50F2237FE565727C05
X-C8649E89: 1C3962B70DF3F0AD73CAD6646DEDE191716CD42B3DD1D34C77DD89D51EBB774225B6776AC983F447FC0B9F89525902EE6F57B2FD27647F25E66C117BDB76D659C99B143072C0CCB2A2BFB0D425612396D7E110004AB4480DAF22A72BCFE72B9032A220F55117E20AB8341EE9D5BE9A0A3350289C43EBB6263066F01B13E12C01F90010593F18BD699350E1BD188BD56E4C41F94D744909CE2D653CA06E969CEAC4926F5095E487D6D64CFEF34022E96A964550E41902C4E4
X-D57D3AED: 3ZO7eAau8CL7WIMRKs4sN3D3tLDjz0dLbV79QFUyzQ2Ujvy7cMT6pYYqY16iZVKkSc3dCLJ7zSJH7+u4VD18S7Vl4ZUrpaVfd2+vE6kuoey4m4VkSEu53w8ahmwBjZKM/YPHZyZHvz5uv+WouB9+ObcCpyrx6l7KImUglyhkEat/+ysWwi0gdhEs0JGjl6ggRWTy1haxBpVdbIX1nthFXOcIETfglQORZ0zpDET4Zrk3igikrdHlWPUgKPayaTJW3KofJT2Itw4=
X-Mailru-Sender: FD65D7C492470CAEBA87A280A66686694C133AE0B32D3ADBD77739F4E260083E2F459E6CF0A08B29AE1460BF3658E003F767ED260C4F5E398B67290C0B8F2C0D0ACA136676B1AD1C82BADC8C81B40964835B6B713A4867D9C77752E0C033A69E3453F38A29522196
X-Mras: Ok

Driver wrote 16 bytes to the write data register regardless of actual
len. It cause issues for RTL9607C with a single 4-byte write register
- clobbered other (control) registers.

Solution is to not write more 4-byte words than needed.

Fixes: 40890b5fe72b ("i2c: rtl9300: add RTL9607C i2c controller support")
Signed-off-by: Michael Zavertkin <misha.zavertkin@mail.ru>
---
 drivers/i2c/busses/i2c-rtl9300.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/i2c/busses/i2c-rtl9300.c b/drivers/i2c/busses/i2c-rtl9300.c
index b5d47076aa9d..bddacb2ff55a 100644
--- a/drivers/i2c/busses/i2c-rtl9300.c
+++ b/drivers/i2c/busses/i2c-rtl9300.c
@@ -246,11 +246,14 @@ static int rtl9300_i2c_read(struct rtl9300_i2c *i2c, u8 *buf, u8 len)
 {
 	u32 vals[4] = {};
 	int i, ret;
+	u8 size;
 
 	if (WARN_ON_ONCE(len > sizeof(vals)))
 		return -EINVAL;
 
-	ret = regmap_bulk_read(i2c->regmap, i2c->rd_reg, vals, ARRAY_SIZE(vals));
+	size = DIV_ROUND_UP(len, 4);
+
+	ret = regmap_bulk_read(i2c->regmap, i2c->rd_reg, vals, size);
 	if (ret)
 		return ret;
 
@@ -265,6 +268,7 @@ static int rtl9300_i2c_read(struct rtl9300_i2c *i2c, u8 *buf, u8 len)
 static int rtl9300_i2c_write(struct rtl9300_i2c *i2c, u8 *buf, u8 len)
 {
 	u32 vals[4] = {};
+	u8 size;
 	int i;
 
 	if (WARN_ON_ONCE(len > sizeof(vals)))
@@ -277,7 +281,9 @@ static int rtl9300_i2c_write(struct rtl9300_i2c *i2c, u8 *buf, u8 len)
 		vals[reg] |= buf[i] << shift;
 	}
 
-	return regmap_bulk_write(i2c->regmap, i2c->wd_reg, vals, ARRAY_SIZE(vals));
+	size = DIV_ROUND_UP(len, 4);
+
+	return regmap_bulk_write(i2c->regmap, i2c->wd_reg, vals, size);
 }
 
 static int rtl9300_i2c_writel(struct rtl9300_i2c *i2c, u32 data)
-- 
2.55.0

