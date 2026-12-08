Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796758937;
	b=4/4rHsnTrtlDNmPL7WX4Sx/6mVV8YEQlAb2HTSsJPiFbCMTautdmWN/sZ48qzd6JLYig
	 JK6TcbbVGprID43N/m4tdvO3FQK2S/knxfdhxoHiSfS8KQFcmX5Ji7RuvSew4W7HzY9FD
	 7wPRR3VduBsak+c2EM54hY5tW+j31ObVGlf31sx8hjpXgdHKkXD0lKvH1F/PPA7dJivty
	 wIJHRlol9WfdbdyBf0sBRKv3S7NsSHYbuBkJHFv8YrkTQgpXwGko89rvsFwruiwKcKAeW
	 mLmrsy3DcjXr9guV7QV+6DnVkXwlNM7cz4M/6iIflrp0cV1PUCEI01aFpdMtq74y2lQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Q8UWdm/5wQbsBnfwUPx5T8xeLtcmAGQM8U69T8xkLWI=;
	b=MjQvS0YkVa9lmuQkSeLCt8DJeiYUZnp+5LU/XemZbqml9XzqtL9pzTmztGUuoDknvA/X
	 K0PtLCupdOMk7dl3b/xQhGgXYVE2U3utpXMkhN07NUgwqTIUJYl+yL8MdALlvs+vSDXEV
	 dLA8AXqOrFIcBX5l+M8kqCgp2X0XiCxYf1Ac1rlUATeUm3TDI3K0iSM3/EXwoMWuAcL8r
	 3qpubJ/bvDz2cvE/c6UlYOzfWYFuZ9giEVt/2s0aDRDFrpsPxLOq9WonAN6o28NoVSNYA
	 0k++11iOqMX2ObbZ73dSVvFiwbfMUjgahDiirJikDpsRMiqF5zYggQETkOoMQqREERg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LwZ5L+GN;
	arc=fail smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDA49606A31D
	for <linux-i2c@vger.kernel.org>; Tue,  8 Dec 2026 19:42:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDA49606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LwZ5L+GN
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so288575a12.1
        for <linux-i2c@vger.kernel.org>; Tue, 08 Dec 2026 11:42:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796758935; cv=none;
        d=google.com; s=arc-20260327;
        b=TU5+bXT/spJPmiyJr1v1XKGi7D+IRAy6j6wPSw6QgYrIAAkV4amY6trBbKWDIzQ5Zc
         iuWvPuYNrjLca8Yo/jmUCpen2FOkrjlXQIHXh8Qy/xULEz1YFI98uzLjViG6Y30hdEYN
         Ih8swXDsY5pm88ukokSsOvLOEAT8l7UEbTDmptgid+/DEW9DTnmaVSrz6vnWLihv0mYF
         VOvuaHDoWERAOZh4vRM7vfExnLb2bFWXQ4zC2jNoACs7cgjRMOYn9aW+cS1XKeV8jhcQ
         HZU/XOWua+o+OIxl6IFWaBmc4DM8Xa0m+MKUH9c0T8VCovl78RUeFvyUK8df5Eiq08mD
         UVew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Q8UWdm/5wQbsBnfwUPx5T8xeLtcmAGQM8U69T8xkLWI=;
        fh=dwMI394Bl8e4OhxMeq48PTYOqXxKwIMdAp8xJp+vRN0=;
        b=sgQ0Twee7q4hKasOxw0uBewU3q61bDngkIFlwpFTlBJRhAucD0EwSr4oe62HBQ4p96
         K5+yz/emdamshb79Wrh0oDqDvZn4X3D1pdVDaMS5TiQDC6EolZU2A8sB2nUFIOQ+s8AC
         mHZ9rRkIXXI19cGbrdHHsRx8dkDxEfx/5Gc3HTXWAjksd/Qe1kv6bLFtdDin+Vc0p/tI
         dvFBfX8UyeWZq17yJQcqXJ6vp8jNeIjXK5CSpXTfZ4KRody7yCytgKHCOzKtOM9C5wWn
         rznlqmctdWQXZMo93LlOAFz3OhKueEW2R9iBvI55QMGVokj0KKWRjiVOK9U3LF6ITHe7
         qE0g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796758935; x=1797363735; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Q8UWdm/5wQbsBnfwUPx5T8xeLtcmAGQM8U69T8xkLWI=;
        b=LwZ5L+GNWFhO28eTMayYww3GtBJjlWlShfkmbynU/ZaMnNoL4n/PSRzUdu6rS2eOxd
         EUAdXLyz5h6EAxCmBw6WdY1sEuKs6jVxM06P8Glw2p0dxQT7TqrUv4SSLPDrdPDtKOUV
         9K0Y7JtnnZ+n9OYCs+0gT4rbXWJR/S4VSATG62zu5s+6hUr5T/CZpqP3bbbpAeBiUAEn
         l0x9OPK+mnHowxqVaHzwH+zSTM+jwVpS4wdA89oNkKLm1SQoNQe/0Q+bQHkMgJTgf4Du
         BS+UaN5x7a8cAFIOaLwT/MHpKBIfXtLanV8mLQLFESAYC1v2FQnjWb69gefgMZjJj/QA
         SYCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758935; x=1797363735;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q8UWdm/5wQbsBnfwUPx5T8xeLtcmAGQM8U69T8xkLWI=;
        b=inIshcnsYJDTmJMk/ur4YQztp4I5AuQnNxixMUd5pTc+ESY92jayv8hyZu66RUWbSE
         WmmZkIxkcnRNuIKRGndiDh7wAiSupZs75YDddM0SWZQHcPPv9uLUaJu8Okhkp4O7fiL9
         pylepVL2uDlyw1knbvtbalSl8XutB4mvMh0sFKzBPuqcVXiWI7Vos8yEEqFrgGXqsflS
         k5RMBkC+WutmUX8YKqZfv0ZiRWzaiEHyd0eFnnkLoXdB9v5EF8k9k/nFiTS9j0UiIY4U
         kbdKRXJvowuNKy+z+Htu4y4cwMNqxYFtIYBkakRrSPbY+T9eoc1qoF52SNjl4pwtqfBh
         FPEg==
