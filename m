Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795937331;
	b=k4kviB08k6dvl25kmU31qaKrGZdL/eDTNACJfJkrpPSgUcUCwphE30DMqbmwQbwRA3Xn
	 DMXJOZK77IG4SNv26pIGo4HTybqvz/A4QEoAWcUnqJcoLw1F9qx+5B1/o2WPJWvwVFfLl
	 rK297QP6yhC0fXuIvqfGp607F1LT+ZPwdlSTzYFMZAerTphRp/M/Ouci7ApgxpSqrAsJT
	 dxkTUgovmP/uS+8vfHmOajyDutFd9h0WQS/3C6USf9VZvvCGnEdO/YaFMnqgfHWmlKc+J
	 8INL6LQpEVz8FtNL0e8LgkppNhZ2puCDKLFpIPhwjcGgAQER6z9BxiM3Azoa5H9nooA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795937331;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+41fykSdnmYLQgEO+6q71o5xmB+hipSdOI2SnpOF54w=;
	b=Vb9lQP0fRJvk+Tds4LnPw/Wcgo+pgP1Njnih1NmEJcZhKPo5rNotmBoJzNquBKPopTst
	 b9Wi82Loe4MBxW0gOD5Z4D1Eisu2vazQhXsjczIShZcF68F+MxpH8YiX7J9CZJvNqTfcx
	 sgnCjapCsKnd67jNkpxD75ZDzGXCTmmkNbUon6wzlt6FVjBrKYIHISLFb1A4Su/HZi0h6
	 ka2fII+6Fr/aMkHamuQk8u4vdG96PieU8vkyHt7IpRK0gYSjGf0kGe30fnzxEVueemq+c
	 xKZLdvzZ6gCJYHKY8AIKDIUBiuUWYW7cc6y5cOR/9J2qVAkjisPP+hNa3XWWmFOdm3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KX0RQf2v;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2D66606A31C
	for <linux-i2c@vger.kernel.org>; Sun, 29 Nov 2026 07:28:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KX0RQf2v
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795937330;
	b=YrphIb7c2hjboQZtveEqTOp1EEGGxPa4NV6F1FAYeKpSQtARUl+H4uLjLH+xEbK/RmUp
	 DAgJHi+kpeL8PO3CsE8UXjlRjWehjfSeq1BZYQhRKfQacWUPjPqRhX6CJnMb5q/p1WA59
	 H1memxZtnI5Wwji2k525qFE7/hm5TQCEfe5yMTJW42i38Zz+NZYifkoEOr+Q5oiBbTZCS
	 UKERDIJsOlLaJiYoXIBKwlxM0E7oF2CO2DRS+9szEZLocDckHvlXJoFHxXr1ILRkTKmfe
	 zFsTHVh5YDqhyPzx9cmp4ggMo1qdQR7bTdztPq1uz980Wo5ZxG94P0743lr6ssSiXKg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795937330;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+41fykSdnmYLQgEO+6q71o5xmB+hipSdOI2SnpOF54w=;
	b=GYv8eZoFsofjNM3Y2G/UgzTNcx64QC0XlmMFG5ND7QapCvrO+HA6OP35Ym5a4E526VUo
	 h335pYAyzPWaaZDuQstRJKjgGrEX2vFx9Z/W5iUYtLzTCJp1Q5XlXtwQ27+14ykEq5KSb
	 imbjlb1ZtS7+zCHcj7HjirM7cvzpXd//gYwqOJjVYYE9CkxShGeGy6EdttoSosS1x1PSs
	 Ej3u8afqTvRo8K+yi+I2V1xAxgSwNPtALTRmgi0lwQTBq4Flab6wNxG/8XUeuYrJVpuYa
	 wPNmoVN6aKpZgPWqq750UPCf9SBBP3dGctCUP5DFVyvljf6CVNg2EulouIuaGrFmYkw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 469461F000C1;
	Sun, 29 Nov 2026 07:28:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795937330;
	bh=+41fykSdnmYLQgEO+6q71o5xmB+hipSdOI2SnpOF54w=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=KX0RQf2v40vuVgkSPRoRXIVhVLkJy+pgqyx30yL0+boUlFro7FJ+wjYnTxTGD9BFF
	 v8Tc3jNDDTjMUFMLDnGEf/yOUsPcj8owE1ClJ+JJB25zINzt0PIM3ewza6Tinb1x+1
	 UqVXwtjBtO6XNq8McIF+c2z7IyFufrsV5zt6Dh3j/N6CYlGCOZKC3NvVYcjp1X6xdH
	 t+mPSMLyFkK6Vi50Jzfys6I3I1nZ9xPVG2XDztITuxfcAOaviTKdxeqS14RaYlFuHf
	 28c52PgJ2LtfNNuzLH14pSlymOOUzhlFJ6pWvKmny0c92yA8knKVM7NtZOszFbpxYg
	 OdR7bMVbUgvJg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C848B4E390;
	Sun, 29 Nov 2026 07:28:48 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Sun, 29 Nov 2026 11:28:45 +0400
