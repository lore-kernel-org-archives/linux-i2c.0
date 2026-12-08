Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753637;
	b=TD9/JnKzHos1W3OukU7jn6coJ5C7n3bF5itwLRZ5SfBck8P0HhppK6B2tfNqzdrYzM+F
	 bry1NdYaY7Sktn7NbA66BWXBz2LCfQNBXKjPAsXS5FMaB6ghJoUfrI5Ce+RV73kZo7K+X
	 ZTDVqMqWWT1Y35uX7uKJg2A9RIfESw39onA+4LOrK6pxW50OKVjTzpvgBTSlijRccM2Sb
	 rBEPZF+MvZsgNmJyxeO7uf4rhSFhnpFEnGuym4rOZXb/Zo6W4oT9f3e2PdRsWopozXz4F
	 Qry2zYV4Qpoy9vmf1QG6l2kjFDWwhnb7lHJbKnusupINLIJonZdpwLWyPeInwqrqnFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753637;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cT24OJ0PNKPg+iUVQ3kwHD/8g8t8W7AXpRK3GyOjiEY=;
	b=Qkub4/zqYrmM0C2N6AG7tmOlTTJi2W1NaO/gWJ9VrUZEYRIcgcFSCHw4MX7E+cwtaFZR
	 cCaRMD4vhihNGkR9xGeEF/JYB+79W6kFHdn24SxtWG/clh1et146GhkYAI84XV1Xq2llf
	 E/bRZVnimnA1iG/HocnKFvm4T6lpc7cs7XtYNg2x/RWTqc6FcNhKQCq2EfAyADtiaiIdd
	 jT/vq0Ugk6uf0O/x4R+W8rCTIEvgseIeZJxYr8TW5cRcHJz3QECpZnfVoJbjg0L9ILAyt
	 FFnWHamw5PwCPl0judWb84tFpmI71xBLRdicCDrS6FCR7XBGBl6HsQMOG0mtHUUs2Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KbmwH7cl;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4228606A32F
	for <linux-i2c@vger.kernel.org>; Tue,  8 Dec 2026 18:13:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4228606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KbmwH7cl
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so329015e9.0
        for <linux-i2c@vger.kernel.org>; Tue, 08 Dec 2026 10:13:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796753635; x=1797358435; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cT24OJ0PNKPg+iUVQ3kwHD/8g8t8W7AXpRK3GyOjiEY=;
        b=KbmwH7cletV6qGWHdgjmU8bzJYzgegsLcx2pJAqzT8ImUPIK1Qh5nTVfAT2QeIVUdB
         p9WeLUa8OZpaBNqEXDaLThNnCQdo2+sTGt57/fpH0atmv7o4J+/19ocXJIF5NIsyUTxz
         tXePZ/M2mVqY+X4m8pVbtSVNPu+ZDdk3rNJBY+pSpZToYgmTOdDtmNbSwNxmN08K+P/A
         CyRIJ+RrGmp1jmBngvgZeJghiMC0ZCIhKKtsyNFk+aI7Z7kW75zEouyuOn8thLntgt9L
         KP77PKInCd0vlS19FaQsl4iAZlkoIeh65FYG+t6+GYnqlWxW7CBc49DfxsrfaRlpm6Zb
         SwRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796753635; x=1797358435;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cT24OJ0PNKPg+iUVQ3kwHD/8g8t8W7AXpRK3GyOjiEY=;
        b=Lr5uKAVE3ADcb67ZaH3If8wrjCVDFq+z4MweaacTPR6kXkeuWVnXsbResahLJVDWpt
         CU0gOzcEJBWs8DUG2l4CZFVX3qSIsiRI1JwNx9xhW6g8s1MnBxqWOXVIgDTLy2u5bhr9
         y0GQDo8vBsqF7vf4He79f2V3tJIiTd6PptZyLqLtujf6oY3y5qMbwbGyhGWkXYNRDsDR
         6O9GW8AxUqANEbz3FP+JsjuAiOaoSQ4qCDs6cxsl6l1HkPUQXLO45EE5nghS56Nw9UsT
         74c6PwVeCf4a3a1DvqV4pMl/qesGmflR1GDZ0M2nIiJZzIYi30J8AGj/7VWIacTbPicl
         0d1A==
X-Forwarded-Encrypted: i=1; AL+hErGvZ0nhPdv8Ug3chU75sFGozHQlWBupdL8LEzUfZAFx8Q1byEN432vdVQSBwwOue7Pvo1Js6XplQi0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9fS3qckEfgAKcW9xSYKeCDiB7AfPEMxteTP+tTIw4ec0F72svK
	0OHxanVb8SisirwFF71wnlE2HINeYVBeA9ky8o8yuzsvAU2oGrrDQVbK
