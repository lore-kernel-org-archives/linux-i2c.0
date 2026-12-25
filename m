Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798201634;
	b=sDOLy162EvuiqgvBZYhlSUq5V/UnuUJPYdcQtpIaoRtTnExzP9bM6VidBzOHhRAr4gKS
	 w0J0cooXqrxMyXAf2tHnInc1jMP9VAhMWoDRAGI5lFNGJEjvdaiJydogNnhd9m0Ur9/XY
	 mHKbpC7RqPITOxBYyUCayv3abvVDa3rSznKKMUT4W5O9KzGP58Awk2HszNy7m5HxjHcfr
	 wplDWxg8iwpQaDSu9W70zTACVkPqRffdIg5Tj8itmYKpwYJCFrch3zkDpVSHZqhhpzlT8
	 AACnscJh+2Jp7jrod0C0G6M1DYXCblyKhBAAo3QfkAmz0LBzU4LW/zPb0V1xm1AjjrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798201634;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eAqAQioh2HYbv+C930GhON7uFGueaik42R3Yund78M4=;
	b=IqzXZPWf1RsNxeULJOJZmO5tDxlPTT8hzx+XwUTNPnqYOZ2kWoDtPCpRTwmbL2DfPLmC
	 8sVZCRuHi4SjMEt0ARnfugo+cn3UWosJktf3sKbiPYsqALZawm0RIjxk1moq8nAna14G0
	 DtLG0OTR6VMnJMyVwqYp0caWFFzvZ/4bZwyErZgPZZ0oDnsbGLR7m5ttvc1O7nwlAiSqb
	 jgMHOdt3Do0PMPDkeN5RWy4wOySC6p9mKfUImHGUPEFGH3BkkojRsKlhMddfLrvELwnCb
	 fhLOAaDv7rkXbBx6j7S6NGbJMLDgyy7sn8wCTKVnV1ywagoJXvN02GOsYd1s4wF/tVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UgfwyC2I;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC402606A324
	for <linux-i2c@vger.kernel.org>; Fri, 25 Dec 2026 12:27:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC402606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UgfwyC2I
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f1579078b9so415459f8f.1
        for <linux-i2c@vger.kernel.org>; Fri, 25 Dec 2026 04:27:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798201632; x=1798806432; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eAqAQioh2HYbv+C930GhON7uFGueaik42R3Yund78M4=;
        b=UgfwyC2IpXOcZY1EiOwUAP9tlPBELoP+UVfXPARwQR8cxkRMVdRRGzWwfyV6KEiANT
         kFKh+/0hw6tBxKhybhMdH14trbU4Qh3nNCTuQfX1nncW2T56Hormx1MkmiDC8bhR/tvR
         Qu43JpRIxNIWyKDKJPOdmCOypypMoUfF/Rczgk3CpmZWt2gNjHlKohkSa87gxbl+Aq38
         d/IZceAL+fEKJODr6ZkmVFaElOE8JoLkGEV2SDT5+DQupgrd6D/HbHzdoZwNFuFGJ2DK
         0urdXCVzKWm6Y0uf88TNBrtWw804O71xBdxvehJVeh5/k09xLAMiPELraGynDh2bGfQb
         lnMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798201632; x=1798806432;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eAqAQioh2HYbv+C930GhON7uFGueaik42R3Yund78M4=;
        b=gddycsY/5xHLFVn965EFIoJTNZGmHoSdUQmzFX+IPfKLX59TZaBBnDdHGXYyEBNlJ5
         PHZbdK7mJz6BG/mmDCIcjCDR7iaZyxYIc00u1dd5ZrjbgoLMWg4Vx7f/0VA2SpYW2wHO
         B146LE8/WpTRO36u5l98IdpGWR5TwpV7tHQQ+DdH0TWwDTGSPEJSPnmrUe0Ju8ftAr0r
         0cDAkVcHz4kaUzx0rcBBXeAqfLJrHhXn/tL8j6G3yyV9ZEUexehTh8oJE5jQCb5F1U3t
         513fPiXMCKymCrt4kdKR9WaRotYAaFTcnwMedwuO2IkVJ9WNfcjzi+MeFP+AiCUeMu2v
         nPmA==
X-Forwarded-Encrypted: i=1; AL+hErFW7YbuZMYE0vmvoBM0Srvm8OyKk59wE29TPtR5wwypxsYZnedrzvIWq0xFwwAyJiAP9x9th7yvl08=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIkmcMcpcQQtH1QNECeDASUbwvF85KLcC1DoHKvcjP1eNbEqCc
	J+IWgpXd9Kghv7exxSJld+eHjTM43Eb+vAY4ReQh6ijuYfW7KaM1W9Re
X-Gm-Gg: AZFdTZfALKFGDPh0onlY6xMrU99xRGr0fvdVs6iYUpMBwuMMIAOTO6VyqQzkiuZUKty
	Yf9uvjO0ObWwDG7TAOtUZ9WDBAj/5wzC6hmM+xuZpozFYSgjNK1Gow7jA3Ek1lPax5gBrLqJskK
	Bl26xP+eKMMpIcs3z97I1YRC4kj/eZy09DxnkLztvoZeEuEg6gT2U2s6YjnjchBrbeIzIxBkhMT
	KwwlZZWG3xGkI60s1Chtb1wCYMXD2Q3UgCKQg6aCbvg4mjYJW4nMIr3+Ztjj38LskFMZU/ITpCP
	UJE9RgK2qsQS+c/atsVwcRGq6+crja3OL3l1HfYIYs573Tw+6c1J6em2KYQ9CGw5nhZlK210C8U
	sfAHHaD3SaV45/nLRDVjOtQECBKLxs/NXBJRnv3hnrymIZ1wGA848UJzTy/y7rdc4njaaJ6kQCI
	nS5f/zlIKu6RtMgLUc367LQ+d/b+eyXce0nc35oGz7l6ogmZFHlWkz1rLjckEm1ch2f/GuhVcEC
	yolGyu3wfIxt8ENCoFEgO5KRFVvZ3KCIxFoh8bmmTZThs1s/adJl6X9TqFZNySywml6PMq+28zy
	rI7EeOjj+Ae6Sal0lUEu3OTIa833G08pIZZlxH+CS/8d3fF8bHXRGBow
X-Received: by 2002:a05:6000:2c05:b0:4ec:ba9e:bce4 with SMTP id ffacd0b85a97d-4f005e129b4mr20404934f8f.14.1798201632145;
        Fri, 25 Dec 2026 04:27:12 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm16115543f8f.29.2026.12.25.04.27.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 04:27:11 -0800 (PST)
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
Subject: Re: [PATCH v7 1/2] i2c: imx: end a transfer under the lock of the interrupt handler
Date: Fri, 25 Dec 2026 13:27:10 +0100
Message-ID: <20261225122710.1360276-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <sashiko-outbox-288174@kernel.org>
References: <20261225104133.1249134-1-mehmet.fide@gmail.com> <20261225104133.1249134-2-mehmet.fide@gmail.com> <sashiko-outbox-288174@kernel.org>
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

> Does this Fixes: tag point to the commit that introduced the race?

No. v8 names aa11e38ce6fe ("i2c: iMX/MXC support").

> Does leaving I2CR_IIEN enabled in i2c_imx_end_xfer() race with disabling
> the controller at the end of i2c_imx_stop()?

Yes, the controller is disabled there anyway. v8 clears I2CR_IIEN in
i2c_imx_end_xfer() and corrects the comment.

Mehmet
