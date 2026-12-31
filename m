Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678469;
	b=3hU4jy+z2prc69wqFX4J6T3NsITVvQNlIbGKc7FDGgBsArxBQ+zpOLQrPt4i4DmUBs3r
	 OytZE/yTVqLYa0IdxxaZ3wjHtCxc1jWg9nWULypY2DTZYIuHnsq04qoucO2Kuzac2uWKF
	 Q/L1zBco7xhvB0TN9z35cJuaJ+GbmyjQwsTm5hDd4uEnxAIK9VSvAt7yJQeiXK1XTjYFi
	 fpcLd76GL5XDl4Eh3yWxb8I9NCFKa7oPlQN5L9DzCk2YEWrj/dscvRj5rFHfBYP0GAiyw
	 rY2QlB1DaSu/pHUXyVVOxiYVEQyH/8cgatYGSKTOYLNibPRxIuqfbddtIW0+yuX5hZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=h0KPpTrh9J9Q3sgCHG5MfZnjafWgOs6s9L63N3eiZVY=;
	b=mK14oCXLC/bvlu6w4qwAdNcvDJfSYCem8JpdWN/9gJ1Rzh/MnTSoHf91DToHbZ4S5cw4
	 tWs/SglQD5f/iskM591qDO5jDrjJ3b2+v8ROWpEbKb2eFHJdZzud21DSbRlJq64TDzKJK
	 x9lJqFeQHDMNwJ/fCFlCb9YiNsyO1YwuTWucyaUY/3BCX35cToKaGYadQJWcJtA8Z0Vy3
	 6PCgPe/v/2tpCmCI9dD+buDsST3Osp5zwmA0qwvsrSYJOVgdrXYruQHXkOsDgYs+Zk824
	 PRZjKNH00PZA2YMSwhVurzj4WHUxxZPqh3OiUjcX6GQcRPIqW8uRQirs/siXwpV1fMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aOwAdk8Q;
	arc=none smtp.remote-ip=209.85.167.180
