Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753914;
	b=RfLc8s1XV1PIFujsYycpvD3XHeGrp+N/y5A+HkYfLrQWAgAdsQkJC+dDI/N3Y1Js8nCH
	 W+Kv8GwqDwyZn3I8QA3jvxQR/ViZEQOIqLydh2IIT1SZ9cofThuQ0TlGIBTQh8q4axoK1
	 uQqP11x6CM+UqDWJEnHNI0XDht3Yg4wY/GwuFa4ng1wqAEf4FuWOOS/Q+G+JVTpVIYRt9
	 04bSAEHaOcBv2Z3XpeN4NJpfAgo7Z1S6oh5QIjcNlQM7h9OSEPBfPV5Q4LsD+t50CLS7z
	 be2Lx6OrUDvLM5MtICgx33US3AK9T6DD7tRSOw/D7Nyj+JXJw2WyyHd6y6pP4jrcL2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753914;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=7yp5E0om0urD2ApjNKrS/+mNFncSv8N4/2hyCE/8XeA=;
	b=RrufMHFV1bWiAWwYDypY9mXddiVtEKOuyCl3c2O3VtKQT/3WJSWzi3IqEjxLPJn6kAWu
	 F/oC9mN8TtEyfCE5MwgyqsaFIU17evJPrsGbk9v6OXeHdTNSWCs1EP+jiezUQAhjru82l
	 qBgIOKEB0ps4P6bKjb8bYuGzu2R4opl6LUkJNstjyplEhjVoDiVYJF7jLrxwEAnxaf1rZ
	 FR2j8R8HnrCW3wjUJw4iyPzWLX0jwCzr37Wrbadod0t7cNHieGpO6MPD7WlGx9tn2Ao+2
	 fzJy5W8eBxLsM1+Cosh9xeG52thdBJrteRBYHEq1Rm2EyLVXKwdq9coXZKu4NP2qkqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H3rHYLnb;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EE2A606A32F
	for <linux-i2c@vger.kernel.org>; Tue,  8 Dec 2026 18:18:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EE2A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H3rHYLnb
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce12248de51so13512a12.0
        for <linux-i2c@vger.kernel.org>; Tue, 08 Dec 2026 10:18:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796753913; x=1797358713; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7yp5E0om0urD2ApjNKrS/+mNFncSv8N4/2hyCE/8XeA=;
        b=H3rHYLnbJxlPcgtPUQtXTCsdwerNAVPp+7WQlgY5ETn3qTgyuePoceNjbPiMqu0v2D
         7ZWLqBych+cNofkt2MjbxXe+YoTycjxiaFaTydkSdHQOjdq4sHRVApRzGqs+4k1P2vaW
         /twA/1UHDzTfRunTm0mKZn33OhOMxhMHh6IqsxqKldKmrJhnNkmF06D1T8+ek2MwEDDp
         khCPJ3cLIL/RxMGRpPXSZbkYG6mKstle9ZOcstSgQY86TLKWnwVkM3r9edFLy3HhS8iA
         vx2+7lu8jytNzjkcscRdPqvPqQXXZ06GJyNKUnSMuWQvWGbKQ6vTAQdWd6wST3mjAM01
         PYYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796753913; x=1797358713;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7yp5E0om0urD2ApjNKrS/+mNFncSv8N4/2hyCE/8XeA=;
        b=EM1KjPSwkfNAWIj1eEunFJF38KO7eMg27zKJBTXenroIhvzlBCkbCEbpfL8kA+wUaF
         2g3eJUKIK50y3bzVY3F+r98To8L3XGEJIuh8BqjPBGo2vRKRDYmNxqZWBu4XhfrQEMSi
         y20Ywz8vMS1h1ul4IQGToZ9k40Q6GrDSALr4GUHAJrnRq05PRT4jY8LsO70614xgKSim
         GYZuYtXyC2+4tDATMhtetW6Ba0XNqiSdbZ5TchS/CxY8kWyhYHAHZGIOGrMQAeT9e/Iy
         M+Mbgfsb0rhiLaffVCRRk/Qdk4Uwiv+aRjbwO/S/BjS7HlWxz2TE7SbISqCWxC7BNw7o
         QEXQ==
X-Forwarded-Encrypted: i=1; AL+hErGCx8MKxQxpKO+CBjBvu5rAS4fHn0TrUUKoXm75913wVXAiUvjS8X7c8fYTuTWx/FvBPKYrCXWgvRo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDqJtTJ39Xgr0arkq5b61E57pdiiblDHdWNZaW9ExIV2Iw1i1g
	0A/oRXUJ6CpIR8hXfLlVtRCQcFbX2ccRJJW7AAku09bjO8y0qWnmXwI9
X-Gm-Gg: AZFdTZdcwLIja6BErCXedro31b2VC5G/e4qI4uwbm4IbUyIn+ZXpFDi+TVMiYvIw/Pq
	2SHNjbuUQo7RsZNQ9uopELnsZmb1yevKJo7KWw8MzEPNnyaSb6eeYxACi6aIyoS5pCtiVnQG2Lw
	b3T1UOPLW/EAchIbmNHeDyJts8rcGZoXXFVdDh59sWTLzVkJMwW3wFHIt1Ft/TtXQuu4rPbQzwv
	BC8Ta5ev1K0LaONUje0hmeul7Sj0+Yf2HW7OLc7d5XlCxRXbXMkke7VTQVV2dfRDrsY0laeMajW
	4xlJ96EJ1nqSHhpU5KoCC1W++o68/IfeU96t91m0+P85ht0BUTkV0uiVok9MlNKFmdFDQ9eWyIi
	q45ZcsTAAMDHZv6HGtKw+arD6UbNIevFnYQ5qmTVhh7CqhpoTWDQZRyfDWR22dG22y21No36hAO
	0OwHvu9BegYYelJ6Au7Mj2dTwS6wqzMD7JelT4XIK9TW6Hx6qmlDIVAS1+LgrLSMtUnSKRzDu7o
	uB+FWrHDwjG1T72CMWiTYYKm0aMHimdOD1gBpEbL1WbbPK3OyxQAU63yWJ9neILdFc7SnGbo2TV
	w1ksXJOZ4yoCo6gG5feQ+RrBQdwt7p9ZyKs8/FB9tvEqdkqb88FvbQRHZX0=