X-Forwarded-Encrypted: i=1; AL+hErEM6ej4nTPyihsIr3Lsnjrg7Xjah79XTofdDM3QU57BhIJxSDbl3EUThsfbIvuuvbImuNsfS+mgg28=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqeIIs5jw1YEQUYPoGUT5iCTt3AMbuaS9HROKgf/2Mvwgv22X+
	mFjSvTw0mIhuEqAVkpEOfRCwT/xb/3cMBj5QEGy7zuKNRFBls5U0ifGX4zV2HOuqQWjZJ5G342W
	mWc2OPpEl4sLjmqPkkztRwR2kIIJ2GsQ=
X-Gm-Gg: AZFdTZcFePgECcMiZtlYLfLYXKOigfb4FrMFW8jAiNslYp5i/Z7cdO/jE48V5R8LpM5
	HEo1lDPwSPwgGmGiH2RTNzMlCzUfQdxmUFG60nZvW42+H7Atw0tzy6k54fWo8XDwhkD5C1qoHu3
	ytFPknkdD/7OCNHIM1ig7/adW96vVctKPU/rfGaN9KtmkjeAfiz421cVcspyIU5+rm1uCFYCifP
	8eVytqor89HzQQR0WYtct4+l13myc6ACjwkhhadfk8/84pD6gHHLzvTcI0r3BpChZzz5nXY9bq3
	9dmoLYSA1eHYpFLV2l/knlfUnkEdx+BU26CUkR43vTTpItsAw5BecB8MbXPs0ZL9ecvLFV0hrMt
	jcB9eoqHbMfx67D3aJlbI7skieFAveusdmuJYWMDuBodAV+UNOFgyzsvKjw8/jmyFIZczJQ==
X-Received: by 2002:a05:6402:e8b:b0:6bd:37e2:d068 with SMTP id
 4fb4d7f45d1cf-6be65de827fmr136258a12.8.1796758935010; Tue, 08 Dec 2026
 11:42:15 -0800 (PST)
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <aYNHeqYYa9ixrksM@smile.fi.intel.com> <e7a0d992-ed5c-4435-b567-e0b873360a48@app.fastmail.com>
 <72c71247-8b54-4820-b25d-34f659e7f957@app.fastmail.com> <20260204153402.GR2275908@black.igk.intel.com>
 <0d13a547-5f4c-4d5b-83e2-3530469d36c1@app.fastmail.com> <20260205103129.GT2275908@black.igk.intel.com>
 <1654dd48-c86b-4756-82cf-d1fec5732d60@app.fastmail.com> <179648820320.14288.1822100622136732138@gmail.com>
 <axZ9L7RaWLgN6yt8@ashevche-desk.local> <179675379010.7778.4448134525128150564@gmail.com>
 <axhU0upicWj833pC@ashevche-desk.local>