Received: from mail-oi1-f180.google.com (mail-oi1-f180.google.com [209.85.167.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1980860A2609
	for <linux-i2c@vger.kernel.org>; Thu, 31 Dec 2026 00:54:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1980860A2609
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aOwAdk8Q
Received: by mail-oi1-f180.google.com with SMTP id 5614622812f47-4ab8cb2a6e4so4611612b6e.0
        for <linux-i2c@vger.kernel.org>; Wed, 30 Dec 2026 16:54:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678468; x=1799283268; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h0KPpTrh9J9Q3sgCHG5MfZnjafWgOs6s9L63N3eiZVY=;
        b=aOwAdk8Qvq5K7pL4nOXHVtyPWILwya4rFVhKcnBNdPeFdRRRtYVhLeRmM0NdxfKO/F
         Zd/AiWvfA/y/fuh2IK0uzZ7qBWVJY24t+j9XAxofhghoARC2/Vv+FwwthPj6jYqEgokI
         eZrV9wfwe+OKmb2K9mgNMW7UB37436TNZPh5vImI1bqqKsH/DJ8yj2On7tQjjaZ6RCot
         eKONAPw8oe75jf0hiXQ8xMcWFvbgFT4WZmqT1N1QEPTfADFHjlAi7pr73uHkj5d3qD6U
         D9YoHMhyJgC8vi+bKaEnSZbJhWo51duv28Qd/d3uQAQhBxsSq9EJFlHwYEW/Dh05Kmtw
         CqFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678468; x=1799283268;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h0KPpTrh9J9Q3sgCHG5MfZnjafWgOs6s9L63N3eiZVY=;
        b=I8s+i31Pzafk7oFePdszr24+M7MDlVywQVMYw5qH52fPrQOWVpPM9UIHavzJym+A7a
         sIEQxx4KagNwFFWaUM6GzekiGOxGhDuzuOPKlPZZZcGoqBie95sJEJWXHGn2BIoT3ALh
         uW5vaOIWrWYwluoi4Dg3Kp/aCFYIvu8wNu7QbM5M7VbYHfwM9logoW6KIvPhFZ1PjTK8
         GJ+wrVqwPxc5kC4uo9jg8pT5gKoYE1pjstR5e6A91nl2xL4ogoHybXPzIXTf+fa7rYGD
         zdcopRSEPh7xKfNdAwnHascmbVIhlO8TBc/p2NIRBJ6NE2X7w+QUg0eYNXm191o/7YLI
         OM8A==
X-Forwarded-Encrypted: i=1; AL+hErGpw2aAhsNCfuBID9Dn12Atbl8soil3MOgh5/f94NQ5z3nR836FG+cSdBJ2xFX60NIIKy/AlZuJp+s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuwQg5puRdCQCh1/5V3wawQtFfRYPA462y4w7hmN9SHar2YT4X
	GuKQL7eS+Nt5UIFF1+An/1l02kjByL1lNxJ8d9oebLPn+komyIBshGXy
X-Gm-Gg: AZFdTZcDMZdD9GJI7CR0N/W7u9AXayha8xkYo8ToiepM8tfJU7oLlMhUP5kq974P2h4
	eXxoV8WYhkIdS5oE0V4EOlhqzaTKF2cxpFQKwDEVwF+lcX4A1nDS9vgfsZhqbk0OEskbxuumL8o
	7t2i1V2JDSvKyUbmCEJ9M0vMIXAqXJG2vSPRfHc5EVnLdGWE5XynOmCPs4ilqWwJpPd3ZxpvFsT
	SaQWMy/2HCf9F+X1OJMESbcGzXh4DNWXDCHidbk0DVk5XJU0Fo2W0t2/d0BMt7zmgD0IbqV02uL
	wSYKJYxi9xv6ssI7odsD7qNzsJzMP5Kr57Pub6WZa1JUgtpeyrNH8+EAMDPddMblL6AGH5ZEtiA
	ZZ4tNb1aSPbVozfINjvqC9aDjUq2iK6x59bRFUgPFtsWprH5mAJjU1lsQVlpZMgBf69p8Ec/QYm
	m/qczw/ri81xQPlAsq60pXsW3qgw1LXW20GOPNHtOmlt4tb/ojO0SeSmlZLV2XgUtq+gG7mJHUU
	2S2IMfxGkGtuFqGxH95/D99FQKptpky/2sVYR050xVw+qtfJhqF0wS+wZvGHzpBaEukuYg262nE
	Py5R+QIZk9qidiDaqioe4xr7FI31KTZgy7WKmTBoSTIoAE+fXMrvYP5blArVsVxGM647dtoRh3b
	9fpfTli/FfH5eqkf9fsqsWh6gV0kfhlI68FWuYyQv6roaAf1JSa8iGybV/k2Iro3Srq045V07+6
	AK91mahSvK1CJ0vUu18pQ5YVfy8pvtwK6F475vEJsTGbXtxr0Z2WdE/uwzyvJTk6o4DDdMD8ckD
	OA=
X-Received: by 2002:a05:6808:124e:b0:599:7b9b:644b with SMTP id 5614622812f47-5997b9b662dmr112430b6e.62.1798678468082;
        Wed, 30 Dec 2026 16:54:28 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:27 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:49 -0700
Subject: [PATCH v7 22/25] i2c: cadence: Keep master transfers out of
 pending clock changes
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
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-22-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Michal Simek <michal.simek@amd.com>, Andi Shyti <andi.shyti@kernel.org>, 
 Wolfram Sang <wsa@kernel.org>, 
 Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>, 
 linux-arm-kernel@lists.infradead.org, linux-i2c@vger.kernel.org
X-Mailer: b4 0.17-dev

If a master transfer starts after PRE, it can resume with dividers
selected for a proposed faster input while the input still has its old
rate, or span the eventual input-clock switch. Deferring register writes
until the transfer ends does not keep its input clock stable.

Validate the proposed input rate with cdns_i2c_calc_divs() before
acquiring the controller lock or reserving a clock change, so an
unrepresentable rate never drains transfers or asserts
clk_change_pending. Then reserve clock changes under the controller
lock, capture whether a sleepable message batch is already active, and
establish a 10 ms high-resolution deadline inside that same critical
section. This accommodates two SMBus blocks at 100 kHz plus interrupt
latency rather than immediately rejecting a shared clock change,
including a Zynq CPU frequency change. Share that transition deadline
across all Cadence controllers notified under the same clock transition
(and any nested transition it triggers) so multiple controllers sharing
a parent clock do not compound drain delays. Accept an initially idle
controller immediately without applying a drain deadline. Longer or
stuck batches and active atomic transfers still veto the change. PRE
holds the clock framework's prepare lock, so use a zero-slack absolute
timer rather than inheriting the initiating task's timer slack or
extending the deadline when arming is delayed. Rearm the same deadline
after spurious wakeups and check elapsed monotonic time after waking.
A completion observed at or beyond the deadline must veto even if it
won the race against the timer. Scheduling can delay the notifier's
return; the deadline is an acceptance threshold, not a hard bound on
scheduler latency.

Draining inside PRE_RATE_CHANGE holds the clock framework's global
prepare lock across the wait, stalling unrelated clock operations for
up to the shared 10 ms transition deadline plus scheduler latency,
including when a longer transfer (such as 256 bytes at 100 kHz) still
vetoes at the deadline. Accept this bounded global prepare-lock
contention so short concurrent I2C batches do not immediately reject
shared Zynq CPU frequency transitions.

Keep controller ownership separate from the message phase. PRE must
not wait for runtime resume or bus recovery, which can themselves need
that prepare lock. Serialize the pending clock-change check with
switching an idle registered slave into master mode under the controller
lock (keeping the master settling delay outside the lock), and restore
slave mode before sleeping if a clock change intervenes during settling
or bus polling. After polling the bus, recheck for a pending change
before the first message touches the live control register, waiting for
clock completion and re-polling when a clock change intervenes.

Give each sleepable transfer attempt its own monotonic clock-admission
deadline, initialized on its first clock wait from
READ_ONCE(adap->timeout) (paired with WRITE_ONCE in I2C_TIMEOUT) and
falling back to CDNS_I2C_TIMEOUT when the configured timeout is zero or
negative. Wait with an absolute zero-slack timer so scheduling delays
before arming or spurious wakeups cannot rebase a relative timeout past
the deadline. Once an attempt has waited for a clock change, poll bus
availability against that same absolute deadline, stepping each sleep to
at most a quarter of the remaining time (floored at 1 ms and capped at
CDNS_I2C_POLL_US) so an early bus release is observed before expiry
without oversleeping the deadline, skip bus recovery if a capped or
expired poll fails, and recheck the deadline after waking, before and
after bus polling and recovery, on slave-busy exits, and under the lock
at both admission points, returning -ETIMEDOUT rather than -EAGAIN once
expired. Leave transfers that never waited for a clock change outside
this admission deadline.

Keep the admission deadline per transfer attempt rather than sharing an
exhaustible budget across adap->bus_lock. A parent-locked mux such as
i2c-mux-pca954x holds the physical bus lock across channel selection,
payload, and idle-disconnect deselection, clearing its cached channel
before issuing the disconnect write whose error the mux core discards.
Sharing a bus-lock budget (or treating I2C_TIMEOUT == 0 as a zero wait)
would let an exhausted payload reject the subsequent disconnect write
and leave the hardware channel connected. Accept the bounded trade-off
that a retryable -EAGAIN failure started before __i2c_transfer()'s retry
cutoff (or a parent-locked mux retry loop) starts a fresh per-attempt
admission deadline if another clock change intervenes, extending
bus-lock occupancy by up to one additional admission timeout past a
direct retry cutoff and separately across each select, payload, and
deselect sub-transfer of a parent-locked mux; expired clock waits return
-ETIMEDOUT and stop retries immediately.

Release the clock reservation and wake waiters after a failed PRE or
after its matching POST or ABORT updates the dividers. This relies on
the clock core completing every preparation even when a parent change
is vetoed or the resulting rate stays unchanged. Atomic transfers still
return -EAGAIN on pending changes without touching the controller.

Sleepable attempts add a controller-lock section before the message
phase, including short transfers with a stable input clock and every
arbitration retry. Accept this per-attempt synchronization cost to make
the transition into active messages atomic with PRE's reservation.
Moving it before runtime resume or recovery would make PRE wait for
operations that may need the prepare lock. Neither the lock nor the
deadline handling runs in the FIFO interrupt path.

Fixes: df8eb5691c48 ("i2c: Add driver for Cadence I2C controller")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Michal Simek <michal.simek@amd.com>
Cc: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa@kernel.org>
Cc: Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-i2c@vger.kernel.org
---
 drivers/i2c/busses/i2c-cadence.c | 512 ++++++++++++++++++++++++++++++---------
 drivers/i2c/i2c-dev.c            |   2 +-
 2 files changed, 403 insertions(+), 111 deletions(-)

diff --git a/drivers/i2c/busses/i2c-cadence.c b/drivers/i2c/busses/i2c-cadence.c
index 6b5f809b2f40..b25a19ad3408 100644
--- a/drivers/i2c/busses/i2c-cadence.c
+++ b/drivers/i2c/busses/i2c-cadence.c
@@ -7,10 +7,12 @@
 
 #include <linux/clk.h>
 #include <linux/delay.h>
+#include <linux/hrtimer.h>
 #include <linux/i2c.h>
 #include <linux/interrupt.h>
 #include <linux/io.h>
 #include <linux/iopoll.h>
+#include <linux/jiffies.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
 #include <linux/of.h>
@@ -18,6 +20,7 @@
 #include <linux/pinctrl/consumer.h>
 #include <linux/reset.h>
 #include <linux/spinlock.h>
+#include <linux/wait.h>
 
 /* Register offsets for the I2C device. */
 #define CDNS_I2C_CR_OFFSET		0x00 /* Control Register, RW */
@@ -113,6 +116,8 @@
 					 CDNS_I2C_IXR_COMP)
 
 #define CDNS_I2C_TIMEOUT		msecs_to_jiffies(1000)
+/* Allow two SMBus blocks at 100 kHz plus interrupt and scheduling latency. */
+#define CDNS_I2C_CLK_DRAIN_TIMEOUT	ms_to_ktime(10)
 /* timeout for pm runtime autosuspend */
 #define CNDS_I2C_PM_TIMEOUT		1000	/* ms */
 
@@ -185,7 +190,10 @@ enum cdns_i2c_slave_state {
  * @clk_lock:		Serializes divider updates with clock gating and restore
  * @clk_users:		Clock enables held by runtime PM and atomic transfers
  * @clk_update_pending:	Cached dividers to install after the master transfer
- * @xfer_active:		Master transfer in progress
+ * @clk_change_pending:	Clock change waiting for POST or ABORT
+ * @clk_wait:		Wait for clock completion or a running master to drain
+ * @xfer_reserved:	Master owns the controller, including PM and recovery
+ * @xfer_active:		Master needs stable input clock and exclusive CR access
  * @reset:		Reset control for the device
  * @quirks:		flag for broken hold bit usage in r1p10
  * @ctrl_reg:		Cached value of the control register.
@@ -220,6 +228,9 @@ struct cdns_i2c {
 	raw_spinlock_t clk_lock;
 	unsigned int clk_users;
 	bool clk_update_pending;
+	bool clk_change_pending;
+	wait_queue_head_t clk_wait;
+	bool xfer_reserved;
 	bool xfer_active;
 	struct reset_control *reset;
 	u32 quirks;
@@ -318,21 +329,100 @@ static int cdns_i2c_runtime_resume(struct device *dev)
 	return 0;
 }
 
-static int cdns_i2c_begin_xfer(struct cdns_i2c *id, bool atomic)
+struct cdns_i2c_wait_state {
+	ktime_t deadline;
+	bool waited;
+};
+
+/* Serialized by the clock framework prepare lock across controllers. */
+static struct clk_notifier_guard cdns_i2c_drain_guard;
+static ktime_t cdns_i2c_drain_deadline;
+
+static bool cdns_i2c_wait_expired(const struct cdns_i2c_wait_state *ws)
 {
-	guard(raw_spinlock_irqsave)(&id->clk_lock);
+	return ws && ws->waited && !ktime_before(ktime_get(), ws->deadline);
+}
 
+static int cdns_i2c_wait_for_clk(struct cdns_i2c *id,
+				 struct cdns_i2c_wait_state *ws)
+{
+	DEFINE_WAIT(wait);
+
+	if (!ws->waited) {
+		int timeout = READ_ONCE(id->adap.timeout);
+		struct timespec64 ts;
+
+		jiffies_to_timespec64(timeout > 0 ? timeout : CDNS_I2C_TIMEOUT,
+				      &ts);
+		ws->deadline = ktime_add_safe(ktime_get(),
+					      timespec64_to_ktime(ts));
+		ws->waited = true;
+	}
+
+	for (;;) {
+		prepare_to_wait(&id->clk_wait, &wait, TASK_UNINTERRUPTIBLE);
+		if (!READ_ONCE(id->clk_change_pending) ||
+		    !ktime_before(ktime_get(), ws->deadline))
+			break;
+		/* Keep one absolute deadline across preemption and wakeups. */
+		schedule_hrtimeout(&ws->deadline, HRTIMER_MODE_ABS);
+	}
+	finish_wait(&id->clk_wait, &wait);
+
+	return ktime_before(ktime_get(), ws->deadline) ? 0 : -ETIMEDOUT;
+}
+
+static int cdns_i2c_begin_xfer(struct cdns_i2c *id,
+			       struct cdns_i2c_wait_state *ws, bool atomic)
+{
+	for (;;) {
+		scoped_guard(raw_spinlock_irqsave, &id->clk_lock) {
+			if (cdns_i2c_wait_expired(ws))
+				return -ETIMEDOUT;
+			if (id->xfer_reserved)
+				return -EAGAIN;
 #if IS_ENABLED(CONFIG_I2C_SLAVE)
-	/* Switching from slave to master requires a sleepable settling delay. */
-	if (atomic && id->dev_mode == CDNS_I2C_MODE_SLAVE)
-		return -EAGAIN;
+			/* Switching to master needs a sleepable settling delay. */
+			if (atomic && id->dev_mode == CDNS_I2C_MODE_SLAVE)
+				return -EAGAIN;
 #endif
+			if (!id->clk_change_pending) {
+				id->xfer_reserved = true;
+				id->atomic = atomic;
+				/* The polled path cannot wait after admission. */
+				WRITE_ONCE(id->xfer_active, atomic);
+				return 0;
+			}
+		}
 
-	if (id->xfer_active)
-		return -EAGAIN;
+		if (atomic)
+			return -EAGAIN;
+		if (cdns_i2c_wait_for_clk(id, ws))
+			return -ETIMEDOUT;
+	}
+}
 
-	id->xfer_active = true;
-	return 0;
+static void cdns_i2c_finish_clk_change(struct cdns_i2c *id)
+{
+	scoped_guard(raw_spinlock_irqsave, &id->clk_lock)
+		WRITE_ONCE(id->clk_change_pending, false);
+	wake_up_all(&id->clk_wait);
+}
+
+static bool cdns_i2c_drain_xfer(struct cdns_i2c *id, ktime_t deadline)
+{
+	DEFINE_WAIT(wait);
+
+	for (;;) {
+		prepare_to_wait(&id->clk_wait, &wait, TASK_UNINTERRUPTIBLE);
+		if (!READ_ONCE(id->xfer_active) ||
+		    !ktime_before(ktime_get(), deadline))
+			break;
+		/* An absolute, zero-slack timer also survives spurious wakeups. */
+		schedule_hrtimeout(&deadline, HRTIMER_MODE_ABS);
+	}
+	finish_wait(&id->clk_wait, &wait);
+	return !READ_ONCE(id->xfer_active) && ktime_before(ktime_get(), deadline);
 }
 
 /* clk_lock protects cached dividers and every idle-time divider write. */
@@ -354,17 +444,24 @@ static void cdns_i2c_update_dividers(struct cdns_i2c *id)
 	id->clk_update_pending = false;
 }
 
-static void cdns_i2c_end_xfer(struct cdns_i2c *id, bool atomic)
+static void cdns_i2c_end_xfer(struct cdns_i2c *id, bool disable_clk)
 {
+	bool wake;
+
 	scoped_guard(raw_spinlock_irqsave, &id->clk_lock) {
-		id->xfer_active = false;
+		wake = id->xfer_active && id->clk_change_pending;
 		if (id->clk_update_pending)
 			cdns_i2c_update_dividers(id);
-		if (atomic)
+		if (disable_clk)
 			id->clk_users--;
+		id->xfer_reserved = false;
+		id->atomic = false;
+		WRITE_ONCE(id->xfer_active, false);
 	}
+	if (wake)
+		wake_up_all(&id->clk_wait);
 	/* Clock enable_lock cannot nest under the raw controller lock on RT. */
-	if (atomic)
+	if (disable_clk)
 		clk_disable(id->clk);
 }
 
@@ -388,51 +485,100 @@ static inline bool cdns_is_holdquirk(struct cdns_i2c *id, bool hold_wrkaround)
 }
 
 #if IS_ENABLED(CONFIG_I2C_SLAVE)
