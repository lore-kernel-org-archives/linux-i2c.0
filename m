Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618259;
	b=iaSJL3FZo/Z8nOj70jGjHTrY5EJRy8YmcIeAVQ2wVxxY4Upd0cmJ5DO5EevItuN8XNNg
	 UXEucepqD8IqHzrkF+qKy6y/m3p7e5kVYAUc/dbNeHKrtfV8VVoAo+6l4fLVXHVaUk7uV
	 yCjj1mnDA+bilHu4MLWBLSV+fbx8VbNw4tvXUNGjvNoXQXV9JKyWRtFP9nIrDS1nFZUsu
	 MkixV1LROkm0F+/+QuaDqLOKYRg02m58VvClu8/yB2AHv74NzmOBhK0NcKldC+NzuidGb
	 /vOs3MtKXXkbvirhwPHYy9L+DJL0Dm0+kxP2mG/FVUhqwmnDCbJ50azraqf1K1Tah0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618259;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=l9w9c1cSQ67AgCv7hrLW0oDEWAhR8Q6NuXspJDo1vkI=;
	b=S7f8itpZhLHRvMwBJOkncCuCY6v2mpmxMQe/GRLSMhvnWeiALZsrWCcrfsbQZFsjVczk
	 sQQfgIbuZZ7joVhQVShe+Q2hihVHxJLwoAzsEnZZWjnVhLVDnHAySNsnDCeR8Zout7Rqi
	 w+p5lHsVJHe6a2Z2yUBCq6IK6M3rm5pHhl1b6vDYh4nVQ2ief+LN/MSLUIYpotdc0NTX/
	 VMKKRdm0Rtw+iKtL18zkMYgmgWdBNkxoiV8TNjAOvq7xgjg1LeVRHGTnjK7bYBR98MnEh
	 HhDncqimF54ZH6Ano7aTeakpUWbJQ+EeEQl1SiVDcjVrOUYhLG0o1QxIKpTaq9SN3Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dpi05VHm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27090606A333
	for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 18:24:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dpi05VHm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2F6D1F000DC
	for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 18:24:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797618258;
	bh=l9w9c1cSQ67AgCv7hrLW0oDEWAhR8Q6NuXspJDo1vkI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Dpi05VHmkLdhnnPYxQYGi+vPPchTNYUCWSrhJVmqFBvV73RH0R7XwUCgG4UOoY2ir
	 y3ivbhsB3M5NS1i0VQkHS8+Gx62m1Zfu26hsHbY8c8kORsx8tJKsY7Q3OR2cqWxWZK
	 AO9p1P8nDa+AO0+ul6fQt0NDgCmxiuetEt3oBCwPW5QStqpg0ccE5d01fwser59bbp
	 93GoddLNpX299USSb1qgWh/Gvr4W2pfnF+UmT2M0WHBzTl4+mIWDsYGHHUSwkAsegW
	 kfZowt7Hx4shN9GCwHkr/qgPmn+xX9fjUDXMWrMcdfZnA1tTxi1SZH1WjNFgrW4kAD
	 cBeUBUxZ5co+A==
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3ae5ab4fcdcso21454981fa.3
        for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 10:24:18 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHg6Y4PSfEEG6TJ1iw/lHS0LMMPa6S3sBIgiW8cNFa6Mie03vywhUAtwCqS+z1GqaURTYTFC9DaHn8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFu+7kSEdRL0q+/9npwYiqFLN8Xx1bcND51kRLerX7f5J108m2E
	J5bGVvQtTUfq12oPf/JEjCx9M3gT4rdSPpTEjwQP4kqbksAjDxWm9OhXJom5KJptRJjjbj0pu3E
	aUig4GSv7LOjqstb9tKGOaspWiK/GvhU=
X-Received: by 2002:a05:651c:993:b0:3b0:3a7e:848 with SMTP id
 38308e7fff4ca-3bba4a4b404mr17058781fa.4.1797618257151; Fri, 18 Dec 2026
 10:24:17 -0800 (PST)
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAJZ5v0htQdbmWBXgVsNeH3urtDsirtYVXxcn8CWxysz_0B+96Q@mail.gmail.com>
 <20261214035628.2306816-1-acaringi@redhat.com> <CAJZ5v0g5sZ9kL=k-QU2rJw6o=QM_WXE82mkopN=A0dYmOc88Gg@mail.gmail.com>
 <CAJZ5v0iTve0_1H4geQ=OkYdqKrAHX2Z1pDmYq-Rk0e79B9mf7Q@mail.gmail.com>
 <CAJZ5v0iF6e+3--mLy7xhfYQW0280cr+G-1EVB3BHYBBdMQeUwg@mail.gmail.com>
 <CAJZ5v0iHf2dpEuqLMVehiXv2p6woZJ3bLsztX8RxpyZjZrL6Tg@mail.gmail.com>
 <ayQyh-CFDAVJEjTz@black.igk.intel.com> <CAJZ5v0hqW59GNk5Dk5OtJvoA_mFzm2m3rZx87akp6y-nDrgyUg@mail.gmail.com>
 <ayUqP3pmUdgm1eWk@black.igk.intel.com> <CAJZ5v0gXO3NEV7jKCDw7ztGrKMQnPhnMh0V=k8Q2Xi2Gz2JcaA@mail.gmail.com>
 <ayVYHNIcaa5gXYgH@black.igk.intel.com>
