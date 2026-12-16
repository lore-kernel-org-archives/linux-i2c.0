Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439748;
	b=Z1BUTK7os77KrjCAleIjCJFF85u77pRyKGOqz4S/6s408/VYCz54ogI6ik/uoKx5tmMI
	 4sKZksTwZnUXHkWW/M0+hbjGY8qmvhLCSylCbMn/kGFkYq4q8cr7Z8iUzHvFB/1zg8Z8t
	 JqKQro/P0F31J+Nvjs5d2bDF0oiNVwFIECxYchHVKJHeBe9kZ95u/JH6Gboo//533wCKc
	 ee6WSpkBXeZsGrb8Ihwf4lt63ff/kkWy6stwOR1VLTzC9lrCV4cce5iV3UJfJKtfgnCs+
	 znF0987kalKkt24gJjD1ihUDYup6sHqCTMnxtoncAYatP1PN8zt0uNeMQAdCfjyLCdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439748;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=a/PWw4RBa6DDY8gWb63ryS3YJ6EdnWZT7fZ9lYO0JI0=;
	b=o8l47v320aU45gxFTHrx5JqSvho6u/iVax7Lf8FSJAj73yAkasOhGLwT0XNz/L88EQ0V
	 kLetVxLTGuvJE4GTfA5KM//MRvLhnepWbJe27LE/ZSJZpayeGr3y1+/Qk4JjHllwo+6L+
	 +ai4/dYMdwJSnla3T+3S/7MJtr2xcf6dzQk32II7AP+l6QPZdkPTeWpKw27xtTdhQMCMG
	 gA2tyVAj+0dCfEHtY7S5t5YOQTmg3l7pFAIp7lY0JsKZnsk82vr6+d9ZhHXTjbjxVUBq4
	 O6Za+Zd/8FwU9TXFxXWYD5vLhrcdZEs+5uldWaNhI5q2gHXj9LsuT2actNk3D0nxoYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=URiH28MH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95340606A32D
	for <linux-i2c@vger.kernel.org>; Wed, 16 Dec 2026 16:49:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=URiH28MH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 705FA1F01569
	for <linux-i2c@vger.kernel.org>; Wed, 16 Dec 2026 16:49:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797439748;
	bh=a/PWw4RBa6DDY8gWb63ryS3YJ6EdnWZT7fZ9lYO0JI0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=URiH28MHPNVsOmlpXeeuGnCaC+/qSPy+RJFvu3ajAPgNNu57ltgiEc4UzhXaTCd6W
	 v/xPx2dH7oXlaFW7/DXYtMeNbpW8y7ZGjXv6NN8unwTCDqFsKOHy42qYhc1DQIzMuc
	 MzB0T7w6XyrdI+PoQUEmkHD3Ib8/RpJMawObrfdePvO0iLmx4RHQHCC3oGxDSqpnun
	 rYP6GIDcIuJqWmue5WAL9PzNHNUhJyeAXcPDOvMmb2u0vhOK10F8qIT92AQtcIJf3F
	 LwkDIHs2UW4r8okdDIUvHbZ8eGtrifKJFC/fFNt22Y7628gWA5x9w7yHUJ29cNVAW3
	 rNAtw1m/Bkeew==
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c39f13dde3so1483537e87.1
        for <linux-i2c@vger.kernel.org>; Wed, 16 Dec 2026 08:49:08 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEPeA4R65V2/0wfVJubMoufQL8ranN4lMGzRDphO51nGvUVtFIpr1qGL7tBFIRxiDOlx6AZClidwUU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMa8kUk2Y6afOeiyor5G82n51q/EftxgdX203g38cDCD5rzw9+
	UOfsyIdmeoZQ2rX04XTWvhKIH4g7eefelrt4I86FMtLvLFqOBk5wWdSuua7e0tIv6Ym3fLxgiEM
	eQNkw6mjDbFCQFED0yvucUNMIKLjJYW4=
X-Received: by 2002:a05:6512:31d5:b0:5bf:fd1e:1677 with SMTP id
 2adb3069b0e04-5c54bff6ed4mr947851e87.63.1797439746806; Wed, 16 Dec 2026
 08:49:06 -0800 (PST)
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
In-Reply-To: <CAJZ5v0g5sZ9kL=k-QU2rJw6o=QM_WXE82mkopN=A0dYmOc88Gg@mail.gmail.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Wed, 16 Dec 2026 17:48:54 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0iTve0_1H4geQ=OkYdqKrAHX2Z1pDmYq-Rk0e79B9mf7Q@mail.gmail.com>
X-Gm-Features: Aa3M54oBpclhVGRjF9OhVUpm-kTqj6AfhbMiV6lH5FxRV3iCA8_9742XyHRQJv8
Message-ID: <CAJZ5v0iTve0_1H4geQ=OkYdqKrAHX2Z1pDmYq-Rk0e79B9mf7Q@mail.gmail.com>
Subject: Re: [REGRESSION] 6.12.119+: USB-A ports on ThinkPad T480 lose power,
 EC.PUBS power resource left off
To: Augusto Caringi <acaringi@redhat.com>
Cc: linux-acpi@vger.kernel.org, christian.poetzsch@kernkonzept.com, 
	mika.westerberg@linux.intel.com, sashal@kernel.org, linux-pm@vger.kernel.org, 
	linux-i2c@vger.kernel.org, stable@vger.kernel.org, 
	regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 1:56=E2=80=AFPM Rafael J. Wysocki (Intel)
<rafael@kernel.org> wrote:
>
> On Mon, Dec 14, 2026 at 4:56=E2=80=AFAM Augusto Caringi <acaringi@redhat.=
com> wrote:
> >
> > On Mon, Dec 08, 2026, Rafael J. Wysocki wrote:
> > > Can you please ask the reporter to simply revert 29f3bb41bb31 and ret=
est?
> >
> > Following up on the SYNA3602 touchpad regression (BZ#2592640):
> >
> > The revert of 29f3bb41bb31 did not fix the issue as you expected.
> > Further testing identified the actual culprit:
> >
> >   bb77d679bdf6 PM: runtime: Update last_busy in rpm_resume() for active=
 devices
> >                [ Upstream commit 55b2b8af704f ]
> >
> > A revert of this commit on 7.3.8 was tested by the reporter across
> > 4 consecutive boots, with the touchpad working correctly every time and
> > no "irq 27: nobody cared" events in any of the logs.
> >
> > Our analysis suggests the i2c_designware controller (LPSS I2C0) goes
> > through a D3cold transition during initialization after this commit,
> > at a point where i2c_dw_isr is already registered.
>
> So have you figured out why it did not happen before commit 55b2b8af704f?
>
> It is unclear to me why updating last_busy would cause an unwanted
> suspend to occur.
>
> > The D3cold=E2=86=92D0 resume appears to generate a spurious interrupt t=
hat the driver cannot
> > handle,
>
> Which indicates a driver problem.
>
> > resulting in IRQ 27 being permanently disabled and the
> > subsequent touchpad probe failing with -ETIMEDOUT. The 1000ms
> > autosuspend delay set by the driver and the ~1 second gap observed
> > between LPSS initialization and the "nobody cared" event in the boot
> > logs are consistent with this theory.

Is the i2c_designware controller a platform device or a PCI device?
