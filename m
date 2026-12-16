Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383546;
	b=1E1ZB3B+/KRpa9zKC79Dozvf7eTyDHKh0l3I7RTuJm2QPlqxwDgv/wjUdsY98RC99BYv
	 3SA0rRiX+3y2jmHkcQ6H0l4cpMbzpc+v8aMhfpVSoHWSJ81FfzD9fpyZqs2MgwxLBXmqe
	 MhHMcdAqejWCeBMLHLAdZ0ysLBZok6lHibDmTI6nfMHJXwt3foxK5n9mZRNSWBtkd/9S0
	 WdwmFK2qTpMSuR7FuA8tvevsilkNNF515X2XxLuUATXmd2CSb4OcF1r+Ni7YIvVMwq/ib
	 Nc9cCB5XiXyjcwVdYszy5DF1XFH9t+0wwMADMxQqnCrpTSu7tpzPQxWnW9wT7b+LRfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=vfEw06Ta5d7aAPDu3wfR2oH7I0rBt1TK+LGJnnFn0ew=;
	b=OTob9lVAwrB3n/9Q/9PKscZx2W5zGxXGK3/w5GjHEN0K7vf/42PGltGU9q3wlXAS8TDm
	 t35uJsxYUK4hy2H8gf9RSELeQdK8hJ5KpCCkgHs6zqKgkcdrlX8Y6MdK2oC5Gt9AqoQQ3
	 d9d//gpafM+PRkhnCUq1rwbU5yFLz3fDU0n7XcuvgG8Eqfaje/wAK51YjKhFnULXxcVIv
	 Q6HKcMmGtfKmNhKgkpN3fCfQScJ2Xi0ZygQQUOykZmj0ClF43P6EtxnZVvvqannzb+PjM
	 aNHJG/rs+iFbcBQidU5xudOUzndXY06XZDKPi3QuaReAdakmClGnLbqqJEhj7isKDhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KF2QlS1T;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1763E606A326
	for <linux-i2c@vger.kernel.org>; Wed, 16 Dec 2026 01:12:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1763E606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KF2QlS1T
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-716c0217635so1260132eaf.0
        for <linux-i2c@vger.kernel.org>; Tue, 15 Dec 2026 17:12:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383545; x=1797988345; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vfEw06Ta5d7aAPDu3wfR2oH7I0rBt1TK+LGJnnFn0ew=;
        b=KF2QlS1Tk5IVLQmsRmRbvlgJXx0qUqilpVU/hU6wyfE22YuQYGJW/ukywS5/tO6LGF
         Jd+56+pthYC5yBgiIbrjjDLK8+WStV8HIWKFRQKJdxXu8sTn7A+4CyJ9ckw6UWAYxwgy
         rCWlXX0To75StOXDnN0uMFQt3v4Vs8egrPAgrMh3MPsWAm7vcXcGpWShDnudNW76BLhX
         BTVJCl9MMDw5U2P7EJMB0SmSwnqBLUIO7XOhQl0hweAp6UnNhjjCT9xNgODR1xPCdlHQ
         LTYCoTPLXqIrsAiMldg35++91Q3NXhE4THeWUZ44dKHl9/BByVfbnVpK+91rydGED/di
         +N9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383545; x=1797988345;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vfEw06Ta5d7aAPDu3wfR2oH7I0rBt1TK+LGJnnFn0ew=;
        b=SU38T+UE6hWCiYQqhY02Dgq1UEn6jsKhVmGPSG2GvyCCreWTrq5F1Zb3iTmPCT50Dk
         P2oZ2EsOM0h/uJDvnOAsKCKZEjqR9vVAA7dHnva8NO5sHJQTmARANOCTa57SWy+cXh+E
         M7jTNZlxP6GPnByNP0/ou8W0tZpKn5kbi0uBiVYUrr9Nwsv0THFBPUmh0fPPbyooC4zg
         AbdeOnJuhCQkM5IdsH37Vf/8bJoAetA16Lk6qZ/lBUsjAp6JoY2RJPa130UA76rlWiDM
         8HjqqwAEOn4CO56SyxEbR5PMlfB95Z7ql2R0x5U+Xns9JUVnHF9B9aGNYJiiQ1R2IxKU
         gqLQ==
