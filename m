Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798043673;
	b=gO7Gpn56vE2Bnok8Xy8vg8vB/gkJNJxeIHw7GZ5cUOTYY7vH+0bnlK9c157pYFnWBDX2
	 uqyeTVaH22VKjy38fJwkbxvUOmUaa5rulem+U/86AXE7hTvBf1yJlFK/wKyHb9JupqtWR
	 kXEc+Im7mGI3fWtIqBCW+UD9zhmWgxd9fGQdvl1mGviAjxp8bwQ4Cv7ONbCx2AdTdkmFW
	 q138WZtbwKcnH84KYAuHrKG6DCwKMH6/vvTgHVvYk5KzMj6/9ZPT/L2Clrt0A4Gbs8nUB
	 I0+KpzcYhN9Ff5kJrWgdkLSSASZF7xnQHbTMVGUetZvrJIFVJ/BcV1m7zDfdb8MbVTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798043673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=jHwIY/uHnqr9Ln0m5D2V+0XemHC5axZs022TO7OohUc=;
	b=NQpjz4SFYr8T9YwnA22bZ7ygZJ8oyXv1XEFqxi0XEsEuaCqnMMvz43wQ8c2xGHLtoCy1
	 rY4VbjGUZ/kKnQz0mX4wnDlmQimEIkJkOaAYnaXP9ViQOikYjpZf9RMBUA0CJTw0H3n+K
	 JMed4dmGY5fCa4VAiRqKYVbrfis8ixcumYYfUigGYSxLAOs2Eebiw/wh/BVnxgeYuPvvW
	 bSLkknJkIdLxuA+Idd9hTXhtNkepKJgP2zAmAro/Opd9T+/73WBOiSBjhZmRd0/Jz5ABY
	 iPy9wAvx+qwB867QzI3XAeb28gIQ6XdnZzAWXPUSUepNJNXwcpFnp7oWKcFcB8tFGfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eRK17m+F;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 595B3606A333
	for <linux-i2c@vger.kernel.org>; Wed, 23 Dec 2026 16:34:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 595B3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eRK17m+F
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce1d6df6071so1081809a12.3
        for <linux-i2c@vger.kernel.org>; Wed, 23 Dec 2026 08:34:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798043672; x=1798648472; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jHwIY/uHnqr9Ln0m5D2V+0XemHC5axZs022TO7OohUc=;
        b=eRK17m+FjatPklM+tFEpwJ/2i4jarGo9/8j455GmG5h6HZxPqKFH7lGVHe98/GQj1R
         EsQ15RNqhLoDYx0xjAXoGfHoOZd0xdPauYeiAKJ+pi9KK0zdOuE3U8De9PYG9lC5PKWB
         DI28cDZlSJH7qyJ7oS114d07NH64V1FmD6rUodmveaBZctSrfxDE6qHVKrJsRqxKY1g0
         rmUwWCUQPWOzOIgDz63KZ7UI/aIQgFja4kjORpvG4cN6JE4WjJxEmKuw1mMa/0sWaRT4
         mq7bg/+67EFGDGE4i3zbxCuOHt/WMoynD/9wR5tAuChR3eGqWHP7mj1K82Fr8iYjgicr
         TYPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798043672; x=1798648472;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jHwIY/uHnqr9Ln0m5D2V+0XemHC5axZs022TO7OohUc=;
        b=l+NgqTUoSv56pq5wi7MJAKiHm9fkcdApK7DkdNcA4ZfZkDsnTeIco4pVdYcbAnRyQo
         Me6sdu4hHfbrOQS7Jvwl4WMiEgFKKpGaxikE3FS7aGY6UzOVTbBlrv6ZE6G6/sxsdVjB
         yyG56d0s8vMMif/yhVm7iWO1h3TgiLybdPlJ0Uh4IMIuisx6fskCj/w4C0+Yy5uxzuo+
         igMSk2zlWuC/4BLey7EhgccwK7/eDYFSM8ck5mPP4exry1k6sqTBvm395aTpiYxZ5kmk
         Ks8VaklDzg7tcxJ3Mh6FFjRJKLvIqYj+b21uURN5gb6JL3Xz3BQMtWM0LOJd+3oVdbHr
         8cNA==
X-Forwarded-Encrypted: i=1; AL+hErGthEajzDQOzgOkLdpvPOvIhtlSDCIZnUaLzOeffbR09WMHjTzzBIauVaO3y3v3eO6JGzuaoLueSZs=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3WSru3hA9xqYwjFYAqv9ATszn5eojstPGxMoNghY9NTMUxutV
	VnVgWXy7n2URiCo5OlpUbnrx1iWNQOK/Mo6v/+zuVNDRHORSHWMopOiT
