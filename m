Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796403098;
	b=q/7UX0rxAztC43gpQSJnpOgQMWHSnVsjsxCdTscKWvP4IsLlDX7t5neJopLUUfkQtXps
	 j/3mI4Tx018ky8yG/6H/KfqN4lkMhcdVyGkGX+rUash/7vdjs3LwjyAclaZ6y4kgBstWd
	 jqheCx9LaLuiMMkbwJadG9fniRa7JFogEMxYKOw7df8OGCSqEYRQsEiE6db1B5Falvnks
	 SNyXLSWSj/CARC40R2kIwZCgb0arwPSNkzNObVsuVFAvYb0WguAs3AIOlJkxQhcT6+5GK
	 2VWcgJmFEt67lAbcH7+gBUrGMfT9yQu4AZ18es/N0EP6l+fVRG0vAbgI6pMqhB69gXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796403098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=OrcddwQWiXLOJVssfDe/f0TQZAtYRHpVQsg2Hz+ds74=;
	b=HpIons0ROnZisFEcTqBbTXDSyrLHoAusCNERCM5vTd2SXCdL8qbOGBajhLaXI2IoPtr9
	 hc/H52Xelc4jKnD0wC/hhFRwVszEK5Fo55bSzEej/nRKYENCnrk1lAhozkIduw6xM6/PG
	 Dz+7HbBssNwof33Glt9iejpqBy35HjA1fQCHnXkiBbS0MWg+iv+9+i3OaEXAxJifstV9d
	 x+YCX5b9k8PzXNSt7nEXywLmfRcyeg+/nlOzqTTNdP2Neiyqp8bT1ulxUg+8KcRD3CKnH
	 Fe37tggJUPWSTBXsPWlag5G/9m4LYyYIW/OUGv9hEJFI+Xg7hlgg3iPW68Dn9hEyJXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mUSZP06Z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E0C7606A332
	for <linux-i2c@vger.kernel.org>; Fri,  4 Dec 2026 16:51:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E0C7606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mUSZP06Z
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso1429023a12.1
        for <linux-i2c@vger.kernel.org>; Fri, 04 Dec 2026 08:51:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796403096; cv=none;
        d=google.com; s=arc-20260327;
        b=lbg3G37QKtEXT6MwAJO3gT/T4Ci4LtxbfoHble1Qrn3qyy3jbIDidoUN4ifz4Jeb8r
         kklSumBNaiMcOpYokCOgP/DD/XbycaYsUgHufKOhkBsfa/iticbdAsl+jh2DsDJqyarc
         sMvTpUIy5tE2GCH7zUvpUujTs6NRGjlTX3T32TcAjAU1jOrTU0UBCpT+tn2Jbdq3cCdD
         cmw2p7EwT5B+Udn4ftL4YHctMX7O26tzziDN+WwbCP59ozYkVMCtAlp8xKdqxlPBVxKN
         Amuu0rFoMMaok1JT/BTogM6M+JhWDvnkDebg7XKlZ5gW+meszJb4wFn0MENUgz+Fn331
         ULaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:in-reply-to:references:mime-version
         :dkim-signature;
        bh=OrcddwQWiXLOJVssfDe/f0TQZAtYRHpVQsg2Hz+ds74=;
        fh=/dR4Q4IsPKp8mhdcB85PqqFHPxtq8dKHS53nUtoI5Q4=;
        b=TsKG41y1d16uCh7dncqistZVKtTz0zK8nWC0bhfAAlddWeVydSJvCzvmA6aN5ltZ9L
         r/WCwePAJjN0z7pZPMKp5X3bsgg7+uD7+VwTa1Tt4iIH+g/p97UHf3ENbtOGAxp+0Kud
         YfP4pyaIvw56EWF55RcFVFVKXEpR6U9aGCGaSLrS7jJOb59Acr4i3rqWnU/Y4W2vMd4G
         QFX+/p5I/7MboK00se6k+ynElLIiW61MdHzaLLc9sIZpOKu/tGQ9vhh591TDk298HsTj
         NoTKmqtUr/D0Ar0NAQRkPxZGggvSiwOZ4Q1WMTJGr/sjk+/XGBswf6S9zDjoYsK13yM4
         Sxtg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796403096; x=1797007896; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OrcddwQWiXLOJVssfDe/f0TQZAtYRHpVQsg2Hz+ds74=;
        b=mUSZP06ZF8K2iB/GSep3t/DWm+aTFJ86VUJbJ/o7kZP/uvBXu48eRvlHk8A5XQMwca
         mjcMCLZAwnVGnawByXj8ho4oxiqoKt4+LHqF8WYRDwNiLKc9FxO1KqmGrmbvBjGV0kvq
         lIiWSfkGDxl+izg2qWesXPVHV3tvjDTPMONvY1dhUtqlYSsICvG19nksxENoG7cilPTt
         Y9p7Py0995Be70uRFvRkfYFpirLuk7fg/f+1PjabywVY4tyPdqJPX4AtofZ/hUwt07F4
         SK9AXbLW1WpdN+HcjAnygtHJvdNhxyM3LJlAIyRhwg+DSiu9T/1em5Pk2NKqJkU9nyek
         ay0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796403096; x=1797007896;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OrcddwQWiXLOJVssfDe/f0TQZAtYRHpVQsg2Hz+ds74=;
        b=eowXbYiIRTdrM5B2OA3ZfO1W52rHDcYZanxCIvZU1z0wtXLp+s57K57jrYRNbzvvhB
         ZtbsxGiwGUMStIZGCEct6myHV3z81IzI5sqrH24Vc/qykKx4uAzYGMRCkZvTjAQaLJYx
         OPGxOA7vygY7+o6UhoEShhTJz++7+TmHFgben3LWRYAq3swLq9V8X5DLdeO3dAu1vk1X
         ReGlZpsSipyyTJDvI1ZV4bs67fqgXukud/qO5Asr7+f9QCndDdqXNfXXoPeO3s8pwcF9
         9eRgFjMOcjDOLFBdLgNaOa5A+860yrd3uZMyy90zTe7IWkQlz6WmzOcLGOiYVWVlKvI+
         g9Qg==
