Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.163.59.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798295260;
	b=Kp+SOj9gZRcZo9BOw8ERNzraAIr2WSeyrfL4/hbTvp/NcSOSiZt3zdBgSH45dVs15qgO
	 3JDmHyYW2c+HgHsYwSFvC+ndH75VsjheuRazRmZA4RIWIEfHFP0lbSNUjaBNIid92/KfV
	 0SvXasRQB/+6NEV7CBPr+XWVeWeq7o6K91a/27m2tK5Co13lQT0Bt8mNi6OSnurwE7G1F
	 4DbawERlgpSJEEi9SDdZbn7PYMy0iYedBBDNi8AkVQCG4jStWStPNbxlP7A64B4ZSOXRB
	 V0EZ/n5w7OheLrhRXIS+PkI8ChPUqqfZXWdm7pHlm/oyymkeOBEi2pi0Myc+450mrqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798295260;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailru-Src:X-7564579A:X-77F55803:
	 X-7FA49CB5:X-C1DE0DAB:X-C8649E89:X-D57D3AED:X-Mailru-Sender:X-Mras;
	bh=V3q6CPfy1txgbPdKKhDPieLLYUTcmkaDp5pO47d1cIQ=;
	b=MR3R+roB/G55jje1ezJnn7j4YiTbUrYUP+ZjAUXuZIA1s3OzGn8rXhwLxWb2et6SEqKG
	 n8+H6167c2T391vSHNDC1u7fQyBa5LIQODf80YubXU/Q0GOHKWfenP9OtdVEDbnTtMFQs
	 jbh5OyHEXI4hFXF6MPy6SzfCRSq2O4WYOcA1BMi2iNVHtj6E+gP7Uv1fNNABHWpkPrNna
	 9OP5/roh6q9CR3Z3gat/RpsF3xZjudAAXKC4s5IXeyYrLNvzuIIuhJx+JCOWAoQAxSpN4
	 d87+9trrsEjuPBtkznrSGP6lCv318eFthfnWr2/XfkFllKrb+9BMGQFjn384kowMi7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ru;
	spf=pass smtp.mailfrom=mail.ru;
	dkim=pass header.d=mail.ru header.i=@mail.ru header.a=rsa-sha256 header.s=mail4 header.b=NlPKzg2E;
	arc=none smtp.remote-ip=95.163.59.11
