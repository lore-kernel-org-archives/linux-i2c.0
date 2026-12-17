Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535423;
	b=xtl0kGqFBXSEaYW6oCkreHOtv1UujDGEoLDp7y9HJ6eiUmKgy3MiFnJS41AhXfNxYB4I
	 5vL3i7ULgqs9p0vZ069ixYDgCthKNenGC9StsXmmwqHmj6WIPmKoPT6/8P6uUN6KVnwew
	 oCPgKFdbZGQ4XSgWPIHuo7gXfAbQM5+s5CIRhKq/WqBlT3Nzy5geXjBLqCmKlp1+PR4kJ
	 /Dzcz/7WHPdAd+oOFS7E5gneMUkEBlUb4FZmzc5s1AjzOjKudwm/sZSf+hAJCRjRHZfPv
	 UoLX/dpS1lXwlElK1666Nw925FyOh3b+HdiDG7NUhl3cMiW/s+lC40RP0gCA2xjiFAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=BGhKy/AJ3W8FwKQMrtscgTld2r7l6aB8ivXjoERpmSs=;
	b=3XqJGn7LhYFVXIUuDc7O9rfR2+qvzlC/WTKWRKPoaKxSOAj1xPSvQeHjLHa9nPNYJpUO
	 QgaLckp6I+3kVBp5MjIi1nTg5pbB9Tc+0cjoGZFwGpRaxvr9rQxo0wE6IXHb8gp+XwC/m
	 rMnQh7q/dRBrMHXR6Um+b4tPPzRbGPHUBTUNFAMIU01YCUwqYALor91TnY4rEtV6qe9NZ
	 xsXCMb7DshhNKGJltn87IW/qjz1BZGWXO+9ZcMxnUDJAhEn+LgppzKZbeYDor5vwx+xH5
	 Ev2MTccALPzfJIn4K/m/oK+c66sDizYR2jmWBWGtMNbLAKpq8yPJEhXxq26WDmnokng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD063606A323
	for <linux-i2c@vger.kernel.org>; Thu, 17 Dec 2026 19:23:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD063606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a18d15c4cso1756938eec.1
        for <linux-i2c@vger.kernel.org>; Thu, 17 Dec 2026 11:23:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797535417; x=1798140217; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BGhKy/AJ3W8FwKQMrtscgTld2r7l6aB8ivXjoERpmSs=;
        b=NKkEjji5XjWqmxjgeEHOgtUOeRVDOgdt+oRz9kX0NO65FVrIigtRbukYDvWsprM+kP
         z+n+YJpxqPFPvYUB4MuxUmtRQJZ3gzGmGoRAcmqYSMB9Hu7Mnhrn+b+9WZdMT8vrlFaM
         6MrtEHl7901ggNWTSark4XYqef2yqQVz1felE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535417; x=1798140217;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BGhKy/AJ3W8FwKQMrtscgTld2r7l6aB8ivXjoERpmSs=;
        b=xSTw4wL4yDdXN0ULMwvUzay+c2Q/AnEHu1JXN6Hx5NGF6J0+ruHlTCUVciDfQ+b/R/
         62v84NDr8ahCzEG4ZO3rf8Hb+ST0XexAkzz9PXviKAGEi2scHIMu0yT+KGU10j2OM2MB
         /YE5bH31npAr6NyEGGptw3QB39Gt+izJU4VaWqQHlgJZmW7LxEkPUqIqDsBZ03iHZS+r
         u5QsDHLyi/DLKhEOMrsb6NhWyUFJOlQYC4eQGQIGAEKJ9xwW8Bv6Jg14IAUcGiHZGr66
         iMg9ijBYPEAGL5qyJ/Pe9hNS3p43GVuo/8UYVJOuRLQh5MCaP8aSu1npTrvn8ulhpKDa
         bLBg==
X-Forwarded-Encrypted: i=1; AL+hErHKuWzIR7rOGAlkDo5RapJHb3QsXGfkfk89dVEbfrjmxAK26bv8cR55A1tZVvpZSq3U2yGx/3uewwQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHmB5FO9nKdSweT4YrcDhlqFHgfbVX+jIrjPlEjaJGGHAWLoFv
	iEcWWMvK5YTHwVILfyzru/md2zOAozWzJ2j+DrwXglNCRl5rydiGy36ash21jgj6FA==
