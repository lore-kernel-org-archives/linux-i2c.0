Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798037866;
	b=q4TTJjaTQL+uS6APz9frkfp65KiY1KPMSnp/iBZdzDmGOtT8/IUTVGjA/N9B050MDldN
	 Qn9SD67beIjLNWtKgUJdFRIZawHOV8yx+oj6qm3BDved6On6HXZ0DlkkV6Nooy1GQ2oAG
	 G6GmWk8RsG/JRJemKp6GNspwvXygrqwN/kTdPgWUYlp/hG0CA0fbZ177zUzv/7zSAcVyM
	 G8aLj303xZs7kQrCjFO0PhUM9EiuFI/tWR1D2nsUQ88wEbDeFE6sOc4asNF9525eV5Vz/
	 1y60RpNtr9Ek9Vsl7G3MKhBSCG32oP3BMINbkZ6SY+DzFpBMcmpKNuzWCTmJ6SpYI7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798037866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=AEHt7oLlkrEoGWubwNJSoWrsZZF3JO9gR8we+SaN28M=;
	b=xeKYCXLQTHveW1SL7Q+HHHQeY1ngP2RZRw5d7pzQx/nX76Bhi7P2+tXF09um50gd9z1D
	 FwydVWlKNE4GxzhkoXGcQC/kAundAFL3EL1gfMRaC1XPUnRmYkH9/6QNjQxQwdxNQDZLU
	 kM3eHElHeqCD1CUjKO70jJbie0eiE7tKuJeUNJEUhhD+60sJuOvdndgiL+tUL00SXGbO9
	 HIr9k9irHzJvIRVRx54RiUaxKKbx3FleLjreOtOpbjc+/F0D6+h3LND4c86nXhlUiIyD2
	 rGflEej7loR20IZFposQiBczinEBPqm5eaSjMjrLMoTUCeGLeUyNgRr6JPmxa02Nmfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eT1eWLmt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66513606A333
	for <linux-i2c@vger.kernel.org>; Wed, 23 Dec 2026 14:57:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66513606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eT1eWLmt
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c566b9e2899so314037266b.0
        for <linux-i2c@vger.kernel.org>; Wed, 23 Dec 2026 06:57:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798037865; cv=none;
        d=google.com; s=arc-20260327;
        b=DAV7Ow4vBxLjQT6yyj8wEGlNDKWozEpiDAA59cURvbQ4Jk9aj2W0J+8ewUkdyV73+c
         8s4JY8IE/m/cmNghFTC14k693aRzFm8wtDXfCDB59mZLqlbZ9njntExe/S6uFY6q2MSw
         AOFHBhP8zCRpCp5toJl55wjE1n5GgdHF8KW5tDtu2nThuczFGKWxyUAdrLcHIA1RXIIy
         WaRtpYkrA8Umdv4TK6jMp5Fn0ubFKouQxi/lpObFbkjee5bwE75MABOtROYA+UD1pMDn
         M1s2fCkMPbzsWgqLOZuKOzWxs2XyYxyS19kFpzQKqnRB2I9XCRo2woY93eLZBw/WlW2S
         kDJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=AEHt7oLlkrEoGWubwNJSoWrsZZF3JO9gR8we+SaN28M=;
        fh=hl6RUfdlGMUjN8iCGLu2gH/UZJoLEUVIQGz3AZUUI8o=;
        b=OFBsGK80LB58UGf3u5wUf83mNDInltL67IPhUEO1/D+kummkYf6TDZ4Insa9IKaPeD
         jWeS4Lg17c4xjS75ORevRrCb4ugo3ef1yvEM2+roaLQVEPtre8O1kvm5n6JFrOZ1rFmT
         tNHmlpB5qMvRWW4qB2oCaugH7BpRx5Etv+qspGFplxsiKWfOBk2Kjfg6X8i+5tj7G2mM
         pjxsaZx6Y/B8i8ks/qogXags9KT5hZBbqN+0ikHA/aYoeDjRHRVGMvdjuT4qI8ItXGke
         OLVkFt7M0aZJiZUC0H1ifJbtFATvYbQ9k5t3gdEM6YU9qi4MdWumHpIVJVvM4HQCR2Jx
         cm0w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798037865; x=1798642665; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AEHt7oLlkrEoGWubwNJSoWrsZZF3JO9gR8we+SaN28M=;
        b=eT1eWLmteox4pdRXwkWXxYJAXci4CnTYntuqQzmn6pdVSzbQF6sykf3JvM7fxsKOlh
         /okcy1xIo1fK3GZsFA6/ssh4EnKWafK1NlNxFT3m5KITHVellqXk3x/kBgXn+dYpVGgq
         Aa7zK9TI7CJgBVzWhNKQYLJp0Jz1LjssRjC19mJdSSGVZBqSELZFgvLZmfHoGFYkp8P6
         zBq5Xvf/1vjkSA1NijnzjhaE99+1mM4BlTf9t+UrNfHWNSq8wNVmCltoF3SMmqO6x/HR
         o7u1KIALVHOIUgMO7jkhKWN/X3HRAgupk6uYNOmyKVxtDBARahxqbISVn6IHQ0RYDlNh
         L0uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798037865; x=1798642665;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AEHt7oLlkrEoGWubwNJSoWrsZZF3JO9gR8we+SaN28M=;
        b=YwRqwMHxqzolFfWYOISgVkXV8O9nq+nWl0XGyyhvPXS6jbqIQRMBkivvZdLw57FA45
         YR0QG4WPQiglL/p3x62dp2XdupebirD1OuTgjigmLmdQ6Nt8SEb3dI2xJaZq5jVdH8Dk
         qOrTQ9cHl/lhBYxN1AyCVm30opBcJtmuA9c6v/PY6lBBSFPQIUfqOgdc5lt3daOulRxF
         ckl9sXjg5gbR8zRgyBOBSqUyPOtvyw2/g+bItq//tgsxlFApCoSNSnDpss39VkCjuDeZ
         79o1iOzSw9ErLY0lKvA3PyXORUVMeu9JZ04SxFCe22tbK508qJMYX7GQxp/GHf634qme
         mu5A==
