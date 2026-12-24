Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798111961;
	b=BJASXrZQHrBY+WH7/nW5x0r7hYfvwNUvxLP5vGRqe8I7B5CahGCXS+DWYJ0m7wEmgstD
	 GmjW3W+48AbkqhyPVN2zYCH1qWIG/ZjonYr71TRJYjbUNS1kwYg0hELlLv+rut3bE10Xj
	 VUYSPh0ARYei8hEPulbXIB9igPGzn6daLKK38nsXK7sB7mdn43SwK3pIMsRL6wxv/20HY
	 hym8bnzCIRMOYSrGl9mkjriPkK/VNZE1ohFSqb6k/2hQvrrmlPsvF+p6lLAjZEjDjUT3Z
	 HmjMNzf9ENTJWt9UUi9GMGki+/KqORFxjyUjzxE8/UjtKvMp6lYe3VMA6M01KfmGvGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798111961;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID;
	bh=AmG420w9ji/jKuUc0SEqQ0dci50XzOo2Uk+UF+qPCIo=;
	b=gzGDoDrqziVt64cznr45HMb6VximUbwV0SiXLUKSaS0RchARgxdgqP6l0oOuml8sSBgl
	 ICvoPjbuvq86Zs0vPd+ccnAoAZMepdn+rxffGLnKGRThjFgP4yhDg4JKesIqpK130ZeTS
	 GmHlI4szmIUTaTzDYbrgCwgneMyWCskk9OgVYR0Qz/R/+ihjk/ejpi+QFqBhRq/LECuXv
	 3LKbOeeu9NR6nSVKohOhigIU1+XXUJMYGIJ2csM8JaR0BM2EynGYErdQOsN/tUpZJ+vk8
	 DJwNaAufp1giVDsUuK/uly2QnCxr/pW5nlW/0CjhcOTZJ8yfrxO0mb7sOG1BVsymgLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nyfdeQb9;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0961606A31A
	for <linux-i2c@vger.kernel.org>; Thu, 24 Dec 2026 11:32:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0961606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nyfdeQb9
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3bbb040e424so1385966a91.0
        for <linux-i2c@vger.kernel.org>; Thu, 24 Dec 2026 03:32:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798111960; x=1798716760; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AmG420w9ji/jKuUc0SEqQ0dci50XzOo2Uk+UF+qPCIo=;
        b=nyfdeQb9Za7JJlU2MfmPB8kBr6x06xia/HxE8/GhL9M2XZbGkYW2RVxeMD5Bgn6TPo
         nSgUMiRu1melvt64kcgM1tHpAAxbKcCxKeGsOV8Zf0j6GvITLyZW0+jPXLPcnyruPW62
         TOrlrEr+Kxm1yXLpzNY4xd7yx0/R1YZCWk8pGpCdXoF6RxeumhMx6nWFapmwD7sIjCQg
         H3XY3J10lqGZIEJt8N9sRvG8Txsmd73aJ/RMofe5fhvcz6jyN1A32LvZN1ORgzu2+bMI
         /C5+0M2aLj5XC5LIIe005f9kJinkROgROdIG3xJCpPF9XfwXyMRCiGFjXYMOssf0fS+h
         zVwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798111960; x=1798716760;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AmG420w9ji/jKuUc0SEqQ0dci50XzOo2Uk+UF+qPCIo=;
        b=XVy8Sp3g2idTtkAA/LQ6zj2vEtAtqt6W+dHrSPT7z6t5/lCkecxwnLDMQI07E06n7n
         GWQmF8iblyjvndxw41/OU/iAP9Tev0VlV+13JZsQIppj64apGJVyDjSXtFe0DYZe9uwH
         smu/H1LzIUOIfYu8YNVO6HqGD6AxC4wpnTCPpQ5IjnB+EJBsdPAI6ORje6u2EjkEw0xG
         ycfEOLUKRf3Ji/ErqFwHlgqu862bmL+VHTDVps9CBNOz+CLAsxmfI8RnDlXsnxE8d7no
         ++waC7ctRnvO/wOYH8RAXSaroCsVj4VJowbhQ74TOcDwTEgCTjPVJoR6tr6TlomH7qVD
         u7lw==
X-Gm-Message-State: AB4q+uHC7vI3uDeUOyLi8O4cg4697i5rvRCfX+31rj0v73zFpYM8sIv5
	C4Wf7Xw8Exso8phI0qTAB5Xwtyh52bcYfO91Siv6tKPh804Ozwh4EIBV
