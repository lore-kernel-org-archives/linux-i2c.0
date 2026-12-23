Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798032267;
	b=XGZ2ipVE9f9iruQvEi01ox8GpjZQ97GmwK1ksGf1cMJbJkPAF5fTJgMufsP7m5BVxuD1
	 vKkgNUsmSjKaevy4JKIlSwJOgE/dUkPXEhAV0VEJTkfGwMx8j0k+E5tGQhHoi7EdOKxTS
	 UtgQY0vWTyVlEyQzMv0LcwBSXnTyo4xYCDd2kAegZ6ovboSwvsj6UWiLqcYeZmVh1lFV1
	 pPlaVfaWczsXwlUHOvB+vj/eaUpOt+5rT4ErOBnRy9WiwQZqjiuUmIGo6pG0gp+7W9EaE
	 jpuxFxED6imznIPh/XxsRirblMKipzwKbMw9Xp3JjvVLWG8NvhMk4Hjlr6MjpDLxikQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4as2O5KbyY7iQ7KtzCcX4WE9nzHYncHODBgZE4JKusA=;
	b=ahS68fAPUKKB959/F476DDaKxwWj+KYk0JNu3ERGgmOrQGI1UAAK/u7PRapKq3VxlQxe
	 xRcHPAjIBv5Sn8rTtw8mCp1C0d+pi9p8WcCZYu1KAd08eD1D8vVFUhDIt7hGoVknEXUSJ
	 h0avW36NnahYlOXJH6eD3ZEAJivZnaJ5nAyK/oZjbBmuoiceqdkI3PIF7zbYDudHP/41Y
	 Fys51OSXyAYoz9DaO2wpo5/C45oTZgS+d5dzs+k5Ht0gWjPZS4VriNFGgwqBhNzATomlD
	 6CnYtD+m5xsGInC+8GINCvgCqOsG3KN9lZMCFSLwWVKRllBniCtNQiE/HluwQbMO61g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xd13sWRV;
	arc=fail smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5CDD606A31F
	for <linux-i2c@vger.kernel.org>; Wed, 23 Dec 2026 13:24:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5CDD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xd13sWRV
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-681f81f3580so1568724d50.1
        for <linux-i2c@vger.kernel.org>; Wed, 23 Dec 2026 05:24:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798032266; cv=none;
        d=google.com; s=arc-20260327;
        b=Z4BFEUVy8geevToZyz4NqwDoyVklOOZ1PlubkCQ018IN1VFGEinKWY37Qk6QUum5ES
         NeMXM1aEshmJmkFxi99IWl3TxfGm916awOxAS6ts9PGaG+bioCvkksA+iMmwF+YhFQsn
         Ek/uf/8EJBZVK+lmZ/HZs8RpqMuG9NUFyX3pjHcNz0ARSRaiqOF6RWRzLT+bk7UsXR+V
         3r63eB6zU4w2MYQ20bBKKgQJaVnHctEZQs+8mW2DeyDkUPzLxXR4es0UFgTUSK+Gat8H
         7UsgAgYkA9AZgIdEFypnRK5mhEmxlxonGwk6bF5jw/cJWDwfXrY9Ahe5SHzWRNQmPwg4
         Htww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4as2O5KbyY7iQ7KtzCcX4WE9nzHYncHODBgZE4JKusA=;
        fh=ISl7InH+2s5otu3TlTyhNsEiGw9fgKRWA2LxK1GTsls=;
        b=j5YF7uOzAIexTxe7yuQuYxViEHob+iaLGtBroRFx6bW73gV++zTl6cMz+LbLU1IugD
         cFtivgnHQQ+d7PKni5Mn7VPW27xxyhaysnLZECSsuYKpf+/qSYwEcufdtMWRalpHXQTZ
         DdQjIjYjJWI6ybJyIlgC4bVExLUWN7k8u9kcTGnnLS2vyf2BOr2UQYhcjfxvfnk3hyom
         T1o17aGWACgOZ4Z3VuDGdD5rr8cwlANXo2Qv9JydQaHFWHzLukRgPI7YW+IHiecICczy
         6p7x6fbIq5UWoBSZmWJSQeu0cB9w5KD/zSRO3ylHryj584hLryOrYv4OtOVTEFmRFUi/
         aH1Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798032266; x=1798637066; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4as2O5KbyY7iQ7KtzCcX4WE9nzHYncHODBgZE4JKusA=;
        b=xd13sWRVwBfPFBLlKb13F5jIowd2+hhWgBDgJKaGQ/xgzf/Xl9MmPbxFvykTITvKR+
         xTnJwkQ4Ts79nxygc+yxn86w0WGaXdKUoMSCyx6fDD3o1HJHyoKcIUITUBSI3Ez9F4Sk
         X4lmJZ3ibTZH6bwc/Eb5F9I4xSVAxu4gyiHF27D6STq5iTN4BZ1R0bzRoA7DpSuLKGxC
         P0oyzwkzXrBrVPCt8it7Us3ivBfEQaBhlsaGwfktdUAtr+ijJaTFVF4VfHOawHb1VRUd
         DI4u1Px9rSIuxBiUIqmg/xQZ321pus0ysWgO30nC+KmlZsoiYCYRy+cLFge4lfEMl5Xq
         CjZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032266; x=1798637066;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4as2O5KbyY7iQ7KtzCcX4WE9nzHYncHODBgZE4JKusA=;
        b=xK3MoOXlvDy5jQl6qXZPL1kinHsxC5N9wTo3Xamg125C80TwgN46ycIYAO0uBDGYFl
         Q2kYqTBpe3b/kUDP3mhvMkH6yUvPE6axFZgY8NkpiUWv0jPaMoKgzVNygqzy0S8XghI0
         fxZGYc88i0pEXf7Te/5/ASCHx+n2E6NGv9JvhMCNmuew2evJg9rAKZCXpPKJg3GB6Wj8
         BZJs7m4OSkrFy9jmqsNePjAFQFjbJk8o6ShqE2sk1rdKH3Oco6arxV3XPVf/d1BUV+5Q
         ec+PY624A0YzfseIuUu8r+X9X1p4KKOA0ruMI49AcXWC8yN0QPYvjSXIl25vWHC0X7Ee
         OR3g==
