Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=89.221.237.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797773913;
	b=z/fVzRWVVqdjIbxpDMaAYLm+zOT5LA8e/8WQ/QdxqzyWnvO7A3n6ACNn8fty73SUSN6x
	 78yUw08eHwP7MVclLMZDk3dBAFfzBNEcyzma7u039LMN4vU9BHrpJIpE+1ExjMzAOlCU7
	 /3XeelykmluZFkURtBUGXLLnUBmc9b7aKmc2zch9wl2DfxeR6Om1yJaOQh/dYJIVRGCty
	 60IG2MGyNeP+MCWTRf3Z7HSBVNKQvf2wacXcuel1oBeakg9EY4Mq1QwDqeLF6fnmbeM4U
	 ubwhhi5pHu7NzmHm/PuiPmwrVsW7I2d5CoLL77dQQsSbwJs2Ali0ScZnQPN+otYEXaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773913;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailru-Src:X-7564579A:X-77F55803:
	 X-7FA49CB5:X-C1DE0DAB:X-C8649E89:X-D57D3AED:X-Mailru-Sender:X-Mras;
	bh=OfkN7aJjzGvC0f5Ifxlr1dUbKdcKlg95Khb60vXEZ2s=;
	b=pfCS4NLmVkhismqFwpXRb0UMrCpxYX/vYNNqFnZo7WIVJq57dFhFyYHpkYFDbFeWLAXG
	 eqHy3zI6/JwRovRg1A8E5TbSNYxx0hKDiZOd+HgHVBr6UiGyxr4/XG73su1t4G2ts/Q9/
	 z6C8kpPXEHAZOq6owkzeAqIsaC4XgWNLRh2CtMeFG3DqhnaE0LeLnLQtOOsChFMz+cXVY
	 X4C2GLgSaDHAK2I3pwfJaO0t4kZSdGjJZYtUXSDBzSij7A/LrrB5DH7pF8OWQl1jmDvQk
	 z3I8G+A92lgspVzOqMfhB2Dx0hwDRmxA4juC+ZDgz6+HURB5whoReR2wL4kS51LHz7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ru;
	spf=pass smtp.mailfrom=mail.ru;
	dkim=pass header.d=mail.ru header.i=@mail.ru header.a=rsa-sha256 header.s=mail4 header.b="11I2/9hL";
	arc=none smtp.remote-ip=89.221.237.178
Received: from send83.i.mail.ru (send83.i.mail.ru [89.221.237.178])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCD08606A31A
	for <linux-i2c@vger.kernel.org>; Sun, 20 Dec 2026 13:38:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCD08606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mail.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mail.ru header.i=@mail.ru header.a=rsa-sha256 header.s=mail4 header.b=11I2/9hL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mail.ru;
	s=mail4; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:From:Sender:Reply-To:To:Cc:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive:
	X-Cloud-Ids:Disposition-Notification-To;
	bh=OfkN7aJjzGvC0f5Ifxlr1dUbKdcKlg95Khb60vXEZ2s=; t=1797773912; x=1797863912; 
	b=11I2/9hLlqIZokAKNGIOEu7vz1Up23AkAS1bHdFhWQdaCE3RZ15raYBxXmzDsOoVsM8lkpqr2H1
	lR+irK9JHYpa/Pu0VQBA4MLp3l+2Mk5vb/gV+NNKRSc+BhvvDOitygL/bAXC125q5r1hrAz+zfYvh
	RJ7tXvxTgpjGkHcYgtCVQT04SQ0ypLkTtmJPvdoNBCWZsgtavJ/w6n6pAmL7FuXPeCrmd/m1WA4po
	spKS0Fx2rcYPcrSMolKcr727fUld0+cwi9gUu3xtxuXB/7W4/VKGpRufJSRMSZthkRWCGloCInQE5
	QR330LjxrfFsRPhftlqM2WpEbXqW8gGpaUcg==;
Received: by exim-smtp-canary-10-548d6cbd4c-rxpmp with esmtpa (envelope-from <misha.zavertkin@mail.ru>)
	id 1xfH7H-000000000OA-3jt1; Sun, 20 Dec 2026 16:38:24 +0300