X-Gm-Gg: AZFdTZfBRNCvkeZAhilwsFTQS6GMa4gzgWviACnUWXNLyrZ03KGTxZAKdEtJqtcavF/
	DmXh/GPZNODlgFWPnzujS6OG+d8b5YDJRWy/xHV/B8txV5gz43mufsraRFu+vETDLVma9vlLNAB
	LpVnj5FFh2PKhOFA4oxmzM+VP/S1/uBUXDZ2PJSkrDKCctlDWSQK1huSbUWrtHpT7wtxwX28n9q
	3s1TYpq7acOYnJDlVjz537jhWuuhFyqqjZWCV8Jtc7TmR85ENIOOCfV23P+6EcNWfADmifJoDqT
	hLXEvMGV6lm5U/IyooduZ3jG8H3LFT5QuMm06nSdWOtJmX+rw9uikkLxUbLpLR1gQ7bKDdOgYdC
	1Ro33VRjWj0SjxCOzHocuagsgBq70A1z6EbCl4RTlBMwLxfW0fA2rZnvKOjPfQOkmMSlxbkDUJL
	jEA76TEIxMgQRL4nithwA7Q8RnGge4VBFJIdhsxCL+UhK3jgOXSAVUBw4guFdfelaj1WlQYu+jJ
	diPEk8/v2JhYDZcbKrcoHZO+xNjJNeA8+geMHJsC6T/37lR+cV0i0UjCHcPaUxGYxUonlFKr+Rh
	EH5mb0jfMppss7Q31zdrDNbL6L7L9pN0CyNIeZoc7GZ6ecmKXO4zmXRysnZakg==
X-Received: by 2002:a17:90b:2d87:b0:3bb:c80a:b76f with SMTP id 98e67ed59e1d1-3bbc80ab94fmr6944346a91.45.1798111960014;
        Thu, 24 Dec 2026 03:32:40 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb8c08bab0sm11614722a91.3.2026.12.24.03.32.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:32:39 -0800 (PST)
Subject: [PATCH] i2c: ali1563: kill the transfer when a block byte times out
From: Alex Guo <alexguo1023@gmail.com>
To: Jean Delvare <jdelvare@suse.com>, Rudolf Marek <r.marek@assembler.cz>,
 Andi Shyti <andi.shyti@kernel.org>
Cc: linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 11:32:34 +0000
Message-ID: <179811195452.3891292.1606099565497742331@gmail.com>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list

ali1563_transaction() issues HST_CNTL2_KILL to the host controller when it
times out, but ali1563_block_start(), which handles each byte of an SMBus
block transfer, only returns -ETIMEDOUT. ali1563_block() then breaks out
of its loop and returns the error with the controller still inside the
block transfer, so a slave that stretches the clock or stops answering can
leave the host busy. The next transfer starts on a non-idle bus, and
ali1563_access() only warns about that and clears the status bits.

Write HST_CNTL2_KILL when the wait for the byte-ready bit times out, as
ali1563_transaction() does.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Evidence that the bug can trigger:
    ali1563_access() -> ali1563_block() -> ali1563_block_start() (i2c-ali1563.c:153-181): the poll for HST_STS_DONE times out (slave stretching the clock, removed or not answering mid-block), status = -ETIMEDOUT is returned without any KILL; ali1563_transaction() (line 103) does issue KILL for the same condition.
    
    Similar fixes:
    - f8160d3b35fc i2c: ocores: generate stop condition after timeout in polling mode (same shape: a timeout path returns without aborting the transfer on the bus)
    - In-driver precedent: ali1563_transaction() writes HST_CNTL2_KILL on timeout.
    
    Build: Compile-tested with x86_64 allmodconfig: drivers/i2c/busses/i2c-ali1563.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/i2c/busses/i2c-ali1563.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-ali1563.c b/drivers/i2c/busses/i2c-ali1563.c
index ee4fd66dedb0..4e12ac519c9c 100644
--- a/drivers/i2c/busses/i2c-ali1563.c
+++ b/drivers/i2c/busses/i2c-ali1563.c
@@ -167,8 +167,11 @@ static int ali1563_block_start(struct i2c_adapter *a)
 	if (timeout && !(data & HST_STS_BAD))
 		return 0;
 
-	if (timeout == 0)
+	if (timeout == 0) {
+		/* Issue 'kill' to host controller, as ali1563_transaction() */
+		outb_p(HST_CNTL2_KILL, SMB_HST_CNTL2);
 		status = -ETIMEDOUT;
+	}
 
 	if (data & HST_STS_DEVERR)
 		status = -ENXIO;
-- 
2.43.0