X-Forwarded-Encrypted: i=1; AL+hErEwKStkq7VQxyDAghDclQgMZvfxjI/G0m1xNTlx/ZNs7mVAA4iwShZgvPBr60tVi9xIITN/FG7M8y8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+KymNAis/FBtwZ/+QlNqKN6bG+urc/nOYEGwo+2nKUXYemSeM
	AFTs7PiZsYuqT1dMLE8gGsBsUWb3+CrFl2ku6lUTazD2g30geemZHJOQ2ESdODnlOaCrEbgA9UG
	0RKsrBdS8Vfj+gfxArzCNzGwjm51QOwSPJB/r8tDtYg==
X-Gm-Gg: AZFdTZe8GSitfJv3/zRxHgliFJlud1ockyvFwOrzSaupAymh2TQNLxQNoMJ8jDZh1mT
	9kihWueydoFokcGyjPTQ+AI0WaV8kRl0G1paUet9+rjzihcWewM3bHPIyStZCklaoU1KbqnWBMX
	5TedZXM/NvdaSZ5HDDHgsF/1eRv6qDIKcYTx6YKNT3lAo1koACiItF5Z0ZWsa9GzZMLn74FIqb2
	v8zLNjNskvFS5W19+DumNJhB9sFsYuofhrBqbWtNfNE8+8tPSyC0F2uTDYLMHN48MTkWM47Rnja
	6a5IFHuqPXGYf3LYKrDdvgOlNRWAlc7LhBVRVMeDYTxigCOfJeh+YdbZOGtGMlO0gZVvmgLWEWt
	Crp06FpUVpoB+7ZsB+lxcb2mALYDh5oWSTqnwxAsu6keybzT7VpJSYCqQY9LOxy3El04VEGIalG
	2VfcIcjc/rqjAubI2/79OPO/lNffLWCBh03t4v4ozdiWMSIylnO8sPP/ofv6Qq6fo+aBS9ycl/I
	VqqftN8ZyZMYWipE1jqadsV9chgR55KVKSbMKBPKh47kL0F98etvLBruIV5OZbgJSg/6bLOVEjK
	mneUrsiA
