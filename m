Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797829159;
	b=XAM/LQi445llwtdFetYwsbx4B52YU0ZUuMJWBXa5Yhs/EDLcQimpG7wwEoXF5lEZYkSW
	 dXa8IPGNGSxl5jTBXJi5Bp+yjutKaD667TqI2nXpBTPFmWj3VZdd9uy8GhO0Q3wlRBb9t
	 cvU9YWUL5xCktd0RD0Vk8KHO9ZrOZ9cNNOM3SEha+KduTHXgGTVRK5H989tV903vBGF5N
	 197AJmjrrAfk3kraZKZbZijtBKaR7wdvdcdwfgX9RaiPCYu1FjSnvcQ5Y3MzBWeNTfx8Y
	 11fdY67A4CKqjlZPZV+UFiVO76IFnVOEw5JsEQ5CkLuFX1qh7N8J/okuHhz9P8B8OwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=PMtixPnXufhOz38xy7ZheyWWmkRTAKpQR9cM+iqRE9o=;
	b=MBP99AtfgGST+E3eDr1ufc+YYhcOkW9r8nDZ4bmw1CMRlZxth6Dg3h/nhJvIEOHS3JhE
	 0cwUc6c+/+72OfMOJd74mwNA17/0DNCwz42KFWnlUYOhNPAXmzQMlyaHLJXFa+0hvrgRq
	 c3buRqULMCn3tXJkgoEXsDRdE2s4sRMAjKf5D3jbP9GD4Rdby/A00xYB+T2SptF9typRF
	 H9TGj61JEaE8C+BvFs6C1f0YpeacDg/gn+5vIC6tuT14ur9yJDizQWtZFRAI77/2Q6x5z
	 /0ItCrds/QcWaJg62eqwSdFrNiTluDcDFso/SFTCWa+KFObhEw9O/GBZhBXyHwSpy5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F0pLr9lW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40F0D606A334
	for <linux-i2c@vger.kernel.org>; Mon, 21 Dec 2026 04:59:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40F0D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F0pLr9lW
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b8ed09eaa3so9122157b3.0
        for <linux-i2c@vger.kernel.org>; Sun, 20 Dec 2026 20:59:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797829158; cv=none;
        d=google.com; s=arc-20260327;
        b=gHoT+KBqphdahl7/SQ0QKLxQsGYC4u1MFLHUD61cNgCIW0IvdXnm/HpiAnO956KRr7
         AoB3dtgBMApKL5DukahUE6Sc5gtO3XqDLMNLNchYD6VrXxHLbydEbcJh2gd/l7T6jf37
         12PmmCLj96Wwnftko+F6F2mlot+T8KSzouR3WNdi42KMOLT0P8pQQUEecq21Li1DEL1r
         wiRv5785e/n01v4N8gT2hHPHzL0JV78DKJCGw0qEjgW9hUgpkr8GteIHkoqKhKgow2lN
         whzG7yeHnnB/BY2KXCGvKe1e34vonv9l6XBRa7St1Jv3cWx9M0mOWu91uby7bdLjOfDC
         wB+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=PMtixPnXufhOz38xy7ZheyWWmkRTAKpQR9cM+iqRE9o=;
        fh=coAPD7cSCNivC3OVxY7khu6fl+jk3Zn0mw9+sjQjyX0=;
        b=J+8o4NivtRv+Ejqrm/41kVH6kdGT8z34HMWRKaXTgfgPlnon1QTtxjugvxpb3zNnRQ
         KLLhXLRXBT3a5ZsD6dcGvRSwlz7bwlTD17vH/VIqBqSIm6FGF3EMsC/t3+oDE/UcYQDj
         2qqo4KcTF3yC7m7kcQFKDR9R0oqCxabRlrrO513QXB6t7wmlB6tECBIIw/CazmPw2qRn
         +6eSqJD70q0bYpkSIAXnPd1gXFw5ky1SuY4wPoByKSYnAwjTwW70z8gUmB0pe+DUKhvv
         PVgAzgVHetq6QeUbM7UobN+Eq/VNvL4b1Wkh8HoAbCRVzlqeK7AyPH6FY5HiR8nt3KcK
         rEDQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797829158; x=1798433958; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PMtixPnXufhOz38xy7ZheyWWmkRTAKpQR9cM+iqRE9o=;
        b=F0pLr9lWJWOzqcHCpBySpa2xezoaQ85Pwts+I+PJ8C2teZ0r58VlWRXEzX6lqf64r4
         e1u1ZtXYUpZBaxRadCePLKSrp127dTYDK8kO9UnTdyzetggySXWuHyjkhHf2j1MwgLBv
         XXlXAQTzyMymvnV2nk2iOGqxOebP6ctwxKndvkzYSsxrFNFNDQoNebjplS1KE2xa9BID
         9QqcJC+trrHvXzLgf4BWUWyw/5Trr3gXfMDRdehoS8KfWsuz6Vzgu8XAMu9svWIwGmbb
         3ndvuLdSyyweZ/5Dl90N+wxXxWUFr4wuGktcdPVH1aNnI/OuzJDpOOXLth71g/mYVZGl
         SYtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797829158; x=1798433958;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PMtixPnXufhOz38xy7ZheyWWmkRTAKpQR9cM+iqRE9o=;
        b=hWEt18q2X4aumLxZSiQrE6ymj+YmxTBFSr43yGtVZTzsDMoPPbFPH1uuebLFD8eTD3
         x6/6GAhcjznvd7INagmjhTSyq0QHfjdo0DA6NqCw6cVKVsfgGvMAvBj2yCZ/cZ4msWPm
         5B3B1WlpdpPXgHGO33RIJUqUIglGkgJ2cWvI+ZAgvCGSh+epxJC2FUFDu+7e9XCVJ54f
         4CFKb30PZXYdWpjnV1yXR3VyeoBwoHfmoaqdXvq53RLhfHL7FEZ4djj9Ai5Vn4Z0qFIP
         E9+dJF2BCuu7YfPGk+jcZonXIIEHIu29QJHbMEmWj4uohsFtZeZ6US8r1vq7NIjWReoo
         QrUA==
