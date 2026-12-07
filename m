Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664230;
	b=Sb3EGR23ZTHU5Wz6eg1cufEAcGWubVBLKDR7wm/tttRB2Vzg8nqYyOqE6wge9OjgUgeF
	 Pbpw3LKdokL0dGhSIVbxMc1FAFn8A4VJswdLYW63Whg5ixd8quOrGCPa5fugSnFzBPLa7
	 +2GTYgLvnpi1FYzb05pynvhDVn1R8VpCoMN7uVdnKPJODiDgPq+Di+XAEc38z0rfrGHF0
	 nHPWArGCDUnzExiLI8Z/AY4DhcVC/ILWDr1wXLCsjWmR70iuVe7/OMtn3PpAABNdeFCMP
	 dr/hOnT95SLxAGG3RqZeZ8/igKiEd3gG+qgSxJm1COBzG+ahxgoOUj+G68R7SIZlaQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yJvREzWTGlPKQz+Z9AfRzZI+9oPa/wgsksEKLBPBmDg=;
	b=49vm5+2Qe8okgWyCKDQYa/at6i78WRGEojc+ps7hnDIIdIVQJ97fYdDpaZDTLhyC/eo0
	 uw+J+lY9X4a8DdQM1aYcWTJzQHkcqUKet5A3f3NHMWSIT8gLKmLg7+uiETpfX1Ubd3BcM
	 LBCXuhKzFSya1c5c9wJ0LQNUjXbE/IxzCXu8TCGst72quXkcREI7AS+TmxgFj8+DMDs3z
	 jFSr1IL9m3HglL5oB16UgKFxlMmgHuvBrmGYf1aozB8YKd4k5DT1be3Ow668aGtMK7cZn
	 /rGv/5J6FLgzg3PnGIANwctoxRfgH9K5o2I4oyrDV8uIqOVac1OzIhl+wkzc91JhjXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IdVE8Jrs;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4822606A682
	for <linux-i2c@vger.kernel.org>; Mon,  7 Dec 2026 17:23:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4822606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IdVE8Jrs
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-48dee593f18so3802546f8f.3
        for <linux-i2c@vger.kernel.org>; Mon, 07 Dec 2026 09:23:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796664228; x=1797269028; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yJvREzWTGlPKQz+Z9AfRzZI+9oPa/wgsksEKLBPBmDg=;
        b=IdVE8Jrs3X+pY7RPy2apXCxhT9cF22uE5A9689pQPDTdZaNwIXcEk9x7c8MdOaBC42
         gwfSImjUBMGlPlBs5CdyMeQDZoCUkTOgpQ29g7R8OaHPDQ+TbH4sq34QP1iZ1K8iLUbj
         +13+1ro/qKrZPJ4pM/sNZxivHAuAf6VUxy9U3gkKFzRIZCDkLTWHukAEk0BandIQA+HR
         wM6hzKlvZZGngAROhAPV2VNmZV7TtJLk/+RK8x+TaLhlG8GUOH69ywivPmKfpFphKzHf
         KJpyA/mX1Mu7eoYsLED1Ob3Yo7v2X9IdUN+9qHjWa3O2K4gYU/lyqxGdTuSGFF5vQCKm
         GBeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664228; x=1797269028;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yJvREzWTGlPKQz+Z9AfRzZI+9oPa/wgsksEKLBPBmDg=;
        b=o1d7J793brCJE1fXQP31OR1fYk5p0fu2sJ52Ke6wxiOHrfCETt4Gs/JWbxMJiTt/FU
         5tAcgSlLjodu7WZbNnyP+g2f1a/lP1YyPYhC4qI0j1WOE+Km/Kq6r1v3KXZFJGpEMGNo
         JEYhhza2UEQS/U/Nf3S3fl1ROpIFC2l7qRHFa5nTcalu7Fe6DGQ64NcnxyxKD3H4/+or
         zLm0AXRHZuBH+cDiPEPs3gXo7NSF6lZ+ruQhCUwbIkP/Y2HkTQSc4QhFW0Q0mX9+p7Sg
         dSa7RDaoECREvQtQZILnKnBKg8iRsTkGq2tLks3I0xcPR/s+9sQXxYuO2bENDr82drIG
         fFXA==
X-Forwarded-Encrypted: i=1; AL+hErF9jmT+M8J58nugpnYipmePu/rNzhADs4YK/CaQBX0qiTLrziSN1LmM1hvnvyaTL5e6fuFmIxsn+aM=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8jLGLUpGhD9+61iya5kXpWZeutR7XQlbD35IDl+ijit31h7RX
	4ntVEaEn6cvaHkwihXzIdKOwlWcw8+GM+yyt2dqDmQRw0i6rqDmJsiBq