X-Forwarded-Encrypted: i=1; AL+hErFwRvAmICukYZSURAErIf2/1IfyGV/Ky8z48vxH678dJAqMW2Rn9u9AE/hsmZJiPf0PrOvP1wVvuO4=@vger.kernel.org
X-Gm-Message-State: APuU4Z828kuvhs6pQAdTHaT9TCUWJdKLnM/2/FL5UQCOGiv8VQaP9QSv
	pgkOOpqlkOXLhcDjcyH2pAchdsHGE6Ic0+/UJK29/TDfdDlqoClpNLeYWtG/kvjQLdbeRclkckV
	DNqOlXY59XWMms51arb1BZHRIdrzYV/w=
X-Gm-Gg: AZFdTZdzS23C39j8Gua4Vnb/SeMCWyYmpxTIhbsKDt5c0AUVpZMqIMoU+eFOUXqnZt4
	gmgGYvc+d/4OmkK5liXSoCtRkL0o/NL80oqATMw0REXQmRU0y/W7XT7HizoBhafUAKz2bFAKG8M
	Ht9Z6Lngz9+LT/IDXvOhpTnxopsg55aO36BICvIKCwknXv0HEaYYuVeGi2NwObyCuTEDKEMCtmY
	L8rK3A5Z49NIXJ21tWfGgUvG3gMp/G32iKTSH3dpQf1ZQeeQOACKBVDQh6FvnSgoIZZNUSszEyl
	AuwLb7h6Eg30sdxNK+1IYdI5dJhvRBfXn89AMjCBb920KWM56k4Tx0R00JB35TQSSw/4ED55L08
	yEE2xJQLKfj4TSspTcAhKqHZulYWBlvfvWvg=