X-Forwarded-Encrypted: i=1; AL+hErFFo1H5O9i8d8ltw+Ps1Lrrtk+NCBeWkqUNxGCE4BngnCK9POZJyO78e9+L9UmWwyzFMoZ/4brOX8Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uENExBdyrWBKMyMJ0GCH/1/MX0S5Qtx6cFeOkQ5nKQCg8o0yWVE
	givF71NtF0+0cKXig2P5CEFE8Ji7p2OGCEKSLPlAuXKZnOwqlZ04vAuv/4zEITHrnD0i0VE/AmK
	cR0uJcxnz2+HjMXVBrYdUtCi39TWKGco=
X-Gm-Gg: AZFdTZfsq0TAtmZ2ic3DrfJ0qQqgGEoxwBZnmpsIHIHtwowU1d7LPMx47aZlrI8ylMF
	+p0UGqHxq3g/K3yMBHoK1fy0jAkvYTMoTJZ8nhAf2oUE2U3m5hKWC38+sJs47FHw0z38XweTzCw
	G7dE2ooK8Q6KhwfMrislzOjfPibUNzzf6oRrF2KCWIEQIcrqhM8AgS0HDR+aSbfy+S3206/s8qr
	xbj2Vl+eZRwHgw2lQWfN9IWOUdD+DWLeL6CalQ3jBUtpLlCTeWpNFaNtUZU43tbqh7NUuYQZfq6
	by65Lg0eGRscr08k0n1S0cej+YG4vhDzJqjwz4Iq5DXbBElzEqUg8hU066OtGnRQNlawNAFjyfx
	M2dnA1qkMFePdE+VlN8ySaUa3MpWAVWFSSc3lXK5UUGerAh83Gc5BZhm+cZe0nfce2Yimq6cfhv
	UkJkJlCVWGBVVoYQ9ut7Q7pu4MtVqr9jTx1FkMJc7PoAcE4xJ1OANka4SQlRYaOqCYh8dNIeZ4r
	+aQ1UqjwIKq6QWwkUcFi/Jf
X-Received: by 2002:a17:907:728b:b0:c49:bc1f:fe2d with SMTP id
 a640c23a62f3a-c59ea82ae9bmr382338566b.28.1798037864605; Wed, 23 Dec 2026
 06:57:44 -0800 (PST)
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Robert Fleming <fleminra@gmail.com>
Date: Wed, 23 Dec 2026 15:57:30 +0100
X-Gm-Features: Aa3M54pkME_m6VQJ_Tb-LQdyME5-Cz41D--lyv1muGRqhBTbB6QAOcwawqww4vA
Message-ID: <CABA-fbj_-gGTnARQ5rT2-M5NZ1oRqHH0B4eOJgjkdqNP7csaRA@mail.gmail.com>
Subject: [BUG] ipu-bridge: camera sensor loses its fwnode graph when its I2C
 client is re-created (LJCA, hibernation)
