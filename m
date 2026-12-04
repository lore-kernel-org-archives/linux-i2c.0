Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796418164;
	b=TbenONTKMZ+hk6cneTgvWr2Wsw0++MnYiPUFVM2lWpUFsoKz63MlrEwWjAQEf1uJjFnK
	 YuBDMmrQWkTac9s9vlBelnK+dCzQboaPkPNwJDSbj7LxEdU8zdNISSi1LTCyjUtSdyNwI
	 6tTs/uVOlur9NRRncAwRP/we/XX8ZlX//WPZRwpqnEV6dMUS0/Ed6NOL4aatUXqtA39cz
	 sd2ZZPIVVF23QzgY/vRjKUmYkXBtyWJwdsP0zwPrZ9NgATwpNkQlI9OfAR9pXpdBjCmqD
	 eTrv06COXU1hEIA1R0nhurbc2hm7Qbggipb5pyUMxXBQ/wL41CH8+zTD48XLJmyPqGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796418164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sow3NX2bFiPzDSP6Sq8egKNyAJkNKfe665JWVQKEUmI=;
	b=1/jNcQ4nJmUdSrN92zssY6WvgvBNDnkDSO62U04YJ5rP870oUQoyhftlp/eHOe/CE1Tg
	 nwso7o/9jqQgx9frSKQaLX6wZDo61a8yguVr3TLbrnsCHhAKRKiUGPxUmCT6PrhqXFF34
	 Jy+XGe8zzinj2RKUmEUXBtmUfnAQOPCUJXa0+vQ6BNfW7XHYW5vJcqztAKvbK8o+sgHZQ
	 dYwv26JDJ1CQQkGzpR4LQV6kQ5ko057F6fUE+44ULaV7LivEJ5eUXMpBtnY7dsl7VEUEd
	 U7eYZb7z9afXWPaflTzSeB9myJaHlQclokCICh8p3xqLL9dlCxJ7NWNDp4EivlCloWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NxOFgkK+;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6E0C606A333
	for <linux-i2c@vger.kernel.org>; Fri,  4 Dec 2026 21:02:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6E0C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NxOFgkK+
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so1184306f8f.1
        for <linux-i2c@vger.kernel.org>; Fri, 04 Dec 2026 13:02:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796418162; x=1797022962; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sow3NX2bFiPzDSP6Sq8egKNyAJkNKfe665JWVQKEUmI=;
        b=NxOFgkK+NEOBbUIwZLPxU8PzOxttAjsSJFay5B2Xt9YxOC6Sr1monwLEXn0yPhTMfC
         cl1CZGSotgszUjWj4qDk9SdGfRrY5CD/vOTFvFPgqvq2kdCehY4t+5Vuvwz9aFAfY+w7
         qPTGTOIWgkRMWGV6QtjePfJXzZtThOMAirR/T7F/c7uWy/Huv5J2yc8JT7yox6B5EXYu
         xI3AyRBFgifzelZnJFFZmkLiCJxC3LFz/fGjV4xRak0X9VZY6ws+UMibPCBx5p8qSyKH
         fiQHzoXo1DUNv3THfmJb2CdYofFCaD6VHo/VtmTPZ6UHHkU69jtdxy1+7Efi9NMPU+hK
         dgGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796418162; x=1797022962;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sow3NX2bFiPzDSP6Sq8egKNyAJkNKfe665JWVQKEUmI=;
        b=dNzhzkTtQs+bQCtZ9zdPyjEeIfdnQ6iUZQNNRWJPJ+WtUKa+Q31tIvDG+Y0+LRSYvK
         rAERchp2b7QsQJpRqFV/poaPi5oR3lOy8rPAPvUhMCn+9brw6A/ZP/wn1EQPFionn9QP
         0QzBtZqOaPtn2eRIae4br5NRfD1zMfruWqYrLyVitpZ2cHBDN5eSbY9ZREYZSLa1VQEk
         M1mbOIqe77ytSQep6yYeVLJNc/Jme8q5h8dLNdz8AwpkJSNWNDdKMb2PxQqsalFkvN4o
         fvxPFjmFtrbvNn1Pxf1nWfwH7u/GfK6QFeGiIcb+TO2hq72wr5v3pVhzakZOypmCHZDO
         kOWQ==
