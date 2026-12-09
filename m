Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784291;
	b=EhERlTPsJKkfQeExGA812QzbFicPca0yoffwpLlhWFJ8+hHRPk9bVu/0yrD2K/sPLUw4
	 jcyqkuZ2t16sX1I624mlwfpPOoHzW1FdPkFttEaCYt0DTk//+qmwxJxZoGz809dO86Kak
	 L5YmnBL5uHLJELqXuzFQyYPgTC0gdSeTn88VlbiQdiA27WZdbGrj+FmOJJfOmXwnGbk43
	 6uY5SJ+rtQ3mVTcuvIjDqRLDyi78/z1nL5rXXTpgRK3VTgFQOJEtxdAmzDBuync58EmOO
	 xubLKXvwrEsyEHBEMbq74qpLaAeG2ib/wkpV1iFAseU7vpjqVchbtRpO5QW9+cqfYkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KvmT5X02oMjMGFXIeHm1mtW6meTwLmAWDBm34fYZez0=;
	b=eKl1pVJa5crC4w/JPvwkp0lXgf9Qp1CCfy7zmvO7GFEgDJurXnzsJzijuJmzU5aSY/wm
	 YnCqgGqiN8kbB861SYZxHmpxKWog41rbCWmHkBBm0Ew4Ja1/TtQrMpeFS4XgBtHlHyWpB
	 zyYnFHyke4eh5EZzW/dXaUyuIx02T1x5RRl0AnWXu3VNThZxU956DiayII/5+VP0SAEsu
	 MXw6fFgE0ycali+leVW20GMcTJ1921mtSHG6gHruxLvj4LupNliDRzec0zDwbmjLENaXv
	 mWccV11BWVl0PcC2s3jUzOcA92PZIRYcHztHV0ZHjoxK5gnwltXFGKM3k26Q5uvs97w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=URagRoD4;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C679606A31D
	for <linux-i2c@vger.kernel.org>; Wed,  9 Dec 2026 02:44:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C679606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=URagRoD4
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e0efd1bd5aso255058b3a.3
        for <linux-i2c@vger.kernel.org>; Tue, 08 Dec 2026 18:44:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796784290; x=1797389090; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KvmT5X02oMjMGFXIeHm1mtW6meTwLmAWDBm34fYZez0=;
        b=URagRoD49VCtM0OS/jTlUh2YiVNcdPLdiZkJWqJ2ABQgeX+11hMwy/BMXiOWOFwqEj
         n6DD4eyia4JI8z7SCMWwDr/RRAzf77LRvgBgJkU8SqDwlJsvcfMfYe3esh1OD2s4GxlP
         OFeKBgamWx27jaPSnivDwL2Ps9GDfs0adpyWpT3Fs3K5Zo/VLcBlsYaNusk1UCIRX6ZL
         h1mwQNB+Th91ukCpZ/9wWsqPlZCvW+4PxGrRx1GduWA3pRWdu87yy6PElSo9V93Z+u6J
         HnGft89BBgdVjn/sJ27ENLfePK2lxq8hqiT4nQb7IULr5RcLk++g3MYmghd7WMtKlqdW
         68JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796784290; x=1797389090;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KvmT5X02oMjMGFXIeHm1mtW6meTwLmAWDBm34fYZez0=;
        b=KNZxXtSlV8fTxIHF/G15ehyKxpO7X4rPx4toHrmjuPtSI5QFWm4p9flVZ0WYKjedWU
         QauE5kgaGkyMPK3G2gFNU/pn0nmzOfLsqtILlYxw5eGFokZQxC2gW2YGOUZdURr7HIIK
         seEY2Hnqiu7qV07MxDK3aAxtYFYQ2qajBxnsq+rVU7HrNuZZjRn1DnyTCJxesmQl3eK5
         hliDjDdrUnRC6gC/NK2F6OLNFCg8iRMY2wONFuidEh8+ipPK9/48AIu0YBh5xXPQgv7E
         RSTyTRPR9Jyfv1+H1323K7RR47LbaL+AMZ02DZRtVvKWkiJkyU8N1Zc6wCWajOAhVloN
         ipmg==
