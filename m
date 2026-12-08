Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796718401;
	b=DpckIYP8C8U+q1q10vVEG9Ne5i+YoxUmpLVl9jda42PFVBZ8jUBoSqJ8eIhZeadrBQW+
	 GxOooI3trDy2B6bdrW059fdN39w5dC+CJ+4HfVNaYAPMp0rmsbSV38o1WS5sjptcWzuo9
	 Or9fTW3Ll+b9LJ8W3Z9SRePQ0Rcs6sKI6ObAleVHbutWCkZwY50T9yxXKDlkcFznP+OXE
	 tky9NBi2vKVpaDDHhnge2gZpjjL7exiqmoXVKO8+VoHGdImovbxeCtxgRq7fpRvc7D0WE
	 PnUaD1RAIyIwkOGR+0qtwpiHprxplbETcLDAVcbjcck/mFD9owbBQjEqjWPj46OpeQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718401;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=VhhzkVNF/dD7f1kNghKI7bAjIk9hlcHHGbxAbTqJpDU=;
	b=DwdW35F8jkvfYu8XBICUBwHeV3KL6Ru9eSe5bRgvpDYOei95uslu6/jd1mSzMQQDKoCp
	 cO2Qf4qIlEVUYgFlv1HwMgJtShDEX8pL8hLcAuJeC/JyB/glY4SO3OjYQMpL+R/oWz4u6
	 6ISNAuBD88ZmYoIvcPcsuq8twAQCeVvoU+qvwAproBOgN4WKLW8bB5vrUSTCn+zM3HxYA
	 FKFhgfPjonjkpBzYqEYmcERF7A3Yzy9ZY5z40u322QR5V4nz5MJoGSpk8Xf/lCROh5xKV
	 bu1dRJdL/irZL2rgvNt4jIUEQSDzCny20gBq+eOYBih8weeCw3K1Dse329SrelRRRIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=none smtp.mailfrom=linux-m68k.org;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=hO+T5EzW;
	arc=none smtp.remote-ip=202.12.124.143
