Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.163.59.79
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798295256;
	b=FEyyRGOBqtOQlMJ6BrkYycYwRsj2VdEyqv0FWXzqoPgIAKkWPW2SatwYLjjtqHyv3uhi
	 /oELZ/CF0DfPfYa4rWyHQJ6RxF0tkBfqHngg6X2ZlC4NyEVbTQqwMpnteCLSCzDumhXeY
	 IUKNN2AwgZviYRofdt5kSbB1UuCiTmbEeSMAVDZEhyLXGP2kPqyMChuvF7ifQl59XmWrr
	 th2J0/aH4lOgQz+AqKa2eXt85vTNn06CuaMpNjTKe/5pCZGxcaMhrBfB3zGkuXznRtIYb
	 h+Z08y5HZEyN/vvlXCrCxHvnODAmyxd9ak3Qyqr6H9zA2Yn91zScTWTNoCpd81E6A0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798295256;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailru-Src:X-7564579A:X-77F55803:
	 X-7FA49CB5:X-C1DE0DAB:X-C8649E89:X-D57D3AED:X-Mailru-Sender:X-Mras;
	bh=xI0CYrRZHyk51leTfB9Cq2fC4Dw+rDDNq+C2gTvkCeU=;
	b=mTQlIEPztNNgnAceEgGEsvN+M7kV6n5/AI5ooWKvSQ+gLedIj4jHaCbmut5HlFRlEJsp
	 qKRKm8/E+kSwFV09dyjtGhP0TBg8GwxcL6jFz1DuvgVgFHYljrR0d7tvkRMV0DAsI6mL2
	 Z7g7ABdj9BtJ/hMb6CVQHYkshy08aI7kNFk1TUmLF2xbxmEKZNY6LDB4eq5HMKtL1c2RD
	 avM5RZRbea9K9nx4CbO2tcF3FMVTQMoKQyr/F2qIt8FG51rvkY0bwiNTyK93V8wbkmri6
	 kNkXgvMA6x5CcePcV4daP7RA6l1TzU8ivPjpPSLKWcdu5C1uOjaIA+bWQjk0gr+E3kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ru;
	spf=pass smtp.mailfrom=mail.ru;
	dkim=pass header.d=mail.ru header.i=@mail.ru header.a=rsa-sha256 header.s=mail4 header.b=KBbMDcFy;
	arc=none smtp.remote-ip=95.163.59.79
Received: from send240.i.mail.ru (send240.i.mail.ru [95.163.59.79])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA489606A32E
	for <linux-i2c@vger.kernel.org>; Sat, 26 Dec 2026 14:27:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA489606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mail.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mail.ru header.i=@mail.ru header.a=rsa-sha256 header.s=mail4 header.b=KBbMDcFy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mail.ru;
	s=mail4; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:From:Sender:Reply-To:To:Cc:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive:
	X-Cloud-Ids:Disposition-Notification-To;
	bh=xI0CYrRZHyk51leTfB9Cq2fC4Dw+rDDNq+C2gTvkCeU=; t=1798295255; x=1798385255; 
	b=KBbMDcFycrNOMj2a/Egkhy50BCNYhgTAGBlTVBiXSEwgkQP8+J8AkVxWijgHRrEL+yHe0HlpT+w
	U2amdCJrfA5jiUZGzi0Bu0I92c5w2XQCqVqEX73felu1lfqK8ghgIro8wFRSsGpW97BCR6dX0fiBy
	Efu6k7mfJdAVaEZTGQWW9o/wqdlQLFXk08wt1U/d1zAvN4HWrBmcxviXYCipHy+lyBrOXa/H4VQZu
	7NcI1DPMCl1g1+uHrfM+x0PcT3XLWDfAJD0wq0RzH0X0MR9AXwfT1g+3gYbq/R6biWSSr2VPrVZ1O
	E9Hd7nXkF1Lj1iVhqFfE3NAKjemHZr908NNA==;
Received: by exim-smtp-6876cbb55f-cbfgm with esmtpa (envelope-from <misha.zavertkin@mail.ru>)
	id 1xhSjz-00000000QH7-1orN; Sat, 26 Dec 2026 17:27:28 +0300
From: Michael Zavertkin <misha.zavertkin@mail.ru>
To: linux-i2c@vger.kernel.org
Cc: Chris Packham <chris.packham@alliedtelesis.co.nz>,
	Andi Shyti <andi.shyti@kernel.org>,
	Rustam Adilov <adilov@disroot.org>,
	Michael Zavertkin <misha.zavertkin@mail.ru>