To: linux-media@vger.kernel.org
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
	Johan Hovold <johan@kernel.org>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Hans de Goede <hansg@kernel.org>, Dan Scally <dan.scally@ideasonboard.com>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, linux-acpi@vger.kernel.org, 
	linux-i2c@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

[SORRY, third try as plain text; the lists rejected my first copies,
sent as HTML.
Sorry for the duplicates.]

Hi,

On my ThinkPad X1 Carbon Gen 10 the built-in camera (IPU6, ov2740 on the
I2C adapter of the Intel LJCA USB bridge) is gone after every resume
from hibernation, until a reboot:

  ov2740 i2c-INT3474:01: waiting for fwnode graph endpoint

The LJCA USB device is reset on resume ("usb 3-8: reset full-speed USB
device"); usb-ljca has no .reset_resume, so it is unbound and bound
again, and its I2C clients are removed and created again. The same
happens without hibernation by unbinding and binding the LJCA interface:

  echo -n 3-8:1.0 > /sys/bus/usb/drivers/ljca/unbind
  echo -n 3-8:1.0 > /sys/bus/usb/drivers/ljca/bind

ipu-bridge sets the sensor's graph as the secondary of the sensor's ACPI
firmware node once, at IPU probe. I found two places that clear that
pointer when the sensor's I2C client is removed (confirmed with bpftrace
on 7.3.4; the code is the same in mainline as of 204d9a62039b):

1. i2c_unregister_device() -> device_remove_software_node():
   dev_to_swnode() finds ipu-bridge's node through the shared ACPI node,
   so it is "removed" (secondary cleared, plus a swnode_put() for a
   reference the client never took):

     set_secondary_fwnode dev=i2c-INT3474:01 fwnode=(nil)
       device_remove_software_node+100
       i2c_unregister_device+85
       __unregister_client
       i2c_deregister_clients

2. Even with 1 avoided, device_del() -> acpi_unbind_one() ->
   set_primary_fwnode(dev, NULL) clears fn->secondary of the ACPI node:

     set_primary_fwnode dev=i2c-INT3474:01 new=(nil)
       acpi_unbind_one+266
       device_del+384
       device_unregister+23
       __unregister_client+72

ipu_bridge_init() won't rebuild the graph either, since the IPU device
still has its part (related to Fernando Rimoli's report from July about
module reloads: https://lkml.iu.edu/2607.1/13508.html).

What fixed it for me, on a Debian 7.3.4 kernel: (a) the I2C core only
removing a software node it added itself from i2c_board_info, with
chromeos_laptop removing the node it attaches itself; and (b) ipu-bridge
re-setting the secondary pointer from an I2C bus notifier on
BUS_NOTIFY_REMOVED_DEVICE (after software_node_notify_remove() has
dropped the device's reference, so the counts stay balanced). With both,
ov2740 binds again after the LJCA rebind (twice in a row) and after a
real hibernation, and the camera works. (Streaming after hibernation also
needed a separate ipu6 resume fix, reported separately.) The diffs are
attached, rebased on mainline 204d9a62039b (on top of Johan's recent
device_remove_software_node() changes) and build-tested there, but only
runtime-tested in their 7.3 form.

I'm not sure (b) is the right place, which is why I'm reporting this
rather than proposing patches. The real question seems to be who owns
the secondary pointer of a shared ACPI node. A fix in the driver core
would also cover drivers/acpi/mipi-disco-img.c, which attaches sensor
graphs the same way, but as far as I can see the core can't tell an
owned secondary from a foreign one today (e.g. the BYT/CHT sound machine
drivers add their own node to an ACPI codec and remove it themselves).

I'm a user, not a kernel developer, so the diffs have no Signed-off-by
and are only meant to illustrate what worked here; please fix this
however you think best. I'm happy to test patches on this laptop.

In the interest of transparency: the analysis and the diffs were done
with the help of an AI coding assistant (Claude); I ran the traces and
tests on my laptop.

Thanks,
Robert Fleming
