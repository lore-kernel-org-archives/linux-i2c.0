Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800363;
	b=ZtK0a10WravTucVf5q3+jD9t8R2RNCtBCJJzhpl7Gr+Ia0shA6JqXhB6OdclNtSVks2F
	 j1AVKja/J4bu+o4XKORN1V4K1J47UKyjTMNQd+aW5MDpBA+KISpe2KVhmtk1tVsuyiuIz
	 U7ju/BrpJmE2+qqoLRVb5S9L0MeVOgOX96PWUzSHMMOHL8bE+dFEPteT5gpGiLwatT3VP
	 EvtSzPYosSPCGQ7sGy5bW4lLoY3FMVve2TWbxc4Yd1IrHU0gQr3UVwCdM5fp2c6KwC+YU
	 fayH0PX2OGwsUC1rQ2WH+svWMQO/rjDs41Cuyspx0t/E/RL7so9NHePP66y3+2gIILg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=S7coD2IU51XEqW/oM07wxUYk+fnXQmQ2ljslR5ZOsEM=;
	b=yJT7VrdaQwchHZ9uVs8O1zy6Z3yeHYg+YhVPtn0/wv/NdWxu1sNiSndqm+/YDrU7frlH
	 hhcB3QaAb8TufCdS8AkeXkgFXDXLAzrs9j5xpmQbnK76DwXQd4X7n+PI56XsdVfIS38EY
	 Ib5uJ/8VFWJglYbEmIeq+dv1I8VQfIZUK3ZzqHXfRhIoViRhBePc9KOFUxRKgvvR/BJKS
	 uVtzopHymzQiex1o7CI5Jl0g6LMzkj4meo3i1LZS23pmjfT7FE9NLUp7pDQX8mDtTWTuy
	 cUwgnZjsHA18WBTKBeyr6pEgYPGIcbv1Dhe3irzWRC3xHUyOr67zI/v2lNtSH7G7TWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bTCYXs9R;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00A4E606A68C
	for <linux-i2c@vger.kernel.org>; Wed,  9 Dec 2026 07:12:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00A4E606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bTCYXs9R
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-49d05d51553so3353135e9.2
        for <linux-i2c@vger.kernel.org>; Tue, 08 Dec 2026 23:12:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796800361; x=1797405161; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=S7coD2IU51XEqW/oM07wxUYk+fnXQmQ2ljslR5ZOsEM=;
        b=bTCYXs9RecQ5Zv08mvISlLlv57z6TurxcpNZ570pdQOj80oKEwLYWuU8ypObj1Law1
         gT3E94/mWQax9+Vc925bGyaGDljy5+N3TNzSP574tSv65BhgaGlvQiolqtFM6Za1qN7B
         JsDuG3jzCOtE0C3d2nd7qQqAgxhiIASmCVUjUSyowndpvpguh3CB20M6Q687TlhAESE/
         GP+jyVUC4BBmS3aKocOYXvoRt1tWQuztNYYHXIKfoiyafLLrRRvcR6UwDefF+Ege8mQY
         y0JTnMtyvYjmb/C5DPRh8WcCG5smP9RdZtyyfRMSOYkQ/GuusP6aSprYqNl6cSDOgJwF
         yZpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796800361; x=1797405161;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S7coD2IU51XEqW/oM07wxUYk+fnXQmQ2ljslR5ZOsEM=;
        b=GfLgzE1RFJy0tT6ywPnUfWY3YcBuNg1jHSo1EtZOLhS6m6QIE18cB8U46uctKScK9f
         lspB1bIFrDTCT8P5tGcY1NulOU2fNhEVaAW1m94cbbX14UlqWe+66ZGD+z8QQM0BZw3b
         754I63eZdJTVgL2c4aT6U0pORHwMryBrAT9/J+kUS1GHbSV/eQFk1DJy9ujIa3AJg5ta
         hOv+IPUsmdTZg5dswZ1j3H9rHxPbdn7npVRZFWIhr3xxCMoOZ+u7VlnNZY136TtsBidi
         lXu+eLqUDnxHhoTptPRf1ty7TFRncCmvQB9ZQWQ+nmlw/ctAlyz2KWEL6LGWah0o7E5p
         vn4g==
