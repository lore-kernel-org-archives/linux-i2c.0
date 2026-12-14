Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214648;
	b=Xakmy4YG4DpiS1G3pqqYfuHyqiA9QTTqLIWF4xQAiMRa2mc9Byu8luYlGmYdGfVuuy8G
	 UAGJKz53LWCFZxv2lGNe49P71hn6CZFbTA5QYmh2BwQHcab5GrY0ubF/KIZzFaw33D7Kx
	 T8ZZQJ40hJ3FxVCGpZoWDQ/dfrTWRmVxPjUagB1tVUpHkYzuKhCTs5l4lbnnWZFNwbCtF
	 kttHJ6cDOF1HYmR0fEUwkwPT5b8e74cJTvU1ZcAySyHHZPTAw5NyBjSjs4XiZ62jhrwLN
	 2cCXKC2aqkXB6M83AXp9t11RsPeKNZbaGE4TT+RwhNSCao1bv0b0Wxh+/Z/qHji8XLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=8Br6dCvTE+g+dVBtZR3wMNDZ5ItidQxO/dsooquIkBE=;
	b=4qstAFNqirXaqC9ilLYD02/XLP2Tc7cGyHSw8tCETmKw1L4UvYGYgT6HLnWnLg7Y/iJJ
	 +F42qzo4LmC0afawi94onpfpjfzV86DSc3dzT18TzLsd8nr55M90fwz8VCucg/jLFRa23
	 qBkHrWDLaAl/hPvyRvh83ylulhcUrFAIU+bNA0PYixvngYvCj1eFOr++iyJsNJtGw6KT4
	 UQ1Eh8dZTRomrQcrZORDxJ4/ERzTjd/zY+bjV6B4lJC+WMM8QOvf+re54JcxzKtPivZ5y
	 rtjm+fjfdhpI9IIXfJLtrxZoaBIqGtOrorcsd1YpS63kWq1msHoL7HZRkhVHb27uNoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fX7rw03J;
	arc=none smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D823606A33F
	for <linux-i2c@vger.kernel.org>; Mon, 14 Dec 2026 02:17:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D823606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fX7rw03J
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-4a77761ff8aso1864134fac.2
        for <linux-i2c@vger.kernel.org>; Sun, 13 Dec 2026 18:17:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214646; x=1797819446; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8Br6dCvTE+g+dVBtZR3wMNDZ5ItidQxO/dsooquIkBE=;
        b=fX7rw03JdSm3XKR0OhF31H/LvFv6OiOlFzQ8PFXF9001ERoBo08vVxYtged4GgMjCQ
         EiOOrnL5uIAV7l9LEOezp/3o2Lr0GN6NAVpcXCdm6yLs1g2+wMxFoke+5xw1F9x8Y98T
         Buea4+/sga5KQGBkA4Rq4u7Y9C165Pr4plvzKHBtVeWcxnqQE6wzguVWX8bsyPb0i46C
         AC8h64obMiw9fhYyy5nVRS60uGhwXo1OdRhhghLGnCKQBVn6kH6PaLv1wv04JTvPzUhl
         Iy3yatRZp1rRoiQzos/aLQ5/b9ks9TJOMJQACo8t3p/z9h/jtqlPaJIU02LP5M881Syc
         xdnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214646; x=1797819446;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8Br6dCvTE+g+dVBtZR3wMNDZ5ItidQxO/dsooquIkBE=;
        b=P4LFU5InPjjOFRJxw9yJ6GvT/PCJMARAfdZ5xp9lyeVD6Ig8P2/7J4z8NWCQd5Bpal
         U86nQ/LX3RcinWrR3VMi82svrVDWdZU5b1ZelxXhNPP9d2IsqScsMHLvorx2cHyz2Mz/
         WfBuQ0UxI5981++gJ6Av01YhASQSK9fMaRo+w3seSUacSJGrssavLBDfdq2A0ZV70Nff
         Q6MyWjovZ8rrXIzBeyo9oOccaI4hLTaziZCEr6B3OFeoumUVBZemmbsMx2SJrq7c6bkT
         ZOpjVvY8rWKZRMmRwEA16d34RPGE2J+qBex5IFr+qLm9sbvC6fNMBSUVdpXHb2952CyZ
         0Dvw==
