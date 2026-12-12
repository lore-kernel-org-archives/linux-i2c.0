Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112954;
	b=G9yBT+odSgG+V5wTd92lKh04X0FGbSPXR78092IrmCxDk15WjWR6MoY7Y6mZqskNbxwB
	 mfRXBdPStSU/hEXvdk8Q/hM7N2BdvocQ8qOb56ih3yX1lU1u93jtiAcWLbPiu1NnoxTZS
	 7mDjJydoWmSE9kMjameLgVw83tpXYqAk5G19Z3zlkD4Ps+qEiiUSIc5LmfB7MaHSkhn5r
	 jQN5smXtYWKjMe7N2kbKDXgHFVmKn0+JSGMlimKSDCq2ccAAqoc5GsuF6hwInu7hV//oG
	 0f0+lkLIgMNcBeIY5xQjaY02gJ2h+D//caLT5K1a/6oSDsgRjQZVR3D9Ll4M9cAOjAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gsR4eixYCSjHoOyzg20/td8yvmLuzbbLNAWE0Fjy8I0=;
	b=MulPz+cSEHfQGvH9+FElOSC8KWFtxPwUaR8TMCNcX3nHHtCKXrksv1mOMPFYmqCJcVtU
	 WdmACsOXI1ESdUXvvyR2LowjzALbcBab7PvGSIG6qUOojShb/4Do3m7puXIulzCFg8zpf
	 q/LjKW1YjMRUsj7VEkdIhuu8xBvxNDsk/GHeKEP4ymInZIgwu3CY560zolOV9MIbBugTt
	 hSx6tNDboY/9C321d1dnM60SFsYSpjOhMixzIlu5M036HlMqU7pJlWPEYWGomg5POzEYN
	 XCYuJbDKNCB8u7Kaqhf3w3GtW0dItNcMxuJ0Lq3l2B6QiSMM8Ad+mBBg70gjY72xDZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yHSn6nwZ;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15704606A31A
	for <linux-i2c@vger.kernel.org>; Sat, 12 Dec 2026 22:02:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15704606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yHSn6nwZ
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso1227110f8f.1
        for <linux-i2c@vger.kernel.org>; Sat, 12 Dec 2026 14:02:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797112952; x=1797717752; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gsR4eixYCSjHoOyzg20/td8yvmLuzbbLNAWE0Fjy8I0=;
        b=yHSn6nwZTH8rHT+HRn6W97HuooHme51krBOcb0dB9rkOn61QFmRULmrE7PgmdhYIlj
         vIupU8SEH7r2c6RLdP39iEHei5ryoIe3sfwAtEkMHa5Jv/N+4z2+kcmQhfv35fwogoIn
         ubVEnGYF2jrdP1uGGvz3BVcXfMomNsIxvMPkg/cryzYYiPdYkcfiYuxYDGIlGTeZwqVH
         DGZ7p7gLFGTkU1HshZGq4GdEfxbDhti99VMOiP7yR2ruQGnpNPGUxiLsxiSpXWV+eUuS
         T1T/9Sg3p6HRh7Px5sXn25BZ1JN10jQQ49xMefJJidLQtAfIvcffv64M0287ASrHtgJj
         u/7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797112952; x=1797717752;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gsR4eixYCSjHoOyzg20/td8yvmLuzbbLNAWE0Fjy8I0=;
        b=WK0vvECfRAznfaBCmX91AbtiPr4lPNubHanVRG0nWQH2CEYJU/EwUrV7TpdNKD6M0T
         t4AaYOjtZ43/6S4T98MAfSZUQUShIgsMg5EJla3xOtO7kjh1mpt63qL7LJsE/zpEpIbg
         7ZtzLln9RoJbOMjCtbSd6Xne2NSmQbKVGVwF879vRWoCUeJYglOZKwla1hdkDG2PTKzd
         RZIA1tej2fAUvNYyykdbB1Q0rM4VmgemOj3SuKI0hdG6t9K0NDHYTAX90zXPBL4rWfIh
         Yrbo8cwctNRZ35Jwtk5PfldwxfGvMfv5vmtdx4VqDzjEf2B5x5zVdjK9jCP/x5wnM04r
         lsFQ==
X-Forwarded-Encrypted: i=1; AL+hErEYUCagMquSdifBOD+sIs54lz9ZGSZuFNSRLlsovtBB2kKRXPX/NqHq0uLNjPGuzFs6jV7lYtAKuyE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIDMOBjbDoENohPt3848MZntAVRBjT3pNIkCxVPfPDRHFCgn+S
	c0c1vs9sn6WVcpveu2bIxPMtbVkcoua6HSFLiMaWc5PPQoJrNBEV/ibm