X-Forwarded-Encrypted: i=1; AL+hErFkYsJUsnVif5aLm6Eo81T7L8lUL0BFAYAeo1J8fOXjw29LOpFCNzikoddPM08TuANFgmTfNtNJ0pA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9VNEFU4eWqhs8rdC9dpBlIaHADnGizc8T+GkJDkUDz2i6lAZv9
	Ot72BoiAnoWobpyF6jcqDfYwbFU2csBbPMoTGAiBUyQr6k/iRpHxcTLA
X-Gm-Gg: AZFdTZcv+m8WemEBRm13vcbMOtjmjhCG5ZhQCCPz7ydGBT6aA9LXK3a7PGVxRZz9IDK
	vsBiRHuAK7J0xMQywzV4nu4cjvuA23yWemr8taRGj1PsEV7FtaSq+bZiO75FRLwk2awFchjZ0pX
	1Ev6hmqgrFtvtO0+pXvEX/EdbtNZbB3j60wIBL/P1jEK+3Wp/6X65dG5olNOFoKjbN2bhclh/7B
	sX4Ddwr0uRZgModf3FCYX7FC5d5nreekxc78EsGYmViKhq0CAL4sNU6cTi/qMwxt+XHIV5qIN+V
	KovivvSgLaJXAJwygGiLjg3Cbl+d3M5pHFChn/rxE85SDmqW3aoTjcXfUHfUEOUsWrAikabYMQZ
	Sshpgrxq33QUYB/nhIef7ezB91s8/yfQAjP3XPaeCstuFmRYgetCuNi+K3eBeZDiA1X0sO/07pT
	iJ6s3WO9pnRECfOjrYN7VJ9J7JmIFmjDLOWNZs6U8sFci/VlEQYNrNMG5QYYwSiFBjAKCtpC6Z2
	9NSbkP8jE9I3j4zv3pm6L3nX1VblUbEUTWiLgh1HOArqDyuBaDsf/b5XVzXZy91O1FbsjpKgE6U
	XlRCT8NPEFl55hVtQ7pRMx76FlgKntRCedCVIKLj1iATn41GUR+x/z/WuFEzlAnUJ+WrYcSzfHX
	IDcWyXSwGV5hEFiHzRNKkCJxUEvtvcAeISBGbf6zVdOX8QxYhwEClTpw=
X-Received: by 2002:a05:600c:8b17:b0:4bb:db77:2a61 with SMTP id 5b1f17b1804b1-4bc0ed2ef02mr33937595e9.22.1796800361167;
        Tue, 08 Dec 2026 23:12:41 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc11d10704sm12451905e9.15.2026.12.08.23.12.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:12:40 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Stefan Roese <sr@denx.de>,
	Andi Shyti <andi.shyti@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Cc: Christian Marangi <ansuelsmth@gmail.com>
Subject: [PATCH v5] i2c: mt7621: rework cmd/wait OPs to support atomic afer variant
Date: Wed,  9 Dec 2026 08:12:33 +0100
Message-ID: <20261209071235.407557-1-ansuelsmth@gmail.com>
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

It was reported the need for atomic operation on some Airoha SoC that
makes use of I2C bus. Rework the cmd/wait OPs to suppor the xfer_atomic
variant. To support this it's needed to do the readl poll in
atomic context and special handling for device_reset.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---

Changes v5:
- Rebase on top of linux-next

Changes v4:
- Split to dedicated patch
- Reduce timeout to 250ms
- Disable device_reset in atomic context

Changes v3..v2:
- No related changes

 drivers/i2c/busses/i2c-mt7621.c | 75 ++++++++++++++++++++++-----------
 1 file changed, 51 insertions(+), 24 deletions(-)

