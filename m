Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.163.59.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798295251;
	b=fBmGMNLR2p8Kp1JKzMRClKnn84vjMUv01jAeb7PivkBFeMuM/Hqj0r9Ueq1SQTjeDCDK
	 WkXi06GVxFqIaiZ4ebIcp8ZpyjL19BiD0UrA5JbhMjtD+Ih58kdUw0xVAInkZGjYyVplT
	 tRZVz4JesdXrX5IvM8Y9C+NwArVr7ZdVz0N5pug8ji4Iv8XS8i97eAZ/X+MEgubiafls5
	 CERPB4/OXI5ltvy73QF2owU1lShonagHyUGi/8f/BkQ4xh7zLRqz2UvRsPRldrWetkmpv
	 BcNBGl5Vo38aeebtIov1f2sDcE6cQ894oFBZ+OyTZ/xqkxSSURqxmDo2ixuLQJzqvTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798295251;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailru-Src:X-7564579A:X-77F55803:
	 X-7FA49CB5:X-C1DE0DAB:X-C8649E89:X-D57D3AED:X-Mailru-Sender:X-Mras;
	bh=RexCXey/Orcv4B7QPWwdreW+ck9m6d3uIFooaVbXuvI=;
	b=1bDM0RNx3N1P4B/9ErUkeQUFofs0ovJEFllINwO/ssaz1zHFDaXw3YNu8RdAwqk+4u64
	 n+75LaoErHod24hcj221oms+gIFez8hq5PUGdd2Pl0XqM9xGMWhYigWZ6/PhiQdDTqwl2
	 LXkTEZ9yAJ0H1fAhGsLrWnhLACP/TzIOR90SkiR83aqThZT49RSB8yzUz9mya1g8RsYF2
	 GZAgxbL1R0cZeRxngPK4gCnfJaJ+naW+wsROzG7c5q8Hj723WEUGHcpu9iRMAZKV87/hL
	 sV9Oq3EJwA7dWh8XaPv7RoFb0XR16AsKiVbjz7mVc+7wp/1Ofpj/Wa99S6BzIfkqdMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ru;
	spf=pass smtp.mailfrom=mail.ru;
	dkim=pass header.d=mail.ru header.i=@mail.ru header.a=rsa-sha256 header.s=mail4 header.b=WbGas6oR;
	arc=none smtp.remote-ip=95.163.59.115
Received: from send276.i.mail.ru (send276.i.mail.ru [95.163.59.115])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D7A9606A31F
	for <linux-i2c@vger.kernel.org>; Sat, 26 Dec 2026 14:27:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D7A9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mail.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mail.ru header.i=@mail.ru header.a=rsa-sha256 header.s=mail4 header.b=WbGas6oR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mail.ru;
	s=mail4; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:From:Sender:Reply-To:To:Cc:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive:
	X-Cloud-Ids:Disposition-Notification-To;
	bh=RexCXey/Orcv4B7QPWwdreW+ck9m6d3uIFooaVbXuvI=; t=1798295250; x=1798385250; 
	b=WbGas6oRnb2mv5Zd8jPWPfl5sEJTI1J+rl8BaXBKpnSjw/3aw9iwJ40hlklTSJ4H6m/gwxBvgkv
	XLV8afY425H+JL73HpAJVC9qXY+MOhWXO8ZwbDoo/tCk8PC0OZF6UzX01ftKMO4v4nGuepX/KNzxa
	RV+4zkiiBmesYvg48FofxheJ6JsG3owChH9BkMssc7JM7ZXatfB5PN5sYrqXKy1JySnF9Vgif7UbR
	n0JmkBJjaTmNWWLpaYXsntAwNk1hSAdzvFjdx5IWFbtjm7BqA3tzZ0NlhtUj+Q4y/VYzNsEv66FWR
	j7v62NVWlxHeI5apD0cW7Wl5cN0ke1mFOTKA==;
Received: by exim-smtp-canary-30-798dd88865-t6nqb with esmtpa (envelope-from <misha.zavertkin@mail.ru>)
	id 1xhSjw-00000000Dvu-3dcF; Sat, 26 Dec 2026 17:27:21 +0300