X-Received: by 2002:a17:90b:6cf:b0:3b7:e57f:ba82 with SMTP id 98e67ed59e1d1-3b86f6f7d82mr397909a91.29.1796753913215;
        Tue, 08 Dec 2026 10:18:33 -0800 (PST)
Received: from [127.0.1.1] ([186.153.252.80])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8703a6915sm277046a91.2.2026.12.08.10.18.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:18:32 -0800 (PST)
From: Javier MV <javiermv@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: correctmost <cmlists@sent.com>,
 Mika Westerberg <mika.westerberg@linux.intel.com>, dmaengine@vger.kernel.org,
 regressions@lists.linux.dev, vkoul@kernel.org, linux-i2c@vger.kernel.org,
 linux-gpio@vger.kernel.org
Subject: Re: [REGRESSION][BISECTED] Lenovo IdeaPad touchpad does not work when
 idma64 is present in initramfs
Date: Tue, 08 Dec 2026 15:16:30 -0300
Message-ID: <179675379010.7778.4448134525128150564@gmail.com>
In-Reply-To: <axZ9L7RaWLgN6yt8@ashevche-desk.local>
References: <20260204123107.GN2275908@black.igk.intel.com>
 <5ed53c66-69e9-45e1-9b89-e3d555ff412c@app.fastmail.com>
 <aYNHeqYYa9ixrksM@smile.fi.intel.com>
 <e7a0d992-ed5c-4435-b567-e0b873360a48@app.fastmail.com>
 <72c71247-8b54-4820-b25d-34f659e7f957@app.fastmail.com>
 <20260204153402.GR2275908@black.igk.intel.com>
 <0d13a547-5f4c-4d5b-83e2-3530469d36c1@app.fastmail.com>
 <20260205103129.GT2275908@black.igk.intel.com>
 <1654dd48-c86b-4756-82cf-d1fec5732d60@app.fastmail.com>
 <179648820320.14288.1822100622136732138@gmail.com>
 <axZ9L7RaWLgN6yt8@ashevche-desk.local>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Dec 07, 2026 at 11:32:31AM +0200, Andy Shevchenko wrote:
> On Sat, Dec 05, 2026 at 01:30:03PM -0300, Javier MV wrote:
> > Two things I couldn't verify, in case someone knows or can find out:
> > whether the ITSS inverts IRQ 27, which would make the idle line read
> > as asserted, and whether the firmware routes pad 82 to the IO-APIC on
> > purpose.
>
> You can add apic=debug to the kernel command line and check the flags.

Thanks, I did:

  IOAPIC[0]: Preconfigured routing entry (2-27 -> IRQ 27 Level:1 ActiveLow:1)

The IO-APIC treats a low line 27 as asserted. With RXINV = 0 on pad 82
and the touchpad's line idle high, the line can only read as asserted
if the ITSS inverts it, so that step is consistent, even though I still
can't read the ITSS bit itself.

> A missed one:
>
>  - Push OEM to fix the BIOS (unrealistic, I think)

I gave it a try anyway. So far I know of three Lenovo product lines
with this storm on IRQ 27, each with its own BIOS:

  - ThinkBook 14 G4 IAP (21DH), BIOS JFCN51WW, Alder Lake-P, FocalTech
  - IdeaPad Slim 5 16IRU9 (83FW), BIOS PFCN14WW, Raptor Lake, ELAN
    (correctmost's)
  - XiaoXin 14 IAH8 (83BF), BIOS LACN42WW, Alder Lake-P, ELAN
    (runzi.wang's report in this thread, 2026-06-27)

The changelogs of the later releases (up to JFCN51WW, PFCN19WW and
LACN44WW) don't mention the touchpad, I2C or GPIO. I asked Lenovo on
their forum to clear GPIROUTIOXAPIC on the touchpad's interrupt pad,
and asked affected users to post their model and BIOS version there:

https://forums.lenovo.com/t5/Other-Linux-Discussions/I2C-touchpad-fails-on-Linux-irq-27-nobody-cared/m-p/10056794

runzi.wang reported that acpi_osi=Linux fixes it on the XiaoXin. On
the ThinkBook it changes nothing: pad 82 still reads 0x80100102 at boot
and IRQ 27 is still disabled.

> >   - The same, limited by DMI to affected models, if a general change is
> >     too risky.
>
> Maybe. But it's already quite a long list of the machines and in some
> cases the IOxAPIC RTE is not #27.

If Lenovo doesn't act, would a DMI quirk be acceptable as a stopgap? If
so, where would you want it, and what data per machine should I collect
from the people who report?

One caveat on any fix in pinctrl-intel at probe time: on Arch-based
distributions pinctrl_tigerlake is a module loaded from disk. In my
failing boot it probed at 2.917 s and IRQ 27 was disabled at 2.980 s,
so the routing would be cleared only ~60 ms before the line is
disabled. It would only beat the storm reliably with the pinctrl driver
in the initramfs or built in.

Thanks,
Javier MV
