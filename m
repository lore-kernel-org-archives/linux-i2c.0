Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796423370;
	b=3CPWyQzQWv2XgPfqlh2ey3EjMb+pGyu1uZB3vdJ1MXnLu5MuwnPsQwQb+LJPM/W6uASZ
	 yZ1kZo+5ONV3SV9p43omimq562Ij4R3jOxyOKQOW9Rt3slIghIcADVSEBlryYvcBhZSzn
	 /PkoIvXdUNaH+45Eh9UkFFBrw9/HA8DLX/0EstgszMB1uFlcFn/YmjqGTpMkKbJaen161
	 jZ8BuUx5PsRRPQEFaYoaqo6WK7t7AlSMWQ6x64rCtT2YyeqvjjGBdh4F1yne0JpCZgy+S
	 HwwOjbzaN2QSS1yVO2EDyUhUvOkJP2IGQKSqslno+g8veqjP5g38o4vn1YZrtKMInUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796423370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ttOWhxL22hVP5eRNljPmuvp4Ru+aFlhUAdStXyJ//i0=;
	b=m11OgMxY7mZBQFOSvNGUs+jEwfUrUHHEQRogO9rqHMwoDvmI3eAXcnfztDb5YTAzI+Nf
	 6+LIxaEsqI8HMJy5YWZ4hm3VYYeN7G3dSJYgVQOeoZKgDdkD6ocpoOUqFMO9wiffpHBya
	 dFC2s55kLc7+6ObPjKef4SbeIHsqy24FXurmhYiIj4l2wg5o/2TVTdvkej3mKuM7kj3DG
	 oyLDLQeC1IZStcVHscPwUtitb4LKELhe2ggSdSfTOAsGqVuS09kOgFkiI/9ECpEMHmN6z
	 wTOvKjiGX63NEsVR6u6GIJxm0rmieErQQ+BdgxcXMBNRdYvJvwdTwinpcj5WqzQDhCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gki2kuC1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3926E606A32D
	for <linux-i2c@vger.kernel.org>; Fri,  4 Dec 2026 22:29:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3926E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gki2kuC1
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5188e17487so250332266b.2
        for <linux-i2c@vger.kernel.org>; Fri, 04 Dec 2026 14:29:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796423368; cv=none;
        d=google.com; s=arc-20260327;
        b=J/WxR0YNuyfAqoiWxnJz7W5TNMDu0YpSGC9ItcVRLqY1fyQI2I0qqlIjMC/zVt440/
         5faMsVpUnZSXwrSaBlJd31pQ6P5eRYgvnRUgJd7WiVGx1tPiF/PpR/DOmVeMVJRGOy98
         tLoItBul+MonFSCt465onSKmgT+DarzaL7iaSe2Gnvwz9Gos5BxXFYs+TenyCFyGPlax
         WAC8TtuDFzILLzYz7+/xMWsL7W87YZHIe4yZcFjjCg68st3cvim5NUUuHyzRBryMhmOL
         6MQjQTAZ8MGwPs4UnpRV5ejPR/+ix8DTb279aTrdJ3wPAB6z+k5DpObDOxL8MZ27OMOm
         EgZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ttOWhxL22hVP5eRNljPmuvp4Ru+aFlhUAdStXyJ//i0=;
        fh=3xh0D+SQpIJSZfIQUGeHB4LpQiMjKpW7ot+Am/z6jLA=;
        b=cljsSiUOYsfnM6VHl4Hh5ImUcKyiWKvIPQbQlfYx8VUOaez9V8IFLgU232tLCtUd+l
         TH/LmNkfx7+TN9z1VfZ+t3495VsZZQPgxmutBzQUAbyvXJqftNzPtE7CQQFETQeVNT7I
         ZPhcJoQt2n1EKWG2mS4isHo/J8kAGPt2+kOP6I6xoUfqS1kjOhI7ppNJ2oE+NoCBkcy/
         zaBH5zIJN5/pLf6OupuVFUaOVs/KdblaVkzPmH+I4/9JWCvOwdWumChcR0Wg59Yn+Dpb
         0nU6+AG7UwQBvMWQMe1k65aBGV53xe6wHLbh3ngJ8xqcUM33Ok0aEYpDmHhUuoagwjAa
         xYFg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796423368; x=1797028168; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ttOWhxL22hVP5eRNljPmuvp4Ru+aFlhUAdStXyJ//i0=;
        b=Gki2kuC1zBHvbYNO0fNT3rXMJU6C5FFRQE9rq4KxaXt78WVysvFmn1GXBm1GjoJP+w
         DvS93iefCDewzffPZy8igkN8WUKf3/3qJ0GWEv9+wVbekVQaoUYLIeWd/UTdt2hTSIA7
         hUaq8maR/NPduri9mw+dCsvPXzZSocGZxbdBmSONV8BqOLKnt27gupDT5cCzlfcs733F
         abGwsxasOkKlRos6KOjHSIGy/RotZf9SIO4L0aBlEYE7/ngu+31/3JCYesE/qtvEB2aV
         +uKfAC8piMa+9rtUJGf8zmlX1CCkgx5SA+kZkmVJCXbHZR5oTP6t1AAtGJ/Z5NmLjXU9
         Rg2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796423368; x=1797028168;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ttOWhxL22hVP5eRNljPmuvp4Ru+aFlhUAdStXyJ//i0=;
        b=hCcssD1rkj8WmwRFIvTajio6nAbQc1mmUhsmIuEVMOWFLbeOlk8xxGItTTdEckpdh0
         qSw5dYB5p6pjfXgkT77FYkhPrsjQrEFR9DSE7qSkR8/wqLUMXN5c5IZs3z89Wr6ddQYX
         UOBI5BqwmHf6ymB/nx+hEfXbHiF2URKz9NsaG9xIRrUA5h/T1wX9CptJtgH01Sg2OQsH
         Dd+6mWyBZ+tRQT5D24Cj6cjYXvGRhKJTXTwdN64bM7AVKu/zOsaHwjUI3Kat6YVDpFIn
         dKy7DJlXiiASI5pHuQAZY3RW55n1EE6q4TY7FAIKDc4lL9blMJu20cS+ESfTRxXFeDGX
         42LA==
