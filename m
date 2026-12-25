Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798194364;
	b=uslDbG1ognQpILm8i8+MUhjM9G2KGA1kbjZLEY4bTjbqGFRnN6mdAePXPFajTbnhQRT5
	 VYrjlunpcthtUZP5Gb2ZUx/9es+rB2LqU3WN7hmIFyQOjqSNZeOl2pakhq2tQ71N97M7h
	 wZVsk9eL1yTfcYLJ79esgJHHWjno/65ffBQVF8gCpXxDZ8o22Kk7sWOHVMAx3wgAmAiCh
	 agfRlmuSL7k3CcCnMnrKjfRWFUUr/KH/eMittvsZP3nANLsWm4htd6LCtnvBgmditCvpe
	 HgYJZ4sXwbbHztwKNaYYJUEWZ66hKQmBMBD7UI0C868o/ajLCmDJIyhBxvYOV11b3AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798194364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Cn8sS0fukTGfUhDxZ2jq+HB0bR1urtaOV8VHPLJkbBw=;
	b=sfnDzV4vtU2CnX0gyzRQZrapqcZskowIGCramExJcamLydZO1xvWFjEsMuClzv+0NChl
	 8Agjm+S4cOpQ0AV6X31Lb4s3Zbpmny7SvwKEDONctHsN/27jJ3Mj2fiB0M5E+USf6GVME
	 S/IzYvCjJGwN26qlsmUUNUugzADkdcXhCLygimYuKKstT8oOxStRjgWABupFrug8w03vq
	 WLmWeWvmQVhaCK8xL+rADFAN82DuGL4CpOoMpzVW8GA/wuwkHy6ooEHP7J14QQBnpqjTD
	 dsm4KKpfTA1yqFSBXTab7MNI0nl6okFe13eeGyFXmeegTNsJZAkIOzIqmiS1VsSk/LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=riS21GWe;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED175606A31A
	for <linux-i2c@vger.kernel.org>; Fri, 25 Dec 2026 10:26:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED175606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=riS21GWe
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-36a6ce64b95so939595eec.1
        for <linux-i2c@vger.kernel.org>; Fri, 25 Dec 2026 02:26:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798194363; x=1798799163; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cn8sS0fukTGfUhDxZ2jq+HB0bR1urtaOV8VHPLJkbBw=;
        b=riS21GWeOwhI8GT8joRo+SnAjlcpBKYaLQ0iZGuKbpwlwZtNUagaYLaxindwXr/ZFr
         6k9ZQDQxDErVsgTVW3GUvpz9lYDeT9FK5OBG0VMPAcXwbeINfPtG5cji7PwFTMGzyCFC
         0yNMIh0Xer8l77WloZQS3mAUdi5PyvFwJNdREt5B5OD61G4NKG9VnDuv/qpBbMyKEsAl
         J85IsJ+d/6qPF4LUR0j6lyvPR6dqIfPOwqyMIUtb5C/j9xKpq3gJIFjtNWwFAn7+nZMp
         fWwyjuAL3CedmsOh97UhNnUxIMYVQwAuGURvib2W16ET0julu0+15wN5ar5tpFFUx1GV
         Uh5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798194363; x=1798799163;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cn8sS0fukTGfUhDxZ2jq+HB0bR1urtaOV8VHPLJkbBw=;
        b=rJxveFeYrz8dsPyD6sdSj2poAukC5Izqe3m1gCDZM/pCU5gLLGDqO4laBg85ta52FQ
         bU91wOcpv4hMTzW0pPmf6UoECzR/oRZfn456djhRligFJXtebXFOuiehjksnAiPIMUXp
         OI/QNdjksc1vWc8N3EOyQ3O/AT+KBdPz9CzvM5eshs40ObBmoN2/9+XmOcks41pqx7qa
         x486ldUq1NZja64tZWXK/NoldIrFYnBDlbB6nNXeyDap+Gtgna0imU9VlB4T9gVFe678
         rRrbeg6Al4Qd6UsZzSiRWaxT42CE7Q9kFlqFXrsor7bmifaCEXLoWMUY4ZxrSg0Y2JCD
         zf/A==