In-Reply-To: <ayVYHNIcaa5gXYgH@black.igk.intel.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 18 Dec 2026 19:24:04 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0hfZ4w9mjSViHGLbWa4waBQ1jYBbXfDBVTAj1KcWpV5Vg@mail.gmail.com>
X-Gm-Features: Aa3M54rrAzIZq6UZsm5LVnVRLAhxExtVmrKSHG5yNCWpwFMQymu6mcGa6Q40Y3I
Message-ID: <CAJZ5v0hfZ4w9mjSViHGLbWa4waBQ1jYBbXfDBVTAj1KcWpV5Vg@mail.gmail.com>
Subject: Re: [REGRESSION] 6.12.119+: USB-A ports on ThinkPad T480 lose power,
 EC.PUBS power resource left off
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Augusto Caringi <acaringi@redhat.com>, linux-acpi@vger.kernel.org, 
	christian.poetzsch@kernkonzept.com, mika.westerberg@linux.intel.com, 
	sashal@kernel.org, linux-pm@vger.kernel.org, linux-i2c@vger.kernel.org, 
	stable@vger.kernel.org, regressions@lists.linux.dev, 
	Brian Norris <briannorris@chromium.org>, Andi Shyti <andi.shyti@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 4:58=E2=80=AFPM Heikki Krogerus