X-Forwarded-Encrypted: i=1; AL+hErHdXNwXyhDVAK6sOIY4MShVxefCv6Z4w4oRqbRi8iEjnY+BzrhUsU7CKr92IoeDtvexoxPoJTWUf+I=@vger.kernel.org
X-Gm-Message-State: APuU4Z8bjSStozuY9umkbuhUbYi4qSi2/h4eYp+HWjCbjhunYrQpkWeH
	St16rnLBxkCeTKJpZWKy+FCc9G8p1dsBORh94w8KzkXHCGWSb8iQ/wOppYT+XPmEOYUJiyvK3gW
	LO2OkyBY5W2d/pQojq76C3ZELZQCBygE=
X-Gm-Gg: AZFdTZc0Hjv+T2VH6lFpvAq8aDe6yq8AbM++voRZkKYcNT+EWn7JGaqoWip0PivwC/D
	PkFi9OKvDRIBYxqi9uIHgB4OgArW2io0cRqlj4AvEm0Db4i2XIeDz1ac3d4c+WEwmd+1wgvTOwb
	6uHMQws+vAOrFCjkpp0oauJGoBbXbSmK/bCUxkYu1e5lpOrI4EO0cp5oLHNv7O/U1bhwdKOvm9H
	Kia18dDIT+K9qCD1fqdg7qq6cycezGJOFqAYkcxLWFhT8ZJEnORR/i7Jze6uBzWI9Oq53UGAHeh
	XV0B6xSoJWNjyyl9VkEqGn3Zu7FZj0HHrEPedBR2cmjmrQvvxh+7AwHk17Nz7G1Y3pXH1LjcuOI
	RmFXzt/jXM3Avyide20yuswKMSZa1+OM/NSQMPjfhmEIKLFhLFFU=
X-Received: by 2002:a17:906:ba97:b0:c3f:98d4:dfe2 with SMTP id
 a640c23a62f3a-c5262207725mr239937666b.18.1796423367575; Fri, 04 Dec 2026
 14:29:27 -0800 (PST)
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204181605.22364-1-cesarcibrian.ai@gmail.com>
 <axMYwoqm-MtmhL6_@ashevche-desk.local> <8d70cb6010e7451c7ddbbfc448abd424@gmail.com>
 <axMgrE_z6sGNbMg2@ashevche-desk.local> <axMh5IiENa75aWem@google.com>
In-Reply-To: <axMh5IiENa75aWem@google.com>
From: Julio Cesar Martinez Cibrian <cesarcibrian.ai@gmail.com>
Date: Fri, 4 Dec 2026 14:29:14 -0800
X-Gm-Features: Aa3M54o-9BvIwezHjnz6ODQhH6x2OcEXf0RuhVsZth60K3j8EWtQz-MNQg0iW50
Message-ID: <CABvj1E2Qu-LY+kFKtDa1+fE04xgQn1cPJqNpyiAeNPN5P6GQgw@mail.gmail.com>
Subject: Re: [PATCH] mfd: core: Remove software node after unregistering
 platform device
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Lee Jones <lee@kernel.org>, 
	mfd@lists.linux.dev, Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	linux-i2c@vger.kernel.org, linux-acpi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Danilo Krummrich <dakr@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, Johan Hovold <johan@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi Andy, Dmitry,

Thanks for the guidance. I applied Dmitry's series and tested the
plain removal reorder in mfd_remove_devices_fn() (without the v1
shared_fwnode workaround) on top of it on my Intel LPSS /
i2c-designware system: 10 intel-lpss + 3 i2c_designware unbind/bind
cycles, plus the platform-device-swnode, property-entry and
software-node-links KUnit tests. Everything passes cleanly, with no
sysfs duplicate-filename warnings and no -EBUSY on rebind.

Dmitry, feel free to add to your series:

Tested-by: Cesar Cibrian <cesarcibrian.ai@gmail.com>

Moving device_remove_software_node() after platform_device_unregister()
strictly depends on Dmitry's patch 1/3: without it, a shared ACPI
primary node is left with a dangling fn->secondary, leading to a
use-after-free on rebind. So the two must not be applied out of order.

How would you prefer to handle it? Dmitry, would you like to carry it
as 4/4 in your v2? Otherwise I can send it separately with the hard
dependency stated in the commit message. Lee, do you have a preference
from the MFD side?

Best regards,
Cesar