X-Forwarded-Encrypted: i=1; AL+hErHV5jxWko+BRAYeq9A1QrlUuF3bHN7mmuFrCOXMfguLR1Vqtlr22TPMx6zni8xMIduDkTxylwkpNRo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGy4zJDQqAKh2/M60eEErGnQ0/i/9802ZUVtpyXu94euiqeAdkv
	7X4+hHW6fo3nQ1/uEOB9PkexbbqgzKXFjpNNyt38IADuJoOM2M/rEu8+
X-Gm-Gg: AZFdTZciZ17xnkWI+76fPpeYgvYAmk080ggc2MV0oW8DP/KuGkLL7uhqtH9T2WM5Va8
	WCy8al/nAEDqoIbaOokE2dKcTlsB2/oy2xlEcv8tgBm03XMOD3GXfkQIo5PDXw+TIhLhuMIVFYZ
	tH6dn6zP9jpwZgLXYXaj7mREEhRu3wIFE22spTMPWe/flwc1/Ef92WQAWp7LWc9QRUDJoLB2Esn
	iqeWMq+Xp3aqQTP1CORDe6u3N+RSJb+pEBbytLD8dABwyRH5zMQ+LAOIySkSl365BvVTDCOlULF
	lT6EDw5xRfalLXp2rpca84RgMbf0m1Rn8dzBeRrOhC/vVw286mAT8m2shZM4v3xSmrGUpULOGQ5
	nlrPWp/Ika5+2KbdNxwknsAJdzYy6q1A68j0VkJJN5/qDOAERExwWgBE7NrMBNnYF4fNK/Z8B5E
	YZkU+dC0c0J6Ei9KnQa6QxoGY+JNmt1cVQiVO7vYUbTbRt/0Z6X01iFZLRfneOyxp0hsoNqusNJ
	NamgNhsmJA1z3E6LFOsG37uq9G27skTpjN2KtuoT63rAtDdCIfUWWMyACG0+quq1ucKZeJUHigv
	iPJro60wF7EWNkzw1r8OPumO8G7MaFWWHdIUW7BrRW5cjQ==
X-Received: by 2002:a05:7300:3082:b0:38d:ee1:4198 with SMTP id 5a478bee46e88-38d0ee1461bmr11708330eec.22.1798194362844;
        Fri, 25 Dec 2026 02:26:02 -0800 (PST)
Received: from MS-A2.. ([38.71.27.225])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm63051579eec.6.2026.12.25.02.26.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 02:26:02 -0800 (PST)
From: Li Ruijian <li.richking@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: Wolfram Sang <wsa@kernel.org>,
	Max Schwarz <max.schwarz@online.de>,
	linux-i2c@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] i2c: rk3x: Only combine messages to the same address
Date: Fri, 25 Dec 2026 18:25:56 +0800
Message-ID: <20261225102556.1689374-1-li.richking@gmail.com>
X-Mailer: git-send-email 2.43.0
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

rk3x_i2c_setup() combines a write of up to three bytes and a read
into a register read. This mode uses the address in MRXADDR for
both messages.

On RK3588, writing a register number to an RTC at 0x68 and reading
from the unused address 0x69 returned RTC data without error.

Only combine messages with matching addresses. Otherwise process
them one at a time so the read uses its own address.

Fixes: c41aa3ce938b ("i2c: rk3x: add driver for Rockchip RK3xxx SoC I2C adapter")
Cc: stable@vger.kernel.org
Signed-off-by: Li Ruijian <li.richking@gmail.com>
---
Tested on RK3588 (TL3588-EVM).

 drivers/i2c/busses/i2c-rk3x.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/i2c/busses/i2c-rk3x.c b/drivers/i2c/busses/i2c-rk3x.c
index 773cbab8c85e..6eeab2aa2fb8 100644
--- a/drivers/i2c/busses/i2c-rk3x.c
+++ b/drivers/i2c/busses/i2c-rk3x.c
@@ -982,6 +982,7 @@ static int rk3x_i2c_setup(struct rk3x_i2c *i2c, struct i2c_msg *msgs, int num)
 	 */
 
 	if (num >= 2 && msgs[0].len < 4 &&
+	    msgs[0].addr == msgs[1].addr &&
 	    !(msgs[0].flags & I2C_M_RD) && (msgs[1].flags & I2C_M_RD)) {
 		u32 reg_addr = 0;
 		int i;
-- 
2.43.0
