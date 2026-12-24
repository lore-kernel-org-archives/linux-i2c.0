Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798101363;
	b=EKxFXOK29IKKtb1AAiSf5MsUkKDlcX9pHABtL4zm0U4z/jwRdGLPUGX2JsNbdbawCaoy
	 kQuU5tbQOSRp7+r3tLGQBEvY3hqWAYfQf78cU+NbatUplpWAlIYmoc12kJpzwfasjid4a
	 f2fr69ZsObY1C1IpSaMG5Sfr74FncRUdoxzRZWerGV1+kWiorF04iS/rQDQc7LdNIFL9J
	 tdW1OZauiCBNAKYUBnt35dM99TCu61CfWf6LwqJuBUriK8EEl2V79XYgaS/OLmKF1hPVm
	 b43noHX7zjeeb1KibIQsjPKHpYiIJqtD3oEyfdDPjdtg1hobrXuboR2igxMbz729HkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID;
	bh=JXpE4g2xNJUlCEHoSx2Rr3oCA5kZjDWMcjHPaGWRToM=;
	b=tjXJcL6QH30xbkEBH9ZR4V5AoLHgvewCfuGLVYUHXVyXmY/AbAyGgSvFKCfQOVJI8Kj2
	 jo8eh9YRTJJ/G5lPdL3UJawFpBG0Xkdj8KT8Efl1E+5nlsD2CxHE/2+lyfY9rFksJBvnw
	 HQjot92tcdtBuQN673rvJqK4EOp8G5vN75RKJfFp07iM4amJnflsxukuXg6gw9BatfQoX
	 VFIlmKg1wWXlLXY+Wm834tZrBFbA4BUh+k6Sl1O7fRQwQ28FyMKvif+cIU+Exu3y1N5uS
	 e/9lBXLtLWzynY8hb2knoSsaqRL5caOcJjQa+Tb3H0oAWMsJ0jdW1Xiw9cmmHzEnLYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="sC/y6O6V";
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FEF3606A31A
	for <linux-i2c@vger.kernel.org>; Thu, 24 Dec 2026 08:36:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FEF3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sC/y6O6V
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b9c5e97dbfso1606604a91.0
        for <linux-i2c@vger.kernel.org>; Thu, 24 Dec 2026 00:36:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798101362; x=1798706162; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JXpE4g2xNJUlCEHoSx2Rr3oCA5kZjDWMcjHPaGWRToM=;
        b=sC/y6O6Ve3pYkauG5bbNA51qSSqEUVxZI+6gqdvLCs5Ps6i2T0gf6/qZC/uketCIrw
         mC4qcuwrYjpIpVTyQgTKxYNNFPfuWu8VpDe1myebRht9cIUIRcdjGlO011ixImhZnKtw
         C4TXC+L76fJ/Cxjtf/Bf5vSxnG59o3Ih7FJm7CrGuSVGDRHGMjj1xkvwlCuG/K3iVCVN
         lU9mqOZ9xDlrEd/Hn0coqUbD4MXP7KJ9zLS6MF6jcnA0mg2c5j0L3FtYwvpJYER5bgut
         4Eev48NWSqGYsmGBnqXwGcIXvqxNzriTwkjbu/wF9rhIzCv9B8AmbnN7P1ZeA7aUR1yI
         UMsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798101362; x=1798706162;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JXpE4g2xNJUlCEHoSx2Rr3oCA5kZjDWMcjHPaGWRToM=;
        b=MDXkg0VZK3mK1C1fIfFmg57c+GUTU2JtR3fi73TUc7ItpMULcAmSm9Zt4A9WRUgq9B
         O1/tDBDckmx6wVr8Hr/rj3E0xfYqSmtk+/sNEMEAnZlqeUkoJ6WidjnUNWaJWlnN/mKX
         XQznmSFOttRttY+R+3yqKrzu9lfCckdiKv/SFchfRs4peb59HFCXyw9GpKZ2xOsHGYAa
         Vk+7sik1C+qx/a/1vgkaf34hdQUlfFftmnQ/02CTkQjw88Cx53GzcvYi/5jMX4+DlLmC
         gNplHhLwCDaUghGlH+vJKFkM+TddSMez3k/jrLwQPS5UrPFA0TtQTS1u8CFM6ojKYSvN
         pdew==
X-Gm-Message-State: AB4q+uFZ1rLgCE0OrBIFEUl+pLavUDNwnyXJVkY12eb27DEVEbgILLTa
	4KHYWI74gbmsFVXCxxyrdRyMXcoDoLye7DB/0ZXp0jowwSK3gbH82sr3