X-Forwarded-Encrypted: i=1; AL+hErFpR2/WpCRoe9U+7q0WIM/zjsXJkiOe1RftdctvDxTM5H4/7yHdB0mXfQpFl6XBSBCeHSmTgJbN1h0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/dXwoC/RClZLG6FXkdIlCgvObinyN8V89LSjbA2qBiFvhjBNzv
	2MmUm9drGl0oXbn2cUY8i7+6NSz1pbY4dMH1S7n/G+VEJxvluTqiOUCf
X-Gm-Gg: AZFdTZfb5dE3vbPO3rlxweDp/ASyBkSNIhITCZ2UQVwV8fP8r7uVmTzSgcH5bfQiS2N
	Cj4m+6fnOjaCfnZ7iMOW2M4Qt//99LVz54eIJzoEn9BHXjQVuUZgRXtssLoFokqBehm51Ek+88K
	6JCL47m2le9V2U/uxAb626WkK6VWJVuh9ZGoDOWJqd56grN4hYbXK8PpKVXK9AqVfpgorYA7F6C
	2fTwK5/peTPpDsEHFy8YfwkrfINRO45GO7j+pbgkHdYpC9Dr90kKgg8c6X6S40YNM65OUGCiblM
	HxVEyURJN8BJcBE+0ALfvfa9GVHZR8J2RAJUZV6TEjV8sqHS0aNQxJx/oTsVexnyKJLCEZdxDph
	jKe+x9wRWclrlR1k6THLJ6uD0GozK9HhiPach2J5+MtyRw3V8jZXMzTQrKfPryhQfl5OPhs776A
	aoLBwqiOFeLLx3hjmlFIXj4lHz6EzsZFKIdqjnRnpNB5QxOTVfTmftfMQOlBzVQFDfPrg/UF9ub
	jvmkjRiSObdYFjXLsF1Y9cX47eWIo9DgDomhWSDePcScBd4KCYeOCNgPvXW8Lc7rz31nW4SBhi+
	463X/i3BsDqlnMaDRQlKbqBfOLimxukYhpfMRa54CT0yy6Y6OF8TIYnUUfocHqxGV3Li2ScC//H
	dJaSL9Iq/3WQpi/q9nMHPhHPe2+1DrJmwwpzRrFp8PhRq+Yq3ZoQXoRZpIXO4+N6/4TPYGOHhB0
	pJpl7dFlxeG7u+BCdN6nYlmAdnV1WZW0FJKVWo54vODKPNPhasOHKdMKewT3b9mstGK1+FlW/UP
	3Y=
X-Received: by 2002:a05:6870:c0e:b0:4ad:6c6d:ce63 with SMTP id 586e51a60fabf-4fef2f62153mr5050780fac.31.1797214646423;
        Sun, 13 Dec 2026 18:17:26 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca8c2sm3954068fac.9.2026.12.13.18.17.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:17:26 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v3 00/19] clk: send abort notifications when a parent
 change is vetoed
Date: Sun, 13 Dec 2026 19:16:59 -0700
Message-Id: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43OwQ7CIAwG4FcxnK3STpfNk+9hPADrHOqYAVw0Z
 u8u6EFPxoTLT9sv/0ME9paD2MwewvNogx1cCsV8Jkyn3IHBNikLklSiJIRw1b2NYM4nuCjPLoL
 Sg48wIuiaClKmKpoGRQIunlt7e+G7/Tun6yObmMW8oVVg0F450+WvhC4z7PgW87izIQ7+/io3Y
 mb+6pEeAtVFiRVWRK3ZHnplzwsz9CL3GOlDEcqfFIGEdUtcyRJX9Qq/qWmanlwo1UVAAQAA