From: Michael Zavertkin <misha.zavertkin@mail.ru>
To: linux-i2c@vger.kernel.org
Cc: Chris Packham <chris.packham@alliedtelesis.co.nz>,
	Andi Shyti <andi.shyti@kernel.org>,
	Rustam Adilov <adilov@disroot.org>,
	Michael Zavertkin <misha.zavertkin@mail.ru>
Subject: [PATCH v2 1/4] i2c: rtl9300: move algorithm and quirks into driver data
Date: Sat, 26 Dec 2026 21:27:05 +0700
Message-ID: <20261226142708.231086-2-misha.zavertkin@mail.ru>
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
Authentication-Results: exim-smtp-canary-30-798dd88865-t6nqb; auth=pass smtp.auth=misha.zavertkin@mail.ru smtp.mailfrom=misha.zavertkin@mail.ru
X-Mailru-Src: smtp
X-7564579A: 646B95376F6C166E
X-77F55803: 4F1203BC0FB41BD92ABC6846BC853C19C248EFAA61F4F3401E651C1A8EF9BE25182A05F5380850404C228DA9ACA6FE27408185F51B4520F43DE06ABAFEAF6705D3845A99AB72DC76CABAE9467011B3E371713673A8881951
X-7FA49CB5: FF5795518A3D127A4AD6D5ED66289B5278DA827A17800CE7FDE19FEC90BA7BD7C2099A533E45F2D0395957E7521B51C2CFCAF695D4D8E9FCEA1F7E6F0F101C6759CC434672EE6371C2A783ECEC0211ADC4224003CC836476D5A39DEEDB180909611E41BBFE2FEB2BA577E7ED752E39825B8A2F2F48E194098B0FD0C4D0BF75BD32FC403D9AF22C4A0C819B32DFABC24A725E5C173C3A84C3CA5A41EBD8A3A0199FA2833FD35BB23D27C277FBC8AE2E8BF80095D1E77F4578A471835C12D1D977C4224003CC836476EB9C41850244470149FD398EE364050FB28585415E75ADA9E0F2381F647739FAB3661434B16C20ACC84D3B47A649675FE827F84554CEF5019E625A9149C048EE9ECD01F8117BC8BEE2021AF6380DFAD18AA50765F790063735872C767BF85DA227C277FBC8AE2E8BAEFF4136F5E2B48575ECD9A6C639B01B4E70A05D1297E1BBCB5012B2E24CD356
X-C1DE0DAB: 0D63561A33F958A520DEBCB32D5186EA5002B1117B3ED6969F77CFC7351353B1ED71F038FC046993C21EFC0AA0C58C2ABFBD89AD4F5B216C1E618B5D5F965AFDA359038F01FFAF826A186E92D2455F1313753DE987AAD7D72AE163D1C3AA1A87CD20C8763AF48E62C79554A2A7244132F0C003246764559E58C12E6D310A6D530E007FA4003F52FEA71A35648BE338CE9510FB958DCE06DB58C12E6D310A6D53A16EC4B4EECACEB3
X-C8649E89: 1C3962B70DF3F0AD73CAD6646DEDE191716CD42B3DD1D34C77DD89D51EBB774225B6776AC983F447FC0B9F89525902EE6F57B2FD27647F25E66C117BDB76D659902A3C6B657A55113D7F35C9241A4BC594BADC35F36156710468C3B2DF7042D28626D5BB540FC7C2B8341EE9D5BE9A0AE7AC4DB599D56E973D86FD74ED322CF71B8B261C04BD08B99350E1BD188BD56E4C41F94D744909CE2D653CA06E969CEAC4926F5095E487D6D64CFEF34022E96A964550E41902C4E4
X-D57D3AED: 3ZO7eAau8CL7WIMRKs4sN3D3tLDjz0dLbV79QFUyzQ2Ujvy7cMT6pYYqY16iZVKkSc3dCLJ7zSJH7+u4VD18S7Vl4ZUrpaVfd2+vE6kuoey4m4VkSEu53w8ahmwBjZKM/YPHZyZHvz5uv+WouB9+ObcCpyrx6l7KImUglyhkEat/+ysWwi0gdhEs0JGjl6ggRWTy1haxBpVdbIX1nthFXOcIETfglQORZ0zpDET4Zrk3igikrdHlWAALEuWBQ+31e+eya20PhEY=
X-Mailru-Sender: FD65D7C492470CAEBA87A280A6668669D9B20F09A66BBE2CDF237C39DF130474179B655815D83CFCDC7135B8076048FDF767ED260C4F5E398B67290C0B8F2C0D0ACA136676B1AD1C82BADC8C81B40964835B6B713A4867D9C77752E0C033A69E3453F38A29522196
X-Mras: Ok