X-Gm-Gg: AZFdTZeYWdu5bCOP4Owkfp6S3jgS4Ybnxpv60j43KdG83q4StfDHubBVIVn6vcSELsu
	0bBmC8Q0n/+ldEJl6Te3aKhJpzm0vMV8LnK5mtHDaXkSu5hDm480G1faLfrPQ0cj66wCcxWIrpq
	U5A3axxKTOPhyg53j8kZ0Bm5PDTK8Gsx7qkqCbp3VEqeKQe0VVmISjMvaAcclwZVYdrhR606BMb
	oC2j6Qd6+z/Cp5FInQO43wIYWivU0c7FPGAi8/tkR10FuHkdZK99cd1uw+FPmK+Iq/QIG84gS71
	sGPzrPeznjsQqtk2D5TX9VXvqWBWKMLAVECcJnG3LFR9kgFb4DGIBnwZaXoCMI/RuUJFHozMwy8
	G+C+vHJvasAW+BLh53tX8fwrdmmvGiV0iLdhXxEr1LuopK+zjODtCJn/9ceXqE5HEvfKPon8kn+
	t6rUqGUYeotv4lqqBbuNfgRNiPoB1ByQyhhXEtJ/P4mivTkBo9mmoaK3Ps9feqhHpsDUCiarXRI
	D8k3boYO/+cfYpB9KrRwamVNN+r4MLyFav1ZGS+sglZjtmHgoN/qgTX2D8666LeILs7NH2LNmKf
	+tnDziqbKBq3r9CS0BW/sQNGt8Ec1+9TInJvJ2Mod7619HllXAYSK4tgRl7NMg==
X-Received: by 2002:a17:90b:390d:b0:3b3:c4dd:5437 with SMTP id 98e67ed59e1d1-3bbbaebaecamr7778874a91.5.1798101361940;
        Thu, 24 Dec 2026 00:36:01 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd23eb2sm26539327a91.1.2026.12.24.00.35.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:36:01 -0800 (PST)
Subject: [PATCH] i2c: mxs: do not lose the PIO write timeout error
From: Alex Guo <alexguo1023@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>, Frank Li <Frank.Li@nxp.com>,
 Sascha Hauer <s.hauer@pengutronix.de>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>
Cc: linux-i2c@vger.kernel.org, imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 08:35:46 +0000
Message-ID: <179810134672.3851652.11375953707023840426@gmail.com>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list

In the PIO write loop of mxs_i2c_pio_setup_xfer(), a failure of
mxs_i2c_pio_wait_xfer_end() only breaks out of the loop. The code after
the loop then sets ret = mxs_i2c_pio_check_error_state(), which returns
i2c->cmd_err. For a plain timeout (CTRL0_RUN still set after one
second, e.g. a target stretching SCL or a stuck bus) no error IRQ bit
is set, cmd_err is still 0, and the -ETIMEDOUT is replaced by 0.

mxs_i2c_xfer_msg() then reports the failed write as successful and
skips the mxs_i2c_reset() it does for PIO errors, so the next message
is started on a controller that is still running the old command.

Jump to the cleanup label instead, as the PIO read path already does
for the same failure, so that the error is returned and the controller
is reset.

Fixes: 29faeb388a1a ("i2c: mxs: Rework the PIO mode operation")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---
    
    Similar fixes:
    - f8160d3b35fc ("i2c: ocores: generate stop condition after timeout in
      polling mode"): timeout in polling-mode transfer path left the
      controller/bus in the transfer state.
    - In this driver the PIO read path (:428, :440) already uses
      "goto cleanup" on the same wait_xfer_end() failure.

    Build: Compile-tested with x86_64 allmodconfig: drivers/i2c/busses/i2c-mxs.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/i2c/busses/i2c-mxs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-mxs.c b/drivers/i2c/busses/i2c-mxs.c
index 0e634c23919b..e3bb12dcee35 100644
--- a/drivers/i2c/busses/i2c-mxs.c
+++ b/drivers/i2c/busses/i2c-mxs.c
@@ -533,7 +533,7 @@ static int mxs_i2c_pio_setup_xfer(struct i2c_adapter *adap,
 			if (ret) {
 				dev_dbg(i2c->dev,
 					"PIO: Failed to finish WRITE cmd!\n");
-				break;
+				goto cleanup;
 			}
 
 			/* Check NAK here. */
-- 
2.43.0

