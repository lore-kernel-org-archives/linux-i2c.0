Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797008287;
	b=B8kh0SwoR5GFlAjiN487s01L5T8Zh7dlpMcdmSByNkxoNcQReHwx/LSsOYLjq/jGXGnq
	 ADIedWhqSZBFWanXoIY9RMAVxcXndAy5N2mNyBauuVRye3K6qq0v/MFswODPRsMk6Ahtp
	 BPXRt29ccB7kcQhDsdenRCxUFFWDZbNtzzPgwgrYMFsRaQlkpOHjcQGyb+z02AZbPiz6R
	 qCbef5fsuT3HEUHB3ac+ys7O33bowgASXiOa3udZ2Mx3GDjebOed+mYSYJbZlM12kZZvn
	 BYG4xiZWjO2OCN804fRRLiLX9GY3Mrp62dPVUwFdYv+xuFEh5110Hv7Ih5KV4bEMRkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=HuJnN3PBw9kRJsiIHpaN5qnnJ3AhGb3UM6yxXBi3JMI=;
	b=F/uKBF0x2CBAqD/McXv855RIRSH0SgGaIj+iXr8uWdqz8gnhhpqmPoXD713cQW25i2ys
	 fyHfPx1crFIaiBN7CszJURhQiOuiDzuudC5mQ6oglL7yijAQhApttXMc7T4ApWuWZ/7Ke
	 DbrI7JjH+0QpCb5KtiFFwKez8t4jXzedFnPZ/kNuF6dGpDCRuTe3Ym/Q5DqQmoST8qLcD
	 52EySWM7n70Z95iuRLjdX6FIEZ1IMT7kxNEgftcRf6kmicd6kmi64fi7TCd0p7/bD3EPb
	 jBLJqNoGGQ3PPG6ovnEcwLSDjMY3KXF94ZQd/OtNACpenD4Co6M+bV4lsW8qOA2jrfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bAB/kC69";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7C78606A31A
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 16:58:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7C78606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bAB/kC69
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b8a1f59d5eso1278651a12.3
        for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 08:58:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797008285; cv=none;
        d=google.com; s=arc-20260327;
        b=M31YElS5iWNquFzNs/uOSk2NLbYZ2Ugd+cTVgsBlqBXh7GP7wsLZ3aWfqHChs6pvg7
         SdcU9RK35/QOzueH/aOPQjIel1OMkpy2w/rhJo4/XYw4F3X2jj4SXSC/JoWNT0PcAKEx
         6y9vA1N6XH6vMIKSAiUUThzx3OoRzWYMkNjTMBEvgKdhQheMDEERd3Gg55kIOuHaEs4K
         6vdnssGx8WvP3c67Cz4yQFF+xOX44Y28HH562qA6e/wbcpI9tGaf053H3wC/fl90LbV+
         0acQf9xlD5aRE0TZeH6sByEGleFuEChaO6B9bH9HWz/GyGjQ02kx3tByT8pOOiCHoMPT
         GR4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=HuJnN3PBw9kRJsiIHpaN5qnnJ3AhGb3UM6yxXBi3JMI=;
        fh=ZeeME5kUGUjdcQmTfM1t221qiO9vhk6bMNj9D0fnx/k=;
        b=IMPa+pEdwHNZR/U9ijM9wuuhykz8YEQ+F2btTVzkxWtskeQH5BzySCAYY74O7ZAafz
         s6JZ8uQyiFHnQZjvOVi/u5HcSOZEDp91sV4Ziod8YG4q8/Ijrbq6KFKeHYSC4V2s/vMw
         4CeMXwfxditDXKcbwW+o22aYXugjZlTfcdqaKDO47thWeGsuiHCjwjQi5NVmqEcsFM//
         1UtTxNOPhIDXBvR8LWcbHV75v+0AxyfV0pWRu5JlOBnzljrRE66cYMcSnbJl1a2p4SCv
         DFv7xvB9wZAnJvYPuJNTnaZH4GOSjQC2XHQpJMkHRHX2YskDvZXcOHaQFBId6Dk6mMTO
         jgMg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797008285; x=1797613085; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HuJnN3PBw9kRJsiIHpaN5qnnJ3AhGb3UM6yxXBi3JMI=;
        b=bAB/kC69W7f0tIr/rBw2XZZObQBZjt8EUvt8HiQZmCiRxg8C5tcmViXtwCpxy4YSNS
         yNpD7Bw2Kvlbx1dsWfYnA9eN37WXu8rG4jkd2ZvfVXHZGJ/vnBGSyg3+oia0HijqFtAS
         d+LY61G/XHLMwlU4fjbPbMmCN7F+qWhwuBOwMFr24+39WbuafArKu933kmK2pSdRWBwR
         fFruaDwMB4MgAzMbSx1PcGhtpgc9Lr+u5kZDxL1B6nxdR54LwmGwO06HtJfCm/f74cLw
         XGJUpzG9ffe94zZdaNNVDBqdJXF3rKJaWWAoiNTUrqg62pknxbkgvbLosD0Zx2/Bl5l4
         Ezwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797008285; x=1797613085;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HuJnN3PBw9kRJsiIHpaN5qnnJ3AhGb3UM6yxXBi3JMI=;
        b=nlPFYf7Pf3pM15RgPl066tzHjPCUOiwOnZPYqimr7MBl0C2168OVbLiTP4MrXmcWkz
         hKnjAzZkBr3A2UF6hAWtiQyPiHaRWRArnxjPqySS5wP82v1DliUqBLtLZqiviAnD3TPh
         ngJDMM7b1AO74YHseKhtwRtpWekJNS+mJQl8jB88cThFiAz+ItZBSpy3szA7e9s0o2Gj
         N7N0MOvs3m3cXnDAI0laUKZBtavF4DoFf7SRdPrZrU9TyQf7Rk0rCwICFz5T1B1imY1y
         9ALC0jaSkw7LOMpX71nzVEjdk2jVHKveoQGm36wzGKUYBntUue0b5yM6McX6QvYFobZd
         oeNQ==