X-Received: by 2002:a05:6402:4445:b0:6ba:85f6:9b4b with SMTP id
 4fb4d7f45d1cf-6bcc125d15fmr1850886a12.41.1796403095743; Fri, 04 Dec 2026
 08:51:35 -0800 (PST)
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118104935.1716-1-linux.amoon@gmail.com> <20261118104935.1716-2-linux.amoon@gmail.com>
 <awS8c3RFkv1D07dc@aurel32.net>
In-Reply-To: <awS8c3RFkv1D07dc@aurel32.net>
From: Anand Moon <linux.amoon@gmail.com>
Date: Fri, 4 Dec 2026 22:21:19 +0530
X-Gm-Features: Aa3M54q8QL3GEx5LtmV91E_Y2ckxKIY5BCaYULjfx5j4VnsA84tG-f-ny5C8eKQ
Message-ID: <CANAwSgSbA4h72k33EsHk22eVez8=UG3RBEaP1KmQJvJoAPLTQQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] riscv: sbi: Register SRST handlers with firmware priority
To: Anand Moon <linux.amoon@gmail.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
	Andi Shyti <andi.shyti@kernel.org>, Sebastian Reichel <sre@kernel.org>, Yixun Lan <dlan@kernel.org>, 
	=?UTF-8?B?UmFkaW0gS3LEjW3DocWZ?= <rkrcmar@ventanamicro.com>, 
	"open list:RISC-V ARCHITECTURE" <linux-riscv@lists.infradead.org>, open list <linux-kernel@vger.kernel.org>, 
	"open list:I2C SUBSYSTEM HOST DRIVERS" <linux-i2c@vger.kernel.org>, 
	"open list:SYSTEM RESET/SHUTDOWN DRIVERS" <linux-pm@vger.kernel.org>, 
	"open list:RISC-V SPACEMIT SoC Support" <spacemit@lists.linux.dev>
Content-Type: text/plain; charset="UTF-8"

Hi All,

Gentle ping. Any more review comments on this patch?