Subject: [PATCH] i2c: iop3xx: Delete the adapter and free the IRQ on remove
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261129-s2p-d14-v1-1-10505712b89f@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMyw5AMBCF4VeRWWvSC4pXEQuXwVggHUTSeHfF8
 kv+czwwOkKGMvLg8CSmdQlQcQTd1CwjCuqDQUudKaULwXoTvUqELKxJTW5lbg2EenM40PU9VfV
 vPtoZu/2dw30/Os1lvWsAAAA=
X-Change-ID: 20261129-s2p-d14-097353870873
To: Andi Shyti <andi.shyti@kernel.org>
Cc: linux-i2c@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795937328; l=2046;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=oemNL5dFT+xnY5QM63ZSBceEUjB+0ckPwmgFsixV+CU=;
 b=b/BGi1LUe/knjqbavXldfFoI8bpCtwr7bAzLQNJeCUC97/hMpEGOMW3L6cdrMgfV39tUzUvir
 JxokU/N5fj6AZ8pxScjBhP2SDnXNBicO/IV/8RY2XYKsiMI50tcebD7
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

iop3xx_i2c_remove() frees the adapter and its algo data with kfree(),
but it never calls i2c_del_adapter() and never frees the interrupt
requested in probe. After an unbind the adapter device stays registered
in freed memory, the interrupt handler stays installed with the freed
algo data as dev_id, and a new bind fails to request the IRQ.

Delete the adapter first, then mask the interrupts as before and free
the IRQ before the registers are unmapped and the memory is freed.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
Found by checks derived from the spec2patch kernel API specifications,
with the help of an AI coding assistant (Claude); I reviewed the
analysis and the fix.
---
 drivers/i2c/busses/i2c-iop3xx.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-iop3xx.c b/drivers/i2c/busses/i2c-iop3xx.c
index 4c67c5d18f34..cdfe2a5c7d95 100644
--- a/drivers/i2c/busses/i2c-iop3xx.c
+++ b/drivers/i2c/busses/i2c-iop3xx.c
@@ -392,15 +392,20 @@ iop3xx_i2c_remove(struct platform_device *pdev)
 	struct i2c_algo_iop3xx_data *adapter_data =
 		(struct i2c_algo_iop3xx_data *)padapter->algo_data;
 	struct resource *res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
-	unsigned long cr = __raw_readl(adapter_data->ioaddr + CR_OFFSET);
+	unsigned long cr;
+
+	i2c_del_adapter(padapter);
 
 	/*
 	 * Disable the actual HW unit
 	 */
+	cr = __raw_readl(adapter_data->ioaddr + CR_OFFSET);
 	cr &= ~(IOP3XX_ICR_ALD_IE | IOP3XX_ICR_BERR_IE |
 		IOP3XX_ICR_RXFULL_IE | IOP3XX_ICR_TXEMPTY_IE);
 	__raw_writel(cr, adapter_data->ioaddr + CR_OFFSET);
 
+	free_irq(platform_get_irq(pdev, 0), adapter_data);
+
 	iounmap(adapter_data->ioaddr);
 	release_mem_region(res->start, IOP3XX_I2C_IO_SIZE);
 	kfree(adapter_data);

---
base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
change-id: 20261129-s2p-d14-097353870873

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


