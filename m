Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798569533;
	b=US2gmo84VR2FIjSWQMb5hopBuAMHR4DX45KBtZ9+7/af9jebgruLslHrWE4syRgii4ZB
	 9ypMPKyGNP4WpPoMZha+/C6o3QlnLzfZ30MJHH1OBbFhoEHnWrbREFWuLdW4XvD5xL9h+
	 ahNYAbYT3NhRo0mhhC5D6jy2Ss7I6Al8y+L0R9h0rZUJTpechVhYRs4eqmXQF/XThkqCZ
	 vdzYw/ODN+32q78YU9lvhjs1aeQ1rhoHwHSDixUe66BM2vvAi0ncsQMMJx4pj63w/HQTE
	 t4wat4Yx4c8X7iUe+ReGWCKKUu3zNVE48ucbMSKU6diV6vMtHxhOWviHOczEAD4kgKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798569533;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-Mailer:From:To:Cc:
	 Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:
	 Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=mvly5UeaEhSN5z1wFn7XrULEzCqhlUbs99VsMxaExm4=;
	b=yOXAC32WIm8ETvoqMhWdXOASgB79mbTkwJGeozelOKDvW1c47EJYgKkdPOe5wxVfDOEZ
	 qSDzbzZHfSbSt6sP7Ejr6jDG1W9o5k+vbK0DfC8LpR0m1e4Jnd6p6D7fmk+WHByhl6nou
	 OxF5Pc2BLM5dEwItEZnlivA6TLlioMmR+SIb3E31oiUEORk3e7dVGKNR+5w0UWgc12WW7
	 OCgjnQpMIt3Zv7DHTB3LqbvDQmFtMMyx/6B+PcmGdP0sL06iu9puQXxy9CTegkTrXvdoZ
	 AKaHCoEehddSl8ATJRTelGQZqcRIV8YEeFHQZhP++Vu0Tkmbtz9XIKSz19H6xsFMdyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fqwqf.xyz;
	spf=pass smtp.mailfrom=send.fqwqf.xyz;
	dkim=pass header.d=fqwqf.xyz header.i=@fqwqf.xyz header.a=rsa-sha256 header.s=resend header.b=ncyyhsQe;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=rufPFrHo;
	arc=none smtp.remote-ip=23.251.234.57
Received: from e234-57.smtp-out.ap-northeast-1.amazonses.com (e234-57.smtp-out.ap-northeast-1.amazonses.com [23.251.234.57])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B306606A31F;
	Tue, 29 Dec 2026 18:38:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B306606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fqwqf.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=send.fqwqf.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=fqwqf.xyz header.i=@fqwqf.xyz header.a=rsa-sha256 header.s=resend header.b=ncyyhsQe;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=rufPFrHo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=fqwqf.xyz; t=1798569532;
	h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=0cK5OEX4A52mkA0J85B7+ceRH1DJ6DvgHJW3YUuykQ4=;
	b=ncyyhsQeqYGFu9BBa8pz++IHwDa5euQKW5ArTuNWQ07P09LiVb7Q+SBPTRIy0aiN
	6Z+dHQa8tQn+XktzYIIZYFjOmX31RhMlJhdn9jCsDDrBnsN4w4/w0sVNQzbTvFWlxYC
	486ND1EJD5wo1osc4YQhThFvvs5qhQEsAdic34go=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1798569532;
	h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=0cK5OEX4A52mkA0J85B7+ceRH1DJ6DvgHJW3YUuykQ4=;
	b=rufPFrHoiYEy7qhuDgOiyBovQAN2IuQnCvjixmuRIYZH3LHB/87eVIAOorfaSNkE
	XFqa70BybN6cy1PIhwicKzj/vKDCiZVoxlUlH+YxP45oo7Pkn0SLeTRBX5sZSLv5Zc/
	6r/q4jbZ002Jap7b7l8LWZLK1Y2gUP9y1WRDfiyQ=