<heikki.krogerus@linux.intel.com> wrote:
>
> On Fri, Dec 18, 2026 at 02:22:39PM +0100, Rafael J. Wysocki (Intel) wrote=
:
> > On Fri, Dec 18, 2026 at 1:42=E2=80=AFPM Heikki Krogerus
> > <heikki.krogerus@linux.intel.com> wrote:
> > >
> > > > > I only started looking at this issue, so no answers yet, but git-=
blame
> > > > > gives me a problematic commit beec6b0a30da ("i2c: designware: Use
> > > > > PM_RUNTIME_ACQUIRE()/PM_RUNTIME_ACQUIRE_ERR()").
> > > > >
> > > > > I don't yet know if it has any effect to this issue, maybe not, b=
ut it
> > > > > changes the behaviour, and IMO should be just reverted.
> > > >
> > > > Indeed, reverting commit beec6b0a30da would address the observed
> > > > symptom if I'm not mistaken, although replacing it with
> > > >
> > > > guard(pm_runtime_noresume)(dev->dev);
> > > >
> > > > would be even better.
> > >
> > > I agree.
> >
> > OK, do you want me to send a patch doing that?
>
> Hold on. I'm still not sure I understand everything. :)
>
> That hack was originally introduced in commit cd998ded5c12 ("i2c:
> designware: Prevent runtime suspend during adapter registration"), and
> it appears to be just an optimisation. So do we need it at all,
> especially if it hides issues like this?

I'd say not necessarily if the suspend vs interrupts issue is addressed.

It is also a questionable optimization because it may cause a
controller that is never in use to never suspend.

I think that commit beec6b0a30da ("i2c: designware: Use
PM_RUNTIME_ACQUIRE()/PM_RUNTIME_ACQUIRE_ERR()") was an improvement in
that respect, but by allowing the controller to autosuspend after
probe it uncovered the suspend vs interrupts issue.

> > > > However, it would not address the general interrupt handler vs runt=
ime
> > > > suspend callback synchronization issue, which might still occur if
> > > > events did not line up properly.
> > >
> > > I'm not sure I understand? The interrupts are enabled only when there
> > > is a transfer after the PM counter has been incremented. When the
> > > transfer completes, the interrupts are disabled, and the PM counter
> > > should get decremented.
> >
> > OK, I missed that part.
> >
> > However, it looks like the probe leaves interrupts enabled.  Otherwise
> > the issue at hand (dropping an interrupt on the floor after probe)
> > would not have been observed.
>
> No, the driver is unconditionally masking all the interrupts in
> probe. If the interrupt is still firing, it's because a i2c child
> device driver has started a transfer, or it's a spurious interrupt.

I think it is because an i2c child device driver has started a
transfer, but I'm not sure what the exact sequence of events is.

Suspend disables the controller AFAICS, so what happens when a
transfer is started while it is suspended?

> > > i2c_dw_xfer()
> > >         # Increment the PM counter
> > >         PM_RUNTIME_ACQUIRE_AUTOSUSPEND()
> > >
> > >         # Enable interrupts
> > >         __i2c_dw_write_irq_mask(DW_IC_INTR_MASTER_MASK)
> > >
> > >                 # Process interrupts
> > >                 i2c_dw_isr_master()
> > >                 ...
> > >                 i2c_dw_isr_master
> > >                 ...
> > >
> > >         # Disable interrupts
> > >         __i2c_dw_write_irq_mask(0)
> > >
> > >         # Done, the PM counter is decremented
> > >
> > > The pm_runtime_suspended() call in i2c_dw_isr_master() seems to be
> > > there to cover shared interrupts, but I'm not sure it works like that=
,
> > > so that probable needs to be fixed. However, the normal flow looks
> > > correct to me. Maybe I'm missing something?
> >
> > The pm_runtime_suspended() call in i2c_dw_isr_master() most likely
> > causes an interrupt is dropped, for example in
> >
> > https://bugzilla-attachments.redhat.com/attachment.cgi?id=3D2165085
> >
> > Dec 08 16:35:38 kernel: irq 27: nobody cared (try booting with the
> > "irqpoll" option)
> >
> > as the following messages:
> >
> > Dec 08 16:35:38 kernel: ACPI: \_SB_.PC00.I2C0: Power state change: D3ho=
t -> D0
> > Dec 08 16:35:38 kernel: ACPI: \_SB_.PC00.I2C0: Power state changed to D=
0
> >
> > indicate a transition of the controller to D0 and it previously went to=
 D3hot:
> >
> > Dec 08 16:35:37 kernel: ACPI: \_SB_.PC00.I2C0: Power state changed to D=
3hot
> >
> > So it looks like an interrupt triggers more or less at resume time,
> > but before pm_runtime_suspended() in i2c_dw_isr_master() can see the
> > change of the runtime PM status, so IRQ_NONE is returned.
>
> I would like to get a confirmation that a transfer has really been
> started when this happens. Otherwise there should be no interrupts
> coming to the driver.

Let me paste the relevant log snippet without the call trace:

Dec 08 16:35:38 kernel: irq 27: nobody cared (try booting with the
"irqpoll" option)

* An unhandled interrupt has been detected.

Dec 08 16:35:38 kernel: CPU: 3 UID: 0 PID: 345 Comm: (udev-worker) Not
tainted 7.3.8-300.fc45.x86_64 #1 PREEMPT(lazy)
Dec 08 16:35:38 kernel: Hardware name: NERPA ALOSO
I342-14MB165202G/Default string, BIOS EM_IDL8139_S10_V0.41.3
10/26/2024
...
Dec 08 16:35:38 kernel: handlers:
Dec 08 16:35:38 kernel: [<000000004d42c873>] i2c_dw_isr
Dec 08 16:35:38 kernel: Disabling IRQ #27
Dec 08 16:35:38 kernel: fbcon: Taking over console
Dec 08 16:35:38 kernel: Console: switching to colour frame buffer device 24=
0x67
Dec 08 16:35:38 kernel: gpio gpiochip0: Bound to ACPI device INTC1055:00
Dec 08 16:35:38 kernel: i2c_hid_acpi: unknown parameter 'quirks' ignored

* i2c_hid_acpi is loaded and triggers i2c_register_driver().

Dec 08 16:35:38 kernel: ACPI: \_SB_.PC00.I2C0: Power state change: D3hot ->=
 D0
Dec 08 16:35:38 kernel: ACPI: \_SB_.PC00.I2C0: Power state changed to D0

* The controller is powered up via ACPI.

Dec 08 16:35:38 kernel: ACPI: \_SB_.PC00.I2C0.TPD0: Power state change: D0 =
-> D0
Dec 08 16:35:38 kernel: ACPI: \_SB_.PC00.I2C0.TPD0: Already in D0

* The touchpad is powered up via ACPI.

Dec 08 16:35:40 kernel: i2c_designware i2c_designware.0: controller timed o=
ut

* __i2c_dw_xfer_one_part() runs and fails.

Dec 08 16:35:40 kernel: i2c_hid_acpi i2c-SYNA3602:00: reading report
descriptor failed

* i2c_hid_parse() fails.

Now, the question is what the exact timing of the unhandled interrupt
was.  Did it really occur before __i2c_dw_xfer_one_part()?

I'm actually not sure what caused the controller to be powered up
before powering up the touchpad.  I guess the i2c core?

> If there is no transfer, then issue may not even be with the
> pm_runtime_suspended(). The interrupt could then really be a spurious
> interrupt.

Yes, it could be, but the timing is kind of suspicious.

> I think Andy should also look at this. Is it possible that the
> interrupt is actually from the idma64?

Sure.
