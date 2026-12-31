Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798693391;
	b=4tevpULNjeG7XT9RUKWv5Z5HZUDq6wfRIYIGO2lY+8WTUNr2n1JeTaYflRQ9SsyIzWvX
	 IRQEOBANiHNakrJB8vIzgF1yGyeCQJLPKocN0fxHuiqLUbAYbcwqCdfT1RvT9e62Bmrit
	 7U8v00T6S0u3lkbjBRzIFOWnOED7H4KhDo2SVVifyh2vVjuDaDrrs/w9meza9BtEQaCyK
	 2uJltos3i88g3B3ODlqeXnW3fhs5ocvMUeh8UZyc7OIB9mcg0w85jO93IGw0A8bPe3r6n
	 QcaiBnALy9djrH3FGAfH6Xdwd/1B/L8N28FkpR4R151njBXTVafO368yK7B8rX80BhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798693391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Fc3l+wq6yvrnORgLic91O3S1gyQwYDrkoYldWfV9M10=;
	b=Yi1kEoROOEuA/pNgwcLOAjhy07np6OLqSPXFXiMClhR6o9cNlNWAR4e3O2Yuu0ZYls+i
	 9Jb+qTCHsEaETfsqxBFcrDUarrpcmWTLJlDpS86p6J8TP8VDSRaSSs80eUIeEUkZFvKpi
	 PHFuE+2WbivbN9ULZOaPDfuYW5E0rGKZ62UIXMVKDfr21sMUbMZzmMRc30GajWzMqPswN
	 zMgi7R607gfN9jxLCCx67uiWKfP1DH5H9QTcXOOcFvM9fn+cGEmz/+lNYEXK8ea5HUXdP
	 15o1c7avqNbrZeBipyhRG0vg8T6tJg9A9s2dia7E6u/0KY5UlUsQNTcgefaj2iQRC7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I79U9DdJ;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBEAE606A683
	for <linux-i2c@vger.kernel.org>; Thu, 31 Dec 2026 05:03:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBEAE606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I79U9DdJ
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e44359a6c7so2956814b3a.0
        for <linux-i2c@vger.kernel.org>; Wed, 30 Dec 2026 21:03:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798693390; x=1799298190; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fc3l+wq6yvrnORgLic91O3S1gyQwYDrkoYldWfV9M10=;
        b=I79U9DdJnrA++iiOdKubrWdTeX2Q/96EtwkMQVixKIOCxRjFv96Mun/51JRrtEorWP
         ybFLCDkorH9I6IVHN0t+zVo4drgI/KMc9PKGK8vgpgQ0UsTY1Jj75esKfR9FtR84u6sq
         9qURMsSHs64dWNNrlDa6Hh31Cst/RhWaTP9/H6aaB5/qJDnszas4xVEC+vzc/MJqZfEt
         KevC28pOVI27aGTNVbQ6SCU8aLaaw23FQgJlI/6jR1P3ne5K4vQBMR87kStT7LfWXbCH
         wAYYhU7TXVrA+FQqDNWUjIN8uIemdLGodK8AadAjugsdrF4xcdzUbhP+abfHPGgG3rdC
         mcMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798693390; x=1799298190;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fc3l+wq6yvrnORgLic91O3S1gyQwYDrkoYldWfV9M10=;
        b=YdBOKj7AiWpPPzHld/kU26jxO77636DZMLNcAqBw0F6ITz6J71VhI2F8ZUO+L3nr40
         zFSFJBxglFnmuGp3aQEPBwR3VVhmg4N75TtBIYyVAOaOvXVS93qtZLKk4s2+PqwrcfUu
         xq8XrD+/B60lBTbjWADeQ0QiCrJczXp1pKcReGFxOEAINg3Z+5Nx3t5VXCIRpKmQDvQh
         1lAV5QrDdmKGS0rOQq6Jq+8rCBC/pLeZl+rJn0+0OG15J8AONtZ3EU72BS6NW+zhIOEd
         khUPWlxjByWj2KVOtD5dzm3UXr7ooP75Swz36vDzHc6hxWida5jiHfgadDnxCI/gvG2O
         vLxg==
X-Forwarded-Encrypted: i=1; AL+hErH8+wKvaVCTRhtJseyL0aSprvpuXeLQa5kTj6Vri/v+T45ZbT0xq1F3VDlnYGS9DudyLXvVSRfCKZM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpwIbnHtZ8S/sz3nNlwA2ir4BcLVKBl5w/f3pNzO2ya6DdqX7/
	jFqlpoq+RzF5kqAUw6sirUJ572hdhgr4gHsi13qwuv19I7/RQ7tGeK41
