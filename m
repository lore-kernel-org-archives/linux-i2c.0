Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798351534;
	b=IN5aVeeyjFjXMz3K/HMhNpVwjirUaBeY0VDtOG8MVxe8GD6gZdJK8DnLNi/pUbLfDdAq
	 N07yW61zJzkw7lBDPNH3XCo7xDRWypeeoxeHmtsK1pwg/dMh6fE5PrOj4Mz5IOFBA6bgL
	 IptRHxNtPTPkXUEOLSLH3nB8azo60940AN5u2pR6NBGieIOwqdcVPNen+oM4pNIiWGpjK
	 ANUo80DbfVnxlC5BZ9yyRCY6aMs+/XS2VXrZFncoE8pXE0wk4adJPIin4/NbhBeIui/6N
	 1OK7xfsw33V1xgYSiBxKS8RkCtYLkqTElDM2Hyr8LPqI7KDIbR1M4uWNog6qWz7EUhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798351534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xwDp5NjNmY0IA5HXi6mr/3rpj1kZw5EmO9D20tm/RjY=;
	b=tOuY11GplmsFpXtsLTujFMKYqAxLPbC8NGTs16e2UjkrO75LRXLzrP7QPR0/+9wvGRBB
	 qqsVzLfYQwvIf6/uamM5TnZlZuFBIJLGCdlpIZQgZALSNLB0GWDjUI1U6wdheG8dUpWLj
	 cGQCj66NIZIHuz85ALSsLzTORhiJlzp4N+3qx6+cYImi3Xdvq/wvCOqOPyNwCopAfkMDd
	 32//svpGqaiOQEiNpLO0fI4gpW1R5SK1PtGwi0xUJq59tJczYJtWbY9hCjowBzwhhNESX
	 NDbSOZ9/TBkmcH7tJhaOYhU73maZ+o1e7i9h413F22QR+Ifl4946fnxJbfkntUcNNbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="RLQk/pMm";
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBAB7606A31F
	for <linux-i2c@vger.kernel.org>; Sun, 27 Dec 2026 06:05:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBAB7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RLQk/pMm
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f743644693so25575305ad.3
        for <linux-i2c@vger.kernel.org>; Sat, 26 Dec 2026 22:05:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798351533; x=1798956333; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xwDp5NjNmY0IA5HXi6mr/3rpj1kZw5EmO9D20tm/RjY=;
        b=RLQk/pMmX1nmhxQ9tQhzshjk8E+pIaS6mFnkwmrAnfZutcww8ZOFsO8EqZNCUiXOb4
         1BVPbrdAsGoKvwMsZtW9NC/wDZDNH3GSqjr58hadV7CNZPdQt31UCqO8AeJZmYmvo1A3
         TTosU11kRLMMHSbmmMdrBwMQwwt+nRnlzeC5Sw1zfbQERbmecYJo85r31QvgHpGZHHp1
         AvBSSIoea+Wi6BCVVuXgljEoGch8x/bHyEXweY8fjdlqW0p0RcsZ9omggAGjbuJRiLqC
         2eVv87XLFF8Z05I2qM6BpQ2WhLCl0LrJEW7BiGBTJsdgbDru7X3QaXZDukQ7DQJa4R2A
         4qSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798351533; x=1798956333;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xwDp5NjNmY0IA5HXi6mr/3rpj1kZw5EmO9D20tm/RjY=;
        b=AyNOLvIaGcK4QNtrutw5ZLeVo4jJWLdPZuVLnj2Nf8hTwRBHlmFhg5o4z10gPbRYTC
         EvHhlOynQ75P85eQLv9iscKtxfQFGzx/gcAuK7t47g1EgbGQnRUZqFYK4bIcGvzAzGjL
         0wSA0b7BUeiAx5ni1n25FijgmCSOa6pCV5cTGY1pFCvTCN9PICUqZp2ZU1lOVI3yJxYS
         NSDn4nhHgRQEwdNBFft5cPsp91Nq9JjppbILj1ZwZnXTfeAxL6J1qULP4Dg8TmcExhmL
         CIOqA/sp2T93//SG4k4TDVZLSZadEIW4whXREj5eEYXO/VtwuX59avMR+CZvE52+PZoF
         e0PQ==