Received: from flow-b8-smtp.messagingengine.com (flow-b8-smtp.messagingengine.com [202.12.124.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56B92606A32D;
	Tue,  8 Dec 2026 08:26:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56B92606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=hO+T5EzW
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.stl.internal (Postfix) with ESMTP id AC85513011EC;
	Tue,  8 Dec 2026 03:26:39 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Tue, 08 Dec 2026 03:26:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796718399; x=
	1796721999; bh=VhhzkVNF/dD7f1kNghKI7bAjIk9hlcHHGbxAbTqJpDU=; b=h
	O+T5EzWubURYcRqbREa2brcsUCRLAoeobppRTd4B69sxf0dGRXfwoOEqCQ8JCwy+
	kj5iAqiw0E0K50dSUcOHwplQMlX1oUz6Hr2gsi0/HvvBoQCsSpJFcBJXkaZmWfpE
	8zRJnZ1wc5+iqy2BS0Tog0deGPmaPqYBalUOyXQjA3GLCGXprQ8aKyd4N2VaAXGN
	wRF6Z+DtZui12r7Kj1q4HIt5LjS26HQTcjE/BdQyIu76zKhbR1no4tzN+qhGOGCL
	xicsKb9CgLor/ZoPbuJpDou+YMW2sOndOcyelcEh01RM3tV3c8AA2cFscuCO1Mih
	Na2A1FDG4HnOxi1Rc3TJQ==
X-ME-Sender: <xms:O78Xa81y0TXbclQanSfapTCqQbk9rKmX5IPOXDz_CGmb7eWL5CZ17A>
    <xme:O78Xax7j3I2JMok310GREJ0UvKTpvEZ3cD9A3t7aS6A_CaQhv_UQX-ddGDsrNAM6_
    YJVQEk0-IX_OO_iVkjDKSBfNgc7okGGzPr7nrlezET0zE_mgpe392FR>
X-ME-Proxy-Cause: dmFkZTF9gR8X5ECy5MrpODYdyuiexQHdXp834H2TqGSOuy20QbNi+EHP2Qr5Uh/RNXUPMQ
    U7m6K3G7mAoHDn+N3XY3Z6TjC3wAy+SEdMy+kltNq44u4tWW3/X9M73wX4RKPLTsNMe12u
    dV8eSU8PbriddRcop44rMIt2DCnvByGp57E6a3PmRtU0ZF1Jwl+KQ4dGGnP3j1cLSHnPcs
    tWdpOxbtGM4PYeCHjUvwjDrb8GjHmnNbvgzK1Eb5YX4fcHuc74udIDe0reQyYxlRfsS8ML
    1zo5dJm+lcUnRFKXx1P7LbdFM29bK+aOMmk4UiG6ZjfT+qlVINL5NF3uFzhrggyI0VWmQt
    htJ0t44kiYwnqN6wfjUHjWfjbHedkkRa5tMA3fWHU1OrHT+8yks+mZpFJJcT0f91v0nSD/
    KNAwnPYHTOhwDqBDpesci8yTtHJl33R/xff6RqP33ROzHpwHIUW57wR9dY4bbLu4d0Tsup
    3hoLDT3dUs1AIRjpSxhQvpc67L9CIyMSd16jXub/YahcCQEY+Qm/DZO4/o7iGJ2uQlzSJN
    77BdsNGxxspcHH8zp2FM1y+faTg2HyL8bwS6zA/RedtTlB62pbfT77wWOhhHIE2PpZiQoN
    SCZkmn/juiodEnboxVUhLM84/TIr3eOoN0e4ySKe8kBN+x2sTgejuu4OkNQw
X-ME-Proxy: <xmx:Pb8Xa_aK7uXwfCH-sJp2bfWGi-7VT1g553Ifv96Ebc_e1eVMzIwoNg>
    <xmx:Pb8Xa9cpmzQO9b1yLvCbhl2uMMZdBzzVjR9NZlhF-PmMdYW3Td-OOQ>
    <xmx:Pb8Xa4K4aGWCiQ6unLNoNcbHx2hn51aWg6ikA3xLRFH86YeSqkumfg>
    <xmx:Pb8XayJ5HIx35wO6EPElbN3NH_uarpBTY0QQ6fcDCP57XeVWbAAUpg>
    <xmx:Pr8Xa_R75BVukfeKAbvGc-qlv4JGau7ssiAygyGLieTbbz7ey8qzJsuF>
Feedback-ID: i59e84a84:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id DF298F8009C; Tue,  8 Dec 2026 03:26:35 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: Ai7BhWdQCPRB
Date: Tue, 08 Dec 2026 09:26:15 +0100
From: "Geert Uytterhoeven" <geert@linux-m68k.org>
To: "Graeme Harker" <graeme.harker@gmail.com>
Cc: "David Laight" <david.laight.linux@gmail.com>,
 "Finn Thain" <fthain@linux-m68k.org>, linux-m68k@lists.linux-m68k.org,
 linux-kernel@vger.kernel.org,
 "Wolfram Sang" <wsa+renesas@sang-engineering.com>, linux-i2c@vger.kernel.org
Message-Id: <b7efd7a0-640f-4e41-9558-4e4a83cc0755@app.fastmail.com>
In-Reply-To: <20261207193340.1754503-1-graeme.harker@gmail.com>
References: <20261207183029.02ba4658@pumpkin>
 <20261207193340.1754503-1-graeme.harker@gmail.com>
Subject: Re: [PATCH] m68k: delay: Fix rounding of short udelay() and ndelay()
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Graeme,

CC I2C

On Mon, Dec 7, 2026, at 20:33, Graeme Harker wrote:
> One thing to be aware of: the current ndelay() rounds loops_per_jiffy
> down to a multiple of 2048, so on slow machines it returns early. On

Indeed, it should be rounded up.  But for a short ndelay(), just the
addition of 2047 would already take longer than the wanted delay.

> my 68030 (loops_per_jiffy 17792) it counts 1 loop per microsecond
> rather than 1.78, so a long ndelay() runs 44% fewer loops than it
> should; on Finn's LC040 it counts 10 rather than 10.78. I don't know of 
> anything that calls a long
> ndelay() on such machines, so I'll leave that for a separate patch if
> it ever matters.

I made ndelay() out-of-line and undefined, and built multi_defconfig.
That gave me:

    arch/m68k/atari/config.c:       ndelay(delay);

which is actually

    drivers/usb/host/isp116x.h:     isp116x_delay(isp116x, 300);
    drivers/usb/host/isp116x.h:     isp116x_delay(isp116x, 150);
    drivers/usb/host/isp116x.h:     isp116x_delay(isp116x, 150);
    drivers/usb/host/isp116x.h:     isp116x_delay(isp116x, 150);
    drivers/usb/host/isp116x.h:     isp116x_delay(isp116x, 150);
    drivers/usb/host/isp116x.h:     isp116x_delay(isp116x, 150);
    drivers/usb/host/isp116x.h:     isp116x_delay(isp116x, 150);
    drivers/usb/host/isp116x.h:     isp116x_delay(isp116x, 150);
    drivers/usb/host/isp116x.h:     isp116x_delay(isp116x, 150);

IDE:

    drivers/ata/libata-sff.c:       ndelay(400);

I2C:

    drivers/i2c/i2c-core-base.c:#define RECOVERY_NDELAY             5000
    drivers/i2c/i2c-core-base.c:    ndelay(RECOVERY_NDELAY);
    drivers/i2c/i2c-core-base.c:    ndelay(RECOVERY_NDELAY / 2);
    drivers/i2c/i2c-core-base.c:                    ndelay(RECOVERY_NDELAY);
    drivers/i2c/i2c-core-base.c:                    ndelay(RECOVERY_NDELAY / 2);
    drivers/i2c/i2c-core-base.c:            ndelay(RECOVERY_NDELAY / 2);

5000 is rather large here. As this is just used for recovery, I am
wondering if using mdelay() and increasing to 6 ms would make sense.
But most m68k machines do not have I2C.

MDIO:

    drivers/net/mdio/mdio-bitbang.c:/* Minimum MDC period is 400 ns, plus some margin for error.  MDIO_DELAY
    drivers/net/mdio/mdio-bitbang.c- * is done twice per period.
    drivers/net/mdio/mdio-bitbang.c- */
    drivers/net/mdio/mdio-bitbang.c:#define MDIO_DELAY 250
    drivers/net/mdio/mdio-bitbang.c:        ndelay(MDIO_DELAY);
    drivers/net/mdio/mdio-bitbang.c:        ndelay(MDIO_DELAY);
    drivers/net/mdio/mdio-bitbang.c:        ndelay(MDIO_DELAY);
    drivers/net/mdio/mdio-bitbang.c:        ndelay(MDIO_READ_DELAY);

If it runs 44% fewer loops, then the pulse (excluding overhead)  is
only 347 ns, i.e. shorter than 400 ns.

Test module:

    lib/test_lockup.c:                      ndelay(nsecs);

Thanks!

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
