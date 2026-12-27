Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798394503;
	b=mI7J9YD6M+8GLTaNodwgdJk2zWG8wjUhtD+bi6v3tlfE+ho95Rq9apSJJscEKXZrwosU
	 MwPRX0XeckmdSjImHtkXj7L6NH03SQTgM9kmutUNRmkWSNzRv+fzJYOkU3w75xznTcMPQ
	 kag2uNHr0WTW90dks02PRDhvhLUv2ISjfA7CFmmWIEQ2F5gyQYuoTZuy/ELJq4toiKyl7
	 A/4WOBjqK3QE7kWFAAL2kunC2Q0tFY/0pbyLjlT31Ld95LyCn8LMh74ouYjCf4jTFrJdK
	 7BK6A3m+SQ6X5fZSaGCUxx9UO+ZzNyn2Oms/HdwM/7iJtC1IJTKuBod7Uiq+5loX43g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798394503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Dm8wbDXu0c/xPa1GW4PgVt0ZoeqGkhz+Md3XMDeLjPM=;
	b=lIygBAh/iSFzinQ9kLZcdOU6E6wry2hZ47i5CEtNXfj0vtfGPomPAqYco0YSdBgBBJu+
	 0Rtd2QjbFYdxgZsKKafdN9DfcPqZQdaMDlumbmyI4u+7aRadPFOIxk2rJGsJ42G3g2KaZ
	 uD0RD88rqek6SmrplSO0FScsxOB/0hI3wlIF0dPMe3+Qlb+D/M/yuIjxgPT8vfDwpMPof
	 uEv+o0MBPSi8ydDKKJl+m+OFyTNdeHJ6NgBFCSh5SCDliwuKtKLYLx+3jcsTHWo6jlEEq
	 t5Tc363H3Whj5ckRIaJnnyfGdPXmSJv225TgMiS4h3XoiPCnTWqBci8MRiTDHuvw+xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aeOPWdic;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D42CB606A31A
	for <linux-i2c@vger.kernel.org>; Sun, 27 Dec 2026 18:01:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D42CB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aeOPWdic
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4f1507310a7so1432607f8f.0
        for <linux-i2c@vger.kernel.org>; Sun, 27 Dec 2026 10:01:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798394501; x=1798999301; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dm8wbDXu0c/xPa1GW4PgVt0ZoeqGkhz+Md3XMDeLjPM=;
        b=aeOPWdicrv4C7LsRPeNHS/d4Q/hziSTC/iOb+w11MRKqBNmpwIBvOuh54glVWgI/2e
         /Jvkz4EYOXoS95uEBBEgCwlVMTlvNFwv49pHTKLJoFRNEiHDa126+MiC6bXZ6QB4wWV8
         NNc58VohNwow9QVd6gVTCZp9qYSfxL98XUzTXYi4yZzSfZ3P1lyWpzXv5ZdTdnNDmpq5
         vHtLsc3Di4dzxmAp9TLQwrsRg9xEN/bhDbuG4YFISnn3w9pF+6YGwUEwZ20Zih7UQ2Xn
         ooywhtvIyoWBEwOnpH3GfPxv6As5WpIF7Eyn22EI4+xwpSVTGvJmYOO5Lhub1o0WF6Jx
         9dIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798394501; x=1798999301;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dm8wbDXu0c/xPa1GW4PgVt0ZoeqGkhz+Md3XMDeLjPM=;
        b=MNnVCEqolAWjr/nAVH6xtWJxHIRtHvABkJB1HHadZXW6352PY60kK2Ams9xtJfO6GH
         ckLWezwPkZZgF0QYdYAhEPw2XfZQGPbQiT3gy8O/O2sOK+N7shP5sFOMw1eMxIrx1YH7
         ZPFWolJXMB1R7X1wX/J5iLCaZMAAro92n5wsXysWYA/bkuW+D2AswKPj6QjCKBKaEMnV
         nUo2j7iZluFouXDMHnPzgWnSIJtN4KDDo72624j9bG3AjbrvWhmruHZJs4/gfcNB4XK3
         3N4neRoeQmGhy7FtEUM+R/tAnTyjYYuN7nNPN38lDjKLs1w7ArJrIfNl/Fuuf3hJx5ma
         CguA==
X-Forwarded-Encrypted: i=1; AL+hErHWowz0JNPrkVEzYBsQh8HM0GOCJVwSj2Eu/0Hore3gbKbNNT7GOLQHTDVsdqGle184hJfdGwrRr2o=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOKANSr6lLXphYvqIeUAKZ6ODFVeg+HYnjvkqBxwOnkCcEMf/j
	MsdylXZM0fEMSYX1EjQWqw4+vu8WqiHcel6ArPiZNdHOD5DDe57koOQt