Prepare per-chip i2c_algorithm and i2c_adapter_quirks.

Signed-off-by: Michael Zavertkin <misha.zavertkin@mail.ru>
---
 drivers/i2c/busses/i2c-rtl9300.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/drivers/i2c/busses/i2c-rtl9300.c b/drivers/i2c/busses/i2c-rtl9300.c
index 1130d241aeda..39b48e941ada 100644
--- a/drivers/i2c/busses/i2c-rtl9300.c
+++ b/drivers/i2c/busses/i2c-rtl9300.c
@@ -68,6 +68,8 @@ struct rtl9300_i2c_drv_data {
 	int (*config_chan)(struct rtl9300_i2c *i2c, struct rtl9300_i2c_chan *chan);
 	void (*config_clock)(u32 clock_freq, struct rtl9300_i2c_chan *chan);
 	int (*misc_init)(struct rtl9300_i2c *i2c);
+	const struct i2c_adapter_quirks *quirks;
+	const struct i2c_algorithm *algo;
 	u32 rd_reg;
 	u32 wd_reg;
 	u8 max_nchan;
@@ -448,7 +450,7 @@ static const struct i2c_algorithm rtl9300_i2c_algo = {
 	.functionality	= rtl9300_i2c_func,
 };
 
-static struct i2c_adapter_quirks rtl9300_i2c_quirks = {
+static const struct i2c_adapter_quirks rtl9300_i2c_quirks = {
 	.flags		= I2C_AQ_NO_CLK_STRETCH | I2C_AQ_NO_ZERO_LEN,
 	.max_read_len	= 16,
 	.max_write_len	= 16,
@@ -542,8 +544,8 @@ static int rtl9300_i2c_probe(struct platform_device *pdev)
 
 		adap = &i2c->chans[i].adap;
 		adap->owner = THIS_MODULE;
-		adap->algo = &rtl9300_i2c_algo;
-		adap->quirks = &rtl9300_i2c_quirks;
+		adap->algo = drv_data->algo;
+		adap->quirks = drv_data->quirks;
 		adap->retries = 3;
 		adap->dev.parent = dev;
 		i2c_set_adapdata(adap, chan);
@@ -593,6 +595,8 @@ static const struct rtl9300_i2c_drv_data rtl9300_i2c_drv_data = {
 	.max_nchan = RTL9300_I2C_MUX_NCHAN,
 	.max_data_len = RTL9300_I2C_MAX_DATA_LEN,
 	.reg_addr_8bit_len = RTL9300_REG_ADDR_8BIT_LEN,
+	.algo = &rtl9300_i2c_algo,
+	.quirks = &rtl9300_i2c_quirks,
 };
 
 static const struct rtl9300_i2c_drv_data rtl9310_i2c_drv_data = {
@@ -620,6 +624,8 @@ static const struct rtl9300_i2c_drv_data rtl9310_i2c_drv_data = {
 	.max_nchan = RTL9310_I2C_MUX_NCHAN,
 	.max_data_len = RTL9300_I2C_MAX_DATA_LEN,
 	.reg_addr_8bit_len = RTL9300_REG_ADDR_8BIT_LEN,
+	.algo = &rtl9300_i2c_algo,
+	.quirks = &rtl9300_i2c_quirks,
 };
 
 static const struct rtl9300_i2c_drv_data rtl9607_i2c_drv_data = {
@@ -645,6 +651,8 @@ static const struct rtl9300_i2c_drv_data rtl9607_i2c_drv_data = {
 	.max_nchan = RTL9607_I2C_MUX_NCHAN,
 	.max_data_len = RTL9607_I2C_MAX_DATA_LEN,
 	.reg_addr_8bit_len = RTL9607_REG_ADDR_8BIT_LEN,
+	.algo = &rtl9300_i2c_algo,
+	.quirks = &rtl9300_i2c_quirks,
 };
 
 static const struct of_device_id i2c_rtl9300_dt_ids[] = {
-- 
2.55.0

