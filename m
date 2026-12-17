Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520930;
	b=OVkDq79+9VDwRJfX9VVA3LU45eO1b0Ki9irvI0iNNV5QuLeUW1kq9g9HWYui+Hw0ox8+
	 gZt8g8UGPFMxqyX++vPabbIq13NcrS9sGwWvfBFGLitf0yLLynSbTx+AAbsU5X/8HxkBM
	 b48JSnY/A5glWbMuavovT/KdTB9/6vXOFXBLZVhup7QJYblE+73+xpzRFndPsZSOcsRO2
	 gb1Tb1itcIklgt1i+EUtTzuzhMXttU58ybhPkJwybSJ+c9yVCOKqusXgj+vtu1spQsRXg
	 JdROjD5xtqlxky6SwXPABPEsWC+vUVp38sF1lQ3LiO8F2GRUBhDRFuLX5uMmMRazUHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520930;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=aCuVkBwUgPEfUc6RzrQAU19AA6NwYS1qLecQcABXHAQ=;
	b=LYSWd6prYlxdpUVqS5dyQhR6KLv9BGeBn6sJX3fkGSyEGYcEXz46tjdsl/3AmafiqbKM
	 723eDqlSRs3n8XOXgrZ3PMHkwDdqxiezhsL1O+/W0ak4sU0EF9OqNSi4vNaPHBWPqa+wl
	 7J9TCuFJbF0oXuK+EcDsSFs99c5xdkE9FQRWqUc4bWFCQezgGv31BBx/S1zllPJq3BJbQ
	 VXiRliMLZD74FJA99Rfp+HWGDmHVYky+jpElGNCrRXm36PitE04RVyzBrigGXpk/wCgqC
	 eLDK1KPLxbfBg2W9YTRxSUSmS6PgBevhp0AU0Ar+1GvUEHUkThobFxqU4O2dZyyfw1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mFn8SMK4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19E15606A333
	for <linux-i2c@vger.kernel.org>; Thu, 17 Dec 2026 15:22:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mFn8SMK4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7DC11F000E4
	for <linux-i2c@vger.kernel.org>; Thu, 17 Dec 2026 15:22:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797520929;
	bh=aCuVkBwUgPEfUc6RzrQAU19AA6NwYS1qLecQcABXHAQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=mFn8SMK4CW7KS8MaBhJDPf4p4kO0KD/gU1KE/7tMO5k3/eNFcqckdhUac0PlwcIiv
	 1rJLDz+D8VLIUF0uxeoF3JjdrwQuwYZyt0GCbBzmW3kop9IEyHZbImWiQKRBDTvVbr
	 jx8YOAC3KUIh6H1dZJZqvoMcaWNztF+cOAODB+Huf+tdCZz/fW22xSo1ffMHvDkIt7
	 IZdxzlno/jX/VCir318BZOtKSENb2HFPBbrk5GYaxHxRc4yw9P/8N+K0smv/9SOLPT
	 WXT0MzXhSjww9+TNcvb/F9fDsQOPU+gGpe0A+Pcxcxi/jC4LQSGsSom4CUFZtJeS/W
	 f7DkOtx4Ok3Og==
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3ace304021eso10072711fa.2
        for <linux-i2c@vger.kernel.org>; Thu, 17 Dec 2026 07:22:09 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEYY6CWdUo2CtK3VykG5BCYC+pbCypiXLwkvxyaNdJwLZHUzxr5HgYMkBzatAu4nfY6cz8on+/ajAc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxxk/KlA0re3+1dZEnhClh3hqQ1MCH6edDNYnxjLHuC9eeB+Fd
	z8H5oNTsOT9KydllbMZWsVNNF/cojihduCfsjQghg/K7Oobw5acvLEPlptKrPDkAsTaigQQFY4k
	YtNnmbFuQdmU7XHZ+MQH+bz7H+40JUzg=
X-Received: by 2002:a05:6512:3e0f:b0:5c3:bbf6:48bb with SMTP id
 2adb3069b0e04-5c55aef59d8mr583608e87.11.1797520928089; Thu, 17 Dec 2026
 07:22:08 -0800 (PST)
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
 <CAJZ5v0iTve0_1H4geQ=OkYdqKrAHX2Z1pDmYq-Rk0e79B9mf7Q@mail.gmail.com> <CAJZ5v0iF6e+3--mLy7xhfYQW0280cr+G-1EVB3BHYBBdMQeUwg@mail.gmail.com>
In-Reply-To: <CAJZ5v0iF6e+3--mLy7xhfYQW0280cr+G-1EVB3BHYBBdMQeUwg@mail.gmail.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Thu, 17 Dec 2026 16:21:55 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0iHf2dpEuqLMVehiXv2p6woZJ3bLsztX8RxpyZjZrL6Tg@mail.gmail.com>
X-Gm-Features: Aa3M54pSmUmzxLipZYLIk4NoMXc_8v_6Nn72ZwBzvd_Eo5VyJy52XluK6XK3Go0
Message-ID: <CAJZ5v0iHf2dpEuqLMVehiXv2p6woZJ3bLsztX8RxpyZjZrL6Tg@mail.gmail.com>
Subject: Re: [REGRESSION] 6.12.119+: USB-A ports on ThinkPad T480 lose power,
 EC.PUBS power resource left off