X-Gm-Gg: AZFdTZc0sU4tIYjZ/UdJvB/yo+PY+3m/iPropZH6haynrWayAALyMFUZVeok9cndvqv
	27KJ/dD2WFM9fk/v0glKJr19B7pNd3YkqdmrVXgl+sO8rSU6xP3EMc3EtNNEyj+6GAkmC4fSnzU
	VIOjbCXDp485wXNnMbQ+beySv5ttwnev9zqNioNF81IX4LXAjF7nZOrcHcsai/XdWF9RnYP7otY
	LVDIvI5FkXcyiLZLk01hOMj5S8UDg0V8PYee0nMMYLjG4ZIPgz/JsjhrJnQvTM0L5TtBQzpRmLV
	XGSWjMH+oFeYtyohp6HgUuxARxVery3oDn5pC5Vq1Y/9u15vlPyxJEbvOsgqbF44t4WX3TIgqQP
	UMDrwbhlKoPVCem5/HrwgO0BX9Wxg62MWUnanZMt5IalKRC5uLTeydTgs581vl1W82NwCvtilNJ
	/yp9Ymxn8XdUlgYt6XqMBAUUyNnLntfAeC05RCdSsYYQm/YqcqQ8jC4KkbRBrJt9s8qZ3WI1dYp
	+6EXWa7N03iksRLZY3Jk5lokougE2bNDysRtHJ3keDwjz7Qu7wwR0O6ZvaLI9YJmGPM8fO99C4p
	i7Q++bOMb5eWLJWDOkkJJKCsMVbVaYaiBVUqef1WLwyfG/PJrroBrhQ=
X-Received: by 2002:a17:90b:2812:b0:3b9:7d35:41fc with SMTP id 98e67ed59e1d1-3bbbb4a1e23mr21305084a91.48.1798693390020;
        Wed, 30 Dec 2026 21:03:10 -0800 (PST)
Received: from cqian-s3.. ([175.159.214.250])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb971ad0c3sm25007164a91.1.2026.12.30.21.03.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:03:09 -0800 (PST)
From: Ginger Li <ginger.jzllee@gmail.com>
To: Oleksij Rempel <o.rempel@pengutronix.de>,
	Andi Shyti <andi.shyti@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] i2c: imx: Clear the slave under slave_lock when it is unregistered
Date: Thu, 31 Dec 2026 13:03:04 +0800
Message-Id: <20261231050304.744859-1-ginger.jzllee@gmail.com>
X-Mailer: git-send-email 2.34.1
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

i2c_imx_unreg_slave() cancels slave_timer and clears i2c_imx->slave
without slave_lock, yet its counterpart, i2c_imx_reg_slave() holds
the lock while changing the fields. The interrupt handler checks 
the pointer under that lock, but this does not help if the pointer
changes without it:

  CPU0 i2c_imx_isr()                CPU1 i2c_imx_unreg_slave()
  scoped_guard(spinlock_irqsave, &i2c_imx->slave_lock)
  if (i2c_imx->slave)
                                    hrtimer_cancel(&i2c_imx->slave_timer)
                                    i2c_imx->slave = NULL
    i2c_imx_slave_handle()
      i2c_slave_event(i2c_imx->slave, ..)
        -> NULL pointer dereference
      hrtimer_restart(&i2c_imx->slave_timer)
        -> no i2c_imx->slave present

Clear the pointer under the lock and cancel the timer after that, because
from then on nothing can start it. Let the existing timer recheck the
pointer under the lock as well.

Found by an experimental static analyzer for concurrency bugs. The
bug was further examined through source-code inspection.

Fixes: f7414cd6923f ("i2c: imx: support slave mode for imx I2C driver")
Signed-off-by: Ginger Li <ginger.jzllee@gmail.com>
---
 drivers/i2c/busses/i2c-imx.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -895,6 +895,9 @@ static enum hrtimer_restart i2c_imx_slave_timeout(struct hrtimer *t)
 
 	guard(spinlock_irqsave)(&i2c_imx->slave_lock);
 
+	if (!i2c_imx->slave)
+		return HRTIMER_NORESTART;
+
 	status = imx_i2c_read_reg(i2c_imx, IMX_I2C_I2SR);
 	ctl = imx_i2c_read_reg(i2c_imx, IMX_I2C_I2CR);
 	i2c_imx_slave_handle(i2c_imx, status, ctl);
@@ -960,8 +963,10 @@ static int i2c_imx_unreg_slave(struct i2c_client *client)
 
 	i2c_imx_reset_regs(i2c_imx);
 
+	/* Without a slave, the interrupt handler does not start the timer */
+	scoped_guard(spinlock_irqsave, &i2c_imx->slave_lock)
+		i2c_imx->slave = NULL;
 	hrtimer_cancel(&i2c_imx->slave_timer);
-	i2c_imx->slave = NULL;
 
 	/* Suspend */
 	ret = pm_runtime_put_sync(i2c_imx->adapter.dev.parent);
--
2.46.0
