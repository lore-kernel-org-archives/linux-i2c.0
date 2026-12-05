Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796488218;
	b=lxc/Sz2S/STzBTJ8LotjlNRLm9nhBYWVMpwo2+OEvJcg8xuHYJKUXryQs+W43M6BKc7b
	 mYcnHW++fCMXmaklIZ2pN8gHnFmoE0UGbkY3khSMHKv+dqxmTLJApDfnYiWPCv7qXGDOX
	 FZCPO3ii9XNoq47oehpuFXfKs+RGSQZUHQEV7GmSSI36jQKjeuQdpQDmaleAs1sbTc0zo
	 KaAH+Ah7VqjLE7VQaDLEE2oVORfCBm9w2mT45DKLD9JGiwoOwX9Q/jmdKQQZZtgX7rnka
	 tOsRZVdYf8s1p94DYvVXkKL0HZtCHTSTAI/gCRkwME2iJ+PB6gNlB6Hy/JAU6blpbyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796488218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type;
	bh=7YMgNqKkR5o0Mh7/nzW0A+q1mBVnAQsf31Kr3jGVzxM=;
	b=OFEk+k9yHIZUrkjDBG5M65KFrjFLaiQGJkU8PuwJmmP0rwTVfhGs0YqWJIVwMSHcZ2iq
	 WfX+BB4li91B6QS0FsjNZohE8AJ4XyvlXpQ3ZVoUEevVOpupOxnO4y4JwoTVbJ88BlCU3
	 O+Jnpo5tikrakEsOAXYsyvaLRz/KCYX5Yhn2jAtLuNbfV47JqDELAOKQDnJirAaGTG9DC
	 11DfEr9sVi2ErGN0YwbAwDXYBBXzKPOS2KyHTqsxJRRhdef1jOVy7Mp/ArQ2grUbgigPf
	 Z4tkQ6UuWBOhcPiVKT1wSKXdZGJ5bHO6FWAe4xErQz8xyZVptwPi+wi8I4vvkdamKlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l+BUgkIR;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29C6A606A333
	for <linux-i2c@vger.kernel.org>; Sat,  5 Dec 2026 16:30:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29C6A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l+BUgkIR
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-387609bc451so745283eec.1
        for <linux-i2c@vger.kernel.org>; Sat, 05 Dec 2026 08:30:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796488217; x=1797093017; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7YMgNqKkR5o0Mh7/nzW0A+q1mBVnAQsf31Kr3jGVzxM=;
        b=l+BUgkIRkPfPxvOkQpYoUNzhnqLu4vc6n5eRSILEOIgfA6A+TOuqIadRVmHYjFyRo/
         zNdvQQbKiHyJ/5rJqljAv/+oiQQNYshxACt8w7JPAdYq4HIUyjhs3OwM7npPRKftoUp4
         XqxbJL/rXyWOtbTLzae9CqAHikKFbyfT6xzIqQS7yZ/Hyye0AFCzLZPzRmBblwRyScXI
         rOHOxhOeQ7iMx4SwyPfodMq7b8mjggofCPYFMEf4y/KzJfGB94RX0zrg5HJSUWtl4s60
         vPKd8LUGXm0VEsNkMDJtBbPWuXvOEO26EwFjBi26PhlEPhxIiJzo9rNm5kivM2bXW5TP
         lE3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796488217; x=1797093017;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7YMgNqKkR5o0Mh7/nzW0A+q1mBVnAQsf31Kr3jGVzxM=;
        b=0t0CsPVSm3YCmHrFi9pCOxHVy3441Zk+knEXVA1hItxMIhzkcefRRdJeKree9fpAak
         gGt/a6RBXP3eQjwSwd7ax5tCJwu6+7kxT1N29Tv+/IiJTZ2XCa+3WiaqZiRN77MhpQWR
         siouRk+xK2/rMRVy8arCz5H118JN2DQW566ZphJSQiJrFEkh3+FwUAs5SVClHr0SR3/V
         3ccOMJqjGrpwCdn5lJRL/ebOsQv7UGO9TU34g5QGL+h1PK8Nxg6OVNgGLCfVsR5ANHbZ
         s2AWKpy1nqnYVyW+KbUykfbX4Hylfvisb4fajQ8OCWsH8pt0yJobqBc9u/z9IEgpwL19
         5beg==
X-Forwarded-Encrypted: i=1; AL+hErFTz0iRI1rK0UMtT3/h4obnh9rynrP+uapqQErfFvoy7xw2Amp/l7dVdIozOVom0mVBxDZ/XijCXEo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFaJ9fPlYIqfoDOQC6nl4tVX4j97172b/+TBckwHaltJmwYmsOp
	c52yUyaZ0Nk42uWl/MNH53mZWPKek7G9C2h3ItftCy4JR0yrj1SPJOsa