X-Gm-Gg: AZFdTZeBn8gxPneDUK2Y/czDnyZrf3gt1yjug9/GZsFFzTFdtCMOgANE51yYLhLG1JI
	Ip8EO1dqF/WRGKfCE+VXFqZ4ksHz3oGLQqsJS3hFei3+f10Bl602quaH8fe/vVhoWrUCDZzUV21
	5IrUpK4Gptbskrm/+O2ppK/WgmFRcCvGE/F3uLm2FuYa0IFopp7tOhYqDufz0zOFGUlS56rSeCd
	Ra5+MGkJ9UtUlviaI9qyHTL0RbqRS4be/VeLwOm+zM+x3h/9o35Lbr/NU6j52sCOT1L63DrheaL
	ERfuXZnXZ8GFrp9OXmaox8x1Zubrf/futT5No3PDWM2hBsfQWXzvJHUxW0Qs05rMDHW6dpQ5Lbm
	1rz/C+weRHZYVRgHCc4/013E8UOdosSY1TQQfwC3opHiRNiSdUWAr35JAjVwSjx1SWgf8a1Jnlq
	kIrDKzLeSBvevROJIli0P6famNFuqkyI3DCYf8BhrXCHnFUPQxkJSwN35Yzs5j6a+Zz4imfn93M
	k2q2bW5G7PCdMSFBaQkrkxPo1A45RxU3DqC7SCbxoMK12qtj88IXEwGoPqQfV4A6LKMea9wq4z3
	ONtVOWnQMp0RjyhvnJZduQjJQ2vzP77P++L7R3QQkk1Sv3zQvPve4O8a1CRe4SFInLAk0lmJqmI
	k2pk6
X-Received: by 2002:a17:90a:f01:b0:3bb:fd77:b9ff with SMTP id 98e67ed59e1d1-3bbfd77be96mr412477a91.56.1798043671669;
        Wed, 23 Dec 2026 08:34:31 -0800 (PST)
Received: from [127.0.1.1] ([186.153.252.80])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6a30cf5sm24832572a91.2.2026.12.23.08.34.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 08:34:30 -0800 (PST)
From: Javier MV <javiermv@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-kernel@vger.kernel.org, mfd@lists.linux.dev,
 Lee Jones <lee@kernel.org>, correctmost <cmlists@sent.com>,
 stable@vger.kernel.org, Mika Westerberg <mika.westerberg@linux.intel.com>,
 linux-i2c@vger.kernel.org, linux-gpio@vger.kernel.org,
 regressions@lists.linux.dev
Subject: Re: [PATCH v1 1/1] mfd: intel-lpss: Register dummy IRQ handler for
 =?utf-8?q?I=C2=B2C?= host controllers
Date: Wed, 23 Dec 2026 13:33:59 -0300
Message-ID: <179804363943.12974.15589846603640101168@gmail.com>
In-Reply-To: <20261219083932.1005277-1-andriy.shevchenko@linux.intel.com>
References: <20261219083932.1005277-1-andriy.shevchenko@linux.intel.com>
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

On Sat, Dec 19, 2026 at 10:39:32AM +0200, Andy Shevchenko wrote:
> Work around this by registering a dummy shared IRQ handler for the LPSS
> I²C host controllers before adding the MFD child devices, so the line is
> never disabled.

This fixes the touchpad on a Lenovo ThinkBook 14 G4 IAP (21DH, BIOS
JFCN51WW, Alder Lake-P, FocalTech FTCS0038). I tested it on vanilla
7.3.8 plus this patch, without my local initramfs workaround.

Boot 1, stock Arch initramfs (intel_lpss and idma64 in it,
pinctrl_tigerlake and i2c_hid_acpi loaded from disk): the dummy handler
was registered at 1.010 s and i2c_hid_acpi bound at about 2.89 s. IRQ 27
took about 118,000 interrupts in between and was not disabled. The
touchpad works normally.

Boot 2, pinctrl_tigerlake in the initramfs and i2c_hid_acpi
blacklisted, so nothing clears the routing of the touchpad's pad: IRQ 27
kept firing at about 18,600/s and was never disabled. Loading
i2c_hid_acpi at 187 s cleared GPIROUTIOXAPIC on pad 82, the storm
stopped and the touchpad worked.

Tested-by: Javier MV <javiermv@gmail.com>

Two side effects I noticed, in case they matter:

- When no driver ever claims the pad (blacklisted or not installed), the
  storm never ends. In boot 2 it took about 65% of one core. Before, the
  kernel disabled the line instead.
- The handler stays registered after the consumer driver has bound, and
  claims every interrupt on its line. Here it was registered on IRQs 27,
  29 and 43 (00:15.0, 00:15.2 and 00:15.3), so a stuck interrupt on any
  of them would no longer be caught. Lines 29 and 43 saw no interrupts,
  even though pad 84 is also in Direct IRQ mode, to line 29.

Would it make sense to release the handler once the line has gone quiet,
or to limit it to the controllers that actually have a GpioInt() pad in
Direct IRQ mode on their line?

--
Javier MV
