Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=89.221.237.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797773919;
	b=4LMHHce/sRBUomYlbxQ39aWYhodrJvfoPhfOf+QYn6Z59E+hNnpUOTDJQ5WkwdrsA3xT
	 E4dWIJJRPPsMXp0XaviqZCCtBVm8A2nmzDmqooNfPW1xkfGuuVVPC6GPSNt52lMVK9rep
	 BNQs2aU+Muxa+eHXnQqJXXk3GqqUr5ieVXKnEwTDp0A/Pjwf2sDTLP4e+IEnr9gdd2e5U
	 EUDMZhh/nBbQLdzUKmEYyx9nosUeIPHhORTDk6sO1JqMz1us6TX4ZSclhS13YcjhRgIDq
	 ReOlkWji8M2nwS0Pn1mv2eoPTTx28msyT1vkdaHE1a7Nc+Dd/dGoVd9c7KSR3OR7Arg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773919;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailru-Src:X-7564579A:X-77F55803:
	 X-7FA49CB5:X-C1DE0DAB:X-C8649E89:X-D57D3AED:X-Mailru-Sender:X-Mras;
	bh=VEH6ymSCLLTT6OiX7dlPVyBAqmN83Gzed/ESdTX1kLM=;
	b=dx4DVqOghtO81UClZZf53t/xsSuMeP1L+x6xHVD30mAFT669bU38YXFViiUsR/QAgC3W
	 4+7IWs3Mqc4hqWlcLFaJWykNgJXEesxJi2T5GrrkYxzkYp0TkYLOvOvMjS08gexZvXZ+8
	 0oR8Ja+Ap8Bw0djbp6GTjKvGxA/K0H4rsvLjXbzpFMG0hTwMjaqdmtFhfZqWANYN90JT6
	 eaBgZMMEiVJ9Znd3kKDgGooUZ/uOSNU6VSoGv3SNmTCUDuAzowVDuVyaf2bYLChR+1gPO
	 GBASPvfO5YHQDaQUCuO5UVsbXpp0T/PcXYQHrQWwDTirkCmWcVe6x7Ni91BWYUh3FlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ru;
	spf=pass smtp.mailfrom=mail.ru;
	dkim=pass header.d=mail.ru header.i=@mail.ru header.a=rsa-sha256 header.s=mail4 header.b=LdN+cNif;
	arc=none smtp.remote-ip=89.221.237.154