X-Mailer: git-send-email 2.53.0
From: Jizhou Tong <fqwqf@fqwqf.xyz>
To: loic.poulain@oss.qualcomm.com, rfoss@kernel.org, andi.shyti@kernel.org
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	vladimir.zapolskiy@linaro.org, linux-kernel@vger.kernel.org
Subject: [PATCH] i2c: qcom-cci: Initialize completions before enumerating
 buses
Message-ID: <010601a2c3191937-7a26cb00-1a3e-4b85-9515-110dc3653d24-000000@ap-northeast-1.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Tue, 29 Dec 2026 18:38:51 +0000
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.ap-northeast-1.6BGMgStFQE7EJYq5syaCRzdneEHVt/+DAaGDrqUmDs9QLO4/SllUBZ3fHvnZ8rcAX/3IjUyTRgi5JFZsWrikFHwlPJqCkqEMlxDFM4JXh+ycxH/J5Tudg5bGdz6h4331g1L1EFsGR8kuYNfGLsrxz4Nym4YXoPcZxeVkrHry4Zx21n8vEVLEjc7s+OCM8PU9:1.ap-northeast-1.DTXDV/V9GPBWozcllKo8innbNB2qs2O/3F8XZSzd9ZM=:AmazonSES
X-SES-Outgoing: 2026.12.29-23.251.234.57

cci_probe() initializes a completion only for each available I2C bus
in the device tree. However, cci_reset() always waits on master 0's
completion and cci_isr() signals it on a controller reset.

If only i2c-bus@1 is enabled, master 0's completion has never been
initialized when probe resets the controller. reinit_completion()
only clears the done counter, leaving the wait queue uninitialized.
Both the wait and the reset interrupt can then dereference a NULL
list pointer.

Initialize the completions for all master slots before =
walking the
child nodes. Keep adapter registration limited to the available=
 buses.

Fixes: e517526195de ("i2c: Add Qualcomm CCI I2C driver")
Cc: stable@vger.kernel.org
Signed-off-by: Jizhou Tong <fqwqf@fqwqf.xyz>
---
I tested the probe loop, cci_reset() and cci_isr() in an arm64 QEMU
guest with lockdep enabled, using synthetic DT nodes, memory-backed
registers and a timer to simulate the reset interrupt.

Before the change, the test detected an uninitialized wait queue
both when bus 0 was absent and when it was disabled. It stopped
before the unsafe wait. After the change, all five configurations
passed 32 resets and a timeout test each. The other cases were bus 0
only, both buses and a single-master controller.

Both buses are enabled on=
 my Surface Laptop 7, so I have no hardware
reproduction of the bus 1 only =
case.

I used OpenAI Codex to check the reset path, prepare the patch and
commit message, and build and run the regression test.

 drivers/i2c/busses/i2c-qcom-cci.c | 6 ++++--
 1 file changed, 4 =
insertions(+), 2 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-cci=
.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 8e1b669cae..7ae1cdb78a 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-c=
ci.c
@@ -682,6 +682,10 @@ static int cci_probe(struct platform_device =
*pdev)
 	if (!cci->data)
 		return -ENOENT;
=20
+	/* A controller reset =
waits on master 0 even if its bus is disabled. */
+	for (i =3D 0; i < =
ARRAY_SIZE(cci->master); i++)
+		init_completion(&cci->master[i].=
irq_complete);
+
 	for_each_available_child_of_node_scoped(dev->of_node, =
child) {
 		struct cci_master *master;
 		u32 idx;
@@ -720,8 +724,6 @@ =
static int cci_probe(struct platform_device *pdev)
 			else if (val =3D=3D =
I2C_MAX_FAST_MODE_PLUS_FREQ)
 				master->mode =3D I2C_MODE_FAST_PLUS;
 		}
-
-		init_completion(&master->irq_complete);
 	}
=20
 	/* Memory */

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