X-Gm-Gg: AZFdTZcHaBQifSIHNSZEAHO7mkEBeKcdVFwblAKvgR6VgT6y15mmohr48puaneKpKwr
	NkeYpgYoPZvoiuE6ahTjODf/ZDRimEThTbR1nP/ZN/oeErsyovbxrMGY8Pf0lm4zH/k6NiVUxYN
	+CqkjGO92dOX+AIkpTxQwctUKzh2iD5qu935HXhLkcO/14CYK/PEeYh8d6Iq25keUUdXql4ZgQY
	OyaKjHF8WZyfo6vJ52XG2M6dUVPS/UL9UhPfSFd60j2fOk0QMp/35q/bFQryX4glq9tVpFdt/7r
	7I8SgM3n/coA62mHPUSi8Cgn4Gmy5uBOl12WWs+7ExE+6NGvJqLkuvr91Yh0thr327MiHviXb9M
	ALIMg/3Y9y78USudFRy3cgpEEUDv13cKR3A9CIPWBrowEsbZ23tpECnUMOpvHBCP+xBTQ8iPINa
	Bdw/5JHx/hVIvoZ6o415abfGl2xNJfcAd0e+D5n7yOdZYu4YoI0DLIcvmwml7Yx6LWq/dVHa1cT
	AIbwpl6Eg36tsScUt5+dZ5L8fm3PdXWj2esbrl96ce883uh+9ZwI6DRzeWfXwqOOJ9qnxDK2tyM
	VXkIwRQtVJb0Pd+jgsOKh+a3ae8bul7akI96sS2Ru2aouX2xtsz4D+oFpro=
X-Received: by 2002:a05:7300:8812:b0:387:1587:67c3 with SMTP id 5a478bee46e88-38742cf7d31mr8784836eec.7.1796488215390;
        Sat, 05 Dec 2026 08:30:15 -0800 (PST)
Received: from [127.0.1.1] ([186.153.252.80])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207adecsm23260460eec.3.2026.12.05.08.30.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 08:30:14 -0800 (PST)
From: Javier MV <javiermv@gmail.com>
To: correctmost <cmlists@sent.com>
Cc: Mika Westerberg <mika.westerberg@linux.intel.com>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 dmaengine@vger.kernel.org, regressions@lists.linux.dev, vkoul@kernel.org,
 linux-i2c@vger.kernel.org, linux-gpio@vger.kernel.org
Subject: Re: [REGRESSION][BISECTED] Lenovo IdeaPad touchpad does not work when
 idma64 is present in initramfs
Date: Sat, 05 Dec 2026 13:30:03 -0300
Message-ID: <179648820320.14288.1822100622136732138@gmail.com>
In-Reply-To: <1654dd48-c86b-4756-82cf-d1fec5732d60@app.fastmail.com>
References: <5ed857f5-59ae-4052-8f2e-dac7fcd014cc@app.fastmail.com>
 <20260203100452.GE2275908@black.igk.intel.com>
 <5d134f4f-f7f4-4972-9adb-6d10ede5c1bb@app.fastmail.com>
 <20260204123107.GN2275908@black.igk.intel.com>
 <5ed53c66-69e9-45e1-9b89-e3d555ff412c@app.fastmail.com>
 <aYNHeqYYa9ixrksM@smile.fi.intel.com>
 <e7a0d992-ed5c-4435-b567-e0b873360a48@app.fastmail.com>
 <72c71247-8b54-4820-b25d-34f659e7f957@app.fastmail.com>
 <20260204153402.GR2275908@black.igk.intel.com>
 <0d13a547-5f4c-4d5b-83e2-3530469d36c1@app.fastmail.com>
 <20260205103129.GT2275908@black.igk.intel.com>
 <1654dd48-c86b-4756-82cf-d1fec5732d60@app.fastmail.com>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="===============7900578422250245865=="

--===============7900578422250245865==
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

Hi,

I hit the same problem on another machine: a Lenovo ThinkBook 14 G4 IAP
(type 21DH, Alder Lake-P, FocalTech FTCS0038 touchpad), with the latest
BIOS (JFCN51WW), kernel 7.3.7 and mkinitcpio 42. I think I found what
drives IRQ 27: the firmware leaves the touchpad's interrupt pad routed
straight to IO-APIC line 27, the LPSS I2C controller's line, and that
line reads as asserted while the touchpad sits idle. Details below.

1. Pad 82 as found at boot

The touchpad's interrupt is GPIO 135 of INTC1055:00, pad 82 (I2C3_SCL).
The firmware locks only its TX side ("LOCKED tx"), so the kernel can
still reconfigure it. I booted with modprobe.blacklist=i2c_hid_acpi
and read /sys/kernel/debug/pinctrl/INTC1055:00/pins before and after
"modprobe i2c_hid_acpi":

                           at boot       after i2c_hid_acpi binds
  PADCFG0                  0x80100102    0x80800102
  GPIROUTIOXAPIC (bit 20)  1             0
  RXINV (bit 23)           0             1
  PADCFG1                  0x0000301b    0x0000281b
  INTSEL                   27            27

So pad 82 is routed directly to IO-APIC line 27 when Linux takes over;
I assume the firmware leaves it that way. That is the line of the LPSS
I2C controller (00:15.0, shared by idma64.0 and
i2c_designware.0). No other PCI device is on that line. The routing is
only cleared when i2c_hid_acpi binds: i2c_acpi_get_irq() ->
irq_set_irq_type() -> intel_gpio_irq_type(), which clears bit 20 and
sets RXINV. The firmware routes two unused pads the same way (84 -> 29,
116 -> 61).