X-Gm-Message-State: AB4q+uHhaHIOzNFnJi4vujlcX4eKCXmPv7rYHFefRsJ+VX/AkiGRMdey
	fdFFbEwZeSQJGc8FizFoSDNw4iSTj2WyRjKC5sxQszLg6la7Ui/eQxzt
X-Gm-Gg: AZFdTZcGREQPUkpz0HOtM6BoAuaMKqP6tFVC8La8w0rNY1woslqZsYtOii5gpTHZJmr
	7AfrutblLyxzJR8ifX+PznaVJwCsW1QAqdoVJ8mh4S5HGXQ2BldUhf5x/W0kP1c/ufVc286zlvg
	UimOp1OzhhcIiNXWvBKc+MMdfke1/kfjzCX534vxD3G78oUF/4y3HHF2mL9ycaRRZp5G9dktrQa
	muvYY/sCAXVh25qPdmD+4CWm8tTgT57PRuqz4auQZeH59Y2GJWhnipUVfOdus0lOzVXLdSg8+kw
	kvbgwn+Gsw4jfB7yvoB3HqGmhPYDDB273r7PdxIXL1zolZixkK6lDU5VwCDZ1MqNeCz0naJTyKu
	Ie45yxdGdpS7pjF7DvJ+vaT2RvIHCAhyFvexIuv4VP6C6jSYY5Sz/2FY3pfGMt5AvYgDPpUya9p
	UHND9HXJg+qndIQnqHyzDEieG9R7XVU7NWGxqNqimPXSurPe/pQFLvxXEF6fAKJTgyuPhBEywOW
	k+91AbwTqN8uLwcUkuTUf0omkVdEwl2cZDwJtX1nkggpqNsgaSEzMXcny41uy76/xEjZRy1bLEX
	qsUc7oNZ5eArOZt1i/Ysv94T7GQ9w9E9NCLg68N+tFylszKw/qVsfGrKg43gGv1/MPZJgTDwaFo
	CjWhedRmd
X-Received: by 2002:a17:902:e949:b0:2f1:73d2:801 with SMTP id d9443c01a7336-2f7722fe7ccmr125096675ad.29.1798351532924;
        Sat, 26 Dec 2026 22:05:32 -0800 (PST)
Received: from l3g0land.localdomain ([49.47.195.249])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f746e666d6sm127211375ad.56.2026.12.26.22.05.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 22:05:32 -0800 (PST)
From: Saikishen PV <saiikishen@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: linux-i2c@vger.kernel.org,
	Saikishen PV <saiikishen@gmail.com>,
	linux-kernel@vger.kernel.org,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Wolfram Sang <wsa@kernel.org>
Subject: [PATCH 2/2] i2c: core: Add KUnit coverage for generic SCL recovery
Date: Sun, 27 Dec 2026 06:05:14 +0000
Message-ID: <20261227060514.2259-3-saiikishen@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261227060514.2259-1-saiikishen@gmail.com>
References: <20261227060514.2259-1-saiikishen@gmail.com>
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

Exercise i2c_recover_bus() with an adapter that can fail a selected
SCL read. Check the returned errno and the number of rising clock
edges, including an error just before the ninth pulse. Check that
recovery stops before asking the controller for bus status again.

Distinguish an unsupported SCL read from absent SDA readback. Cover
SDA release on the last pulse, SCL going low mid-recovery and a retry
on the same adapter. Verify that each attempt calls prepare and
unprepare once.

OpenAI Codex helped design the cases and draft the test.

Signed-off-by: Saikishen PV <saiikishen@gmail.com>
---
 drivers/i2c/Kconfig             |  10 ++
 drivers/i2c/Makefile            |   2 +
 drivers/i2c/i2c-recovery-test.c | 169 ++++++++++++++++++++++++++++++++
 3 files changed, 181 insertions(+)
 create mode 100644 drivers/i2c/i2c-recovery-test.c

diff --git a/drivers/i2c/Kconfig b/drivers/i2c/Kconfig
index 1d9691ec0e7e..3a9ef4b788b5 100644
--- a/drivers/i2c/Kconfig
+++ b/drivers/i2c/Kconfig
@@ -149,6 +149,16 @@ config I2C_DYNAMIC_TIMEOUT
 
 	  If unsure, say N.
 