In-Reply-To: <axhU0upicWj833pC@ashevche-desk.local>
From: Javier MV <javiermv@gmail.com>
Date: Tue, 8 Dec 2026 16:41:38 -0300
X-Gm-Features: Aa3M54pvfyVowm7g93H4h500mf_BlQIBUskvhG93WM6W18_Fzbip12QNXl2FV0o
Message-ID: <CAG6q6aXQvkFjXvVHjy6ZfNCBjqOWKzB6hOx8WD31AoBcqm5S5g@mail.gmail.com>
Subject: Re: [REGRESSION][BISECTED] Lenovo IdeaPad touchpad does not work when
 idma64 is present in initramfs
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: correctmost <cmlists@sent.com>, Mika Westerberg <mika.westerberg@linux.intel.com>, 
	dmaengine@vger.kernel.org, regressions@lists.linux.dev, vkoul@kernel.org, 
	linux-i2c@vger.kernel.org, linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

No problem
--
Javier MV


On Tue, Dec 8, 2026 at 4:04=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:
>
> On Tue, Dec 08, 2026 at 03:16:30PM -0300, Javier MV wrote:
> > On Mon, Dec 07, 2026 at 11:32:31AM +0200, Andy Shevchenko wrote:
> > > On Sat, Dec 05, 2026 at 01:30:03PM -0300, Javier MV wrote:
> > > > Two things I couldn't verify, in case someone knows or can find out=
:
> > > > whether the ITSS inverts IRQ 27, which would make the idle line rea=
d
> > > > as asserted, and whether the firmware routes pad 82 to the IO-APIC =
on
> > > > purpose.
> > >
> > > You can add apic=3Ddebug to the kernel command line and check the fla=
gs.
> >
> > Thanks, I did:
> >
> >   IOAPIC[0]: Preconfigured routing entry (2-27 -> IRQ 27 Level:1 Active=
Low:1)
> >
> > The IO-APIC treats a low line 27 as asserted. With RXINV =3D 0 on pad 8=
2
> > and the touchpad's line idle high, the line can only read as asserted
> > if the ITSS inverts it, so that step is consistent, even though I still
> > can't read the ITSS bit itself.
> >
> > > A missed one:
> > >
> > >  - Push OEM to fix the BIOS (unrealistic, I think)
> >
> > I gave it a try anyway. So far I know of three Lenovo product lines
> > with this storm on IRQ 27, each with its own BIOS:
> >
> >   - ThinkBook 14 G4 IAP (21DH), BIOS JFCN51WW, Alder Lake-P, FocalTech
> >   - IdeaPad Slim 5 16IRU9 (83FW), BIOS PFCN14WW, Raptor Lake, ELAN
> >     (correctmost's)
> >   - XiaoXin 14 IAH8 (83BF), BIOS LACN42WW, Alder Lake-P, ELAN
> >     (runzi.wang's report in this thread, 2026-06-27)
> >
> > The changelogs of the later releases (up to JFCN51WW, PFCN19WW and
> > LACN44WW) don't mention the touchpad, I2C or GPIO. I asked Lenovo on
> > their forum to clear GPIROUTIOXAPIC on the touchpad's interrupt pad,
> > and asked affected users to post their model and BIOS version there:
> >
> > https://forums.lenovo.com/t5/Other-Linux-Discussions/I2C-touchpad-fails=
-on-Linux-irq-27-nobody-cared/m-p/10056794
> >
> > runzi.wang reported that acpi_osi=3DLinux fixes it on the XiaoXin. On
> > the ThinkBook it changes nothing: pad 82 still reads 0x80100102 at boot
> > and IRQ 27 is still disabled.
> >
> > > >   - The same, limited by DMI to affected models, if a general chang=
e is
> > > >     too risky.
> > >
> > > Maybe. But it's already quite a long list of the machines and in some
> > > cases the IOxAPIC RTE is not #27.
> >
> > If Lenovo doesn't act, would a DMI quirk be acceptable as a stopgap? If
> > so, where would you want it, and what data per machine should I collect
> > from the people who report?
> >
> > One caveat on any fix in pinctrl-intel at probe time: on Arch-based
> > distributions pinctrl_tigerlake is a module loaded from disk. In my
> > failing boot it probed at 2.917 s and IRQ 27 was disabled at 2.980 s,
> > so the routing would be cleared only ~60 ms before the line is
> > disabled. It would only beat the storm reliably with the pinctrl driver
> > in the initramfs or built in.
>
> Hmm... This doesn't sound like a nice solution, but it might be the last =
resort.
> Nevertheless, I have one idea to test. Would you able to build a custom k=
ernel
> with some patches I cook and give a try in different scenarios?
>
> --
> With Best Regards,
> Andy Shevchenko
>
>