From: Michael Zavertkin <misha.zavertkin@mail.ru>
To: linux-i2c@vger.kernel.org
Cc: Chris Packham <chris.packham@alliedtelesis.co.nz>,
	Andi Shyti <andi.shyti@kernel.org>,
	Rustam Adilov <adilov@disroot.org>,
	Michael Zavertkin <misha.zavertkin@mail.ru>
Subject: [PATCH 2/3] i2c: rtl9300: move algorithm and quirks into driver data
Date: Sun, 20 Dec 2026 20:34:59 +0700
Message-ID: <20261220133500.2803010-3-misha.zavertkin@mail.ru>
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
Authentication-Results: exim-smtp-canary-10-548d6cbd4c-rxpmp; auth=pass smtp.auth=misha.zavertkin@mail.ru smtp.mailfrom=misha.zavertkin@mail.ru
X-Mailru-Src: smtp
X-7564579A: 646B95376F6C166E
X-77F55803: 4F1203BC0FB41BD93DAE91CE2E8A044829F228EC16A0E8658EC3F15CB810518D182A05F538085040FA06206F326FD8113DE06ABAFEAF670572629B37EC73E690D90A4AAFAC0F5C1160A5641D7A8B2059
X-7FA49CB5: FF5795518A3D127A4AD6D5ED66289B5278DA827A17800CE72E2D36A15E1833D8EA1F7E6F0F101C67BD4B6F7A4D31EC0BCC500DACC3FED6E28638F802B75D45FF8AA50765F7900637AC83A81C8FD4AD23D82A6BABE6F325AC2E85FA5F3EDFCBAA7353EFBB55337566BF43E21A21DC4A35D8F4A5F924ED0E5402C16BB46610B8361CEF73503D693F888EEF46B7454FC60B9742502CCDD46D0D0839144E5BB460BAF6B57BC7E64490611E7FA7ABCAF51C92176DF2183F8FC7C0F60A601881DBAB3C8941B15DA834481F9449624AB7ADAF37BA3038C0950A5D36D5E8D9A59859A8B6848167DB830E844E76E601842F6C81A1F004C906525384303E02D724532EE2C3F43C7A68FF6260569E8FC8737B5C2249EC8D19AE6D49635B68655334FD4449CB9ECD01F8117BC8BEAAAE862A0553A39223F8577A6DFFEA7CB3E4D57BB3B05F1143847C11F186F3C59DAA53EE0834AAEE
X-C1DE0DAB: 0D63561A33F958A5BE86AE211AEA09905002B1117B3ED69616BF7EB51D166058F09842853758E9E5C21EFC0AA0C58C2ABFBD89AD4F5B216C1E618B5D5F965AFD0D8CD50B7E84063AB2D1C9E48B6DC60AE2A7E19323554B12787CBDA4B9FA07ACFC7F46EFFC1FFB314EAF44D9B582CE87C8A4C02DF684249CC203C45FEA855C8F
X-C8649E89: 1C3962B70DF3F0AD73CAD6646DEDE191716CD42B3DD1D34C77DD89D51EBB774225B6776AC983F447FC0B9F89525902EE6F57B2FD27647F25E66C117BDB76D6592E576EC31B63B1BCA9BBACB22953AFFB9E829DFD30E03BD19153C173E6D4B4546A05C98BC9116B3AB8341EE9D5BE9A0A6FC3A80AEFC0EF65A1934A0E26A749599506D2EB7F310F779350E1BD188BD56E4C41F94D744909CE2D653CA06E969CEAC4926F5095E487D6D64CFEF34022E96A964550E41902C4E4
X-D57D3AED: 3ZO7eAau8CL7WIMRKs4sN3D3tLDjz0dLbV79QFUyzQ2Ujvy7cMT6pYYqY16iZVKkSc3dCLJ7zSJH7+u4VD18S7Vl4ZUrpaVfd2+vE6kuoey4m4VkSEu53w8ahmwBjZKM/YPHZyZHvz5uv+WouB9+ObcCpyrx6l7KImUglyhkEat/+ysWwi0gdhEs0JGjl6ggRWTy1haxBpVdbIX1nthFXOcIETfglQORZ0zpDET4Zrk3igikrdHlWNAWN1ugyIU/tEW4g7DlDWI=
X-Mailru-Sender: FD65D7C492470CAEFC004948BDCE4E7DF8698FD48DF7BE86F7A6B01B8567BB20133288D70AD2CE274DF0B7278970807BF767ED260C4F5E398B67290C0B8F2C0D0ACA136676B1AD1C82BADC8C81B40964835B6B713A4867D9C77752E0C033A69E3453F38A29522196
X-Mras: Ok