X-Gm-Gg: AZFdTZeLm7VoWNhe1/uSHz3NHAU3ta/FY65kot7/3JG+zG3QNDdTFZrOt//A9hfM1So
	W6jLSfVUPuvqVgVGyAjtxs2Xhw/pB4TULOkkPHHwzRprqOgqCJjgww+tESNRVi8raa4mi1deVRX
	WlrxrVKXToyPyJ5+w0QkdmDyre8O6BrQgM/jaxWHKqmqH2iXN6DItj3NdHQ9dpMsUnmUShTXM41
	TRktExFLOfcRXFSWijw2iCTQYb5kxL+PwOJ/pI7egs1prJj6G2GpNdaeHr/LZba+syA2Fp9pBah
	8eW6+fCnBJ2ryNbcafI5P9Bmh58p7mP0vDDsYsytrlrmb1wKX4GiLFxz+IAW2leDcqbH2IQhf8Q
	n2Fqms4VkvoVmsC9DnytVmDsF0x5VsLoDkwTU9blrj7GmIKEtYnQm44cWC0LQWGiFon6qbVeGRL
	KJWmwXhQbL+2bvLPbDHgZKmFfI6RycRdAQ+XXe7cY6xIrL65G5dpCin9Qm/p4r9d3pyjk2dNKzY
	QnPbFLflxmE+RQHikej6bYwTf37S/Vc+D0yF1y/xfKEPRJJmKu2vQ9B6BJoIKLCE6OOICTF6Ml5
	YmYm+qrvf9l0EWnP7I2m/b6Qgo4hnU3Rnn7TaFlqJlM/PvK09zKwfY/hkIqVTslgZhe9d2NYFsg
	2AQ==
X-Received: by 2002:a05:6000:29da:b0:4ef:5ee8:7581 with SMTP id ffacd0b85a97d-4eff7c29bdfmr22724875f8f.23.1798394501159;
        Sun, 27 Dec 2026 10:01:41 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm36512791f8f.13.2026.12.27.10.01.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:01:40 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH v9 0/2] i2c: imx: fixes for a DMA write that is not acknowledged
Date: Sun, 27 Dec 2026 19:01:37 +0100
Message-ID: <20261227180139.1786983-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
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

Patch 2 makes a NACKed DMA write fail with -ENXIO at once instead of
-ETIMEDOUT after DMA_TIMEOUT. Patch 1 ends a transfer under the lock of
the interrupt handler, so that a late handler cannot end the DMA wait of
the next transfer.

Tested on a Colibri VF50 with PREEMPT_RT and with lockdep.

Changes in v9:
- 2/2: test I2CR_MTX instead of the DMA direction in the interrupt
  handler (Sashiko)

Changes in v8:
- 1/2: disable the interrupt in i2c_imx_end_xfer(), Fixes tag (Sashiko)

Changes in v7:
- 1/2: start leaves the state idle and clears I2SR_IIF (Sashiko)
- 2/2: keep the NACK in the state instead of i2csr (Sashiko)

Changes in v6:
- 1/2: handler lock instead of synchronize_irq() (Sashiko)
- 2/2: read i2csr under that lock (Sashiko), Reviewed-by dropped

Changes in v5:
- 1/2: new, synchronize_irq() in i2c_imx_stop() (Sashiko)
- 2/2: was 4/4; 1/4 to 3/4 are in i2c/i2c-fixes

Changes in v4:
- 4/4: end the wait only while I2CR_DMAEN is set (Sashiko)
- 2/4: no Cc stable (Frank)

Changes in v3:
- 2/3 split into 2/4 and 3/4 (Frank)

Changes in v2:
- 2/3: new, unmap the buffer of a terminated transfer (Sashiko)
- 3/3: check the acknowledge of the last DMA byte (Sashiko)

v8: https://lore.kernel.org/linux-i2c/20261226162231.1483233-1-mehmet.fide@gmail.com/
v7: https://lore.kernel.org/linux-i2c/20261225104133.1249134-1-mehmet.fide@gmail.com/
v6: https://lore.kernel.org/linux-i2c/20261224153537.321345-1-mehmet.fide@gmail.com/
v5: https://lore.kernel.org/linux-i2c/20261215182952.2883404-1-mehmet.fide@gmail.com/
v4: https://lore.kernel.org/linux-i2c/20261208181036.1795541-1-mehmet.fide@gmail.com/
v3: https://lore.kernel.org/linux-i2c/20261207172344.3616028-1-mehmet.fide@gmail.com/
v2: https://lore.kernel.org/linux-i2c/20261119134225.265242-1-mehmet.fide@gmail.com/
v1: https://lore.kernel.org/linux-i2c/20261113073250.1037215-1-mehmet.fide@gmail.com/

Mehmet Fide (2):
  i2c: imx: end a transfer under the lock of the interrupt handler
  i2c: imx: return -ENXIO at once when a DMA write is not acknowledged

 drivers/i2c/busses/i2c-imx.c | 80 +++++++++++++++++++++++++++---------
 1 file changed, 60 insertions(+), 20 deletions(-)


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.56.0