X-Gm-Gg: AZFdTZcB/o2UPNFDknA4UAA9h60Ldq0HKJI5txECMiafw7/MxGTyTs5iOeytgXl6nH8
	9DDZfFRqlR8QV8ROR91+1TkC8H7JUTw+ayWUAjhlD+ZPUfyU2BaHN7Ccx5cPKJZnfoesd+sxduq
	VjaIshfRGv64yC+8e57ftC072XCOTC121bLQDC+5S91mVA1QfklM53K4EH1d0ynwiH3rwPhPP0x
	xPG1/Bxm5A8dPvcgc9W3UUsbXukLvo6JkX8fCh8ggOGNjV//XCkDmVr95zdmHSeHw7frjfeCI6L
	4TwGeFhDMt6jeq5Uk2+rBkanLqBqFLwCQbyBj/yPCWjHuMA6B3soVeu9ZJqgnUUAZI0hcks9WIg
	uNozWedhDcncBrqiG/5eMmKAX/cZiN43FrkTi03CG/42nIaGgFhu0uDlYmhY5S24h+KELqmqB5J
	+/9GkuUY24lvsGNLVkV3HOzuPTGUklp7Cju8CyNPaYjC0Fjus/7/B1j7siGc+znXwdNCvgS/1Wv
	2Mv4Jzx2iH9ozUCPVvBh0EPIuxL9z5xHivRKaoKZBSOwkWaUqslzoQtdXDT4FNq0zBbaMomXx2r
	f+kIEFkw5L1Cum7z/yuf2CEL/EvH2vgaVH+Ppn5dgnEpWbayAfq61DdioCNMBly0B3jTKCUbpjt
	J1ha4QuEaEEXU+Q==
X-Received: by 2002:a05:7300:a194:b0:386:b7d0:adb3 with SMTP id 5a478bee46e88-38a72668911mr3190995eec.30.1797535416767;
        Thu, 17 Dec 2026 11:23:36 -0800 (PST)
Received: from localhost ([2a00:79e0:2e7c:8:7cf1:48c7:e438:8765])
        by smtp.gmail.com with UTF8SMTPSA id 5a478bee46e88-38a419c9fa2sm24222410eec.9.2026.12.17.11.23.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 11:23:36 -0800 (PST)
Date: Thu, 17 Dec 2026 11:23:34 -0800
From: Brian Norris <briannorris@chromium.org>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>,
	Augusto Caringi <acaringi@redhat.com>, linux-acpi@vger.kernel.org,
	christian.poetzsch@kernkonzept.com, mika.westerberg@linux.intel.com,
	sashal@kernel.org, linux-pm@vger.kernel.org,
	linux-i2c@vger.kernel.org, stable@vger.kernel.org,
	regressions@lists.linux.dev,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Andi Shyti <andi.shyti@kernel.org>
Subject: Re: [REGRESSION] 6.12.119+: USB-A ports on ThinkPad T480 lose power,
 EC.PUBS power resource left off
Message-ID: <ayQ2tl7VYXNDyyKu@google.com>
References: <CAJZ5v0htQdbmWBXgVsNeH3urtDsirtYVXxcn8CWxysz_0B+96Q@mail.gmail.com>
 <20261214035628.2306816-1-acaringi@redhat.com>
 <CAJZ5v0g5sZ9kL=k-QU2rJw6o=QM_WXE82mkopN=A0dYmOc88Gg@mail.gmail.com>
 <CAJZ5v0iTve0_1H4geQ=OkYdqKrAHX2Z1pDmYq-Rk0e79B9mf7Q@mail.gmail.com>
 <CAJZ5v0iF6e+3--mLy7xhfYQW0280cr+G-1EVB3BHYBBdMQeUwg@mail.gmail.com>
 <CAJZ5v0iHf2dpEuqLMVehiXv2p6woZJ3bLsztX8RxpyZjZrL6Tg@mail.gmail.com>
 <ayQyh-CFDAVJEjTz@black.igk.intel.com>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayQyh-CFDAVJEjTz@black.igk.intel.com>

On Thu, Dec 17, 2026 at 08:05:43PM +0100, Heikki Krogerus wrote:
> On Thu, Dec 17, 2026 at 04:21:55PM +0100, Rafael J. Wysocki (Intel) wrote:
> > I think that i2c_dw_probe() should just leave the device's runtime PM
> > counter at 1 until the above is addressed properly.
> 
> I only started looking at this issue, so no answers yet, but git-blame
> gives me a problematic commit beec6b0a30da ("i2c: designware: Use
> PM_RUNTIME_ACQUIRE()/PM_RUNTIME_ACQUIRE_ERR()").
> 
> I don't yet know if it has any effect to this issue, maybe not, but it
> changes the behaviour, and IMO should be just reverted.

Oh, definitely. It has no justification other than "straightfoward", and
it's obviously wrong about "no functional impact". It's also likely to
induce the very things Rafael is trying to reason about.

OTOH, Rafael also has a point, that it looks like this driver really
does not want to suspend here -- so it should hold a persistent (not
temporary / probe()-scoped) reference. Its state both pre-beec6b0a30da
and post-beec6b0a30da look very fragile.

Brian
