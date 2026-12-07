Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635956;
	b=Bop5LiRCC0SveCAFTYuZdgXL5cZmqqVusUpF0iEi8kaZOz/gojVgSedZe3KbelRc914x
	 zGrxzi/j0x4Ject8QeCWv6jkBAf2EzibRJblAhwnF/rWM9grnLyz6SzuZxnI2SxK1bH0m
	 SRZD1aoHEJRiShc24y87Eq5wuaRBf6sM980qI4TjqsiZbSNiPcwgPLUspz9leZ2kSNVnP
	 /uBON0Pfpt1yCA2hzleoEQxQ37o55TMQ0VzSK75t4e3eSMXeTp7uUMUPkAKBMcKw2lFFa
	 Ltj9q55QwiKqV0Ebgqwd3EoIUzsQB8sHeSH0X382Q/K5qfocLplSgO9D0w3hwCdNGjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635956;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=mH25J0iSLwjMrbfSHl3dgmc2+Hymu2+20VMSRF38tyg=;
	b=gqfgxCSDMqV5U9IRibzjCnd3p/616zoCJ+z6CUr629YzPxvsVhQtWi+nD4PgnCeo16v4
	 aYiyvYS9USyiYV8vzTc6BCdJktX33naAcgw6cYGbtcHpyXgLyElBhxSzcPuFLBZ+ENll6
	 JN5f2oqJNhrl3nF5PWs/xrSWs2Znk9TwSHL2r6fxoURBAndnXpKxZm9Uy5dXy/xKCXiwd
	 xqMGoSaLAXRShz+s2xOIX7aRtkB39QOV/6yG8N+kKL8dzzkrk7WB7MScSM4qdmSdUsD/H
	 lttpbSh+6WEbvnHNdPaZ0ITbDfopuqI9k32HxzV1oSoNsLibDxwXu/ll0VdoHPe5MUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LUMEHfhE;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E756606A33E;
	Mon,  7 Dec 2026 09:32:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E756606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LUMEHfhE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796635956; x=1828171956;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=mH25J0iSLwjMrbfSHl3dgmc2+Hymu2+20VMSRF38tyg=;
  b=LUMEHfhExczRn2vQMKlNFoHMCrlcFMNGV0pvv+aQ6LV0VFvRWJdNsJ2q
   b44N/Uv2P0S8p4q/om+0mxHuzgZFbdPySktdVvPJOt2U6/RqNzFEPY8+v
   LzlYRTd+F86/dTjuiIPkaPFcKgfga+bMYD6SyO9ndpas+euqaDlR/1TmG
   wfB7oPTUD3zsrodARFhjXIKlehn7HjmtgsjH6cOhB0kU3T286jPpN9kjo
   0FW4H7JJ5y0V6suFTg0xDwE1Eg3WKhRK3fH9eEGRrdtYHSfgkLX331D2K
   +oO6P527d4GO9ONnB4e6CZ0aQn5NL6CF3AX7oHsR1VZrx8JK+xwIMAPvW
   w==;
X-CSE-ConnectionGUID: 1GlIGfGHSgSMmwEokrg8ew==
X-CSE-MsgGUID: L9gCPILRT0WxSfVHqRcHPw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5546910"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5546910"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 01:32:35 -0800
X-CSE-ConnectionGUID: tSVSo6TmQ163Z4oAMR48zw==
X-CSE-MsgGUID: gTo01eWYQ4W0OkLgnwdBWQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="15235702"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 01:32:33 -0800
Date: Mon, 7 Dec 2026 11:32:31 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Javier MV <javiermv@gmail.com>
Cc: correctmost <cmlists@sent.com>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	dmaengine@vger.kernel.org, regressions@lists.linux.dev,
	vkoul@kernel.org, linux-i2c@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: Re: [REGRESSION][BISECTED] Lenovo IdeaPad touchpad does not work
 when idma64 is present in initramfs
Message-ID: <axZ9L7RaWLgN6yt8@ashevche-desk.local>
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
In-Reply-To: <179648820320.14288.1822100622136732138@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sat, Dec 05, 2026 at 01:30:03PM -0300, Javier MV wrote:
> Hi,
> 
> I hit the same problem on another machine: a Lenovo ThinkBook 14 G4 IAP
> (type 21DH, Alder Lake-P, FocalTech FTCS0038 touchpad), with the latest
> BIOS (JFCN51WW), kernel 7.3.7 and mkinitcpio 42. I think I found what
> drives IRQ 27: the firmware leaves the touchpad's interrupt pad routed
> straight to IO-APIC line 27, the LPSS I2C controller's line, and that
> line reads as asserted while the touchpad sits idle. Details below.

Thank you very much! This indeed sounds like a very plausible explanation.

