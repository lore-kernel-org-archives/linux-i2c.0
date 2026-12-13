Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797131849;
	b=5b/t3IRvbZfZYwEY/h65C9dgCHXtLAZANzcEcTLqFOffQ0toy82kdTFBEh2C3Xt+pE08
	 BzSsMWfiyBfuhMxPwbtTpGVK+xJOoWhdV8pOFF+KVYDwcpwsyaTk7DvaVH4MmaH373nJ5
	 6/JxRya1VnkfvhTWD/Wgbkl3MZvzisIn8Dj0gfc1LuGT5TIVG0kC4QDW8zM4vU5HyzC8E
	 2JMMnF7gaZfFOEeC0LrvqNi38QlPfXR/LqYFs/f3IKMNDhjg4eDqGx/jSsnObsbcyw92o
	 uzPPaJybC3O2+hKOgivNsRNNeWsFtD96YZQxn1qroQO11am6Ph7Y8dReMRPORCylFtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797131849;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=GCgjVeJTcu1SPp4HSsheEWWQV9n6kZqh6WXhT3BABFc=;
	b=B8sGO7ITV8ln4ZZqm86IIJr68oQF5uk7xggO29NVLocCVjn9JEblQrZfaMq+q3ZKx4CV
	 RRjnT1hkvFU2uWPQztb9pHuJeEK3vNScb9du3qhqImzc/MVJ+3cfK4jEltR/NkscFoKmN
	 i1u7XvV500ttUflBVaLRI4xrwkyFWb/ntMQDg9fFw2OIz0t3EqgqNSFKwJ6nmwBcnCjRB
	 n4WRwpgyY9VsHDBmhL98+fsL/sxxY3zk24R5WrVCtcvGE1C0v4/a2aT1ZNUc9kFR9jla+
	 v2+Ah1JnVURp3gTj8wrFAFpe7husTrJqCPY00aE5M6XFuLcI6jDMPTgXirH/LafRneQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=jVRiszsh;
	arc=none smtp.remote-ip=203.205.221.221
Received: from out203-205-221-221.mail.qq.com (out203-205-221-221.mail.qq.com [203.205.221.221])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEF63606A31D;
	Sun, 13 Dec 2026 03:17:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEF63606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=jVRiszsh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797131845;
	bh=GCgjVeJTcu1SPp4HSsheEWWQV9n6kZqh6WXhT3BABFc=;
	h=From:To:Cc:Subject:Date;
	b=jVRiszsh7ULGR8TlZ9SWtMbQUPDL8CfAYRlTmczYXs/rczzAWUtTyeHzzTyXajc4j
	 NxdINLiy8h+M461hD0CZgT6PoKJvHhk2plVFwmaLLyR2d4ZBT2QYOQVhkI+OZzwsZP
	 msG5i3+NAjV1lfpZ9Xh+QrUqckQx7YMPc7lyF1J4=