X-Gm-Gg: AZFdTZeXJxlBSky+REu8IEAwbGrTDWTCik44QMFt+wnlE5CSWnrROC33+YI2OzeBVO/
	ajLvm3V4h8pCG1DHPP0tD6Zggj4eK7E6FEcpIP3PqS1ENHWI2B6eh3ma6bgBPrn/VvWpyCrqzl+
	CUU113+I9l9TTpb5Wcwz/dfMfyZTZreZ0AlRiQssgfAl6StgPl6ofDg796x/HNZSijpnBt6iWo4
	PtwHETWMTWMHXtCLOeFEObXFWPkFFCOmWZOHIt5ihsziBv3Y8Jkdr1/55YJnivmf5OR7oX8Q8aS
	N530Yh/o8PLCwhQNN8RvgNjSg41o9pIommZpeez1VdcQ1dKUWS8/KJDmUzq2kZFiw4vT0QPz41J
	LsG68JoEly13T6V5c7fBv4/AjedXMK0O58B6AHqPfdKJAFYp6JE3U1AHfiDMZGVZrHkP4rlrmFM
	JlM1/4MrNrrMH3An3LwGYqOX3RTqs2K5nNfpc8YSeNiDV23FuKsy6PO7jpmtadNO44PsdQv6+VK
	5wP2clI6hTtZ/xkKa4J+5S9r5DvAIIqdf+P4TUDOA0AUHVqgA3bmhnAEZYxuvRBC4xLhd1RDHHc
	SiCcxB4V4m4VcIxcab4b/3v/oL/9QCRsV0c=
X-Received: by 2002:a05:6000:98c:b0:4d1:45e4:6e12 with SMTP id ffacd0b85a97d-4d1e291c48emr22273126f8f.3.1796664228167;
        Mon, 07 Dec 2026 09:23:48 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e1a59a3sm25844985f8f.7.2026.12.07.09.23.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:23:47 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Yao Yuan <yao.yuan@freescale.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH v3 2/4] i2c: imx: wait for a DMA transfer in one helper
Date: Mon,  7 Dec 2026 18:23:42 +0100
Message-ID: <20261207172344.3616028-3-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207172344.3616028-1-mehmet.fide@gmail.com>
References: <20261207172344.3616028-1-mehmet.fide@gmail.com>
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

The DMA read and the DMA write wait for the completion of their
transfer in the same way and terminate it on a timeout. Move this into
i2c_imx_dma_wait(). No functional change.

Cc: stable@vger.kernel.org
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 37 ++++++++++++++++++++----------------
 1 file changed, 21 insertions(+), 16 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index f20727ffb5ce..d8b4b1df2fa8 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -474,6 +474,21 @@ static void i2c_imx_dma_callback(void *arg)
 	complete(&dma->cmd_complete);
 }
 
+static int i2c_imx_dma_wait(struct imx_i2c_struct *i2c_imx)
+{
+	struct imx_i2c_dma *dma = i2c_imx->dma;
+	int result = 0;
+
+	if (!wait_for_completion_timeout(&dma->cmd_complete,
+					 msecs_to_jiffies(DMA_TIMEOUT)))
+		result = -ETIMEDOUT;
+
+	if (result)
+		dmaengine_terminate_sync(dma->chan_using);
+
+	return result;
+}
+
 static int i2c_imx_dma_xfer(struct imx_i2c_struct *i2c_imx,
 					struct i2c_msg *msgs)
 {
@@ -1192,7 +1207,6 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
 					struct i2c_msg *msgs)
 {
 	int result;
-	unsigned long time_left;
 	unsigned int temp = 0;
 	unsigned long orig_jiffies = jiffies;
 	struct imx_i2c_dma *dma = i2c_imx->dma;
@@ -1217,13 +1231,9 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
 	 * The first byte must be transmitted by the CPU.
 	 */
 	imx_i2c_write_reg(i2c_imx_addr_byte(msgs), i2c_imx, IMX_I2C_I2DR);
-	time_left = wait_for_completion_timeout(
-				&i2c_imx->dma->cmd_complete,
-				msecs_to_jiffies(DMA_TIMEOUT));
-	if (time_left == 0) {
-		dmaengine_terminate_sync(dma->chan_using);
-		return -ETIMEDOUT;
-	}
+	result = i2c_imx_dma_wait(i2c_imx);
+	if (result)
+		return result;
 
 	/* Waiting for transfer complete. */
 	while (1) {
@@ -1298,7 +1308,6 @@ static int i2c_imx_dma_read(struct imx_i2c_struct *i2c_imx,
 			struct i2c_msg *msgs, bool is_lastmsg)
 {
 	int result;
-	unsigned long time_left;
 	unsigned int temp;
 	unsigned long orig_jiffies = jiffies;
 	struct imx_i2c_dma *dma = i2c_imx->dma;
@@ -1321,13 +1330,9 @@ static int i2c_imx_dma_read(struct imx_i2c_struct *i2c_imx,
 	if (result)
 		return result;
 
-	time_left = wait_for_completion_timeout(
-				&i2c_imx->dma->cmd_complete,
-				msecs_to_jiffies(DMA_TIMEOUT));
-	if (time_left == 0) {
-		dmaengine_terminate_sync(dma->chan_using);
-		return -ETIMEDOUT;
-	}
+	result = i2c_imx_dma_wait(i2c_imx);
+	if (result)
+		return result;
 
 	/* waiting for transfer complete. */
 	while (1) {
-- 
2.56.0