diff --git a/drivers/i2c/busses/i2c-mt7621.c b/drivers/i2c/busses/i2c-mt7621.c
index e4fd2709fcbe..9d3508246abb 100644
--- a/drivers/i2c/busses/i2c-mt7621.c
+++ b/drivers/i2c/busses/i2c-mt7621.c
@@ -72,28 +72,39 @@ struct mtk_i2c {
 	struct clk *clk;
 };
 
-static int mtk_i2c_wait_idle(struct mtk_i2c *i2c)
+static int mtk_i2c_wait_idle(struct mtk_i2c *i2c, bool atomic)
 {
 	int ret;
 	u32 val;
 
-	ret = readl_relaxed_poll_timeout(i2c->base + REG_SM0CTL1_REG,
-					 val, !(val & SM0CTL1_TRI),
-					 10, TIMEOUT_MS * 1000);
+	if (atomic)
+		ret = readl_relaxed_poll_timeout_atomic(i2c->base + REG_SM0CTL1_REG,
+							val, !(val & SM0CTL1_TRI),
+							10, TIMEOUT_MS * 250);
+	else
+		ret = readl_relaxed_poll_timeout(i2c->base + REG_SM0CTL1_REG,
+						 val, !(val & SM0CTL1_TRI),
+						 10, TIMEOUT_MS * 1000);
 	if (ret)
 		dev_dbg(i2c->dev, "idle err(%d)\n", ret);
 
 	return ret;
 }
 
-static void mtk_i2c_reset(struct mtk_i2c *i2c)
+static void mtk_i2c_reset(struct mtk_i2c *i2c, bool atomic)
 {
 	u32 reg;
 	int ret;
 
-	ret = device_reset(i2c->adap.dev.parent);
-	if (ret)
-		dev_err(i2c->dev, "I2C reset failed!\n");
+	/*
+	 * Skip device_reset in atomic context as it depends on the
+	 * reset-controller correctly handling atomic operations.
+	 */
+	if (!atomic) {
+		ret = device_reset(i2c->adap.dev.parent);
+		if (ret)
+			dev_err(i2c->dev, "I2C reset failed!\n");
+	}
 
 	/*
 	 * Don't set SM0CTL0_ODRAIN as its bit meaning is inverted. To
@@ -126,27 +137,28 @@ static int mtk_i2c_check_ack(struct mtk_i2c *i2c, u32 expected)
 	return ((ack & ack_expected) == ack_expected) ? 0 : -ENXIO;
 }
 
-static int mtk_i2c_start(struct mtk_i2c *i2c)
+static int mtk_i2c_start(struct mtk_i2c *i2c, bool atomic)
 {
 	iowrite32(SM0CTL1_START | SM0CTL1_TRI, i2c->base + REG_SM0CTL1_REG);
-	return mtk_i2c_wait_idle(i2c);
+	return mtk_i2c_wait_idle(i2c, atomic);
 }
 
-static int mtk_i2c_stop(struct mtk_i2c *i2c)
+static int mtk_i2c_stop(struct mtk_i2c *i2c, bool atomic)
 {
 	iowrite32(SM0CTL1_STOP | SM0CTL1_TRI, i2c->base + REG_SM0CTL1_REG);
-	return mtk_i2c_wait_idle(i2c);
+	return mtk_i2c_wait_idle(i2c, atomic);
 }
 
-static int mtk_i2c_cmd(struct mtk_i2c *i2c, u32 cmd, int page_len)
+static int mtk_i2c_cmd(struct mtk_i2c *i2c, u32 cmd, int page_len,
+		       bool atomic)
 {
 	iowrite32(cmd | SM0CTL1_TRI | SM0CTL1_PGLEN(page_len),
 		  i2c->base + REG_SM0CTL1_REG);
-	return mtk_i2c_wait_idle(i2c);
+	return mtk_i2c_wait_idle(i2c, atomic);
 }
 
-static int mtk_i2c_xfer(struct i2c_adapter *adap, struct i2c_msg *msgs,
-			int num)
+static int mtk_i2c_xfer_common(struct i2c_adapter *adap, struct i2c_msg *msgs,
+			       int num, bool atomic)
 {
 	struct mtk_i2c *i2c;
 	struct i2c_msg *pmsg;
@@ -160,12 +172,12 @@ static int mtk_i2c_xfer(struct i2c_adapter *adap, struct i2c_msg *msgs,
 		pmsg = &msgs[i];
 
 		/* wait hardware idle */
-		ret = mtk_i2c_wait_idle(i2c);
+		ret = mtk_i2c_wait_idle(i2c, atomic);
 		if (ret)
 			goto err_timeout;
 
 		/* start sequence */
-		ret = mtk_i2c_start(i2c);
+		ret = mtk_i2c_start(i2c, atomic);
 		if (ret)
 			goto err_timeout;
 
@@ -181,7 +193,8 @@ static int mtk_i2c_xfer(struct i2c_adapter *adap, struct i2c_msg *msgs,
 			len = 1;
 		}
 		iowrite32(addr, i2c->base + REG_SM0D0_REG);
-		ret = mtk_i2c_cmd(i2c, SM0CTL1_WRITE, len);
+		ret = mtk_i2c_cmd(i2c, SM0CTL1_WRITE, len,
+				  atomic);
 		if (ret)
 			goto err_timeout;
 
@@ -209,7 +222,7 @@ static int mtk_i2c_xfer(struct i2c_adapter *adap, struct i2c_msg *msgs,
 				cmd = SM0CTL1_WRITE;
 			}
 
-			ret = mtk_i2c_cmd(i2c, cmd, page_len);
+			ret = mtk_i2c_cmd(i2c, cmd, page_len, atomic);
 			if (ret)
 				goto err_timeout;
 
@@ -230,7 +243,7 @@ static int mtk_i2c_xfer(struct i2c_adapter *adap, struct i2c_msg *msgs,
 		}
 	}
 
