Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.163.59.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797773903;
	b=gfGLjv9rGP4yxMlLfARpZmVNqwgdl10HtNhVoOqhT6M4YstvsUblzTwSKTqX33SvzWio
	 n/tTupS8zNQqPimajebNNqij9t0MoCajEITprmMTIhv0xA4nWhMpGp/Hq+exiBJRkKZJF
	 AZh/o3iVpwnKZi9Fc/qqvx+gNt9HfT3Pavi7NWDpmQkFV3jMPo2wQwgMOtNXDohxwxs5s
	 VGLvM49KZ+Yof31swdnYs/gHQPqFS+L+hlYP0D9ewnX3JpoomG2quNbmuGysbOLwP3aCq
	 MlRUTTBkflCDjcRVp2ptwl4xYakqMwV5OUOSDqrjQOTxhIhFq6/84cGF8uOu1eIN8lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773903;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailru-Src:X-7564579A:X-77F55803:
	 X-7FA49CB5:X-C1DE0DAB:X-C8649E89:X-D57D3AED:X-Mailru-Sender:X-Mras;
	bh=PDnxQ76gReEyUD7VAbnZ8efukcX79Kx+HS9iZ1MD18o=;
	b=VYJIUM9DkcHspUCJxIoXiAZkdZiotsAfNeiNc//yq0TuJzIryvaF4OV85/8eECKr9R0u
	 R6l8OU7KTcDCyBNQI8hoNxnpvtMnheJn7eHYQMRDoCHk42w23PHFFkS2DalCi6xoer2/t
	 pvh9VJXVPDBdWZ/iY517OAUZqgGx/6UakryvmfFg1WzWsLjw7QlWQ6CnfhcHJuQB7VBpG
	 L3ObSmHaFLOYBKlsAsIRmtMoPhM3smv55J4GGrrYZM0WGLGU1+rCg6ouQsac8Eev+hXnV
	 ZT1uqlbGe1yC1qKnoZ7DUvZUA/wiuqgJbOBw61d0lcMdgZCt581dnB6iwPbDWhXgWZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ru;
	spf=pass smtp.mailfrom=mail.ru;
	dkim=pass header.d=mail.ru header.i=@mail.ru header.a=rsa-sha256 header.s=mail4 header.b="Mw/6KmgX";
	arc=none smtp.remote-ip=95.163.59.80