X-Change-ID: 20261021-submit-clk-parent-abort-v1-b9232ac83dd1
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Prashant Gaikwad <pgaikwad@nvidia.com>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Ulf Hansson <ulfh@kernel.org>, 
 Dmitry Osipenko <digetx@gmail.com>, linux-tegra@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>, Russell King <linux@armlinux.org.uk>, 
 Thomas Gleixner <tglx@kernel.org>, 
 Patrice Chotard <patrice.chotard@foss.st.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Andrea Merello <andrea.merello@gmail.com>, 
 linux-arm-kernel@lists.infradead.org, Michal Simek <michal.simek@amd.com>, 
 Soren Brinkmann <soren.brinkmann@xilinx.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, linux-serial@vger.kernel.org, 
 Sebastian Reichel <sre@kernel.org>, Pavel Machek <pavel@ucw.cz>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Chen-Yu Tsai <wenst@chromium.org>, Miles Chen <miles.chen@mediatek.com>, 
 linux-mediatek@lists.infradead.org, Andi Shyti <andi.shyti@kernel.org>, 
 Wolfram Sang <wsa@kernel.org>, 
 Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>, 
 linux-i2c@vger.kernel.org, Peter De Schrijver <pdeschrijver@nvidia.com>, 
 Heiko Stuebner <heiko@sntech.de>, Doug Anderson <dianders@chromium.org>, 
 Max Schwarz <max.schwarz@online.de>, linux-rockchip@lists.infradead.org, 
 Arnd Bergmann <arnd@arndb.de>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.17-dev

When a driver vetoes clk_set_parent(), the mux keeps its old parent,
but drivers that prepared for the switch never get an abort. A timer
can keep a divider chosen for a rate increase that did not happen.
On a veto, clk_set_parent() now notifies those drivers and returns
-EBUSY without asking the provider to switch parents.

The clock core still stops PRE at the first veto. It sends ABORT only
to the clocks PRE reached, using the same old and proposed rates. On
the vetoing clock, ABORT restarts at the head of the notifier chain,
so a callback can receive ABORT without having received PRE. Only
PRE can be vetoed. A new SRCU helper lets POST and ABORT reach the
rest of the chain even if one callback returns an error.

A notifier can also trigger a nested change with the same rates. A new
helper lets drivers match a completion to the PRE that changed their
hardware. Cadence and Rockchip I2C can then avoid rewriting registers
if they never changed the dividers. OMAP SSI resumes only the ports it
quiesced and keeps the TX divisors for the unchanged rate. Tegra20
EMC restores timings only if it programmed its shadow registers.

The same bookkeeping lets clk_set_rate() unwind preparations when a
clock keeps its old rate or runtime resume skips part of the tree.
Keep notifier chains on each clock so that dispatch visits only the
handles monitoring that clock.

Given the dependencies on the new clock notifier helpers, I suggest
taking the series through the clk tree with acks from the respective
subsystem maintainers.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v3:
- Keep clk_set_parent()'s existing stop at the first veto. Record the
  clocks reached by PRE and replay their saved rate pairs on ABORT,
  including across nested parent changes.
- Match driver cleanup to the change that prepared the hardware. Let
  peer callbacks unwind if a Tegra power-domain update fails.
- Keep the Tegra30 EMC usable when either timing check rejects a rate.
  Restore Cadence and Rockchip I2C dividers only after a prepared
  clock increase.
- Pair Tegra20 EMC timing updates with successful preparations.
- Let POST and ABORT reach all subscribers despite callback errors.
- Abort outstanding preparations if clk_set_rate() skips POST. Keep
  notifier chains on the clock they monitor.
- Clarify how a veto affects later notifiers on the same clock and which
  rates are reported on success.
