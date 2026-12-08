Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721187;
	b=x/9Kxdpjhituwn9tRMDWLM6A8wy8WGpzqdO3gnlIgqggv9ajFH9SD7tCD+Ci/gvYSAGC
	 oyznLS6Wz38xZJIUP077LcDIkEqCARIb8Mdx9INtCigd2en6abTyjO8CYObxTTuChswN3
	 7RQmImnhFVMvq3KubbYbthugw0DLW89J1GXtV2Qp1rU1kDl0Omi/zo0HEpRf9AjOXsfLW
	 ssmPkebo/C+ntiu9xQGDi5sUaslQtXMMeOcMh/b6QOQNxjV9nUM9rLvKJpcpISvoBSmPa
	 UN846zDS0Z9aE7tm+j+47BwtN/Ca7Fc7Qme023OocV8IMAK3ldTvk99LuLABlHxZtkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=aWVUOtqyJf1ZOSH6G/kXJxmWgHVYsLma/X6M0LkugZw=;
	b=f1B8+JQt/l6NMeloeb/6fEatnbOHCJJPYtHlg98et29JELCQW9js+a/ATBVyJK2e+WUU
	 MxLz+3hfQV9J8N251cjl4JTrb0ZdCq3G/vnza1Oae1ROP0/W7NpdjJ/z7qkyHs0gFXxO/
	 3+RsvE8KSaKZAjPrJ+02USJM6/apO6718fWI2hUWkWnx1W4SWw0ZjVGY5dTLqWRMszmZ6
	 cy3HFZL9GJV9ejJSkFPwWZv0QAm1DKvWVQj1T0+geEkukIeltYfDCmZS+gFiHmtdc9Wc1
	 v3uylCJE7aLNrOWvoofVSeCbvUYd5NFC3tMrvWDXnowZmkDYygL1NZCLzVUKjijEmMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fu6eRzcb;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E61EE606A32D
	for <linux-i2c@vger.kernel.org>; Tue,  8 Dec 2026 09:13:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E61EE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fu6eRzcb
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-491846221ffso3754406f8f.3
        for <linux-i2c@vger.kernel.org>; Tue, 08 Dec 2026 01:13:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796721185; x=1797325985; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aWVUOtqyJf1ZOSH6G/kXJxmWgHVYsLma/X6M0LkugZw=;
        b=fu6eRzcbiqTiJ+oMPan2s7TyK0KAb+hE+GEDg4eBTJEWNZTiK9WRnUAxvb3f+I6lyb
         FnofLuoJYgWbXTsJQ7BI8YxKGZpgYyXHR49KUHd5Lb9PhK0vIt8x01zir0P9DuIXGIYI
         //kikvmnQSUj8E9nygtLMS+MdfTVc3TH/TSizZvnVZ9DmJKf7/XATNZnzooirJ/Enyk2
         IhIokPAM2U89+ueR3WY/lE/K4vEjZxabePMD+muZ8VYnmW0DDQ/WOWn0+ODNJ8ogPDkS
         U6dx+N0kP9PZChzabS+uWja7Mcanp/lHKzuE0W3r7f62rFwWlj6bV33y2FMNtfA3EH+O
         APzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796721185; x=1797325985;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aWVUOtqyJf1ZOSH6G/kXJxmWgHVYsLma/X6M0LkugZw=;
        b=AGi0UNqpR1L/fSALQAhkO9Zm4WJiG2hdDqrZeYyCw+spZjNmAAfnUy21qiSOBaw2Wn
         +8mzCLlLBTVDHixUeWs9+7TOKCqhHAQFs/Xh4nqJ+0qD2Wea9R0WwjQXqwKxi7Bs0fA4
         X76G7aThfCSCzj2M9r5dtkzdC1gjU2aKyH47RRdkXi9GVK876WgSMoad6X/2B1RYlhaF
         eJvy1Vxabw6QQPWOACLbkEy60H+5AH4pNmD+RhnLbaxq48w3pRpJx+Jg6eBgCjBK7nM/
         IdID85JMVB/LB5eFR3bAMLO7GXIjWCfcRDRzKScR/TSj/otYNjwlUQUBK+/YxVJxSmLM
         d3ow==