Received: from send241.i.mail.ru (send241.i.mail.ru [95.163.59.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0654D606A32F
	for <linux-i2c@vger.kernel.org>; Sun, 20 Dec 2026 13:38:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0654D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mail.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mail.ru header.i=@mail.ru header.a=rsa-sha256 header.s=mail4 header.b=Mw/6KmgX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mail.ru;
	s=mail4; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:From:Sender:Reply-To:To:Cc:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive:
	X-Cloud-Ids:Disposition-Notification-To;
	bh=PDnxQ76gReEyUD7VAbnZ8efukcX79Kx+HS9iZ1MD18o=; t=1797773902; x=1797863902; 
	b=Mw/6KmgX93BNjIUqVj8w1boDTxoetIbEgwNC0aVif6IzXCwzlu79uga95CEJzx8SoH2kQoiOOvN
	K00IlOtbvf5KCRcF0RC/73bZJmQek/v3z3nzhzOJtnLedFrJ3e9t/6wb/Jo9gJ62wLMiBxhywatgL
	fAeIcAC14jpOloIf/Gadi1sXESbK/utMoDlK+mPxz5NWt5vjRljQNA53MShsBMqV2jt2Ufvd7IsPn
	cLYGTU6beZ1ubNId/IpKxUXx4whgmjTyqgd/b8JnuaFpkjfLPpXfuOs8s543C1wpspS36dr8BRnz+
	VH/F3NpsL9dbUNQapeUOzTZ25YMkmSmamxKA==;
Received: by exim-smtp-65745dc9c-jrhh9 with esmtpa (envelope-from <misha.zavertkin@mail.ru>)
	id 1xfH77-00000000DpS-2eSe; Sun, 20 Dec 2026 16:38:14 +0300
From: Michael Zavertkin <misha.zavertkin@mail.ru>
To: linux-i2c@vger.kernel.org
Cc: Chris Packham <chris.packham@alliedtelesis.co.nz>,
	Andi Shyti <andi.shyti@kernel.org>,
	Rustam Adilov <adilov@disroot.org>,
	Michael Zavertkin <misha.zavertkin@mail.ru>
Subject: [PATCH 1/3] i2c: rtl9300: drop duplicated data length checks
Date: Sun, 20 Dec 2026 20:34:58 +0700
Message-ID: <20261220133500.2803010-2-misha.zavertkin@mail.ru>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261220133500.2803010-1-misha.zavertkin@mail.ru>
References: <20261220133500.2803010-1-misha.zavertkin@mail.ru>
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
Authentication-Results: exim-smtp-65745dc9c-jrhh9; auth=pass smtp.auth=misha.zavertkin@mail.ru smtp.mailfrom=misha.zavertkin@mail.ru
X-Mailru-Src: smtp
X-7564579A: 646B95376F6C166E
X-77F55803: 4F1203BC0FB41BD93DAE91CE2E8A0448114CE71B1BFFD73F33B7AD9931586D4E182A05F538085040647A26B38EE8AA923DE06ABAFEAF67054615B56C230996A2D90A4AAFAC0F5C111319EB51F02C4965
X-7FA49CB5: FF5795518A3D127A4AD6D5ED66289B5278DA827A17800CE7353CFE866E745C13EA1F7E6F0F101C67BD4B6F7A4D31EC0BCC500DACC3FED6E28638F802B75D45FF8AA50765F79006371D5B197C6EC5B4BE8638F802B75D45FF914D58D5BE9E6BC1A93B80C6DEB9DEE97C6FB206A91F05B2FEC2BC6369A8DD8F2E070BE324C7D3C45C340087AFAF2A67BB0A4F435E46E6718B35066C979671628AA50765F790063710E79982F6CB68F9389733CBF5DBD5E9D5E8D9A59859A8B605968FE12AFC105ACC7F00164DA146DA6F5DAA56C3B73B237318B6A418E8EAB8090A508E0FED6299176DF2183F8FC7C083875F1047090793CD04E86FAF290E2DB606B96278B59C421DD303D21008E29813377AFFFEAFD269A417C69337E82CC2E827F84554CEF50127C277FBC8AE2E8BA83251EDC214901ED5E8D9A59859A8B61AB8A55BDC546125089D37D7C0E48F6C5571747095F342E88FB05168BE4CE3AF
X-C1DE0DAB: 0D63561A33F958A5B2746449B2B939CE5002B1117B3ED696BC0822305FD4C86014DB8790748E3E77C21EFC0AA0C58C2ABFBD89AD4F5B216C1E618B5D5F965AFD35D2385A5E2B3AC3B2D1C9E48B6DC60AE2A7E19323554B122E763F503762DF500339CDA3418F5B8F4EAF44D9B582CE87C8A4C02DF684249C2E763F503762DF50F2237FE565727C05
X-C8649E89: 1C3962B70DF3F0AD73CAD6646DEDE191716CD42B3DD1D34C77DD89D51EBB774225B6776AC983F447FC0B9F89525902EE6F57B2FD27647F25E66C117BDB76D659256D22A849A751185ADA03840F36B8D38A5E081D5554ADCDF10E3C24E295D02A7EF1B75839B85512B8341EE9D5BE9A0AC6F0C81CC23F8C42C607CC3B348A42F5D68B3CE958140C8B9350E1BD188BD56E4C41F94D744909CE2D653CA06E969CEAC4926F5095E487D6D64CFEF34022E96A964550E41902C4E4
X-D57D3AED: 3ZO7eAau8CL7WIMRKs4sN3D3tLDjz0dLbV79QFUyzQ2Ujvy7cMT6pYYqY16iZVKkSc3dCLJ7zSJH7+u4VD18S7Vl4ZUrpaVfd2+vE6kuoey4m4VkSEu53w8ahmwBjZKM/YPHZyZHvz5uv+WouB9+ObcCpyrx6l7KImUglyhkEat/+ysWwi0gdhEs0JGjl6ggRWTy1haxBpVdbIX1nthFXOcIETfglQORZ0zpDET4Zrk3igikrdHlWPu/bNjm1u35tEW4g7DlDWI=
X-Mailru-Sender: FD65D7C492470CAEFC004948BDCE4E7DF8698FD48DF7BE86601A8E04A89F3FFC0E959D65B74F6000988682D61C07C25FF767ED260C4F5E398B67290C0B8F2C0D0ACA136676B1AD1C82BADC8C81B40964835B6B713A4867D9C77752E0C033A69E3453F38A29522196
X-Mras: Ok

rtl9300_i2c_read() and rtl9300_i2c_write() both reject transfers longer
than 16 bytes, but the callers cannot reach that limit: every transfer
goes through rtl9300_i2c_prepare_xfer(), and that already validates the
length against drv_data->max_data_len before any hardware is touched.

The checks are therefore dead code. Drop them and rely on the single
check in rtl9300_i2c_prepare_xfer().

Assisted-by: pi:qwen3.8-flash
Signed-off-by: Michael Zavertkin <misha.zavertkin@mail.ru>
---
 drivers/i2c/busses/i2c-rtl9300.c | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/drivers/i2c/busses/i2c-rtl9300.c b/drivers/i2c/busses/i2c-rtl9300.c
index 1130d241aeda..41b32b13437e 100644
--- a/drivers/i2c/busses/i2c-rtl9300.c
+++ b/drivers/i2c/busses/i2c-rtl9300.c
@@ -245,9 +245,6 @@ static int rtl9300_i2c_read(struct rtl9300_i2c *i2c, u8 *buf, u8 len)
 	u32 vals[4] = {};
 	int i, ret;
 
-	if (len > 16)
-		return -EIO;
-
 	ret = regmap_bulk_read(i2c->regmap, i2c->rd_reg, vals, ARRAY_SIZE(vals));
 	if (ret)
 		return ret;
@@ -265,9 +262,6 @@ static int rtl9300_i2c_write(struct rtl9300_i2c *i2c, u8 *buf, u8 len)
 	u32 vals[4] = {};
 	int i;
 
-	if (len > 16)
-		return -EIO;
-
 	for (i = 0; i < len; i++) {
 		unsigned int shift = (i % 4) * 8;
 		unsigned int reg = i / 4;
-- 
2.55.0