On Tue, 24 Nov 2026 at 03:51, Aurelien Jarno <aurelien@aurel32.net> wrote:
>
> On 2026-11-18 16:19, Anand Moon wrote:
> > The SBI System Reset (SRST) extension currently registers its poweroff
> > handler using register_platform_power_off(), which assigns it a lower
> > priority than the default PMIC poweroff handlers.
> >
> > On platforms where OpenSBI handles system poweroff, a PMIC handler may
> > run first and perform I2C-backed regmap operations in atomic context,
> > triggering invalid wait context and scheduling-while-atomic warnings.
> >
> > Register both SBI SRST restart and poweroff handlers using
> > register_sys_off_handler() with SYS_OFF_PRIO_FIRMWARE. This gives firmware
> > handlers precedence over default-priority PMIC handlers and avoids
> > board-specific workarounds in individual PMIC drivers.
> >
> > Defer handler registration to a device initcall because sbi_init() runs
> > during early architecture initialization, before dynamic memory
> > allocation required by register_sys_off_handler() is available.
> >
> > Preserve warm and cold reboot selection, retain the existing legacy
> > poweroff fallback, and report handler registration failures.
> >
> > Cc: Troy Mitchell <troy.mitchell@linux.spacemit.com>
> > Cc: Aurelien Jarno <aurelien@aurel32.net>
> > Suggested-by: Aurelien Jarno <aurelien@aurel32.net>
> > Signed-off-by: Anand Moon <linux.amoon@gmail.com>
> > ---
> > New patch:
> >    Link: https://lore.kernel.org/all/20261110061429.2036-2-linux.amoon@gmail.com/
> > ---
> >  arch/riscv/kernel/sbi.c | 43 +++++++++++++++++++++++++++++++----------
> >  1 file changed, 33 insertions(+), 10 deletions(-)
> >
> > diff --git a/arch/riscv/kernel/sbi.c b/arch/riscv/kernel/sbi.c
> > index af1ccea222f1..ab6e5bf25411 100644
> > --- a/arch/riscv/kernel/sbi.c
> > +++ b/arch/riscv/kernel/sbi.c
> > @@ -512,23 +512,50 @@ static void sbi_srst_reset(unsigned long type, unsigned long reason)
> >               __func__, type, reason);
> >  }
> >
> > -static int sbi_srst_reboot(struct notifier_block *this,
> > -                        unsigned long mode, void *cmd)
> > +static int sbi_srst_reboot(struct sys_off_data *data)
> >  {
> > -     sbi_srst_reset((mode == REBOOT_WARM || mode == REBOOT_SOFT) ?
> > +     sbi_srst_reset((reboot_mode == REBOOT_WARM ||
> > +                     reboot_mode == REBOOT_SOFT) ?
> >                      SBI_SRST_RESET_TYPE_WARM_REBOOT :
> >                      SBI_SRST_RESET_TYPE_COLD_REBOOT,
> >                      SBI_SRST_RESET_REASON_NONE);
> > +
> >       return NOTIFY_DONE;
> >  }
> >
> > -static struct notifier_block sbi_srst_reboot_nb;
> > -
> > -static void sbi_srst_power_off(void)
> > +static int sbi_srst_power_off(struct sys_off_data *data)
> >  {
> >       sbi_srst_reset(SBI_SRST_RESET_TYPE_SHUTDOWN,
> >                      SBI_SRST_RESET_REASON_NONE);
> > +
> > +     return NOTIFY_DONE;
> > +}
> > +
> > +static int __init sbi_srst_sys_off_init(void)
> > +{
> > +     struct sys_off_handler *handler;
> > +
> > +     if (sbi_spec_version < sbi_mk_version(0, 3) ||
> > +         !sbi_probe_extension(SBI_EXT_SRST))
> > +             return 0;
> > +
> > +     handler = register_sys_off_handler(SYS_OFF_MODE_RESTART,
> > +                                        SYS_OFF_PRIO_FIRMWARE,
> > +                                        sbi_srst_reboot, NULL);
> > +     if (IS_ERR(handler))
> > +             pr_warn("Failed to register SBI SRST restart handler: %ld\n",
> > +                     PTR_ERR(handler));
> > +
> > +     handler = register_sys_off_handler(SYS_OFF_MODE_POWER_OFF,
> > +                                        SYS_OFF_PRIO_FIRMWARE,
> > +                                        sbi_srst_power_off, NULL);
> > +     if (IS_ERR(handler))
> > +             pr_warn("Failed to register SBI SRST poweroff handler: %ld\n",
> > +                     PTR_ERR(handler));
> > +
> > +     return 0;
> >  }
> > +device_initcall(sbi_srst_sys_off_init);
> >
> >  /**
> >   * sbi_probe_extension() - Check if an SBI extension ID is supported or not.
> > @@ -677,11 +704,7 @@ void __init sbi_init(void)
> >               if (sbi_spec_version >= sbi_mk_version(0, 3) &&
> >                   sbi_probe_extension(SBI_EXT_SRST)) {
> >                       pr_info("SBI SRST extension detected\n");
> > -                     register_platform_power_off(sbi_srst_power_off);
> >                       srst_power_off = true;
> > -                     sbi_srst_reboot_nb.notifier_call = sbi_srst_reboot;
> > -                     sbi_srst_reboot_nb.priority = 192;
> > -                     register_restart_handler(&sbi_srst_reboot_nb);
> >               }
> >               if (sbi_spec_version >= sbi_mk_version(2, 0) &&
> >                   sbi_probe_extension(SBI_EXT_DBCN) > 0) {
>
> Reviewed-by: Aurelien Jarno <aurelien@aurel32.net>
> Tested-by: Aurelien Jarno <aurelien@aurel32.net>
Thanks for your testing.
>
> --
> Aurelien Jarno                          GPG: 4096R/1DDD8C9B
> aurelien@aurel32.net                     http://aurel32.net
Thanks
-Anand