X-Forwarded-Encrypted: i=1; AL+hErG4Aa1s/tH4TbBKsxwIwSLZ1IV2scs02QfRYSGngw6oXlxq6Ix3V0ncn/tT2W11vBCUAtP/y4xFJW4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqvuL+rLZoToVIQzenhTBgMhx1f2BnD3cIJ60/B2/GvSZOvplm
	i8u6cTBL8egNg7XmKIV9nCt0ZeyfXPAIUHKbW7Ddg45U9jmDtJrCkhg5
X-Gm-Gg: AZFdTZed66/p5RODHinHHTTsvSyZP++sflGIRHKC1ncBOgCkv2D/p/GnWgO4KsEJcKa
	eekJWO7nOX8LbCqp6javYE1+8xBznXaOFtLtsgj39EwX6mD4xFQCNBKJKMq2UHncUE5lspBGtGd
	yS9SuNKbvglSbgTNXNQ+tLr5fk0f4zWFMLEDsAFGOiBf5NwaQo8ie+9ZFoPMXO3Iw4WWxBIta4k
	zcFDMUri+XjCgIkdXMUmD0clPK4wuWgR4rH3OEczNIkAFPu5bHVUXfWzpfPLA1jd8A/rHeEfobH
	K1bg5BheDQEB50ONWCV9/Ot24NB8Q7IgIRosb9MLjuOyOdN+bCnUquy2h7pQCj2v7xp4SoEuZ2h
	aTJxPWtK4+Jlni1hOcoazmBYxNjvYAjKsqSWtpyymlGlEeenfVKjdxZxUzoN2/SI5A5oCy6A4oI
	f88A9BLD8skGuDj8UEcYZqbso/rxgiLESSjoxUuYeLUpJgPtfvrNbIMyciMEo10+ibUlEfAqtLb
	oOuWcl+O0y9wzY72kgI6Tl1Up6M7FZe5MLtQmPiBnPBZ/poy8srY3Glc6MCxt2JN0IgcacFjMoZ
	LyHaQwT+OgOiZ0Mx4BhuGbNpw+ir608M/jThmY410QFcneyKl5U3dsJN+ZNvKHrOcejRg+nX2BD
	ekoHWEPc1pnoWf7ByBZhNqGeBSrEtK9r0F1QiVzbEqHuj5bofvcEXtRzbiD8y24GFz+yMNRA2om
	5sJtCQntbVPp33ZaKdu22/7OfEvGAqT9+HMTARX1b5xGa6vSuKVo935uffxMGJmT5TQKtEwTFil
	Io=
X-Received: by 2002:a05:6820:812:b0:71d:a6cf:9dc9 with SMTP id 006d021491bc7-71fe3d5015emr444671eaf.4.1797383544950;
        Tue, 15 Dec 2026 17:12:24 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm3074160fac.2.2026.12.15.17.12.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:12:23 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v4 00/20] clk: send abort notifications when a parent
 change is vetoed