+config I2C_RECOVERY_KUNIT_TEST
+	tristate "KUnit tests for I2C bus recovery" if !KUNIT_ALL_TESTS
+	depends on KUNIT
+	default KUNIT_ALL_TESTS
+	help
+	  Exercise generic SCL recovery with simulated GPIO callbacks.
+	  Check the return value, clock pulses and cleanup when a GPIO
+	  read fails, when either line is held low, or when the adapter
+	  cannot read back the bus status.
+
 config I2C_DEBUG_CORE
 	bool "I2C Core debugging messages"
 	help
diff --git a/drivers/i2c/Makefile b/drivers/i2c/Makefile
index d27de18de46f..6e337253b509 100644
--- a/drivers/i2c/Makefile
+++ b/drivers/i2c/Makefile
@@ -20,4 +20,6 @@ obj-$(CONFIG_I2C_STUB)		+= i2c-stub.o
 obj-$(CONFIG_I2C_SLAVE_EEPROM)	+= i2c-slave-eeprom.o
 obj-$(CONFIG_I2C_SLAVE_TESTUNIT)	+= i2c-slave-testunit.o
 
+obj-$(CONFIG_I2C_RECOVERY_KUNIT_TEST) += i2c-recovery-test.o
+
 ccflags-$(CONFIG_I2C_DEBUG_CORE) := -DDEBUG
