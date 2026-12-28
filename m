Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798492496;
	b=4zqx8DGGxCoxQj7FaPtL2bmv4lbf5pmQ936zbk1YjY3XjdnI0yc6o125PtMXO+6y5D2i
	 TPxy7tazZZXDwghAf78WIOnegG5e+XYKce0Waosy/xzyMzqiZHF6VMpoRJ6/urnFNpiRC
	 3ZWE/n+vkXFOBgCB+0exEmm89XEFoq4al1ignkgozjdjw6tUkjhpl8oJyFSlI3TGrptO4
	 7phSRieyCIcSWKcd+nczxmso/LYZLpuwZsoQ4+Rd4gvLInj9g7WES4tAMgUYzFT1OC3E8
	 ZgshTpCstk0bBkmjT73Wu1FuT6HpmwFcmdLxegJ7gbw3xBicKiKZqY86BnbngSGFwYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=PHWVGD2/3v/R5oFDMlnZGqL37VEKSO/pMF2q5gw0eMM=;
	b=zaELur1KU1unOW/oFu83nAmdpmsqHEM1yG/hQow5J8vQ8tEFCiHVmaLyEzSuGreC6IIy
	 zxy/yGFKLPnWHOqvf/SvrAAoQcsMG9vzCAKQMznSgbIUPhJ8JLQtY5DEAkKrs+F/gYZuw
	 Omfo/ti7ESxBjFvkkuy8yYyewxzbbbp/zgXnZnIuJmLGFI5b5CRPfk2f3yVFu63w04oM7
	 lApp/Y+K52R5mzEDbnOAqBwjIk7fEotFnUBskio6rAVlvawdpVCVIVxHRl130gcuAEBQH
	 U4wpJX2nWXsm02tB+bGF1rPrq/GuPJbvwqfDbtyzO7fxm8+6YU9tjhQvBV42FliamOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ndMfEqah;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B4C0606A335
	for <linux-i2c@vger.kernel.org>; Mon, 28 Dec 2026 21:14:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B4C0606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ndMfEqah
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5ffcf1681so7444048c88.1
        for <linux-i2c@vger.kernel.org>; Mon, 28 Dec 2026 13:14:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798492495; cv=none;
        d=google.com; s=arc-20260327;
        b=noqPD09r28MqARsUpUFkhljUOxPWjRKZ1PtV0FxV+lX4DQeif8bWgswkSFwShb781V
         l78OE5xuvfw7loMYydT9SK2p2+Kdzv+sjlO1xkzF/l0jmg4VdYj4Iu7Wg4Qd4jaq2tRK
         juyowR5I+D+hXKK8qas/PNZ5umJPq2DeICHvnqCFnGJ40W2pvpPJdyX5r9UT57AuswNq
         FQ4xYT4wFGKuDwaQOnYm199UxDZz+hdKpYS+MJY9SOuDD8yJ8oS0m7kbOiEmopSx4YPP
         kmCwzSIqiC+c0Gs+t+Zq+p4NiVw1ndORaiT349Vbb9q5FJdz8YIrngPtd9FVaWq9hiiW
         jBng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=PHWVGD2/3v/R5oFDMlnZGqL37VEKSO/pMF2q5gw0eMM=;
        fh=PYQ/GGIODMRwnvbqIiCqHI/KTdpoO158FmnaMd+XYgM=;
        b=T8j2UxLsWs5est5KGxxnFeiZvBZ9cZaU/WtNWFPms9T6QnfD7lpRthLFu428r1TO3r
         UGpNYRiaGTsMlKzhiH+S5R0rha64DKjMnLX07PsMzmCr8B5yWOAd00dRSyEYG8+brY83
         P3SH8VBMxfBq6pMqozQYr6U9ubXqK0uK9L+jGqV7FK6/IQVUD1voCbagZZyM+4bQIJ81
         2X5OvIY3mr15ueWb+RJ1yPbJZYK9HQjkLVZVOpw5o54ItxOulxluIFpQMfVu9FiWB+yI
         Hg+8gyBQdNdnF+eALPUQQkBtF/mLJ9c2EL4jGsO6i50esGb9aR5Sc26qVEplcRGl7jVJ
         r3Mg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492495; x=1799097295; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PHWVGD2/3v/R5oFDMlnZGqL37VEKSO/pMF2q5gw0eMM=;
        b=ndMfEqahkKIkE0ISOgMwpgdneJYkDv1BxPyKwpD2pmymabLZ2DPjH+ZE59NVXzvNea
         t9JhHT2dbBXIgwXlyvpl5JuSy3fBA086PAdHgOOAyiPNFokv2TMAV4MrglX7S3MmpKXi
         2o9gcDBOs/cThD/WWr3NB9no69mTvLa++t0ffcgDhUeiD88lJsMb/pVUeXYtRk5VB702
         DqhROnsPlcArcZ05fTfWSjy/3UqNAv/iGyNmFhBlvFa3zS6Hm/rjz4z2toGr3yjdJe2C
         aW2a4dWGLyG0wcuYIzPIX3XM+8oUGXxLkcMFS7oaM+xIJwuu5NV1K/oQk3ixCiAbNOFS
         D+Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492495; x=1799097295;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PHWVGD2/3v/R5oFDMlnZGqL37VEKSO/pMF2q5gw0eMM=;
        b=O+tmnNt5IWWG4ugB9gfvcdT/a9fS2fYbWjw5tfXMazRN8+kdE7J/vlkP3hAO9cPLUy
         qpDiQo/sZUqY+z15Jb7uPTOTmk28axN/AuQKBcsaG3fChYazvUCf5ZIewuvTGXKOyePi
         OKbWYXtWpPlIgW18vC49ZukkOCd608D91gBOtrWqHT24Hq3G+4UD/c9e20Lb88BffQji
         zVCWYMuY092CPX0dJxH8RcW+FRVR3WxoqiBDGqW1Npt+pwayDKOkCDcV6UVb57PsTnQB
         NxM84s5A71dJ2oxxUjR/JrUxVRUINf+oCFDk9J0iuE/3zObMhPBmYiOXr6d1FYFAl8yn
         IekQ==