Received: from inspur.tailcf5bc0.ts.net ([58.206.232.74])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id 456A8C1C; Sun, 13 Dec 2026 11:17:22 +0800
X-QQ-mid: xmsmtpt1797131842tsnsviurh
Message-ID: <tencent_B387E830B62A8F6BDCDECF2E243358B7CE06@qq.com>
X-QQ-XMAILINFO: OPDQNGCUQ3qL6TfbgP+a2GeiLhi3USQAMb2qZSlCv0DzfhsB/AH/sMvxosV+OQ
	 V+/fKH0d3JNomNiShwx8JxVIUNQzDkj+s1BGNCHlXyObwetSSMH9H0gaEOI38UY+mybDxMX//ceC
	 mIWYWS9yMf/RDr/5dxZv/VbOD6p+gl8azZPFPYiYtmwpV2n9NVq9K25FQXwhcJEh141sHZ4yAukh
	 sJDLM/brSp8qLp7Gqn135gV6A8uUwJ7ySj9OMtLud0NyZNhHqr2Ql9vR2MKzKMpwK5edc1UHWWda
	 UVBLjRUPzvZ2aYIQM5WECFbj5MyShXDh1yHunr4Zr3NBE8SDoaGT4V/klOqS+tEq7v62aKWQ9Z7D
	 emjIJjNqn4epG+cjNF3QFxEp768yo4a8739G5i1Wv+DLvBqGNBRYzhrwIYlGGSxcBbjMD3Ws9+fS
	 csgkjkrSuqvq+wE3040KjNsOWi4QjR2XywRvRsGKO6hlkEZ1PQB9lCNlq/ulQex0V8MfdeAWda7S
	 imPxJWPJq0hJWTgJb3/XcFCDKAP1UjJUB9+JSmPhkQfM9WCD4oeImdbaCdiuZhc5yGuWlugnwtE3
	 pp/GveAaF3pGEmkpYs4vGVSV6Y8aFoCGGxawtKo6H+A9ohrM+uylg2r0aWBDl3ba9oYwwxYHH6iB
	 +drWqkLWN1de/ME8pnLOAQkTZrLjZ//ZBZs0uwW+rKoKqZL87yuubRKRhNYpBamDeElqXuhURVGB
	 u//vQSXMnTyg5EiWIEfMIft+yKFCT0pz4+gaUB1vcBsIGiCmLhM0+vf2m1KPge4e+cOpK6xu5XUe
	 0l5ptCRH3tLUHe70Ebwg8TgYK+IWsooUbS2wVNV9TcF4vSwYxgLE4gOYsO68dlqsJpfJTb/Yuv1u
	 WGneASv9+SdD9VfLUieVou7hLyhSURJ3Ng26Wmj5/i2QisdpxClFT+9ih3vVcru4iwZVBkIZYJ1J
	 uwDtb3LbliiQurpFe1uxoYhhWjBXQoE4QD9CUzi3/3k0dEYAwCyLIvhJOggWkxM3ufw5x+hm59oX
	 XsyIeZXmcK5uKxczBTVFSJBGeJBqlvrVI1oCXP24NIuCk0Q2XEhuXfuKuJpwjmwGkeHNceDavXUZ
	 jIJPZSfCr/XnMHGiQ4UBIFIgI5mg==
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Lingfei Cheng <chenglingfei@foxmail.com>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>
Cc: linux-renesas-soc@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	=?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Lingfei Cheng <chenglingfei@foxmail.com>
Subject: [PATCH] i2c: rcar: unregister IRQ before releasing DMA channels
Date: Sun, 13 Dec 2026 03:16:59 +0000
X-OQ-MSGID: <20261213031659.3757756-1-chenglingfei@foxmail.com>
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

rcar_i2c_remove() unregisters the adapter and releases the DMA channels
while the managed IRQ is still registered. If an interrupt handler has
already fetched a channel pointer in rcar_i2c_dma(), it may use that
pointer after the DMA provider has freed the channel's resources.

The following KASAN report was obtained with a synthetic R-Car Gen2
device and DMA provider, with the in-flight transfer state
reconstructed after rcar_i2c_remove() returned:

BUG: KASAN: slab-use-after-free in provider_prep_slave_sg
Read of size 4
Call Trace:
 provider_prep_slave_sg
 rcar_i2c_dma
 rcar_i2c_irq.isra.0
 rcar_i2c_gen2_irq

Allocated by:
 provider_alloc_chan_resources
 dma_chan_get
 find_candidate
 __dma_request_channel

Freed by:
 provider_free_chan_resources
 dma_chan_put
 dma_release_channel
 rcar_i2c_remove

Call devm_free_irq() before rcar_i2c_release_dma() to ensure that
any in-flight interrupt handler has completed before the DMA
channels are released.

Fixes: 73e8b0528346 ("i2c: rcar: add DMA support")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: stable@vger.kernel.org
Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>
---

Built i2c-rcar.ko and tested it on Linux 7.4-rc6 with KASAN. All three runs
with the unmodified driver produced the report above. In all three runs with
the patched module, the KASAN report did not recur.

A reproducer is available privately on request.

 drivers/i2c/busses/i2c-rcar.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/i2c/busses/i2c-rcar.c b/drivers/i2c/busses/i2c-rcar.c
--- a/drivers/i2c/busses/i2c-rcar.c
+++ b/drivers/i2c/busses/i2c-rcar.c
@@ -1257,6 +1257,7 @@
 	if (priv->host_notify_client)
 		i2c_free_slave_host_notify_device(priv->host_notify_client);
 	i2c_del_adapter(&priv->adap);
+	devm_free_irq(dev, priv->irq, priv);
 	rcar_i2c_release_dma(priv);
 	if (priv->flags & ID_P_PM_BLOCKED)
 		pm_runtime_put(dev);

