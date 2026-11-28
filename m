Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795880286;
	b=x8u2LLcHjG72Hr3L2tSkzNGHSRiwNXnASFHI98gsJpO9VDKJGRy0bNr9dgeQ9qx2LP9j
	 PR66MbwL5bJVQv1OXFh5IsXGmHfEAtJkZeK6WqVXIum9U9AjgkIOjFkumJK/ndFS/xSbD
	 UzEFgjzrMhJRLt0+HF0QdWSKGDlHqOUIAcgzVOEUIqWoul658c/K8qiaWcw55O9DfFzrh
	 sCio4jBcuDwd4eXoTjQ/B8TTqY/sLm7JdcF4U7yTtp0QHkekeHwJDlItzK62aPq2sbqMP
	 1eHvm2rw8DhUOzlB8SF+0AdBfa/W5q34BMCb/My/FAwQc6uh9HKYBgBTFG7CnIIBjsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795880286;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=F9Zo5w5kjm7bklD1TKHSAo4xKGQdXNIAJ4TeWMgr9ok=;
	b=AY+O0N4pO40VnnpyoUDBkYXY2WMqRRSnjXuxnuv2KINx328paGjGoNwZHBK80dh1aUsK
	 Gk1qkwqUevKJG915h3kum/NdhyMmfYshUJtVO11Y3Vsfyr6Nm8xZK7dJgvp+dhLtwfHkf
	 eF+1wfPm1E1Cu682RnFaGen/G4nvXD9DJWn6+1iWd7ph0SBeRxKwYaMwN/G+V8Y4XB0cx
	 t7BFTsfk22bdjE35YDc7kfdA+tc3p5vvpX+dbCAGOTyVcyH5eS3kc4P5uZ8vJY7RtOcvH
	 Tr1PvwwFOfpRcbDY6nf1+ugUGOrm23Nu6fj/xaXTJKziPC6El+OQt2/yOhS4yRdqrgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D3yVbfDc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72D05606A31C
	for <linux-i2c@vger.kernel.org>; Sat, 28 Nov 2026 15:38:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D3yVbfDc
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795880286;
	b=ub+f6aq8awt2HcQ0gU3OZI8cisI7SCAOiQd3oglyrUuEIOmZmt01w7Z6duZa4OXEu2N7
	 Y7Tu2na7b3s2mWwkElIuHr4jGkcRGF9hU/yjP/W7jwUBU6FCNASYbacH94YFsw0dxEWGC
	 D9Ta58e4MipfOA7JVU31txkdtSOegmVpdGsmmFfoKF9zjmSObjKROlze1yBkCNXEvWfYt
	 bDjUbOcQDq+QO4WIvhSn8q1U9T00U0yPb2GFF0jyz+uL42JCC3ontabJCOg1DliCAeOx8
	 Mrjm+SYCkka+qlEvfwEAZJ6XXWH8uq1i9mS+QMtbS1Vv9Lsy4iVA7FEn4H03cYeywBw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795880286;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=F9Zo5w5kjm7bklD1TKHSAo4xKGQdXNIAJ4TeWMgr9ok=;
	b=3QQLH9mykbyycvPyqbZ+dWWQtb2VkTt5Dt9FA8utSKxF2DdfhdqPdtRDAcLP5blZDzp8
	 i+GIVyueCKQdBiNw97F22UUBndW4w5o7cxV/u5Qa1Ue3mrvSUIrPx/ExrjFhG6D+bCRi2
	 U16Fa48g0gGhjPaG/lkOgcJNpuXK2MkTK1Lt3/k2N4usoOf4WXmwWxNgXVq/N/KofqjfV
	 HeSwFwQysmHQdDmr8zX30a2D6WeentPlxRMxUBU1cJ2AIvU58G0IVWQHHj9/i4QGrOAkL
	 2FXfGRJhqJ/3fkUs3RDulyEtQX3aiFU/ut59q8eN9t5XEo1nm7r9hwXx8bmC40I5DbQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A1D061F00893;
	Sat, 28 Nov 2026 15:38:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795880286;
	bh=F9Zo5w5kjm7bklD1TKHSAo4xKGQdXNIAJ4TeWMgr9ok=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=D3yVbfDcgOQT0wLeAsLk36qu/BnWWmmtAwvNPVJvwZfBeyh4VAlDFnyM1GdaDGZij
	 jarMw3kPNImOSoyDP5W+g8D6zZ7rsjDU+ZvTwTw9BywCXW5by8MJYUYq/eKDNVgDF+
	 kWCVVStcBqrdVNbGmwuiVPg8513Lsbn6lO2GAIJ2+t26kkAqtxcboXRldyq6GLUTQP
	 +6pgUV3NvuB9UGIXeH0fMwpFw31yLntu8eI3fGCfLsgo5CawesyiqFNsYb3lm/qFsL
	 +wtyJ/vaFP1OHb7w7PFHUHnN6KnOpaWA+Y4Bevr8RVbZa/IPwU5upq6BisGfMoeFIo
	 C9yVpJJbHMUyQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 00B514E12F;
	Sat, 28 Nov 2026 15:38:04 +0000 (UTC)