X-Gm-Gg: AZFdTZdKu46hX6ht6tjrfpqQJd1PDhhjK0PQnYb14jrwLq9EtmHKtqASx3/eWE6Kum+
	B+zlq1eCMFDebIN/CFFMJVAkCoc/bsCfkV4sm48UqBcIhjJFdrutfR5k1BZ3R04wkX9jXAs6MkE
	I2pHbNNZnzB/Gp5eJcLsQOVx+8a9RZfrlkjGu+g737xebvcSIcsRs+WVEu2eb09MJLOpkq1OZxn
	83IONHnY1+3w++DM5IzFvwVo6fLJPUHCsHiL6y+0nQMqzS6+J2EnOBG2QIxJPJzP1urNp9brr9c
	QyGqN4BL3zkEPMyqgsIMHYLHqF4J1VubCSpYyKIwG2tu3jTXgIVcLCrULSnvj/J+Va5q/XSAco+
	fsZ28te72exsCqhZabZmlKzsLo/UtYy7gCCH8h2tix4IB9PjOC2Mvio4Ni/I+ls9mljsD+R2TYF
	ajhE82xNvcPj2hQCJnigDD8bbox75RRpytaSzQqV7BCaq3LqV8g2OufVZuKj99ccd6DILzNr1Mm
	rSgtEs7J2NLlEw9twifDbBFH8jvCqE4Ua0cfSD0Xd+bEs9qkbDE4qm0FXFGOWbXhxdoSaGPcNbN
	oaIib1Quat6l4uZPpnOCgw0F0s+zUFkYQu/X/3oxD/sVwi1h2Q==
X-Received: by 2002:a05:6000:4b0d:b0:4af:e519:cce5 with SMTP id ffacd0b85a97d-4e4b198db79mr6706901f8f.3.1797112952204;
        Sat, 12 Dec 2026 14:02:32 -0800 (PST)
Received: from m2.. ([37.142.157.219])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e64c6d92a3sm32466f8f.21.2026.12.12.14.02.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 14:02:31 -0800 (PST)
From: Michael Zaidman <michael.zaidman@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Raman Varabets <kernel-linux-20260610-80b7ab08@raman.v1.sg>,
	Germain Hebert <germain.hebert@ca.abb.com>,
	Christina Quast <contact@christina-quast.de>,
	Rio Liu <rio@r26.me>,
	Bruno Giacomazzi <brunoceg1@gmail.com>,
	linux-input@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Michael Zaidman <michael.zaidman@gmail.com>,
	Maarten Brock <Maarten.Brock@sttls.nl>
Subject: [PATCH v5 00/16] HID: ft260: add UART and GPIO support, plus I2C fixes
Date: Sun, 13 Dec 2026 00:02:06 +0200
Message-ID: <20261212220222.26874-1-michael.zaidman@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Mainline supports only the FT260's I2C bridge. This series adds the
UART/TTY interface and GPIO on top of it, and carries the I2C fixes
made alongside them [1].

Patch 1 is Christina Quast's v4 serial driver, ported to the current
I2C code. Patch 2 holds the fixes it needed on hardware and the fixes
for the review findings in the patch 1 code. As agreed with Jiri, the
series keeps the order in which the code was developed, and each patch
keeps its own author. So the UART work is split: patches 7 and 8 add
flow control and the modem pins after the GPIO and I2C patches.

The v1, v2, v3 and v4 threads:
https://lore.kernel.org/linux-input/20260822213941.98882-1-michael.zaidman@gmail.com/T/#t
https://lore.kernel.org/linux-input/20261030223637.86907-1-michael.zaidman@gmail.com/T/#t
https://lore.kernel.org/linux-input/20261114230800.1344401-1-michael.zaidman@gmail.com/T/#t
https://lore.kernel.org/linux-input/20261117200423.19561-1-michael.zaidman@gmail.com/T/#t

Changes in v5:

After the review of Linus Walleij [3], v5 drops the four sysfs files
of patch 3 that selected the pin functions: gpio2_func, gpioa_func,
gpiog_func and uart_dcd_ri. The gpiochip enables GPIO2, GPIOA and
GPIOG only when the chip reports them as GPIO at probe.

All 6 issues that Sashiko reported on v4 are fixed. The v5 note of
each patch lists its changes. In short:

Patch 1:
The two I2C log changes are left out of this patch. Jiri Slaby
suggested a separate patch: patch 6 makes the pr_info() change, and
the hid_err() stays.