Received: from send172.i.mail.ru (send172.i.mail.ru [95.163.59.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4714606A320
	for <linux-i2c@vger.kernel.org>; Sat, 26 Dec 2026 14:27:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4714606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mail.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mail.ru header.i=@mail.ru header.a=rsa-sha256 header.s=mail4 header.b=NlPKzg2E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mail.ru;
	s=mail4; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:From:Sender:Reply-To:To:Cc:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive:
	X-Cloud-Ids:Disposition-Notification-To;
	bh=V3q6CPfy1txgbPdKKhDPieLLYUTcmkaDp5pO47d1cIQ=; t=1798295259; x=1798385259; 
	b=NlPKzg2EUx3kEbgiXFWcgnb12mS31P+jj1hSf+oxnAeXoaaP3cP42bKSZ/bXUt0GX1jrPRiWtVx
	VC2hCzVgVc2tS1vGRqVbkHR3AakuatnGOf19hhpSjzAnMj+YIGdn1UDYurtIQyaO8EfoAj8m6lk3L
	DXV5VpNNHr3/6AqToaDZ88aPJPqHtoCvEpHJFxWhp8XIlZnDTJBBsAD0yBHVceEwD3NxXq+k4Aarn
	lcjxt1ajdzLvk6X8I2P4ACQyXA1VE3ZTrVprov1bTHgU6B1M9svP0jenoJ+bLHazqoAkd9AO+yWWF
	HAYOU+j6xdFLD3hbcFt8O38cdBUwVNDAffxQ==;
Received: by exim-smtp-canary-10-798dd88865-9hjs6 with esmtpa (envelope-from <misha.zavertkin@mail.ru>)
	id 1xhSk6-00000000W8u-0cPi; Sat, 26 Dec 2026 17:27:30 +0300
From: Michael Zavertkin <misha.zavertkin@mail.ru>
To: linux-i2c@vger.kernel.org
Cc: Chris Packham <chris.packham@alliedtelesis.co.nz>,
	Andi Shyti <andi.shyti@kernel.org>,
	Rustam Adilov <adilov@disroot.org>,
	Michael Zavertkin <misha.zavertkin@mail.ru>
Subject: [PATCH v2 3/4] i2c: rtl9300: WARN on possible buffer overruns
Date: Sat, 26 Dec 2026 21:27:07 +0700
Message-ID: <20261226142708.231086-4-misha.zavertkin@mail.ru>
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
Authentication-Results: exim-smtp-canary-10-798dd88865-9hjs6; auth=pass smtp.auth=misha.zavertkin@mail.ru smtp.mailfrom=misha.zavertkin@mail.ru
X-Mailru-Src: smtp
X-7564579A: 646B95376F6C166E
X-77F55803: 4F1203BC0FB41BD9770EFDC1F02A81D0587239DE26E968278BDA1F42C90CE33E182A05F5380850400EC0C83D1F20768F3DE06ABAFEAF6705E4E1C60213D8EE64CABAE9467011B3E3C72A02DE8EF075F6
X-7FA49CB5: FF5795518A3D127A4AD6D5ED66289B5278DA827A17800CE7353CFE866E745C13EA1F7E6F0F101C67BD4B6F7A4D31EC0BCC500DACC3FED6E28638F802B75D45FF8AA50765F7900637ECAF4C2CEE0D0B2F8638F802B75D45FF914D58D5BE9E6BC1A93B80C6DEB9DEE97C6FB206A91F05B225F9196387EA05F22E070BE324C7D3C4211F7E74EC2F8734BB0A4F435E46E6718B35066C979671628AA50765F790063740F48FBD240CC927389733CBF5DBD5E9D5E8D9A59859A8B6DA390B21A98FAFA6CC7F00164DA146DA6F5DAA56C3B73B237318B6A418E8EAB8090A508E0FED6299176DF2183F8FC7C0F02AC566CF1C0D97CD04E86FAF290E2DB606B96278B59C421DD303D21008E29813377AFFFEAFD269A417C69337E82CC2E827F84554CEF50127C277FBC8AE2E8BA83251EDC214901ED5E8D9A59859A8B67E7DE1D7AD2EB326089D37D7C0E48F6C5571747095F342E88FB05168BE4CE3AF
X-C1DE0DAB: 0D63561A33F958A5576995CF479D9AA95002B1117B3ED69685300B4F533A5305B2920F75BA9A967FC21EFC0AA0C58C2ABFBD89AD4F5B216C1E618B5D5F965AFD0BDB19F53EE528DDB2D1C9E48B6DC60AE2A7E19323554B122E763F503762DF50B68277517D7777284EAF44D9B582CE87C8A4C02DF684249C2E763F503762DF50CDF8CD44312C514A
X-C8649E89: 1C3962B70DF3F0AD73CAD6646DEDE191716CD42B3DD1D34C77DD89D51EBB774225B6776AC983F447FC0B9F89525902EE6F57B2FD27647F25E66C117BDB76D659FD57EE91C36D1C8F26D048842A2507EF86D473FC55CCC8C1CBB7FA49B21A6BB04A850DDBB88C2D4DB8341EE9D5BE9A0A3BB43D6D124D122E0B628E9ACC23F22DD784C911F75FBD519350E1BD188BD56E4C41F94D744909CE2D653CA06E969CEAC4926F5095E487D6D64CFEF34022E96A964550E41902C4E4
X-D57D3AED: 3ZO7eAau8CL7WIMRKs4sN3D3tLDjz0dLbV79QFUyzQ2Ujvy7cMT6pYYqY16iZVKkSc3dCLJ7zSJH7+u4VD18S7Vl4ZUrpaVfd2+vE6kuoey4m4VkSEu53w8ahmwBjZKM/YPHZyZHvz5uv+WouB9+ObcCpyrx6l7KImUglyhkEat/+ysWwi0gdhEs0JGjl6ggRWTy1haxBpVdbIX1nthFXOcIETfglQORZ0zpDET4Zrk3igikrdHlWPUgKPayaTJWsl0Q2O/NArY=
X-Mailru-Sender: FD65D7C492470CAEBA87A280A66686694C133AE0B32D3ADB5E07F309F87FFB14AEC1F0AE428B800D97B4359669AF64AEF767ED260C4F5E398B67290C0B8F2C0D0ACA136676B1AD1C82BADC8C81B40964835B6B713A4867D9C77752E0C033A69E3453F38A29522196
X-Mras: Ok

If an invalid length get past the check in rtl9300_i2c_prepare_xfer(),
there is definitely a bug in the driver that is worth a WARN().

Signed-off-by: Michael Zavertkin <misha.zavertkin@mail.ru>
---
 drivers/i2c/busses/i2c-rtl9300.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/i2c/busses/i2c-rtl9300.c b/drivers/i2c/busses/i2c-rtl9300.c
index f5a9d7bfce11..b5d47076aa9d 100644
--- a/drivers/i2c/busses/i2c-rtl9300.c
+++ b/drivers/i2c/busses/i2c-rtl9300.c
@@ -247,8 +247,8 @@ static int rtl9300_i2c_read(struct rtl9300_i2c *i2c, u8 *buf, u8 len)
 	u32 vals[4] = {};
 	int i, ret;
 
-	if (len > 16)
-		return -EIO;
+	if (WARN_ON_ONCE(len > sizeof(vals)))
+		return -EINVAL;
 
 	ret = regmap_bulk_read(i2c->regmap, i2c->rd_reg, vals, ARRAY_SIZE(vals));
 	if (ret)
@@ -267,8 +267,8 @@ static int rtl9300_i2c_write(struct rtl9300_i2c *i2c, u8 *buf, u8 len)
 	u32 vals[4] = {};
 	int i;
 
-	if (len > 16)
-		return -EIO;
+	if (WARN_ON_ONCE(len > sizeof(vals)))
+		return -EINVAL;
 
 	for (i = 0; i < len; i++) {
 		unsigned int shift = (i % 4) * 8;
-- 
2.55.0