rtl9300_i2c_probe() assigns the same algorithm and the same quirks to
every adapter, no matter which SoC the device matched. Both describe
properties of the controller, not of the driver as a whole: the set of
SMBus protocols a part supports and the size of its data registers
belong next to the max_data_len and max_nchan properties that are
already per-SoC.

Add algo and quirks pointers to struct rtl9300_i2c_drv_data, fill them
in for all three SoC descriptions with the current values, and let the
probe function pick them up. rtl9300_i2c_quirks becomes const on the
way, as it is now only referenced through a const pointer.

Assisted-by: pi:qwen3.8-flash
Signed-off-by: Michael Zavertkin <misha.zavertkin@mail.ru>
---
 drivers/i2c/busses/i2c-rtl9300.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/drivers/i2c/busses/i2c-rtl9300.c b/drivers/i2c/busses/i2c-rtl9300.c
index 41b32b13437e..37c862bbd149 100644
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
@@ -442,7 +444,7 @@ static const struct i2c_algorithm rtl9300_i2c_algo = {
 	.functionality	= rtl9300_i2c_func,
 };
 
-static struct i2c_adapter_quirks rtl9300_i2c_quirks = {
+static const struct i2c_adapter_quirks rtl9300_i2c_quirks = {
 	.flags		= I2C_AQ_NO_CLK_STRETCH | I2C_AQ_NO_ZERO_LEN,
 	.max_read_len	= 16,
 	.max_write_len	= 16,
@@ -536,8 +538,8 @@ static int rtl9300_i2c_probe(struct platform_device *pdev)
 
 		adap = &i2c->chans[i].adap;
 		adap->owner = THIS_MODULE;
-		adap->algo = &rtl9300_i2c_algo;
-		adap->quirks = &rtl9300_i2c_quirks;
+		adap->algo = drv_data->algo;
+		adap->quirks = drv_data->quirks;
 		adap->retries = 3;
 		adap->dev.parent = dev;
 		i2c_set_adapdata(adap, chan);
@@ -587,6 +589,8 @@ static const struct rtl9300_i2c_drv_data rtl9300_i2c_drv_data = {
 	.max_nchan = RTL9300_I2C_MUX_NCHAN,
 	.max_data_len = RTL9300_I2C_MAX_DATA_LEN,
 	.reg_addr_8bit_len = RTL9300_REG_ADDR_8BIT_LEN,
+	.algo = &rtl9300_i2c_algo,
+	.quirks = &rtl9300_i2c_quirks,
 };
 
 static const struct rtl9300_i2c_drv_data rtl9310_i2c_drv_data = {
@@ -614,6 +618,8 @@ static const struct rtl9300_i2c_drv_data rtl9310_i2c_drv_data = {
 	.max_nchan = RTL9310_I2C_MUX_NCHAN,
 	.max_data_len = RTL9300_I2C_MAX_DATA_LEN,
 	.reg_addr_8bit_len = RTL9300_REG_ADDR_8BIT_LEN,
+	.algo = &rtl9300_i2c_algo,
+	.quirks = &rtl9300_i2c_quirks,
 };
 
 static const struct rtl9300_i2c_drv_data rtl9607_i2c_drv_data = {
@@ -639,6 +645,8 @@ static const struct rtl9300_i2c_drv_data rtl9607_i2c_drv_data = {
 	.max_nchan = RTL9607_I2C_MUX_NCHAN,
 	.max_data_len = RTL9607_I2C_MAX_DATA_LEN,
 	.reg_addr_8bit_len = RTL9607_REG_ADDR_8BIT_LEN,
+	.algo = &rtl9300_i2c_algo,
+	.quirks = &rtl9300_i2c_quirks,
 };
 
 static const struct of_device_id i2c_rtl9300_dt_ids[] = {
-- 
2.55.0