2. The idle line is what drives the storm

To read the pad while the storm was still going, I booted with
"modprobe.blacklist=i2c_hid_acpi noirqdebug", so IRQ 27 was never
disabled. It kept firing at ~18,000 interrupts/s. During the storm, pad
82 read PADCFG0 = 0x80100102: still routed to the IO-APIC, RXINV = 0,
and GPIORXSTATE (bit 1) = 1. The line was high, i.e. idle for an
active-low interrupt: the touchpad was not holding it low. Loading
i2c_hid_acpi then stopped the storm at once (the IRQ 27 count froze),
and the touchpad got its first interrupt on its own GPIO IRQ.

So an idle touchpad on this pad is enough to keep IRQ 27 asserted. My
reading of why: _PRT routes INTA of 00:15.0 straight to GSI 27, so the
line is level-triggered, active-low. Going by coreboot's Intel GPIO
code, a pad routed to the IO-APIC must send an active-high signal into
the ITSS, which inverts it for an active-low line. With RXINV = 0, the
idle-high line arrives as asserted. I couldn't read the ITSS polarity
registers to confirm that last step (they read as all ones from
/dev/mem).

3. Why it depends on load order

The storm starts when idma64 requests IRQ 27 and unmasks it, and it ends
when i2c_hid_acpi binds and clears the routing. Whether the kernel
disables the line depends on how long that window is. Before
9140ce47872b, idma64 claimed every interrupt, so the line was never
disabled whatever the window.

  - Failing boot (mkinitcpio 42): intel_lpss/idma64 load from the
    initramfs at ~1.31 s, pinctrl_tigerlake and i2c_hid_acpi from disk
    at ~2.92 s and ~3.00 s. IRQ 27 is disabled at 2.98 s, after ~100,000
    interrupts: the routing is cleared ~20 ms too late.
  - intel_lpss kept out of the initramfs: everything loads from disk,
    ~40 ms apart: ~2,400 interrupts, far below the ~100,000 that make
    the kernel disable the line. The touchpad works.
  - pinctrl_tigerlake and i2c_hid_acpi added to the initramfs as well:
    idma64 probes at 1.321 s and i2c_hid_acpi binds at ~1.326 s. IRQ 27
    is never disabled, and the touchpad works and is ready at ~1.5 s.
    That's what I run now.

This may also explain correctmost's "Test 2" (i2c-hid modules in the
initramfs, touchpad still failing): if the Intel pinctrl driver for that
platform wasn't in the initramfs too, I believe i2c_hid_acpi defers its
probe until the GPIO controller shows up, and the routing is cleared
late anyway.

4. Possible directions, and questions

I can see a few ways to deal with this, but I don't know this code well
enough to judge which one is right:

  - In the Intel pinctrl driver: clear the direct IO-APIC routing of
    pads that ACPI declares as GpioInt earlier, e.g. when the GPIO
    controller probes, instead of waiting for the consumer driver to
    bind. I don't know whether some platforms rely on that routing on
    purpose (this firmware also routes two unused pads that way).
  - The same, limited by DMI to affected models, if a general change is
    too risky.
  - Leave the kernel alone and have distributions load the pinctrl
    driver and i2c_hid_acpi together with intel_lpss. It works here, but
    it depends on timing and on every distro getting it right.

If you'd like me to work on any of these, please point me in a
direction: I'm happy to write and test a patch, or to try anything you
send on this machine.

correctmost: could you check whether your touchpad's pad is routed the
same way? With i2c_hid_acpi blacklisted, bit 20 of its PADCFG0 in
/sys/kernel/debug/pinctrl/<your GPIO controller>/pins would be set.

Two things I couldn't verify, in case someone knows or can find out:
whether the ITSS inverts IRQ 27, which would make the idle line read
as asserted, and whether the firmware routes pad 82 to the IO-APIC on
purpose.

Attached (xz):
  - dmesg-fail.txt: failing boot, initcall_debug ignore_loglevel
  - pins-during-storm.txt: INTC1055 pins during the storm, as found
    at boot
  - pins-after-i2c-hid.txt: the same after i2c_hid_acpi binds

I also have initcall_debug logs of a working boot with intel_lpss loaded
late, and of the current setup (pinctrl and i2c_hid_acpi in the
initramfs), if useful.

Thanks for all the work you already put into this thread.

Javier MV

--===============7900578422250245865==
Content-Type: application/x-xz
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="dmesg-fail.txt.xz"
MIME-Version: 1.0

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
BLcAAZv8Au/cE9obtJixxGf7AgAAAAAEWVo=

--===============7900578422250245865==
Content-Type: application/x-xz
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="pins-after-i2c-hid.txt.xz"
MIME-Version: 1.0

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

--===============7900578422250245865==
Content-Type: application/x-xz
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="pins-during-storm.txt.xz"
MIME-Version: 1.0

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
PeMVmgABpxWzwgEAYn+767HEZ/sCAAAAAARZWg==

--===============7900578422250245865==--