Received: from send59.i.mail.ru (send59.i.mail.ru [89.221.237.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1A63606A336
	for <linux-i2c@vger.kernel.org>; Sun, 20 Dec 2026 13:38:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1A63606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mail.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mail.ru header.i=@mail.ru header.a=rsa-sha256 header.s=mail4 header.b=LdN+cNif
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mail.ru;
	s=mail4; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:From:Sender:Reply-To:To:Cc:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive:
	X-Cloud-Ids:Disposition-Notification-To;
	bh=VEH6ymSCLLTT6OiX7dlPVyBAqmN83Gzed/ESdTX1kLM=; t=1797773918; x=1797863918; 
	b=LdN+cNifazNDa/C4nSwihO+uw+nBCPLrSQDyDqgKrUi3eSqC8gSypfsCXSjv/P3J/kOPrcHiNJC
	X7Sa1wsSdGBtuGzJJCiPGwIYcRovXYmhNku+F2w039wpGDmX0qoO1s5zB2JilRwQxaqlhjLm5Colc
	j1/4D5X9hyvgsExe91MZqAFrzJ7fkuCqmHbTwj5VzcgW7XYvnlQh0O4WYeXNZvf6QptwCUhYY5EAp
	/XycoEJSUjoNVNnYDtJjbTpDQ5XAuXlA29icnlR8C/lKxPbFCDmqGY91ieQ2VMB4WDPL441el0/ms
	wpiKYSMQghXkyfgiT+1cPIhiLwEKfDCkjFyA==;
Received: by exim-smtp-65745dc9c-nshvh with esmtpa (envelope-from <misha.zavertkin@mail.ru>)
	id 1xfH7M-00000000IH3-3zGB; Sun, 20 Dec 2026 16:38:29 +0300
From: Michael Zavertkin <misha.zavertkin@mail.ru>
To: linux-i2c@vger.kernel.org
Cc: Chris Packham <chris.packham@alliedtelesis.co.nz>,
	Andi Shyti <andi.shyti@kernel.org>,
	Rustam Adilov <adilov@disroot.org>,
	Michael Zavertkin <misha.zavertkin@mail.ru>
Subject: [PATCH 3/3] i2c: rtl9300: drop block functions for RTL9607C
Date: Sun, 20 Dec 2026 20:35:00 +0700
Message-ID: <20261220133500.2803010-4-misha.zavertkin@mail.ru>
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
Authentication-Results: exim-smtp-65745dc9c-nshvh; auth=pass smtp.auth=misha.zavertkin@mail.ru smtp.mailfrom=misha.zavertkin@mail.ru
X-Mailru-Src: smtp
X-7564579A: B8F34718100C35BD
X-77F55803: 4F1203BC0FB41BD93DAE91CE2E8A044829F228EC16A0E865293FEF30B267B0C6182A05F5380850408DDF4D0E34114CDD3DE06ABAFEAF6705B7AE8AD535760B98D90A4AAFAC0F5C116FCA482C517CDCB7
X-7FA49CB5: FF5795518A3D127A4AD6D5ED66289B5278DA827A17800CE7BC21C294753CF0FAEA1F7E6F0F101C67BD4B6F7A4D31EC0BCC500DACC3FED6E28638F802B75D45FF8AA50765F7900637AC83A81C8FD4AD23D82A6BABE6F325AC2E85FA5F3EDFCBAA7353EFBB55337566BF43E21A21DC4A353F9DAEAC4995535A0C90A6218AC91E97B5CE0417D683514F8EEF46B7454FC60B9742502CCDD46D0D21E93C0F2A571C7BF6B57BC7E64490611E7FA7ABCAF51C92176DF2183F8FC7C018974E66F091C0F58941B15DA834481F9449624AB7ADAF37BA3038C0950A5D36D5E8D9A59859A8B6848167DB830E844E76E601842F6C81A1F004C906525384303E02D724532EE2C3F43C7A68FF6260569E8FC8737B5C2249EC8D19AE6D49635B68655334FD4449CB9ECD01F8117BC8BEAAAE862A0553A39223F8577A6DFFEA7CB3E4D57BB3B05F1143847C11F186F3C59DAA53EE0834AAEE
X-C1DE0DAB: 0D63561A33F958A59FEEABE83E1892BA5002B1117B3ED6964E922DC70727E165406406D89DD9EB8AC21EFC0AA0C58C2ABFBD89AD4F5B216C1E618B5D5F965AFD0B730A9793D99025B2D1C9E48B6DC60AE2A7E19323554B122E763F503762DF50081E49C7958DC2794EAF44D9B582CE87C8A4C02DF684249C2E763F503762DF50F2237FE565727C05
X-C8649E89: 1C3962B70DF3F0AD73CAD6646DEDE191716CD42B3DD1D34C77DD89D51EBB774225B6776AC983F447FC0B9F89525902EE6F57B2FD27647F25E66C117BDB76D659D74C1B1A50AEF16BD1617C43C0CF7A538843AF2E617089D069037602C9AC97AEFAE3CA5018A6DA6EB8341EE9D5BE9A0A50560725D802298F78343669365FBC8403ED2C64A96F658C9350E1BD188BD56E4C41F94D744909CE2D653CA06E969CEAC4926F5095E487D6D64CFEF34022E96A964550E41902C4E4
X-D57D3AED: 3ZO7eAau8CL7WIMRKs4sN3D3tLDjz0dLbV79QFUyzQ2Ujvy7cMT6pYYqY16iZVKkSc3dCLJ7zSJH7+u4VD18S7Vl4ZUrpaVfd2+vE6kuoey4m4VkSEu53w8ahmwBjZKM/YPHZyZHvz5uv+WouB9+ObcCpyrx6l7KImUglyhkEat/+ysWwi0gdhEs0JGjl6ggRWTy1haxBpVdbIX1nthFXOcIETfglQORZ0zpDET4Zrk3igikrdHlWNAWN1ugyIU/OphDQ8QPJMA=
X-Mailru-Sender: FD65D7C492470CAEFC004948BDCE4E7DF8698FD48DF7BE8608AF9BFB128101EE65B7AC3F61EAEEE42A11DB7365C42FD4F767ED260C4F5E398B67290C0B8F2C0D0ACA136676B1AD1C82BADC8C81B40964835B6B713A4867D9C77752E0C033A69E3453F38A29522196
X-Mras: Ok

The RTL9607C reuses the algorithm and the adapter quirks of the RTL9300,
but it doesn't support block transfers.

Add rtl9607_i2c_func(), which doesn't report block transfers, along with
a matching algorithm and quirks, and use them for the RTL9607 driver data.

Fixes: 40890b5fe72b ("i2c: rtl9300: add RTL9607C i2c controller support")
Assisted-by: pi:qwen3.8-flash
Signed-off-by: Michael Zavertkin <misha.zavertkin@mail.ru>
---
 drivers/i2c/busses/i2c-rtl9300.c | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/drivers/i2c/busses/i2c-rtl9300.c b/drivers/i2c/busses/i2c-rtl9300.c
index 37c862bbd149..9a7769fc7c1a 100644
--- a/drivers/i2c/busses/i2c-rtl9300.c
+++ b/drivers/i2c/busses/i2c-rtl9300.c
@@ -439,17 +439,34 @@ static u32 rtl9300_i2c_func(struct i2c_adapter *a)
 	       I2C_FUNC_SMBUS_I2C_BLOCK;
 }
 
+static u32 rtl9607_i2c_func(struct i2c_adapter *a)
+{
+	return I2C_FUNC_SMBUS_BYTE | I2C_FUNC_SMBUS_BYTE_DATA |
+	       I2C_FUNC_SMBUS_WORD_DATA;
+}
+
 static const struct i2c_algorithm rtl9300_i2c_algo = {
 	.smbus_xfer	= rtl9300_i2c_smbus_xfer,
 	.functionality	= rtl9300_i2c_func,
 };
 
+static const struct i2c_algorithm rtl9607_i2c_algo = {
+	.smbus_xfer	= rtl9300_i2c_smbus_xfer,
+	.functionality	= rtl9607_i2c_func,
+};
+
 static const struct i2c_adapter_quirks rtl9300_i2c_quirks = {
 	.flags		= I2C_AQ_NO_CLK_STRETCH | I2C_AQ_NO_ZERO_LEN,
 	.max_read_len	= 16,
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
@@ -645,8 +662,8 @@ static const struct rtl9300_i2c_drv_data rtl9607_i2c_drv_data = {
 	.max_nchan = RTL9607_I2C_MUX_NCHAN,
 	.max_data_len = RTL9607_I2C_MAX_DATA_LEN,
 	.reg_addr_8bit_len = RTL9607_REG_ADDR_8BIT_LEN,
-	.algo = &rtl9300_i2c_algo,
-	.quirks = &rtl9300_i2c_quirks,
+	.algo = &rtl9607_i2c_algo,
+	.quirks = &rtl9607_i2c_quirks,
 };
 
 static const struct of_device_id i2c_rtl9300_dt_ids[] = {
-- 
2.55.0