X-Forwarded-Encrypted: i=1; AL+hErGat/GywYoEeybDCM2ax86jpKsOlK5ZKBa6jFPIb1kPXK4+o2Zmzdcc3V/bkeGStw2z5X8zVfFVsLc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9Lovxtnywh89MUbmeq4Qspo5Ma4s5KkCXdL9kHYi3R1gmBufN
	nGwUZa59ITbPT7qE0pORv1GG+uSCxc/v/WHmBqjizAdTo7qNHCkU4HFZY4Jz9axegcDrrIUOrqA
	xXOD6S0Q7kbgQ9R04p6u15KWx2m4n+Zc=
X-Gm-Gg: AZFdTZeqU5T7yiDYjvodp4Vjz0GNi6qEXrZg0V5AVdih05otlQw18DaPNKsE8lGzV+9
	ibxinaKQnw5eX6FBQca637D8T5fzJISdC1UPWhETVgUvaolQRggFMdfPwIZ7VqRh/CWu3kpKXXz
	Xkx3vHZukXCxseBHphpYi3gyvHPwFWShCac19VaSNv4I8JDxe9lOZcMREhcIQMtKiJl5oSGNZBc
	UH+rrQKJR+UEb2xVlwtyEGkx9MiJuEZS2Hz7q5LOQTAYYO5WfMyG+nbOPEZVgberLA41EG6FSxB
	a7HtajShBGw/pJqqvIqmJqiGFlNa/zmBDd/Rvz7l5FHaig3paGhCrVwnHevj/KGNj5o0A+lW9MH
	06ehQRYppwlF3cdpmO60NrN0SPBsUBFRHhzzNPYrvFz1L/CUFE9JKwDA5aRXvXrENI6koKCi3Mc
	VJYywLaEFc+Ettxuvf