To: Augusto Caringi <acaringi@redhat.com>
Cc: linux-acpi@vger.kernel.org, christian.poetzsch@kernkonzept.com, 
	mika.westerberg@linux.intel.com, sashal@kernel.org, linux-pm@vger.kernel.org, 
	linux-i2c@vger.kernel.org, stable@vger.kernel.org, 
	regressions@lists.linux.dev, Brian Norris <briannorris@chromium.org>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, Andi Shyti <andi.shyti@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 8:33=E2=80=AFPM Rafael J. Wysocki (Intel)
<rafael@kernel.org> wrote:
>
> On Wed, Dec 16, 2026 at 5:48=E2=80=AFPM Rafael J. Wysocki (Intel)
> <rafael@kernel.org> wrote:
> >
> > On Mon, Dec 14, 2026 at 1:56=E2=80=AFPM Rafael J. Wysocki (Intel)
> > <rafael@kernel.org> wrote:
> > >
> > > On Mon, Dec 14, 2026 at 4:56=E2=80=AFAM Augusto Caringi <acaringi@red=
hat.com> wrote:
> > > >
> > > > On Mon, Dec 08, 2026, Rafael J. Wysocki wrote:
> > > > > Can you please ask the reporter to simply revert 29f3bb41bb31 and=
 retest?
> > > >
> > > > Following up on the SYNA3602 touchpad regression (BZ#2592640):
> > > >
> > > > The revert of 29f3bb41bb31 did not fix the issue as you expected.
> > > > Further testing identified the actual culprit:
> > > >
> > > >   bb77d679bdf6 PM: runtime: Update last_busy in rpm_resume() for ac=
tive devices
> > > >                [ Upstream commit 55b2b8af704f ]
> > > >
> > > > A revert of this commit on 7.3.8 was tested by the reporter across
> > > > 4 consecutive boots, with the touchpad working correctly every time=
 and
> > > > no "irq 27: nobody cared" events in any of the logs.
> > > >
> > > > Our analysis suggests the i2c_designware controller (LPSS I2C0) goe=
s
> > > > through a D3cold transition during initialization after this commit=
,
> > > > at a point where i2c_dw_isr is already registered.
> > >
> > > So have you figured out why it did not happen before commit 55b2b8af7=
04f?
> > >
> > > It is unclear to me why updating last_busy would cause an unwanted
> > > suspend to occur.
> > >
> > > > The D3cold=E2=86=92D0 resume appears to generate a spurious interru=
pt that the driver cannot
> > > > handle,
> > >
> > > Which indicates a driver problem.
> > >
> > > > resulting in IRQ 27 being permanently disabled and the
> > > > subsequent touchpad probe failing with -ETIMEDOUT. The 1000ms
> > > > autosuspend delay set by the driver and the ~1 second gap observed
> > > > between LPSS initialization and the "nobody cared" event in the boo=
t
> > > > logs are consistent with this theory.
> >
> > Is the i2c_designware controller a platform device or a PCI device?
>
> I gather from the logs attached to
> https://bugzilla.redhat.com/show_bug.cgi?id=3D2592640 that it is a
> platform device.
>
> In that case, the reason why it works without commit bb77d679bdf6 is
> probably because dw_i2c_plat_probe() doesn't update last_busy (and the
> driver never updates last_busy directly at all AFAICS).  Since
> last_busy is zero and the device is active to start with, the
> PM_RUNTIME_ACQUIRE() in i2c_dw_probe() doesn't cause an autosuspend
> timer to be started and the device remains active till the first
> transfer.
>
> With that commit in place, PM_RUNTIME_ACQUIRE() itself updates
> last_busy which allows an autosuspend timer to start, so the device
> gets suspended and receives an interrupt while suspended.
>
> If I'm not mistaken, the attached (untested) patch should make the
> symptom go away.
>
> The expectation in the driver seems to be that the device will not be
> suspended if it was active to start with and last_busy was never
> updated, but if user space flips power/control auto -> on -> auto in
> the meantime, it will cause the device to suspend, so the expectation
> has never been actually correct.
>
> If the driver wants the device to never suspend before the first
> transfer, it needs to ensure that explicitly.

AFAICS, there's no proper synchronization between i2c_dw_isr_master()
(in particular) and i2c_dw_runtime_suspend().  The
pm_runtime_suspended() check in i2c_dw_isr_master() is racy and the
driver uses autosuspend, which means that an autosuspend timer may
trigger when interrupt processing is in progress.

I think that i2c_dw_probe() should just leave the device's runtime PM
counter at 1 until the above is addressed properly.

Thanks!