Subject: [PATCH v2 2/4] i2c: rtl9300: set max_len for RTL9607C
Date: Sat, 26 Dec 2026 21:27:06 +0700
Message-ID: <20261226142708.231086-3-misha.zavertkin@mail.ru>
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
Authentication-Results: exim-smtp-6876cbb55f-cbfgm; auth=pass smtp.auth=misha.zavertkin@mail.ru smtp.mailfrom=misha.zavertkin@mail.ru
X-Mailru-Src: smtp
X-7564579A: 78E4E2B564C1792B
X-77F55803: 4F1203BC0FB41BD9770EFDC1F02A81D06FB32548B4B2B56E78213ED1B62B87F6182A05F5380850401010B9C72AD185F73DE06ABAFEAF6705FACFEA8815718317CABAE9467011B3E3AE7198D1B9DA4060
X-7FA49CB5: FF5795518A3D127A4AD6D5ED66289B5278DA827A17800CE782A779A89F7D69B2C2099A533E45F2D0395957E7521B51C2CFCAF695D4D8E9FCEA1F7E6F0F101C6778DA827A17800CE732F68F8AF5E5BA59EA1F7E6F0F101C67CDEEF6D7F21E0D1D9295C2E9FA3191EE1B59CA4C82EFA6580AE0FBDF015FBDCEC7E4FDACEF09268D4A72CC964387A5126F9789CCF6C18C3F8528715B7D10C86878DA827A17800CE79AE9BAF3542BD4619FA2833FD35BB23D27C277FBC8AE2E8BE4E369F5EA069656A471835C12D1D977C4224003CC836476EB9C41850244470149FD398EE364050F140C956E756FBB7AC5236E9430F51F07B3661434B16C20ACC84D3B47A649675FE827F84554CEF5019E625A9149C048EE9ECD01F8117BC8BEE2021AF6380DFAD18AA50765F790063735872C767BF85DA227C277FBC8AE2E8B4E4EA94BC0D253D575ECD9A6C639B01B4E70A05D1297E1BBCB5012B2E24CD356
X-C1DE0DAB: 0D63561A33F958A5581221E6954077C75002B1117B3ED696899DD8B0658674AB69995D676B7B4CBEC21EFC0AA0C58C2ABFBD89AD4F5B216C1E618B5D5F965AFD0BDD70ABAC747F53B2D1C9E48B6DC60AE2A7E19323554B122E763F503762DF50F1FA88E2425F94954EAF44D9B582CE87C8A4C02DF684249C2E763F503762DF50F2237FE565727C05
X-C8649E89: 1C3962B70DF3F0AD73CAD6646DEDE191716CD42B3DD1D34C77DD89D51EBB774225B6776AC983F447FC0B9F89525902EE6F57B2FD27647F25E66C117BDB76D65900C4E618D4D106BD40EC0D1CD784168831475F4B3FEFDE414978D76087A9B57C1F000414F0F589EDB8341EE9D5BE9A0AC75C3E9FDFC7AF788FA50C2BED36368DE338138B4615C3E19350E1BD188BD56E4C41F94D744909CE2D653CA06E969CEAC4926F5095E487D6D64CFEF34022E96A964550E41902C4E4
X-D57D3AED: 3ZO7eAau8CL7WIMRKs4sN3D3tLDjz0dLbV79QFUyzQ2Ujvy7cMT6pYYqY16iZVKkSc3dCLJ7zSJH7+u4VD18S7Vl4ZUrpaVfd2+vE6kuoey4m4VkSEu53w8ahmwBjZKM/YPHZyZHvz5uv+WouB9+ObcCpyrx6l7KImUglyhkEat/+ysWwi0gdhEs0JGjl6ggRWTy1haxBpVdbIX1nthFXOcIETfglQORZ0zpDET4Zrk3igikrdHlWAALEuWBQ+31AP+qXqN/L60=
X-Mailru-Sender: FD65D7C492470CAEBA87A280A6668669D9B20F09A66BBE2C04DE63E6493D46056FA60331BBEECBBF4413EE6D2896A997F767ED260C4F5E398B67290C0B8F2C0D0ACA136676B1AD1C82BADC8C81B40964835B6B713A4867D9C77752E0C033A69E3453F38A29522196
X-Mras: Ok

The maximum data length for RTL9607C is only four bytes.

Fixes: 40890b5fe72b ("i2c: rtl9300: add RTL9607C i2c controller support")
Signed-off-by: Michael Zavertkin <misha.zavertkin@mail.ru>
---
 drivers/i2c/busses/i2c-rtl9300.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-rtl9300.c b/drivers/i2c/busses/i2c-rtl9300.c
index 39b48e941ada..f5a9d7bfce11 100644
--- a/drivers/i2c/busses/i2c-rtl9300.c
+++ b/drivers/i2c/busses/i2c-rtl9300.c
@@ -456,6 +456,12 @@ static const struct i2c_adapter_quirks rtl9300_i2c_quirks = {
 	.max_write_len	= 16,
 };
 
+static const struct i2c_adapter_quirks rtl9607_i2c_quirks = {
+	.flags		= I2C_AQ_NO_CLK_STRETCH | I2C_AQ_NO_ZERO_LEN,
+	.max_read_len	= RTL9607_I2C_MAX_DATA_LEN,
+	.max_write_len	= RTL9607_I2C_MAX_DATA_LEN,
+};
+
 static int rtl9300_i2c_init(struct rtl9300_i2c *i2c)
 {
 	/* only use standard read format */
@@ -652,7 +658,7 @@ static const struct rtl9300_i2c_drv_data rtl9607_i2c_drv_data = {
 	.max_data_len = RTL9607_I2C_MAX_DATA_LEN,
 	.reg_addr_8bit_len = RTL9607_REG_ADDR_8BIT_LEN,
 	.algo = &rtl9300_i2c_algo,
-	.quirks = &rtl9300_i2c_quirks,
+	.quirks = &rtl9607_i2c_quirks,
 };
 
 static const struct of_device_id i2c_rtl9300_dt_ids[] = {
-- 
2.55.0