-static void cdns_i2c_set_mode(enum cdns_i2c_mode mode, struct cdns_i2c *id)
+static void cdns_i2c_wait_master_mode(void)
 {
-	scoped_guard(raw_spinlock_irqsave, &id->clk_lock) {
-		/* Disable all interrupts */
-		cdns_i2c_writereg(CDNS_I2C_IXR_ALL_INTR_MASK,
-				  CDNS_I2C_IDR_OFFSET);
+	/*
+	 * This delay is needed to give the IP some time to switch to
+	 * the master mode. With lower values(like 110 us) i2cdetect
+	 * will not detect any slave and without this delay, the IP will
+	 * trigger a timeout interrupt.
+	 */
+	usleep_range(115, 125);
+}
+
+static void cdns_i2c_set_mode_locked(enum cdns_i2c_mode mode,
+				     struct cdns_i2c *id)
+{
+	lockdep_assert_held(&id->clk_lock);
+
+	/* Disable all interrupts */
+	cdns_i2c_writereg(CDNS_I2C_IXR_ALL_INTR_MASK, CDNS_I2C_IDR_OFFSET);
 
-		/* Clear FIFO and transfer size */
-		cdns_i2c_writereg(CDNS_I2C_CR_CLR_FIFO,
+	/* Clear FIFO and transfer size */
+	cdns_i2c_writereg(CDNS_I2C_CR_CLR_FIFO, CDNS_I2C_CR_OFFSET);
+
+	/* Update device mode and state */
+	id->dev_mode = mode;
+	id->slave_state = CDNS_I2C_SLAVE_STATE_IDLE;
+
+	if (mode == CDNS_I2C_MODE_MASTER) {
+		/* Enable i2c master */
+		cdns_i2c_writereg(id->ctrl_reg_diva_divb |
+				  CDNS_I2C_CR_MASTER_EN_MASK,
+				  CDNS_I2C_CR_OFFSET);
+	} else {
+		/* Enable i2c slave */
+		cdns_i2c_writereg(id->ctrl_reg_diva_divb &
+				  CDNS_I2C_CR_SLAVE_EN_MASK,
 				  CDNS_I2C_CR_OFFSET);
 
-		/* Update device mode and state */
-		id->dev_mode = mode;
-		id->slave_state = CDNS_I2C_SLAVE_STATE_IDLE;
+		/* Setting slave address */
+		cdns_i2c_writereg(id->slave->addr & CDNS_I2C_ADDR_MASK,
+				  CDNS_I2C_ADDR_OFFSET);
 
-		if (mode == CDNS_I2C_MODE_MASTER) {
-			/* Enable i2c master */
-			cdns_i2c_writereg(id->ctrl_reg_diva_divb |
-					  CDNS_I2C_CR_MASTER_EN_MASK,
-					  CDNS_I2C_CR_OFFSET);
-		} else {
-			/* Enable i2c slave */
-			cdns_i2c_writereg(id->ctrl_reg_diva_divb &
-					  CDNS_I2C_CR_SLAVE_EN_MASK,
-					  CDNS_I2C_CR_OFFSET);
+		/* Enable slave send/receive interrupts */
+		cdns_i2c_writereg(CDNS_I2C_IXR_SLAVE_INTR_MASK,
+				  CDNS_I2C_IER_OFFSET);
+	}
+}
+
+static void cdns_i2c_set_mode(enum cdns_i2c_mode mode, struct cdns_i2c *id)
+{
+	scoped_guard(raw_spinlock_irqsave, &id->clk_lock)
+		cdns_i2c_set_mode_locked(mode, id);
+
+	if (mode == CDNS_I2C_MODE_MASTER)
+		cdns_i2c_wait_master_mode();
+}
+
+static void cdns_i2c_restore_slave_role(struct cdns_i2c *id, bool *change_role)
+{
+	if (change_role && *change_role) {
+		cdns_i2c_set_mode(CDNS_I2C_MODE_SLAVE, id);
+		*change_role = false;
+	}
+}
+
+static int cdns_i2c_enter_master_role(struct cdns_i2c *id,
+				      struct cdns_i2c_wait_state *ws,
+				      bool *change_role)
+{
+	bool slave_busy = false;
+	bool switched = false;
 
-			/* Setting slave address */
-			cdns_i2c_writereg(id->slave->addr & CDNS_I2C_ADDR_MASK,
-					  CDNS_I2C_ADDR_OFFSET);
+	if (id->dev_mode != CDNS_I2C_MODE_SLAVE)
+		return 0;
+
+	scoped_guard(raw_spinlock_irqsave, &id->clk_lock) {
+		if (id->clk_change_pending)
+			return 1;
 
-			/* Enable slave send/receive interrupts */
-			cdns_i2c_writereg(CDNS_I2C_IXR_SLAVE_INTR_MASK,
-					  CDNS_I2C_IER_OFFSET);
+		if (id->slave_state != CDNS_I2C_SLAVE_STATE_IDLE) {
+			slave_busy = true;
+		} else {
+			cdns_i2c_set_mode_locked(CDNS_I2C_MODE_MASTER, id);
+			switched = true;
 		}
 	}
 
-	if (mode == CDNS_I2C_MODE_MASTER) {
-		/*
-		 * This delay is needed to give the IP some time to switch to
-		 * the master mode. With lower values(like 110 us) i2cdetect
-		 * will not detect any slave and without this delay, the IP will
-		 * trigger a timeout interrupt.
-		 */
-		usleep_range(115, 125);
+	if (slave_busy)
+		return cdns_i2c_wait_expired(ws) ? -ETIMEDOUT : -EAGAIN;
+
+	if (switched) {
+		*change_role = true;
+		cdns_i2c_wait_master_mode();
 	}
+	return 0;
 }
 
 static void cdns_i2c_slave_rcv_data(struct cdns_i2c *id)
@@ -530,6 +676,17 @@ static irqreturn_t cdns_i2c_slave_isr(void *ptr)
 
 	return IRQ_HANDLED;
 }
+#else
+static void cdns_i2c_restore_slave_role(struct cdns_i2c *id, bool *change_role)
+{
+}
+
+static int cdns_i2c_enter_master_role(struct cdns_i2c *id,
+				      struct cdns_i2c_wait_state *ws,
+				      bool *change_role)
+{
+	return 0;
+}
 #endif
 
 /**
@@ -1085,33 +1242,152 @@ static int cdns_i2c_process_msg(struct cdns_i2c *id, struct i2c_msg *msg,
 	return 0;
 }
 
-static int cdns_i2c_master_common_xfer(struct i2c_adapter *adap,
-				       struct i2c_msg *msgs,
-				       int num)
+static int cdns_i2c_poll_bus_until(struct cdns_i2c *id,
+				   ktime_t admission_deadline,
+				   bool *poll_capped)
 {
-	int ret, count;
+	ktime_t now = ktime_get();
+	ktime_t deadline;
+
+	if (!ktime_before(now, admission_deadline))
+		return -ETIMEDOUT;
+
+	deadline = ktime_add_us(now, CDNS_I2C_TIMEOUT_US);
+	if (!ktime_after(admission_deadline, deadline)) {
+		deadline = admission_deadline;
+		*poll_capped = true;
+	}
+
+	for (;;) {
+		u64 rem_ns, step_ns;
+		ktime_t next;
+		bool expired;
+		u32 reg;
+
+		now = ktime_get();
+		expired = !ktime_before(now, deadline);
+		/* Sample the status register once after expiration too. */
+		barrier();
+		reg = cdns_i2c_readreg(CDNS_I2C_SR_OFFSET);
+		if (!(reg & CDNS_I2C_SR_BA))
+			return 0;
+		if (expired)
+			return -ETIMEDOUT;
+
+		rem_ns = ktime_to_ns(ktime_sub(deadline, now));
+		if (rem_ns > NSEC_PER_MSEC)
+			step_ns = min_t(u64,
+					(u64)CDNS_I2C_POLL_US * NSEC_PER_USEC,
+					max_t(u64, rem_ns >> 2, NSEC_PER_MSEC));
+		else
+			step_ns = rem_ns;
+		next = ktime_add_ns(now, step_ns);
+		set_current_state(TASK_UNINTERRUPTIBLE);
+		schedule_hrtimeout(&next, HRTIMER_MODE_ABS);
+	}
+}
+
+static int cdns_i2c_wait_for_bus(struct cdns_i2c *id,
+				 struct cdns_i2c_wait_state *ws,
+				 bool *change_role)
+{
+	bool poll_capped;
+	int ret;
 	u32 reg;
-	struct cdns_i2c *id = adap->algo_data;
-	bool hold_quirk;
 
-	/* Check if the bus is free */
-	if (!id->atomic)
-		ret = readl_relaxed_poll_timeout(id->membase + CDNS_I2C_SR_OFFSET,
-						 reg,
-						 !(reg & CDNS_I2C_SR_BA),
-						 CDNS_I2C_POLL_US, CDNS_I2C_TIMEOUT_US);
-	else
+retry:
+	poll_capped = false;
+	if (!id->atomic) {
+		if (cdns_i2c_wait_expired(ws))
+			return -ETIMEDOUT;
+		if (READ_ONCE(id->clk_change_pending)) {
+			cdns_i2c_restore_slave_role(id, change_role);
+			ret = cdns_i2c_wait_for_clk(id, ws);
+			if (ret)
+				return ret;
+			goto retry;
+		}
+		ret = cdns_i2c_enter_master_role(id, ws, change_role);
+		if (ret > 0) {
+			ret = cdns_i2c_wait_for_clk(id, ws);
+			if (ret)
+				return ret;
+			goto retry;
+		}
+		if (ret)
+			return ret;
+		if (READ_ONCE(id->clk_change_pending)) {
+			cdns_i2c_restore_slave_role(id, change_role);
+			ret = cdns_i2c_wait_for_clk(id, ws);
+			if (ret)
+				return ret;
+			goto retry;
+		}
+		if (ws && ws->waited) {
+			ret = cdns_i2c_poll_bus_until(id, ws->deadline,
+						      &poll_capped);
+		} else {
+			ret = readl_relaxed_poll_timeout(id->membase + CDNS_I2C_SR_OFFSET,
+							 reg,
+							 !(reg & CDNS_I2C_SR_BA),
+							 CDNS_I2C_POLL_US,
+							 CDNS_I2C_TIMEOUT_US);
+		}
+	} else {
 		ret = readl_poll_timeout_atomic(id->membase + CDNS_I2C_SR_OFFSET,
 						reg,
 						!(reg & CDNS_I2C_SR_BA),
 						CDNS_I2C_POLL_US_ATOMIC, CDNS_I2C_TIMEOUT_US);
+	}
 	if (ret) {
-		ret = -EAGAIN;
-		if (id->adap.bus_recovery_info)
-			i2c_recover_bus(adap);
-		return ret;
+		if (poll_capped || cdns_i2c_wait_expired(ws))
+			return -ETIMEDOUT;
+		if (id->adap.bus_recovery_info) {
+			i2c_recover_bus(&id->adap);
+			if (cdns_i2c_wait_expired(ws))
+				return -ETIMEDOUT;
+		}
+		return -EAGAIN;
 	}
 
+	if (id->atomic)
+		return 0;
+
+	/*
+	 * Only the message phase can drain independently of the clock
+	 * prepare lock. In particular, never make PRE wait for runtime PM
+	 * or bus recovery. Recheck bus ownership after a clock wait and keep
+	 * any registered slave enabled while sleeping for clock admission.
+	 */
+	scoped_guard(raw_spinlock_irqsave, &id->clk_lock) {
+		if (cdns_i2c_wait_expired(ws))
+			return -ETIMEDOUT;
+		if (!id->clk_change_pending) {
+			WRITE_ONCE(id->xfer_active, true);
+			return 0;
+		}
+	}
+	cdns_i2c_restore_slave_role(id, change_role);
+	ret = cdns_i2c_wait_for_clk(id, ws);
+	if (ret)
+		return ret;
+	goto retry;
+}
+
+static int cdns_i2c_master_common_xfer(struct i2c_adapter *adap,
+				       struct i2c_msg *msgs, int num,
+				       struct cdns_i2c_wait_state *ws,
+				       bool *change_role)
+{
+	int ret, count;
+	u32 reg;
+	struct cdns_i2c *id = adap->algo_data;
+	bool hold_quirk;
+
+	ret = cdns_i2c_wait_for_bus(id, ws, change_role);
+	if (ret)
+		return ret;
+
 	hold_quirk = !!(id->quirks & CDNS_I2C_BROKEN_HOLD_BIT);
 	/*
 	 * Set the flag to one when multiple messages are to be
@@ -1175,13 +1451,12 @@ static int cdns_i2c_master_common_xfer(struct i2c_adapter *adap,
 static int cdns_i2c_master_xfer(struct i2c_adapter *adap, struct i2c_msg *msgs,
 				int num)
 {
-	int ret;
+	struct cdns_i2c_wait_state ws = {};
 	struct cdns_i2c *id = adap->algo_data;
-#if IS_ENABLED(CONFIG_I2C_SLAVE)
 	bool change_role = false;
-#endif
+	int ret;
 
-	ret = cdns_i2c_begin_xfer(id, false);
+	ret = cdns_i2c_begin_xfer(id, &ws, false);
 	if (ret)
 		return ret;
 
@@ -1191,32 +1466,11 @@ static int cdns_i2c_master_xfer(struct i2c_adapter *adap, struct i2c_msg *msgs,
 		return ret;
 	}
 
-#if IS_ENABLED(CONFIG_I2C_SLAVE)
-	/* Check i2c operating mode and switch if possible */
-	if (id->dev_mode == CDNS_I2C_MODE_SLAVE) {
-		if (id->slave_state != CDNS_I2C_SLAVE_STATE_IDLE) {
-			ret = -EAGAIN;
-			goto out;
-		}
-
-		/* Set mode to master */
-		cdns_i2c_set_mode(CDNS_I2C_MODE_MASTER, id);
-
-		/* Mark flag to change role once xfer is completed */
-		change_role = true;
-	}
-#endif
-
-	ret = cdns_i2c_master_common_xfer(adap, msgs, num);
+	ret = cdns_i2c_master_common_xfer(adap, msgs, num, &ws, &change_role);
 	if (!ret)
 		ret = num;
-#if IS_ENABLED(CONFIG_I2C_SLAVE)
-out:
-	/* Switch i2c mode to slave */
-	if (change_role)
-		cdns_i2c_set_mode(CDNS_I2C_MODE_SLAVE, id);
-#endif
 
+	cdns_i2c_restore_slave_role(id, &change_role);
 	cdns_i2c_end_xfer(id, false);
 	pm_runtime_put_autosuspend(id->dev);
 	return ret;
@@ -1242,7 +1496,7 @@ static int cdns_i2c_master_xfer_atomic(struct i2c_adapter *adap, struct i2c_msg
 		return 0;
 	}
 
-	ret = cdns_i2c_begin_xfer(id, true);
+	ret = cdns_i2c_begin_xfer(id, NULL, true);
 	if (ret)
 		return ret;
 
@@ -1252,12 +1506,10 @@ static int cdns_i2c_master_xfer_atomic(struct i2c_adapter *adap, struct i2c_msg
 		return ret;
 	}
 
-	id->atomic = true;
-	ret = cdns_i2c_master_common_xfer(adap, msgs, num);
+	ret = cdns_i2c_master_common_xfer(adap, msgs, num, NULL, NULL);
 	if (!ret)
 		ret = num;
 
-	id->atomic = false;
 	cdns_i2c_end_xfer(id, true);
 	return ret;
 }
@@ -1467,39 +1719,78 @@ static int cdns_i2c_clk_notifier_cb(struct notifier_block *nb, unsigned long
 		unsigned long input_clk = ndata->new_rate;
 		unsigned long fscl = id->i2c_clk;
 		unsigned int div_a, div_b;
+		ktime_t deadline = 0;
+		bool active;
 		int ret;
 
 		if (clk_notifier_is_prepared(&id->clk_guard, ndata))
 			return NOTIFY_STOP;
-		/* Do not change dividers while a transfer owns the controller. */
+
+		if (cdns_i2c_calc_divs(&fscl, input_clk, &div_a, &div_b)) {
+			dev_warn(id->adap.dev.parent,
+				 "clock rate change rejected\n");
+			return NOTIFY_STOP;
+		}
+
+		/* Reserve the next idle interval before waiting for messages. */
 		scoped_guard(raw_spinlock_irqsave, &id->clk_lock) {
-			if (id->xfer_active ||
+			if (id->atomic ||
 			    !clk_notifier_prepare(&id->clk_guard, ndata))
 				return NOTIFY_STOP;
+			WRITE_ONCE(id->clk_change_pending, true);
+			active = READ_ONCE(id->xfer_active);
+			if (active) {
+				if (clk_notifier_is_prepared(&cdns_i2c_drain_guard,
+							     ndata)) {
+					deadline = cdns_i2c_drain_deadline;
+				} else {
+					deadline = ktime_add(ktime_get(),
+							     CDNS_I2C_CLK_DRAIN_TIMEOUT);
+					if (clk_notifier_prepare(&cdns_i2c_drain_guard,
+								 ndata))
+						cdns_i2c_drain_deadline = deadline;
+				}
+			}
 		}
 
-		if (input_clk > ndata->old_rate)
-			ret = cdns_i2c_setclk(input_clk, id);
-		else
-			ret = cdns_i2c_calc_divs(&fscl, input_clk, &div_a, &div_b);
-		if (ret) {
+		if (active && !cdns_i2c_drain_xfer(id, deadline)) {
 			clk_notifier_complete(&id->clk_guard, ndata);
-			dev_warn(id->adap.dev.parent,
-					"clock rate change rejected\n");
+			clk_notifier_complete(&cdns_i2c_drain_guard, ndata);
+			cdns_i2c_finish_clk_change(id);
 			return NOTIFY_STOP;
 		}
 
+		if (input_clk > ndata->old_rate) {
+			ret = cdns_i2c_setclk(input_clk, id);
+			if (ret) {
+				clk_notifier_complete(&id->clk_guard, ndata);
+				clk_notifier_complete(&cdns_i2c_drain_guard,
+						      ndata);
+				cdns_i2c_finish_clk_change(id);
+				dev_warn(id->adap.dev.parent,
+					 "clock rate change rejected\n");
+				return NOTIFY_STOP;
+			}
+		}
+
 		return NOTIFY_OK;
 	}
 	case POST_RATE_CHANGE:
-		if (clk_notifier_complete(&id->clk_guard, ndata) ||
-		    !clk_notifier_is_prepared(&id->clk_guard, ndata))
+		if (clk_notifier_complete(&id->clk_guard, ndata)) {
+			clk_notifier_complete(&cdns_i2c_drain_guard, ndata);
+			cdns_i2c_setclk(ndata->new_rate, id);
+			cdns_i2c_finish_clk_change(id);
+		} else if (!clk_notifier_is_prepared(&id->clk_guard, ndata)) {
 			cdns_i2c_setclk(ndata->new_rate, id);
+		}
 		return NOTIFY_OK;
 	case ABORT_RATE_CHANGE:
-		if (clk_notifier_complete(&id->clk_guard, ndata) &&
-		    ndata->new_rate > ndata->old_rate)
-			cdns_i2c_setclk(ndata->old_rate, id);
+		if (clk_notifier_complete(&id->clk_guard, ndata)) {
+			clk_notifier_complete(&cdns_i2c_drain_guard, ndata);
+			if (ndata->new_rate > ndata->old_rate)
+				cdns_i2c_setclk(ndata->old_rate, id);
+			cdns_i2c_finish_clk_change(id);
+		}
 		return NOTIFY_OK;
 	default:
 		return NOTIFY_DONE;
@@ -1679,6 +1970,7 @@ static int cdns_i2c_probe(struct platform_device *pdev)
 	cdns_i2c_detect_transfer_size(id);
 
 	raw_spin_lock_init(&id->clk_lock);
+	init_waitqueue_head(&id->clk_wait);
 	id->clk_rate_change_nb.notifier_call = cdns_i2c_clk_notifier_cb;
 	ret = clk_notifier_register(id->clk, &id->clk_rate_change_nb);
 	if (ret && IS_ENABLED(CONFIG_COMMON_CLK)) {
diff --git a/drivers/i2c/i2c-dev.c b/drivers/i2c/i2c-dev.c
index d219eb89f978..84ba6d978920 100644
--- a/drivers/i2c/i2c-dev.c
+++ b/drivers/i2c/i2c-dev.c
@@ -494,7 +494,7 @@ static long i2cdev_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 		if (arg > INT_MAX / 10)
 			return -EINVAL;
 
-		client->adapter->timeout = msecs_to_jiffies(arg * 10);
+		WRITE_ONCE(client->adapter->timeout, msecs_to_jiffies(arg * 10));
 #ifdef CONFIG_I2C_DYNAMIC_TIMEOUT
 		client->adapter->user_timeout = client->adapter->timeout;
 #endif

-- 
2.53.0