X-Forwarded-Encrypted: i=1; AL+hErFsXBZRu7c+O09cf5ZFHpwR3BmBLSrk9bI2oN30zECldsxYZ7OfNUa7TyoStRE8aZlnizbyavFQSL0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIlLp+aZ84TkySSyZf1CNawCXERRj2OkLpx47U9TLh3ZRDAuvB
	fOdbwL8w2rFmgQC6GGT54TuCeobuDzxIylFGChJcz9V7G95ZE9pSeLanBFFXsWyYmkY6LgyCq2M
	U9Uwd+p2QHvCLLq2GhfMFE2G/TSnlFGs=
X-Gm-Gg: AZFdTZe3HX8sw6v6g/s2OG0CAh2Bes7f6d61r66IJMhBP1/5XBPzADYUixGnZTfQP28
	HeJWqLsDpobJ2EEYSWvR+J3TBJf76TM0IYaqZpAvKrKA8qregDjOTTgwkWgYkDWDZ1om1ZDiGiM
	ZvqXRXl5HcHtUXp4ITfeAdtYi3PbS93MWDE7hc+ToeL2vFrHTJNubSKh163C8gXBUupyAaUh1KH
	PnhXsOyArMjEWhjFj2ReNo3NcbMS0CBBseXc+AucE1ZZbb0rF4JoHTN2l+cgnvIreX26ASLIbuu
	PM6E0ThGTLln8tCcMZalgx9bpp9cOrV+jnoU/tZvHXPMJtqoO1bdR7U5zHPDKF8MXTZ4UuKf/NN
	22KS6Upyhc8fEuBtbXmcfyPK3FzVwOuKak8RdY60cSOOv97dWeW10aXmzHeMS
X-Received: by 2002:a05:690c:60c6:b0:8b3:5969:f27a with SMTP id
 00721157ae682-8b8e4aef41emr17064707b3.6.1797829158140; Sun, 20 Dec 2026
 20:59:18 -0800 (PST)
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201165508.39336-3-muchamadcoirulanwar@gmail.com> <20261220004301.57285-1-brucer42@gmail.com>
In-Reply-To: <20261220004301.57285-1-brucer42@gmail.com>
From: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
Date: Mon, 21 Dec 2026 11:59:07 +0700
X-Gm-Features: Aa3M54pat1V8ozx91cfTAUxA-qNnprmhBXU9oBrfAJnvV4yA-ElFQw0MOnKaZtc
Message-ID: <CAO26r3S=P9BD2B_-EaiYmWT5gio+7RNw30zV9s2EngAgUNhHkQ@mail.gmail.com>
Subject: Re: [RFC PATCH v8 2/4] i2c: rust: implement SMBus access via IoBackend
To: Bruce Robertson <brucer42@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Igor Korotin <igor.korotin@linux.dev>, Danilo Krummrich <dakr@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Alice Ryhl <aliceryhl@google.com>, 
	Mark Brown <broonie@kernel.org>, Joshua Crofts <crofts@kernel.org>, 
	Markus Probst <markus.probst@posteo.de>, Shuai Liu <847807867@qq.com>, linux-iio@vger.kernel.org, 
	linux-i2c@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	driver-core@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, 20 Dec 2026 at 07:43, Bruce Robertson <brucer42@gmail.com> wrote:
> So the write side works for a second driver.
>
> The driver also needs the new Sync impl for I2cClient<Bound>: it
> keeps a &I2cClient<Bound> in its driver data for the property
> callbacks, and with that impl removed the build fails with E0277,
> since Data must be Send.

...

> For patches 1/4 and 2/4:
>
> Tested-by: Bruce Robertson <brucer42@gmail.com>

Thanks Bruce for testing this with the SMB347 driver, confirming
the write path and the `Sync` impl for `I2cClient<Bound>`. I'll
include your Tested-by tag on Patches 1 and 2 in v9.

Thanks,
Coirul