X-Forwarded-Encrypted: i=1; AL+hErEuhdeCd6rr1MK0AzjLG4lVyIjS2iI7v6Jn+LV7Zb32Jz7FaDgfDUE3wlpCIYQ89wUgWkqX1nvmFcY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFiQDqF+58B/u2ExsOSKZWwCLj1OnqjeKd5a+mL+jefQifu97n2
	X42+vgAvRKyDhwKF5Ks3ICRfLpBN3dA7q038EZB9VCsfN2Ahb5bO6s9taR0JKGaCv9Ev7q7qS9I
	BTCXNc5AzMFg4cX71bGJQ0m72zvx/yts=
X-Gm-Gg: AZFdTZed4ZpuXHEAHJos441SlG/E0WznNKQVCR74BHrqUwRsISH7MYUFXrhSdaIOYTz
	Fhx3urSQTKLJD7oqgnsGCRN5vbLwUi/caqnpDb7/wJtti92srN1pnjM5bUXOxF01IkjJbTLgBiW
	fSmVmCcilmDwSYOPmSKNZuw5I75Bj08Z0MyYP6J+j4YGjw26+u2sGupQLY5cF8Y55qtom/NwQbQ
	YTZH4xDVdXZ6dGIXyJrvj3/4K/DAOsBBdwF+pZsAjsbrb9vs7sLzLdoZVFDWkLlpWUbR5T3PSIh
	/NouhuJ8NVlpWGNw3Fsu31+Xma0fYVl/wPEzeECbuBGgaGjkpX0zp1ZadVrAllSkGSITys8CN7L
	RKe+9xXuvIXgCvdO0MqtLPPH+NGYTi7BSJVpodGhd48B1LY0TmEb4WjnQE2nS1kSnTr7S+x7C5A
	YY4t4sTp6x+LE2VsM=
X-Received: by 2002:aa7:db5a:0:b0:6ba:6667:a330 with SMTP id
 4fb4d7f45d1cf-6c16c7bde14mr1597258a12.30.1797008284972; Fri, 11 Dec 2026
 08:58:04 -0800 (PST)
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <72c71247-8b54-4820-b25d-34f659e7f957@app.fastmail.com>
 <20260204153402.GR2275908@black.igk.intel.com> <0d13a547-5f4c-4d5b-83e2-3530469d36c1@app.fastmail.com>
 <20260205103129.GT2275908@black.igk.intel.com> <1654dd48-c86b-4756-82cf-d1fec5732d60@app.fastmail.com>
 <179648820320.14288.1822100622136732138@gmail.com> <axZ9L7RaWLgN6yt8@ashevche-desk.local>
 <179675379010.7778.4448134525128150564@gmail.com> <axhU0upicWj833pC@ashevche-desk.local>
 <CAG6q6aXQvkFjXvVHjy6ZfNCBjqOWKzB6hOx8WD31AoBcqm5S5g@mail.gmail.com> <axvt1Omu2s-thviH@ashevche-desk.local>
In-Reply-To: <axvt1Omu2s-thviH@ashevche-desk.local>
From: Javier MV <javiermv@gmail.com>
Date: Fri, 11 Dec 2026 13:57:27 -0300
X-Gm-Features: Aa3M54pJP7aQ8d3pfN4tJVfeXTpnuL0-dagkXkmBDVYDkuhOKPQYdBlpR_CK3-g
Message-ID: <CAG6q6aXzyYWfUnO_oQCfai1Ch6UGHBgVGUKe43aV7kQ7pc25+A@mail.gmail.com>
Subject: Re: [REGRESSION][BISECTED] Lenovo IdeaPad touchpad does not work when
 idma64 is present in initramfs
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: correctmost <cmlists@sent.com>, Mika Westerberg <mika.westerberg@linux.intel.com>, 
	dmaengine@vger.kernel.org, regressions@lists.linux.dev, vkoul@kernel.org, 
	linux-i2c@vger.kernel.org, linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 11, 2026 at 02:34:28PM +0200, Andy Shevchenko wrote:
> While I'm still thinking on a better approach, can you test this one
> https://lore.kernel.org/r/20261211-pinctrl-intel-mask-before-irq-v1-1-362347f5f59b@gmail.com
> and tell if it anyhow helps in your case (it sounds familiar, but the
> case there is slightly different, I would like to sort out if these
> are for the same root cause)?

It doesn't help here, and it doesn't look like the same root cause.

I tested v1 on vanilla 7.3.8, without my local workaround. Times are in
seconds since boot:

  boot  patch  pinctrl probed  LPSS probed  IRQ 27 disabled
  1     no     2.921           1.023        2.518
  2     v1     2.789           1.059        2.741
  3     v1     0.947           1.095        2.779

In boot 2 the line was already disabled when the patched code ran, so
it doesn't say much. For boot 3 I put pinctrl_tigerlake in the
initramfs and blacklisted i2c_hid_acpi, so the patch masked the pad
interrupts before LPSS requested IRQ 27, and nothing reconfigured the
touchpad's pad afterwards. IRQ 27 was still disabled, after about
100,000 interrupts, while IRQ 14 (INTC1055) had none. Pad 82 still read
0x80100102 at the end.

In Timur's case the pad interrupt arrives through the GPIO controller,
where GPI_IE masks it. In mine, GPIROUTIOXAPIC is set and it goes
straight to the IO-APIC, so GPI_IE makes no difference.

I have the build set up, so I can test other patches. I can also send
the full dmesg of any of these boots.

--
Javier MV