- Use KUnit-managed lifetimes throughout the mux notifier fixture and
  cover child POST suppression, a temporary divider, nested changes,
  multiple handles, completion errors and a retry after an unchanged
  rate.
- Rebase on clk-next.
- Link to v2: https://patch.msgid.link/20261210-submit-clk-parent-abort-v1-v2-0-5f2e80614941@gmail.com

Changes in v2:
- Notify the whole subtree with PRE_RATE_CHANGE before checking for a
  veto, then send ABORT_RATE_CHANGE to the same subtree with the same
  rates, as clk_set_rate() does. v1 sent ABORT_RATE_CHANGE through
  __clk_recalc_rates(), which also reached notifiers that never saw
  PRE_RATE_CHANGE, reported the current rate as both the old and new
  rate, and overwrote req_rate (Brian)
- Move the tests to their own patch, use clk_hw_get_clk_kunit() and
  check the rates in the notifications (Brian)
- Add a test for a notifier on a child of the mux
- Drop Konrad's Acked-by since the fix has changed
- Rebase on clk-next
- Link to v1: https://patch.msgid.link/20261021-submit-clk-parent-abort-v1-v1-1-2936181822fc@gmail.com

---
James Hilliard (19):
      clk: tegra: do not stop clock change completion notifications
      memory: tegra: Leave the Tegra30 EMC state unchanged on clock abort
      clk: let notifiers match completion to their preparation
      soc/tegra: pmc: unlock only for a prepared PCLK change
      clocksource/drivers/arm_global_timer: Restore only a prepared prescaler
      clocksource/drivers/cadence-ttc: Pair prescaler writes with their clock change
      serial: xilinx_uartps: Do not reset FIFOs after an unprepared clock change
      clk: tegra: Restore the power domain only after a prepared increase
      HSI: omap-ssi: Resume only ports quiesced for a clock change
      clk: mediatek: Restore the bypassed mux parent only for its clock change
      i2c: cadence: Restore dividers only for a prepared clock increase
      memory: tegra: Restore Tegra20 EMC timings only after preparation
      i2c: rk3x: Restore dividers only for a prepared clock increase
      notifier: Add an SRCU call for events that cannot be vetoed
      clk: Deliver completion notifications even after a callback error
      clk: send abort notifications when a parent change is vetoed
      clk: Finish pending notifications when a rate change skips POST
      clk: Keep notifier chains on the clock they monitor
      clk: tests: Check notifier rollback on parent and rate changes

 drivers/clk/clk.c                       | 322 ++++++++++++++-----
 drivers/clk/clk_test.c                  | 539 ++++++++++++++++++++++++++++----
 drivers/clk/mediatek/clk-mux.c          |  23 +-
 drivers/clk/mediatek/clk-mux.h          |   2 +
 drivers/clk/tegra/clk-device.c          |  28 +-
 drivers/clocksource/arm_global_timer.c  |  12 +-
 drivers/clocksource/timer-cadence-ttc.c |  36 +--
 drivers/hsi/controllers/omap_ssi.h      |   3 +
 drivers/hsi/controllers/omap_ssi_core.c |  32 +-
 drivers/i2c/busses/i2c-cadence.c        |  38 ++-
 drivers/i2c/busses/i2c-rk3x.c           |  17 +-
 drivers/memory/tegra/tegra20-emc.c      |  21 +-
 drivers/memory/tegra/tegra30-emc.c      |  20 +-
 drivers/soc/tegra/pmc.c                 |  14 +-
 drivers/tty/serial/xilinx_uartps.c      |  16 +
 include/linux/clk.h                     |  81 ++++-
 include/linux/notifier.h                |   2 +
 kernel/notifier.c                       |  38 ++-
 18 files changed, 999 insertions(+), 245 deletions(-)
---
base-commit: c36cf83b2e77757f40d2d15a37f93629c0c61971
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/clk/linux.git clk-next
change-id: 20261021-submit-clk-parent-abort-v1-b9232ac83dd1

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