X-Forwarded-Encrypted: i=1; AL+hErG6OsnLl0h0StJLHPdOSAHcQjTHrdTWoKPCf2WB3JtIPKkz0tRZQvv7ImlSRtegTMQpK+VTgN8LJ3o=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqis3+vrXLbAiYNrHcDR0u40b7qcHJ1iL92Qxpa1EjVgSr3pOd
	5HGkZr8tITzUIKTJYAjg17lEj457BmJR6d7YO+xHuzMD3xGXg3btbYcJ
X-Gm-Gg: AZFdTZeH0KWbeunRJhg3p8rvjqcTOrh43pFvtTFa+d+EX8YAmdf3E5ITZ1V9T2H6Svy
	Gk7PGMuTCiE3MRbtUlqSxiFAEHCxVdGjCIVYzsXYlT30JrrDNnU/+D5Pj/v/LPh2cazykiotsUl
	puqTA+lGmHRNf5ChBERUBf32bXWNTGjDomkKptDYnO8IhN3WUikNYGevQ5Gjpj//ClKexvorVUg
	cYRvJMJNCOE6NFyGIdxLmc3QJ8DozR0xSw0Xw/LopQPAvqZX2x3g2t+ZPoXo09ThriXLXmCYMR5
	oXdmToKk3pOUw6MDw+OajTc0olAXj4kr5POhpuGpS2gVb8Q36zGxOu6VgFW/5sv7tiI7+PPFc2v
	27pHMm7jJpLCVdrFHN4P99PeNFW/h6/HAp6SA+QKbuRZqwyrckf2rfUrQTXrWjeeWMn9xUKFuva
	HLeXa35E7TrCMwmIzICEk418S1mrshynFoicmG0kBkl+p/VZp8eGBJo4SlxxtiCSkqscZ3Elb4I
	2KtQr4TlfnX4LDCTOQXtFi3Rxf9LQyTPOJAiJIHn9NUa0QJz3HpyCnjbJnZyTKjXh58SQuRSfgy
	PUjXzW00G/RQ90B/G2r6ywuHJ0x/
X-Received: by 2002:a5d:5f8a:0:b0:4a9:3fba:5eef with SMTP id ffacd0b85a97d-4d1e974df14mr6412927f8f.24.1796418161963;
        Fri, 04 Dec 2026 13:02:41 -0800 (PST)
Received: from m2.. ([37.142.157.219])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4d168a63852sm7225027f8f.0.2026.12.04.13.02.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 13:02:41 -0800 (PST)
From: Michael Zaidman <michael.zaidman@gmail.com>
To: Linus Walleij <linusw@kernel.org>
Cc: Michael Zaidman <michael.zaidman@gmail.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Raman Varabets <kernel-linux-20260610-80b7ab08@raman.v1.sg>,
	Germain Hebert <germain.hebert@ca.abb.com>,
	Christina Quast <contact@christina-quast.de>,
	Rio Liu <rio@r26.me>,
	Bruno Giacomazzi <brunoceg1@gmail.com>,
	linux-input@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 03/16] HID: ft260: add GPIO support
Date: Fri,  4 Dec 2026 23:02:31 +0200
Message-ID: <20261204210233.11284-1-michael.zaidman@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CAD++jL=ztsS+czHukvjWCPTK2Sw__=MZxy7YRt0FMbdUOW6YoA@mail.gmail.com>
References: <CAD++jL=ztsS+czHukvjWCPTK2Sw__=MZxy7YRt0FMbdUOW6YoA@mail.gmail.com>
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

Hi Linus,

On Tue, Dec 01, 2026 at 10:12:25PM +0100, Linus Walleij wrote:
> > Documentation/driver-api/pin-control.rst describes no such interface.
>
> I mean literally what I say, that you should implement it,
> as opt-in, per-driver, in the pin control core. I could help, of
> course.

Thanks. I'll look into this as part of the MFD rework after this series
is merged. Your help will be very welcome then.

> > - Patch 3 adds the gpiochip without the four files. The gpiochip uses
> >   the pin functions that the chip reports at probe.
>
> Fair enough.
>
> > - The four files move to a separate patch at the end of the series,
> >   with an entry in Documentation/ABI/testing/. No other patch
> >   depends on it.
>
> I would NACK that patch, so I recommend not sending it.

Understood. v5 will not include that patch. Patch 3 adds the gpiochip
without the four files.

> You are advising the HID maintainers to merge a custom pin
> control ABI that the pin control maintainer is opposed to?

No, that was not my intention. Sorry if my wording gave that impression.

Thanks,
Michael