Date: Tue, 15 Dec 2026 18:12:11 -0700
Message-Id: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43OwW7DIAwG4FepOM8dNllGdtp7TDsAcRq2hlTAo
 k5V3r3QHlrtUE3i8mP7038SiaPnJN42JxF58cnPoYTmaSPcaMKOwfclC5LUoiSE9GMnn8Htv+F
 gIocMxs4xw4JgO1JknFZ9j6IAh8iDP17wj89rLtdf7HIV64Y1icFGE9xYvwr6XOHAx1zHo095j
 r+XcgtW5l89ykOgTrWoURMN7n03Gb/funkStcdCN4pQPqQIJLwMxFq22HQN/qXUPaUeUqpQrnT
 XHb4aJ/t7al3XM2Ymz2OLAQAA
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
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, linux-serial@vger.kernel.org, 
 Sebastian Reichel <sre@kernel.org>, Pavel Machek <pavel@ucw.cz>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Chen-Yu Tsai <wenst@chromium.org>, linux-mediatek@lists.infradead.org, 
 Andi Shyti <andi.shyti@kernel.org>, Wolfram Sang <wsa@kernel.org>, 
 Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>, 
 linux-i2c@vger.kernel.org, Heiko Stuebner <heiko@sntech.de>, 
 Doug Anderson <dianders@chromium.org>, Max Schwarz <max.schwarz@online.de>, 
 linux-rockchip@lists.infradead.org, Paul Cercueil <paul@crapouillou.net>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 linux-mips@vger.kernel.org, dri-devel@lists.freedesktop.org, 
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
Ingenic DRM unlocks its pixel clock mutex only for the change that
acquired it.

The same bookkeeping lets clk_set_rate() unwind preparations when a
clock keeps its old rate or runtime resume skips part of the tree.
Keep notifier chains on each clock so that dispatch visits only the
handles monitoring that clock.

Given the dependencies on the new clock notifier helpers, I suggest
taking the series through the clk tree with acks from the respective
subsystem maintainers.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v4:
- Serialize Cadence I2C divider updates with clock gating and resume.
  Reject nested changes while a prepared increase is outstanding, even
  if the controller has suspended. Use the resulting rate on POST.
- Pair the Ingenic DRM pixel clock mutex with the change that took it.
- Allocate the first change record alongside the notifier chain under
  the prepare lock.
- Rebase on clk-next.
- Link to v3: https://patch.msgid.link/20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com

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
James Hilliard (20):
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
      drm/ingenic: Unlock the pixel clock mutex only after preparation
      notifier: Add an SRCU call for events that cannot be vetoed
      clk: Deliver completion notifications even after a callback error
      clk: send abort notifications when a parent change is vetoed
      clk: Finish pending notifications when a rate change skips POST
      clk: Keep notifier chains on the clock they monitor
      clk: tests: Check notifier rollback on parent and rate changes

 drivers/clk/clk.c                         | 308 ++++++++++++-----
 drivers/clk/clk_test.c                    | 539 ++++++++++++++++++++++++++----
 drivers/clk/mediatek/clk-mux.c            |  23 +-
 drivers/clk/mediatek/clk-mux.h            |   2 +
 drivers/clk/tegra/clk-device.c            |  28 +-
 drivers/clocksource/arm_global_timer.c    |  12 +-
 drivers/clocksource/timer-cadence-ttc.c   |  36 +-
 drivers/gpu/drm/ingenic/ingenic-drm-drv.c |  12 +-
 drivers/hsi/controllers/omap_ssi.h        |   3 +
 drivers/hsi/controllers/omap_ssi_core.c   |  32 +-
 drivers/i2c/busses/i2c-cadence.c          | 101 ++++--
 drivers/i2c/busses/i2c-rk3x.c             |  17 +-
 drivers/memory/tegra/tegra20-emc.c        |  21 +-
 drivers/memory/tegra/tegra30-emc.c        |  20 +-
 drivers/soc/tegra/pmc.c                   |  14 +-
 drivers/tty/serial/xilinx_uartps.c        |  16 +
 include/linux/clk.h                       |  81 ++++-
 include/linux/notifier.h                  |   2 +
 kernel/notifier.c                         |  38 ++-
 19 files changed, 1035 insertions(+), 270 deletions(-)
---
base-commit: b8fd42bc9aa0277d658e13ec485df7eabf04772e
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/clk/linux.git clk-next
change-id: 20261021-submit-clk-parent-abort-v1-b9232ac83dd1

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