Patch 2:
Fixes for the issues reported by Sashiko on this patch, all in code
that comes from patch 1:
- TTY_DRIVER_RESET_SAVED_TERMIOS set, so a replugged chip starts at
  9600 8N1.
- xmit_fifo_lock taken with spin_lock_irqsave() at all sites, and
  write_room() and chars_in_buffer() read the FIFO under it.
- ft260_uart_install() calls tty_port_install(), and the port is
  added just before the tty is registered.

Changes suggested by Jiri Slaby in his review of patch 1:
- Sorted and direct includes.
- port.xmit_fifo in place of an own kfifo.
- An XArray in place of the sorted port list. When all tty indexes
  are in use, the probe fails with -EBUSY in place of -ENOSPC.

Patch 3:
Fix for the issue reported by Sashiko:
- No dev->gpio cache.

ft260_gpio_set() uses BIT(offset), as Maarten Brock reported for
ft260_gpio_output_cfg() in patch 8.

Patch 6:
Takes the pr_info() change from patch 1. The transport error keeps
hid_err(), with the text "failed with %d". The subject names the
transfer trace too.

Patch 8:
ft260_gpio_output_cfg() uses BIT(offset) (reported by Maarten Brock).
TIOCMSET reads the FT260_GPIO report, because patch 3 has no
dev->gpio cache (issue reported by Sashiko on patch 3).

Patch 9:
gpio2_func, gpioa_func, gpiog_func and uart_dcd_ri are not in its
attribute groups, because patch 3 no longer adds them. The other
changes are in the context lines.

Patch 11:
Fix for the issue reported by Sashiko:
- The reset work waits for the running probes of the chip before it
  unbinds the interfaces, and a probe that starts while a reset is
  pending fails with -ENODEV.

Patch 15:
Takes chip->gpio_lock around the FT260_GPIO read and write (issue
reported by Sashiko on patch 3).

Patch 16:
The spin_lock_irqsave() pairs and the tty_port_tty_get() and
tty_kref_put() pairs use guards too (suggested by Jiri Slaby).

Patches 4 and 13 change only in the context lines that patches 2 and
3 changed. Patches 5, 7, 10, 12 and 14 are unchanged from v4.

Testing:

The kernel is built from hid/for-next 720806515cb6 with KASAN,
PROVE_LOCKING and DEBUG_ATOMIC_SLEEP. The driver is built as a module
from the last patch.

The pytest suite [2] passed: 189 tests passed and 55 were skipped,
with no KASAN or lockdep report. 26 of the skipped tests need fault
injection; they passed with a test-only build of the driver that adds
it.

For the TN_189 workaround, a HW setup that resets the FT260 chip by
its RESETN pin ran 14,601 cycles. 180 of them hit the endpoint STALL.
178 recovered with one USB reset, and 2 with two (details in patch
11). The run used the driver before the four sysfs files were
dropped; the drop does not touch the TN_189 code.

Every patch builds with W=1 without warnings. checkpatch --strict
reports no errors. It warns once, in patch 15, for a quoted kernel log
line.

[1] https://github.com/MichaelZaidman/hid-ft260
[2] https://github.com/MichaelZaidman/hid-ft260/tree/main/tests
[3] https://lore.kernel.org/all/CAD++jLm3C1VZU5OSQ8OV03B-L=f=MjMnH5Sr9DF00cZ-jXKuGQ@mail.gmail.com/

Christina Quast (1):
  HID: ft260: add serial driver

Michael Zaidman (15):
  HID: ft260: uart: fix serial driver
  HID: ft260: add GPIO support
  HID: ft260: i2c: reduce driver module loading time
  HID: ft260: fix sysfs store failure notice for big numbers
  HID: ft260: i2c: reduce bus errors and transfer traces print severity
  HID: ft260: uart: enable flow control
  HID: ft260: uart: add modem pins control via ioctl
  HID: ft260: group sysfs attrs per HID interface
  HID: ft260: i2c: fix large write transaction failure
  HID: ft260: workaround for TN_189 errata endpoint STALL after
    enumeration
  HID: ft260: i2c: abort in-flight transfers with STOP before reset
  HID: ft260: i2c: reject an I2C clock outside the supported range
  HID: ft260: i2c: fix i2c_reset sysfs store return value
  HID: ft260: i2c: recover a bus held by a slave
  HID: ft260: use lock guards

 drivers/hid/Kconfig     |   10 +-
 drivers/hid/hid-ft260.c | 2621 ++++++++++++++++++++++++++++++++++-----
 2 files changed, 2332 insertions(+), 299 deletions(-)


base-commit: 720806515cb6921ab05caaa6f470f7054b56385e
-- 
2.43.0