X-Forwarded-Encrypted: i=1; AL+hErGrcu5XdBk5WkSdBCffXUzqd0lBTbwksGcIagU2yQwA9B+Hoy6dBW6dsR631TL68umRsWgmGKS4im0=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6H3jOFfYMvBjeMsn9uiE8ZRNrr1/WgxYF8ImD1x7Xtse72W6l
	EF0BoHr9sLluX0ksXLNrtqpbRUxxataAhDpJypnwTENoqaZv8L63iPek
X-Gm-Gg: AZFdTZcq9EGBzLDRELAhhDwbd328eF7K2Aezo4XW7oicHyG0+faN8TAwkzV6IyRTHzT
	xnVuTCG+wny1s2M0WoZPqARH32ImmyLgDcaW6baWlRnNmvRzoXZOZ+8auAt4EDyjW3cgViLagfM
	BQGn2O/Nxl6m83bG18NSMjYm2gn5Wnos8ADYTF9WYsLFK8oDXrKeiHxDrALdtn8as7YfFCqCLnt
	+/UtNm4eEGC1jXyCbWNnJtYhVtPlygcIdIxCW4ZXCz3lpSazf0GB7aMAuSE52EvCz6yMCN6bymf
	97EHoky70F1E9PvyuA6F7CZjm27ful1oYV6MjX3ze1yMxeO5TX6reI7zwqhAEtsY02U7V3dCsqy
	UV3kSn2/QFnNoj1ZK12KLrRM/FmeWFDFmoZWy1VscY/lKie0cU5FNHJiHKQL5pdNFNIiycnM6f0
	nscgN8PjQEXDOYTv1uHQaEfinjS2Rkvc5YoXe+VIcS+CQYmQpCEKlL7XRTJzPNC1iJGo9/ZzSa9
	ihNnL+eoY/LYZG4pTGue3Fi0u8Qhz5q4Gd+aphiBnnznFIrXa+e4w7Zu10OjkNWV44GbcnlvtA+
	znPWKbgid6X0HPMY8Nye6HWsjUTFKcDFTEbt62XSGkSvZZkLjRIVgAqWxHOobgTCJv9unDI=
X-Received: by 2002:a17:90b:184f:b0:3ac:403d:6239 with SMTP id 98e67ed59e1d1-3b86f6dc7afmr1422774a91.43.1796784290525;
        Tue, 08 Dec 2026 18:44:50 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b870b0e5a0sm1515828a91.17.2026.12.08.18.44.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:44:50 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>
Cc: Andi Shyti <andi.shyti@kernel.org>,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] i2c: core: default read events to 0xff in i2c_slave_event()
Date: Wed,  9 Dec 2026 10:44:12 +0800
Message-ID: <20261209024412.1551919-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axhZiQKpYJ-tlo3q@shikoro>
References: <20261204052916.2712613-1-ericyunlinchiang@gmail.com> <axhZiQKpYJ-tlo3q@shikoro>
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

Understood. I went through the slave backends in v7.4-rc6 with that in
mind (the 8 callers of i2c_slave_register()). ipmi_ipmb, ssif_bmc,
i2c-slave-eeprom, i2c-slave-testunit, i2c-smbus and ibm-panel set *val
on every path of both READ events. Two did not, and both have a fix
posted: ipmb_dev_int, queued by Corey [1], and mctp-i2c when no netdev
is selected, pending on netdev [2]. I'll drop this RFC.

[1] https://lore.kernel.org/r/20261203063440.3753378-1-ericyunlinchiang@gmail.com
[2] https://lore.kernel.org/r/20261204024210.3013397-1-ericyunlinchiang@gmail.com

Eric Yun Lin Chiang