X-Received: by 2002:a05:690e:4889:10b0:67c:1ebe:3850 with SMTP id
 956f58d0204a3-6820e999b02mr1527310d50.12.1798032265575; Wed, 23 Dec 2026
 05:24:25 -0800 (PST)
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CABA-fbg0QyfjAxXbdDu3gFkFrZ4=6Ah5TVjkS7hz3Pu3DCDV6g@mail.gmail.com>
In-Reply-To: <CABA-fbg0QyfjAxXbdDu3gFkFrZ4=6Ah5TVjkS7hz3Pu3DCDV6g@mail.gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Wed, 23 Dec 2026 15:23:48 +0200
X-Gm-Features: Aa3M54oR1oPWuJltk6kMBqhUWXrtQMwbIlqaZ9fu35MiJ1Dw3qTdA9bLOtUMRpo
Message-ID: <CAHp75VfqMhs0c0hvMnzMNsxUoffTV3Nu1X+6zRbnYm-v1o0Jmw@mail.gmail.com>
Subject: Re: [BUG] ipu-bridge: camera sensor loses its fwnode graph when its
 I2C client is re-created (LJCA, hibernation)
To: Robert Fleming <fleminra@gmail.com>
Cc: linux-media@vger.kernel.org, Johan Hovold <johan@kernel.org>, 
	Hans de Goede <hansg@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	linux-acpi@vger.kernel.org, linux-i2c@vger.kernel.org, 
	Dan Scally <dan.scally@ideasonboard.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 2:44=E2=80=AFPM Robert Fleming <fleminra@gmail.com>=
 wrote:
>
> On my ThinkPad X1 Carbon Gen 10 the built-in camera (IPU6, ov2740 on the
> I2C adapter of the Intel LJCA USB bridge) is gone after every resume
> from hibernation, until a reboot:
>
>   ov2740 i2c-INT3474:01: waiting for fwnode graph endpoint
>
> The LJCA USB device is reset on resume ("usb 3-8: reset full-speed USB
> device"); usb-ljca has no .reset_resume, so it is unbound and bound
> again, and its I2C clients are removed and created again. The same
> happens without hibernation by unbinding and binding the LJCA interface:
>
>   echo -n 3-8:1.0 > /sys/bus/usb/drivers/ljca/unbind
>   echo -n 3-8:1.0 > /sys/bus/usb/drivers/ljca/bind
>
> ipu-bridge sets the sensor's graph as the secondary of the sensor's ACPI
> firmware node once, at IPU probe. I found two places that clear that
> pointer when the sensor's I2C client is removed (confirmed with bpftrace
> on 7.3.4; the code is the same in mainline as of 204d9a62039b):
>
> 1. i2c_unregister_device() -> device_remove_software_node():
>    dev_to_swnode() finds ipu-bridge's node through the shared ACPI node,
>    so it is "removed" (secondary cleared, plus a swnode_put() for a
>    reference the client never took):
>
>      set_secondary_fwnode dev=3Di2c-INT3474:01 fwnode=3D(nil)
>        device_remove_software_node+100
>        i2c_unregister_device+85
>        __unregister_client
>        i2c_deregister_clients
>
> 2. Even with 1 avoided, device_del() -> acpi_unbind_one() ->
>    set_primary_fwnode(dev, NULL) clears fn->secondary of the ACPI node:
>
>      set_primary_fwnode dev=3Di2c-INT3474:01 new=3D(nil)
>        acpi_unbind_one+266
>        device_del+384
>        device_unregister+23
>        __unregister_client+72
>
> ipu_bridge_init() won't rebuild the graph either, since the IPU device
> still has its part (related to Fernando Rimoli's report from July about
> module reloads: https://lkml.iu.edu/2607.1/13508.html).

I believe this was already reported and should be fixed in some
published series.
Can you try to compile a kernel from linux-next repository (it might
be that your distro even have a nightly build for those)

https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git/

and test if it has the same issues? (Note, you may first drop unneeded
modules from the default configuration to drastically reduce the build
time: make localmodconfig or use
script directly, read more here
https://www.marcusfolkesson.se/blog/streamline-your-kernel-config/.)

--=20
With Best Regards,
Andy Shevchenko