diff --git a/drivers/i2c/i2c-recovery-test.c b/drivers/i2c/i2c-recovery-test.c
new file mode 100644
index 000000000000..2ab721903e49
--- /dev/null
+++ b/drivers/i2c/i2c-recovery-test.c
@@ -0,0 +1,169 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include <kunit/test.h>
+#include <linux/container_of.h>
+#include <linux/errno.h>
+#include <linux/i2c.h>
+#include <linux/module.h>
+#include <linux/string.h>
+
+struct recovery_case {
+	const char *name;
+	unsigned int override_read;	/* One-based SCL read, zero for none */
+	int scl_result;			/* Value returned on that read */
+	unsigned int release_after;	/* Pulses until SDA goes high, zero if unreadable */
+	int expected_ret;
+	unsigned int expected_pulses;
+	bool use_bus_free;
+	bool retry;
+};
+
+static const struct recovery_case recovery_cases[] = {
+	{ "bus_free",		1, 0x100,	1,  0,			1 },
+	{ "delayed_release",	0, 0,		4,  0,			4 },
+	{ "scl_stuck_low",	1, 0,		1,  -EBUSY,		0 },
+	{ "sda_stuck_low",	0, 0,		10, -EBUSY,		9 },
+	{ "no_sda_readback",	0, 0,		0,  0,			9 },
+	{ "scl_io_error",	1, -EIO,	1,  -EIO,		0 },
+	{ "scl_timeout",	3, -ETIMEDOUT,	4,  -ETIMEDOUT,		2 },
+	{ "scl_unsupported",	1, -EOPNOTSUPP,	1,  -EOPNOTSUPP,	0 },
+	{ "scl_error_ninth",	9, -EIO,	9,  -EIO,		8 },
+	{ "scl_error_no_sda",	1, -EOPNOTSUPP,	0,  -EOPNOTSUPP,	0 },
+	{ "scl_error_bus_free",	2, -EIO,	2,  -EIO,		1, .use_bus_free = true },
+	{ "scl_low_midway",	5, 0,		9,  -EBUSY,		4 },
+	{ "release_ninth",	0, 0,		9,  0,			9 },
+	{ "retry_after_error",	1, -EIO,	1,  -EIO,		0, .retry = true },
+};
+
+struct recovery_bus {
+	struct i2c_adapter adap;
+	const struct recovery_case *scenario;
+	unsigned int reads;
+	unsigned int pulses;
+	unsigned int bus_free_calls;
+	unsigned int prepares;
+	unsigned int unprepares;
+	int scl;
+};
+
+static struct recovery_bus *to_recovery_bus(struct i2c_adapter *adap)
+{
+	return container_of(adap, struct recovery_bus, adap);
+}
+
+static int recovery_get_scl(struct i2c_adapter *adap)
+{
+	struct recovery_bus *bus = to_recovery_bus(adap);
+
+	if (++bus->reads == bus->scenario->override_read)
+		return bus->scenario->scl_result;
+	return bus->scl;
+}
+
+static void recovery_set_scl(struct i2c_adapter *adap, int val)
+{
+	struct recovery_bus *bus = to_recovery_bus(adap);
+
+	if (!bus->scl && val)
+		bus->pulses++;
+	bus->scl = val;
+}
+
+static int recovery_get_sda(struct i2c_adapter *adap)
+{
+	struct recovery_bus *bus = to_recovery_bus(adap);
+
+	return bus->pulses >= bus->scenario->release_after;
+}
+
+static int recovery_get_bus_free(struct i2c_adapter *adap)
+{
+	struct recovery_bus *bus = to_recovery_bus(adap);
+
+	bus->bus_free_calls++;
+	return bus->pulses >= bus->scenario->release_after;
+}
+
+static void recovery_set_sda(struct i2c_adapter *adap, int val)
+{
+	/* The target releases SDA according to the observed clock pulses. */
+}
+
+static void recovery_prepare(struct i2c_adapter *adap)
+{
+	to_recovery_bus(adap)->prepares++;
+}
+
+static void recovery_unprepare(struct i2c_adapter *adap)
+{
+	to_recovery_bus(adap)->unprepares++;
+}
+
+static void recovery_case_desc(const struct recovery_case *scenario, char *desc)
+{
+	strscpy(desc, scenario->name, KUNIT_PARAM_DESC_SIZE);
+}
+
+KUNIT_ARRAY_PARAM(recovery, recovery_cases, recovery_case_desc);
+
+static void i2c_recovery_test(struct kunit *test)
+{
+	const struct recovery_case *scenario = test->param_value;
+	struct i2c_bus_recovery_info bri = {
+		.recover_bus = i2c_generic_scl_recovery,
+		.get_scl = recovery_get_scl,
+		.set_scl = recovery_set_scl,
+		.set_sda = recovery_set_sda,
+		.prepare_recovery = recovery_prepare,
+		.unprepare_recovery = recovery_unprepare,
+	};
+	struct recovery_bus *bus;
+	int ret;
+
+	if (scenario->use_bus_free)
+		bri.get_bus_free = recovery_get_bus_free;
+	else if (scenario->release_after)
+		bri.get_sda = recovery_get_sda;
+
+	bus = kunit_kzalloc(test, sizeof(*bus), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, bus);
+	bus->adap.dev.init_name = "i2c-recovery-test";
+	bus->adap.bus_recovery_info = &bri;
+	bus->scenario = scenario;
+	bus->scl = 1;
+
+	ret = i2c_recover_bus(&bus->adap);
+
+	KUNIT_EXPECT_EQ(test, ret, scenario->expected_ret);
+	KUNIT_EXPECT_EQ(test, bus->pulses, scenario->expected_pulses);
+	KUNIT_EXPECT_EQ(test, bus->prepares, 1U);
+	KUNIT_EXPECT_EQ(test, bus->unprepares, 1U);
+
+	if (scenario->use_bus_free)
+		KUNIT_EXPECT_EQ(test, bus->bus_free_calls, scenario->expected_pulses);
+
+	if (scenario->retry) {
+		unsigned int pulses = bus->pulses;
+
+		/* The one-shot read error has cleared. Reuse the same adapter. */
+		ret = i2c_recover_bus(&bus->adap);
+		KUNIT_EXPECT_EQ(test, ret, 0);
+		KUNIT_EXPECT_EQ(test, bus->pulses - pulses, 1U);
+		KUNIT_EXPECT_EQ(test, bus->prepares, 2U);
+		KUNIT_EXPECT_EQ(test, bus->unprepares, 2U);
+	}
+}
+
+static struct kunit_case i2c_recovery_test_cases[] = {
+	KUNIT_CASE_PARAM(i2c_recovery_test, recovery_gen_params),
+	{}
+};
+
+static struct kunit_suite i2c_recovery_suite = {
+	.name = "i2c-recovery",
+	.test_cases = i2c_recovery_test_cases,
+};
+
+kunit_test_suite(i2c_recovery_suite);
+
+MODULE_DESCRIPTION("KUnit tests for generic I2C bus recovery");
+MODULE_LICENSE("GPL");