> 1. Pad 82 as found at boot
> 
> The touchpad's interrupt is GPIO 135 of INTC1055:00, pad 82 (I2C3_SCL).
> The firmware locks only its TX side ("LOCKED tx"), so the kernel can
> still reconfigure it. I booted with modprobe.blacklist=i2c_hid_acpi
> and read /sys/kernel/debug/pinctrl/INTC1055:00/pins before and after
> "modprobe i2c_hid_acpi":
> 
>                            at boot       after i2c_hid_acpi binds
>   PADCFG0                  0x80100102    0x80800102
>   GPIROUTIOXAPIC (bit 20)  1             0
>   RXINV (bit 23)           0             1
>   PADCFG1                  0x0000301b    0x0000281b
>   INTSEL                   27            27
> 
> So pad 82 is routed directly to IO-APIC line 27 when Linux takes over;
> I assume the firmware leaves it that way. That is the line of the LPSS
> I2C controller (00:15.0, shared by idma64.0 and
> i2c_designware.0). No other PCI device is on that line. The routing is
> only cleared when i2c_hid_acpi binds: i2c_acpi_get_irq() ->
> irq_set_irq_type() -> intel_gpio_irq_type(), which clears bit 20 and
> sets RXINV. The firmware routes two unused pads the same way (84 -> 29,
> 116 -> 61).
> 
> 2. The idle line is what drives the storm
> 
> To read the pad while the storm was still going, I booted with
> "modprobe.blacklist=i2c_hid_acpi noirqdebug", so IRQ 27 was never
> disabled. It kept firing at ~18,000 interrupts/s. During the storm, pad
> 82 read PADCFG0 = 0x80100102: still routed to the IO-APIC, RXINV = 0,
> and GPIORXSTATE (bit 1) = 1. The line was high, i.e. idle for an
> active-low interrupt: the touchpad was not holding it low. Loading
> i2c_hid_acpi then stopped the storm at once (the IRQ 27 count froze),
> and the touchpad got its first interrupt on its own GPIO IRQ.
> 
> So an idle touchpad on this pad is enough to keep IRQ 27 asserted. My
> reading of why: _PRT routes INTA of 00:15.0 straight to GSI 27, so the
> line is level-triggered, active-low. Going by coreboot's Intel GPIO
> code, a pad routed to the IO-APIC must send an active-high signal into
> the ITSS, which inverts it for an active-low line. With RXINV = 0, the
> idle-high line arrives as asserted. I couldn't read the ITSS polarity
> registers to confirm that last step (they read as all ones from
> /dev/mem).
> 
> 3. Why it depends on load order
> 
> The storm starts when idma64 requests IRQ 27 and unmasks it, and it ends
> when i2c_hid_acpi binds and clears the routing. Whether the kernel
> disables the line depends on how long that window is. Before
> 9140ce47872b, idma64 claimed every interrupt, so the line was never
> disabled whatever the window.
> 
>   - Failing boot (mkinitcpio 42): intel_lpss/idma64 load from the
>     initramfs at ~1.31 s, pinctrl_tigerlake and i2c_hid_acpi from disk
>     at ~2.92 s and ~3.00 s. IRQ 27 is disabled at 2.98 s, after ~100,000
>     interrupts: the routing is cleared ~20 ms too late.
>   - intel_lpss kept out of the initramfs: everything loads from disk,
>     ~40 ms apart: ~2,400 interrupts, far below the ~100,000 that make
>     the kernel disable the line. The touchpad works.
>   - pinctrl_tigerlake and i2c_hid_acpi added to the initramfs as well:
>     idma64 probes at 1.321 s and i2c_hid_acpi binds at ~1.326 s. IRQ 27
>     is never disabled, and the touchpad works and is ready at ~1.5 s.
>     That's what I run now.
> 
> This may also explain correctmost's "Test 2" (i2c-hid modules in the
> initramfs, touchpad still failing): if the Intel pinctrl driver for that
> platform wasn't in the initramfs too, I believe i2c_hid_acpi defers its
> probe until the GPIO controller shows up, and the routing is cleared
> late anyway.
> 
> 4. Possible directions, and questions
> 
> I can see a few ways to deal with this, but I don't know this code well
> enough to judge which one is right:
> 
>   - In the Intel pinctrl driver: clear the direct IO-APIC routing of
>     pads that ACPI declares as GpioInt earlier, e.g. when the GPIO
>     controller probes, instead of waiting for the consumer driver to
>     bind. I don't know whether some platforms rely on that routing on
>     purpose (this firmware also routes two unused pads that way).

But we parse the GpioInt() at the platform device instantiation, I don't
remember when for this case, but it might be that pin control simply has no
such information at the probe time.

>   - The same, limited by DMI to affected models, if a general change is
>     too risky.

Maybe. But it's already quite a long list of the machines and in some cases
the IOxAPIC RTE is not #27.

>   - Leave the kernel alone and have distributions load the pinctrl
>     driver and i2c_hid_acpi together with intel_lpss. It works here, but
>     it depends on timing and on every distro getting it right.

Sounds like a workaround and not a solution.

A missed one:

 - Push OEM to fix the BIOS (unrealistic, I think)

> If you'd like me to work on any of these, please point me in a
> direction: I'm happy to write and test a patch, or to try anything you
> send on this machine.
> 
> correctmost: could you check whether your touchpad's pad is routed the
> same way? With i2c_hid_acpi blacklisted, bit 20 of its PADCFG0 in
> /sys/kernel/debug/pinctrl/<your GPIO controller>/pins would be set.
> 
> Two things I couldn't verify, in case someone knows or can find out:
> whether the ITSS inverts IRQ 27, which would make the idle line read
> as asserted, and whether the firmware routes pad 82 to the IO-APIC on
> purpose.

You can add apic=debug to the kernel command line and check the flags.

> Attached (xz):
>   - dmesg-fail.txt: failing boot, initcall_debug ignore_loglevel
>   - pins-during-storm.txt: INTC1055 pins during the storm, as found
>     at boot
>   - pins-after-i2c-hid.txt: the same after i2c_hid_acpi binds
> 
> I also have initcall_debug logs of a working boot with intel_lpss loaded
> late, and of the current setup (pinctrl and i2c_hid_acpi in the
> initramfs), if useful.
> 
> Thanks for all the work you already put into this thread.

-- 
With Best Regards,
Andy Shevchenko