X-Forwarded-Encrypted: i=1; AL+hErGB/8LGaSFpNhuCKPFGo+W5yvpxDtLM1YUPUa9qHsTIASjHa/f/4y4Wg1lvLribmD0rBIHZgt1gPQM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHH/xCidMXjE8w3jGAN8b06gHCZ+3qwtQDtMi8PLyNbm5oSzBnd
	I7tzu7M2GrvdYd+FDLVQKTXiuYo+gkDfOW9QxkYD9Bmc8cQuNQmck3IP
X-Gm-Gg: AZFdTZckDBD5VTVrKFmbqEKz2FR2isZRzVBLgt6yFDT+OB1Y05fXcuIxRrO+Q8Mq3/g
	fOAL7Rrn70PnJbjB8QTOZxBfLWagKedRKz+dt1o4fEcyO+cEviSODXbOKme9lxyPwqE7VCwITvO
	jwYsgsgy+CEYnqvr8SjxsK3UGIw+9RrxHTZtMSjOZtyv/11TLMsIlJv4nCRQ03no75fPiZED1eg
	o5JKH3FNOeMjqLLWIhKcfoe1UOckPyOFldTXW1Tv3pNJgCC54lK1MHQbPm12tTIhKeCsQwlyCVp
	spFa6iNT+gNjTL+1pmb7sFtH6l8dp2ep92wlHZllFyuPVvhtIawUJZ5K2bXcwOJuCFTW+Wx8uaw
	FAsunqeSgh63sfEia2cgp1n66vp9VCDI8jcOP+/siG/bimJVTEP/kKxlrWUQlK4nVjVuZhn5A4o
	F0NG97bW3cgmtNs/NwHBm79/eIGiN5R5Jdy+/dNscVdXYcygy/n5ure099Vsk7tpRCMw+9rHS6+
	mFwMV85Bsap/m2X6lV6GtxP5CEByHZrAYoKes+a/Mpx3omzHASIlBmjdjdXFeM+AgPTurt9ygVv
	86Fv1LtB4vZv79NXRtYo+e9dAb3eimZh2xGNOGhp59G7ruxkx1yIhmni5L9wLhIy
X-Received: by 2002:a05:6000:601:b0:48e:6812:5ef1 with SMTP id ffacd0b85a97d-4d1e9379dc3mr27361142f8f.25.1796721185166;
        Tue, 08 Dec 2026 01:13:05 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3c0sm30513919f8f.11.2026.12.08.01.13.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:13:04 -0800 (PST)
Date: Tue, 8 Dec 2026 09:13:03 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Geert Uytterhoeven" <geert@linux-m68k.org>
Cc: "Graeme Harker" <graeme.harker@gmail.com>, "Finn Thain"
 <fthain@linux-m68k.org>, linux-m68k@lists.linux-m68k.org,
 linux-kernel@vger.kernel.org, "Wolfram Sang"
 <wsa+renesas@sang-engineering.com>, linux-i2c@vger.kernel.org
Subject: Re: [PATCH] m68k: delay: Fix rounding of short udelay() and
 ndelay()
Message-ID: <20261208091303.7b0dd369@pumpkin>
In-Reply-To: <b7efd7a0-640f-4e41-9558-4e4a83cc0755@app.fastmail.com>
References: <20261207183029.02ba4658@pumpkin>
	<20261207193340.1754503-1-graeme.harker@gmail.com>
	<b7efd7a0-640f-4e41-9558-4e4a83cc0755@app.fastmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 08 Dec 2026 09:26:15 +0100
"Geert Uytterhoeven" <geert@linux-m68k.org> wrote:

> I2C:
> 
>     drivers/i2c/i2c-core-base.c:#define RECOVERY_NDELAY             5000
>     drivers/i2c/i2c-core-base.c:    ndelay(RECOVERY_NDELAY);
>     drivers/i2c/i2c-core-base.c:    ndelay(RECOVERY_NDELAY / 2);
>     drivers/i2c/i2c-core-base.c:                    ndelay(RECOVERY_NDELAY);
>     drivers/i2c/i2c-core-base.c:                    ndelay(RECOVERY_NDELAY / 2);
>     drivers/i2c/i2c-core-base.c:            ndelay(RECOVERY_NDELAY / 2);
> 
> 5000 is rather large here. As this is just used for recovery, I am
> wondering if using mdelay() and increasing to 6 ms would make sense.
> But most m68k machines do not have I2C.

Aren't you mixing us and ms here?

David
 