X-Gm-Gg: AZFdTZf9CW/jPhLOgPCyI2I5Zdxx2rigFiRCgr11SGPFD7WdNE0l7vssvhJymqw+Mn9
	2YcxP+AxLZs+o/KPvzxUARCM7DXOffnd8Ocn6LgXoVZ/1DeGJp9MDe1xFryzygBsuD2S7dxEjaN
	4GmUgnNwkMR/4FrFT3+a+HZQij0d2A8T4u83PKAwhqhAtangLH2rRbLPtaOJcyqJ4AqO8ojFTod
	0Y3luJnlvJ0FaFkCpnXayHLBaTRpWhxK+JO3EFDcKXuf9IGOqATmCeqYYwDqEKZwmhCmCvd4XZz
	CTMjaxBhPFMrpCMykNQBAAKEJ5AlQ6FUThDleBhesNn2fUMGde5/xlvju+tsHKB5CdEuEl2qeGe
	rP8l2tGfN8mbI+wiIuDbHHEl97k6fWWJJaT5R5rAEJb6GZOivFDqj4P4XKyKM8xG2IGGRMALLl4
	oVNc+pL2Mwxl0VooAIymUpLyCJgXApXmZTelRDUKmxiZUSQPd/6d+3Izr46CbvLl02kqZFY9W6b
	q1RL47hfQIRk8WgSc37Ea9v0AuTTe/vv7Or2mQlZVCTAiNUQQ9I2q8eLf/GvaL23FpQiXfMHjzi
	X+5RWCAYUoAhDge05kSYpD4OwhznhYQauu5EflIoR+2HsrZlQD1Pz5pr4kLrdr4G1FgzBsgfGdj
	cr7xwHhYHERdz7Hq5VI26KOBgz73Y3RN0YBhSC/8=
X-Received: by 2002:a05:600c:e546:b0:4bb:6847:791f with SMTP id 5b1f17b1804b1-4bc0ed408d3mr2750115e9.7.1796753635141;
        Tue, 08 Dec 2026 10:13:55 -0800 (PST)
Received: from beelink0 (host86-181-68-246.range86-181.btcentralplus.com. [86.181.68.246])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5b17sm431117f8f.15.2026.12.08.10.13.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:13:54 -0800 (PST)
From: Graeme Harker <graeme.harker@gmail.com>
To: geert@linux-m68k.org
Cc: David Laight <david.laight.linux@gmail.com>,
	Finn Thain <fthain@linux-m68k.org>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	linux-m68k@lists.linux-m68k.org,
	linux-kernel@vger.kernel.org,
	linux-i2c@vger.kernel.org
Subject: Re: [PATCH] m68k: delay: Fix rounding of short udelay() and ndelay()
Date: Tue,  8 Dec 2026 18:13:54 +0000
Message-ID: <20261208181354.9290-1-graeme.harker@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208110510.5f99370c@pumpkin>
References: <20261208110510.5f99370c@pumpkin>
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

Hi Geert, David,

Thanks for going through the callers. On the machines where the old
ndelay() loses loops, the call itself takes longer than the loops it
loses, so the short callers you found still get at least what they
ask for:

- On my 68030 (loops_per_jiffy 17792, a loop is 562 ns), the old
  ndelay(400) measured 1.8 us per call. ndelay(250) and ndelay(400)
  both become __delay(1), two loops or 1.1 us, before the call
  overhead.

- On Finn's LC 630, his table for the old code has ndelay(20) at
  0.40 us, ndelay(200) at 2.55 us and ndelay(400) at 2.75 us. There
  ndelay(250) becomes __delay(3), four loops or about 370 ns, again
  before the overhead.

So libata-sff's 400 ns, mdio-bitbang's 250 ns and isp116x's 150/300 ns
are not short on either machine. The loss only matters for delays of
several microseconds on a slow CPU: on the 68030 the I2C recovery
ndelay(5000) becomes __delay(5), six loops or 3.4 us, which with about
0.7 us of overhead (going by the ndelay(400) figure) is around 4 us,
so it is short.

David's suggestion covers exactly that case:

> #define ndelay(ns) \
> 	(statically_true(!((ns) % 1000) || (ns) >= 2500) ? udelay(DIV_ROUNDUP(ns, 1000)) : ndelay(ns))

With v2's udelay() fix underneath, the long constant ndelay()s would
round up to whole microseconds and stop being short, and the short
ones keep the 32-bit multiply. Would you like that as a separate patch
on top of v2? I can measure it on the 68030 before sending.

Graeme