-	ret = mtk_i2c_stop(i2c);
+	ret = mtk_i2c_stop(i2c, atomic);
 	if (ret)
 		goto err_timeout;
 
@@ -238,17 +251,30 @@ static int mtk_i2c_xfer(struct i2c_adapter *adap, struct i2c_msg *msgs,
 	return i;
 
 err_ack:
-	ret = mtk_i2c_stop(i2c);
+	ret = mtk_i2c_stop(i2c, atomic);
 	if (ret)
 		goto err_timeout;
 	return -ENXIO;
 
 err_timeout:
 	mtk_i2c_dump_reg(i2c);
-	mtk_i2c_reset(i2c);
+	mtk_i2c_reset(i2c, atomic);
+
 	return ret;
 }
 
+static int mtk_i2c_xfer(struct i2c_adapter *adap, struct i2c_msg *msgs,
+			int num)
+{
+	return mtk_i2c_xfer_common(adap, msgs, num, false);
+}
+
+static int mtk_i2c_xfer_atomic(struct i2c_adapter *adap,
+			       struct i2c_msg *msgs, int num)
+{
+	return mtk_i2c_xfer_common(adap, msgs, num, true);
+}
+
 static u32 mtk_i2c_func(struct i2c_adapter *a)
 {
 	return I2C_FUNC_I2C | I2C_FUNC_SMBUS_EMUL | I2C_FUNC_PROTOCOL_MANGLING;
@@ -256,6 +282,7 @@ static u32 mtk_i2c_func(struct i2c_adapter *a)
 
 static const struct i2c_algorithm mtk_i2c_algo = {
 	.xfer = mtk_i2c_xfer,
+	.xfer_atomic = mtk_i2c_xfer_atomic,
 	.functionality = mtk_i2c_func,
 };
 
@@ -283,7 +310,7 @@ static void mtk_i2c_init(struct mtk_i2c *i2c)
 	if (i2c->clk_div > SM0CTL0_CLK_DIV_MAX)
 		i2c->clk_div = SM0CTL0_CLK_DIV_MAX;
 
-	mtk_i2c_reset(i2c);
+	mtk_i2c_reset(i2c, false);
 }
 
 static int mtk_i2c_probe(struct platform_device *pdev)
-- 
2.55.0