X-Received: by 2002:a05:701b:4507:10b0:1d3:2ab2:25c with SMTP id
 a92af1059eb24-1d32ab2060fmr11297850c88.32.1798492495287; Mon, 28 Dec 2026
 13:14:55 -0800 (PST)
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221235545.25251-1-piotr.beska.dev@gmail.com> <bc42878a-204c-40b7-a191-7e8169ae185c@gmx.de>
In-Reply-To: <bc42878a-204c-40b7-a191-7e8169ae185c@gmx.de>
From: =?UTF-8?B?UGlvdHIgQmXFm2th?= <piotr.beska.dev@gmail.com>
Date: Mon, 28 Dec 2026 22:14:42 +0100
X-Gm-Features: Aa3M54pWpxeQGt58FNXAkRIhnPs4cglIwjtJIUnbGGev8VEiSf2RprrNQYcbkI8
Message-ID: <CACcsy5xg4NwmOmasQTwyD_iBe-WGMmvHct0KJfDhgqr0rCZ2-w@mail.gmail.com>
Subject: Re: [PATCH 0/1] i2c: piix4: Fix SMBus race with ACPI firmware on AMD X870/X870E
To: Armin Wolf <W_Armin@gmx.de>
Cc: andi.shyti@kernel.org, jdelvare@suse.com, linux-i2c@vger.kernel.org, 
	linux@roeck-us.net, matthew.bettencourt@gmail.com, rafael@kernel.org, 
	Shyam-sundar.S-k@amd.com, linux-hwmon@vger.kernel.org, 
	linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Armin,

thanks for looking at this.

> IMHO the whole ACPI mutex idea is _very_ fragile, as the scope and name of
> those mutexes should be considered implementation-specific, as they might
> change even between BIOS versions.

Agreed, nothing guarantees those names. But:

- They have been stable so far. \M408 plus \M409/\M410 with the same
  argument counts are in all 134 public dumps that carry this CPM
  library (several vendors, AM4 to AM5, several years), and unchanged
  between the two ASUS X870E Extreme BIOS versions I compared (1605,
  1715).
- If a future BIOS renames them, the check fails and piix4 behaves
  exactly as it does today. Nothing gets worse; that board just doesn't
  get the protection.

For v2 I'm also going to narrow it down to the boards that actually
have the problem. The DISCUSB4 code only shows up with an ASMedia
ASM4242 USB4 controller:

- loaded on X870/X870E, ASUS ROG Strix B850-E, Gigabyte B650E AORUS PRO
  X USB4 and ASUS Pro WS WRX90E-SAGE SE (boot logs);
- absent on boards without USB4;
- absent on X670E boards with Intel JHL8540 USB4, which use a different
  CPM table (CPMTBASL) whose power methods don't touch the SMBus at all
  (decompiled from the ASUS Crosshair X670E Hero BIOS).

So v2 only takes the mutex when \_SB.M625 (CpmSendDUSB4Command, part
of the DISCUSB4 code) is present as well. Every other AMD system stays
untouched.

> AFAIK this issue should also exist on Windows when 3rd party system monitoring
> tools are being used. Can you contact the manufacturer of your device and ask
> if they can try to fix this with a BIOS update?

On Windows the same race should be possible, but much less likely:
monitoring tools poll at runtime and usually pause around suspend,
while on Linux spd5118 touches MR11 in exactly the suspend window in
which _PS0 runs (8 of 12 cycles here). That may be why it went
unnoticed.

I'll report it to ASRock and AMD. The same CPM library already has an
SMBus routine that waits for the bus to be free (M47A,
CpmSmbusExecutor); the GPIO expander path just doesn't use it. Still,
boards in the field will keep running current BIOSes for years.

> That being said, i suspect that the vendor has a secondary firmware interface
> for performing SMBus transactions. Can you share the output of acpidump?

Here it is (BIOS 4.70, xz-compressed acpidump output):

  https://drive.google.com/file/d/1oFgTVE28QhprWTVuVTY1jywp4vQLvBw5/view?usp=sharing

I went through it again. The only WMI device is \AOD (PNP0C14, from
AMD's "AOD" SSDT, method GUID 95F20B61-3D44-41F8-87E1-03CBF94C4E8F).
Its methods mostly return buffers prepared by the firmware; one of them
(AM05) is a generic SMI mailbox that writes to port 0xB2, and the
tables don't show what SMM does with it. No WMI method or _DSM reaches
the CPM SMBus helpers (M409/M410/M47A) or \M408, and there are no
static SMBus or GenericSerialBus regions.

So the only AML touching the SMBus is CPM's CpmRead/WriteSmbusByte,
reached from power management: GPP8 _PS0/_PS3 (DISCUSB4) and, as a
code path, PWRS._ON/_OFF of the chipset (GPP7) downstream devices via
M4F1. In my traces (30 suspend cycles) every firmware access came from
GPP8.

Thanks,
Piotr