From: Felix Huang via B4 Relay <devnull+akafelixab.gmail.com@kernel.org>
Date: Sat, 28 Nov 2026 10:39:24 -0500
Subject: [PATCH v3] i2c: diolan-u2c: Use __le32 when reading serial number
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
Message-Id: <20261128-i2c-diolan-u2c-unaligned-v3-1-a1343865404b@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42NzQ6CMBAGX8X0bE27ID+efA/jobQLrIHWUCAaw
 rvb4oWT8baTfDuzMI8DoWeXw8IGnMmTswGS44HpVtkGOZnADARkUkLOCTQ35Dpl+RTOyaqOGou
 Gw7ks0WBRqBJYeH8OWNNrU9/uX/ZT9UA9Rl9ctORHN7y39izj7o/MLLnkQicZyCrPSmGuTa+oO
 2nXs5iZYS8qfoggiHQmoFB5WkNa70Xrun4AOT+BvhsBAAA=
X-Change-ID: 20261127-i2c-diolan-u2c-unaligned-2599ede88a92
To: Guenter Roeck <linux@roeck-us.net>, Andi Shyti <andi.shyti@kernel.org>
Cc: linux-i2c@vger.kernel.org, Felix Huang <akafelixab@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795880364; l=2009;
 i=akafelixab@gmail.com; s=20261128; h=from:subject:message-id;
 bh=nFFfjDOwR/ESphf3Pfj3xpOEG99vjKOKWw9a9fqH+oc=;
 b=PmERjXF6uV+F4F64XkCHTFLZZL/f2reCSx+ieI3NkI9rquZ7W28b3lVWjCsCGvVSDzwDsj3ey
 S3tGrbxWqjiBKwfk/OHFeDAmrixR6w8RkW9rzY2Z4w4zyxwDgFofTjq
X-Developer-Key: i=akafelixab@gmail.com; a=ed25519;
 pk=Axl3BM1UWa+m0/AWcEhRIdIk/WY9FnY4wZkyQn64uVY=
X-Endpoint-Received: by B4 Relay for akafelixab@gmail.com/20261128 with
 auth_id=1670
X-Original-From: Felix Huang <akafelixab@gmail.com>
Reply-To: akafelixab@gmail.com
Content-Transfer-Encoding: 7bit

From: Felix Huang <akafelixab@gmail.com>

Sparse reports:

  drivers/i2c/busses/i2c-diolan-u2c.c:290:26: warning:
  cast to restricted __le32

Cast the serial-number buffer pointer to __le32 before passing it to
le32_to_cpu(). This makes the byte-order conversion explicit and
silences the sparse warning.

Signed-off-by: Felix Huang <akafelixab@gmail.com>
---
Changes in v3:
- Cast the serial-number buffer pointer to __le32 before passing it to
  le32_to_cpu(), as suggested by Guenter Roeck.
- Keep the serial variable and do not use get_unaligned_le32().
- Reword the commit message to accurately describe the motivation.
- Link to v2: https://patch.msgid.link/20261128-i2c-diolan-u2c-unaligned-v2-1-c6028a74f24f@gmail.com

Changes in v2:
- Reword the commit message to accurately describe the motivation.
- The serial-number buffer is naturally aligned; do not claim that the
  existing access may be unaligned.
- Focus on fixing the sparse "cast to restricted __le32" warning. 
- Link to v1: https://patch.msgid.link/20261127-i2c-diolan-u2c-unaligned-v1-1-0c3621b7690d@gmail.com

To: Guenter Roeck <linux@roeck-us.net>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: linux-i2c@vger.kernel.org
---
 drivers/i2c/busses/i2c-diolan-u2c.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-diolan-u2c.c b/drivers/i2c/busses/i2c-diolan-u2c.c
index d502f6e47..77471011f 100644
--- a/drivers/i2c/busses/i2c-diolan-u2c.c
+++ b/drivers/i2c/busses/i2c-diolan-u2c.c
@@ -287,7 +287,7 @@ static void diolan_get_serial(struct i2c_diolan_u2c *dev)
 
 	ret = diolan_usb_cmd(dev, CMD_GET_SERIAL, true);
 	if (ret >= 4) {
-		serial = le32_to_cpu(*(u32 *)dev->ibuffer);
+		serial = le32_to_cpu(*(__le32 *)dev->ibuffer);
 		dev_info(&dev->interface->dev,
 			 "Diolan U2C serial number %u\n", serial);
 	}

---
base-commit: f4585067150b85e33f60876149a6e742928da75e
change-id: 20261127-i2c-diolan-u2c-unaligned-2599ede88a92

Best regards,
--  
Felix Huang <akafelixab@gmail.com>


