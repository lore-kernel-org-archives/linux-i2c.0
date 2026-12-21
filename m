Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873847;
	b=KHjqjTt9tFk12k/yXvpH1TJXJYkoD6JLGzj8qLMwU+n4HKQ47OCAWkWy17X8ie4iakaN
	 PlHdMxlJ8VXuSUEBYZmOTtR7T1SP8hoAJXIKlCDk5n+3KKog468cLOVizDWw2zDKV1Xrf
	 cMCcYkRgTlD5MusIjR+JCMNdW/ooLMq9OwWPruArDHo17sfPmzH8a40pW7n/lYIY35dwO
	 hX8B8H4afE5NgBFaE4ZSEocJPW31hcNx2wt5cAFzSEqaFmy2kdp6i8ISIOAx6ypWfYwjx
	 OJSDMDk11/6eALgjEBnIHqJaeGlqRQavSXWFO8DWHWMKOMdsnOBIc/Aoqtmmk1fv5zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oovwGNEbm04Jgs1EXR442PFoM22okVArKSyQ6631M6c=;
	b=EU+rw2NqbUds6uV1Qxd8UE6EeIF9bTql3pRbml97Z2xdwRVa948r+1pU7tLTVsBcI+Ds
	 zK+o+yDgTSdz3R+GifbH/pT5nA8zQv924wytnSS1i1Rx4QD3IQQvTF2a0iiYlV/f/H1XU
	 2QYY8WpscJTT7CftIsO0YQjglYr3QJnpAIVE8Qsg0s9JrlWkSTpnaz0/d7oJN38C4nNdV
	 +6IPhYuESi6DD5qCqpvi+edLlCVUhbjJEUr8PPoKbmDju9TqP2NM55vPg/NLZ6n0NUkpM
	 SNff6slXrlu2Ih+Tm4dff0+6Ni/XU3TAX/y85CDn66qVtY+3kwkKGKWdVIZDX1EmNKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pOOEe/GJ";
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07B3460C0476
	for <linux-i2c@vger.kernel.org>; Mon, 21 Dec 2026 17:24:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07B3460C0476
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pOOEe/GJ
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso1876675a12.3
        for <linux-i2c@vger.kernel.org>; Mon, 21 Dec 2026 09:24:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797873845; x=1798478645; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oovwGNEbm04Jgs1EXR442PFoM22okVArKSyQ6631M6c=;
        b=pOOEe/GJbVeGHV/NnaWnn1PbHmmx9YU7ZmnxyxfcKVxka2RLnszzbHsqjOXJqz6H1Q
         S9GpHV1KI4KXigfiAhZEC2zc8CP+PQENUH9bAK2OxVNS/1Vg7trDSyppHV1JWZQOno3W
         UzuqWFJ331wHGz3Ms8DeeJ86LUUpcehpVJrY9dUpv9U2HyOqD0wjznLkbUDJgb5Gatg1
         i3NrYpNBrJnO21ffuzQizUugv33U3NV0nIn2n24fY1Hlbf+7Dggw56YZ+tIOIFunIP61
         2auTLXmOvXPkKMh1pFZxoDLbrYcf70c+8Ino6g1BL7IJU3FheTeY5X/LQ6cpIvxwTyFI
         kMow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797873845; x=1798478645;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oovwGNEbm04Jgs1EXR442PFoM22okVArKSyQ6631M6c=;
        b=xKIIXKHq6CMdcw0v2Sv9k5ErrtX2M7rStx1x3SqntsMNH+T/e7B9RSGvls5YPNss0r
         GVFaoEAFYWHA7UgJ91ivaOLjGpsdcFmjRHQRJRvaYDKV26aF1ddnrK1SBppo2rw824HN
         KiR3V0nWhWpCZsH7pPbz0MJ4Wv1nTDd1Js1BSc4HRHu7Ocg641nTeqRRt2HEZXqgq302
         1igSX2yHmZP8NDBYalZmrqFC4qRWb9ycqoL2ae/rvD90OnB3n6OKw/6dLwiXK6Dc/+ri
         aeNV1whNnZ1/NMkCHkjEZ4KOxdL46ZFIG3evKcP3Iyu4hqytfVM3vbA9l8vqf7TPm93B
         RYIQ==
X-Forwarded-Encrypted: i=1; AL+hErF+zNdNZyyH7xiDgR+loW+DOdRNpi0BL4Hus+b+X+M57Jyq+QW4/p7WPHwXi6D0CAdoi6wwwa3ZT2g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGc6IbZNU6t0wpy/3YTDU1DzVhrrrx/L2tq8oJugHdXs+JXeQQQ
	u3SyUMZninSo6XuPvYMHXoXegFwN/kvc6JkYq9ljghis7vqyfVnJRnAK
X-Gm-Gg: AZFdTZeO6SCQxcTLaX1QJy3QLl52QreYl/l3HHK71ORBvmEHt4T1w6O/YAudnbQOQYR
	sC+N0lUwcghfhJPrHnJOJjEucsRUI2IWDDnJgx3oMjo/kUfRSQc7YzVrHAzpDdMTlqn/HNJKbwv
	1ady1gVioy/iPWg+zjlfwMbXLxK4CwyviR4jGK6/n7aJySty9fCP1AGG0qLpNpNItFpKKqmT/ao
	ciXhOcCtB38ZJzATgemUOR3LDIodhSHyNIS4D6sZiQ2hRZXmyQkgnh8lAxoA0WIpK7OcSXvgr1I
	OBh+DWuqN7L6MDwkqk4IZaTzz2g7/XPh0y2gxQH6SI5X1wUh2oX8sqxMOwH93jCB4Ts7TjBIVqL
	qvnY96uQxeCg1JO363PLHHyFR8pOOFY6bAsHTPWN9PEsOoIqIV4mcisnofd0x3Pcyl77WKZEPoO
	l4NJJZFRO7MVxMLnqirnLaIpq3BHDSOVQ/WBrGzjAYKa5IDNf/8N/nFowDWAMBY61Hk4DMeY9q+
	EboaPJo6+M7Qc0OwLDMKJ76ttYdexdmAa/H+1FjDvw7fkFICWYeeGwIHesySPi9SRaQ+UUShZ59
	FnSt9kDt4se1SkAkKJ8XcRAA3qnMTH3istj+pxyratlP2vBqQlOHK0Hk/VoZ8T9wE9i2rO0usQd
	dn4/0AJ3L4RYp7ok=
X-Received: by 2002:a05:6a20:3d0d:b0:423:25d:dc3e with SMTP id adf61e73a8af0-42cb808086dmr7529092637.71.1797873845213;
        Mon, 21 Dec 2026 09:24:05 -0800 (PST)
Received: from localhost.localdomain ([182.8.41.239])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce434e9e5ecsm2516541a12.26.2026.12.21.09.23.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 09:24:04 -0800 (PST)
From: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Igor Korotin <igor.korotin@linux.dev>,
	Danilo Krummrich <dakr@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andi Shyti <andi.shyti@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Mark Brown <broonie@kernel.org>,
	Joshua Crofts <crofts@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Markus Probst <markus.probst@posteo.de>,
	Bruce Robertson <brucer42@gmail.com>,
	Shuai Liu <847807867@qq.com>,
	linux-iio@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v9 0/4] iio: position: add Rust driver for ams AS5600
Date: Tue, 22 Dec 2026 00:23:53 +0700
Message-ID: <20261221172358.4635-1-muchamadcoirulanwar@gmail.com>
X-Mailer: git-send-email 2.50.0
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

This series adds a Rust driver for the ams AS5600 12-bit magnetic rotary
position sensor. It also adds fallible I/O, SMBus access, and the IIO
abstractions needed by the driver. The driver exposes raw angle and scale
through IIO sysfs.

The internal I2C register interface remains an interim approach while Rust
regmap abstractions are unavailable. Following the RFC v7 discussion [1],
the long-term plan is to migrate drivers like this to regmap to avoid
duplication, using this internal interface only until Rust regmap support
lands. Feedback from I2C and Rust maintainers on this approach is still
welcome.

Thanks to Andy Shevchenko for the v8 review feedback, Joshua Crofts for
the MAINTAINERS suggestion, Igor Korotin for reviewing Patch 2, and
Markus Probst and Bruce Robertson for testing Patches 1 and 2.

[1] https://lore.kernel.org/all/20261128235858.39e8e5f6@jic23-hlaptop/

---

Previous version:

  v8: https://lore.kernel.org/all/20261201165508.39336-1-muchamadcoirulanwar@gmail.com/

Changes since RFC v8:

- Patch 1/4: Add Tested-by: tags from Markus Probst and Bruce Robertson.
- Patch 2/4: Add Reviewed-by: from Igor Korotin and Tested-by: tags from
  Markus Probst and Bruce Robertson.
- Patch 3/4: Gate `pub mod iio;` on `#[cfg(CONFIG_IIO)]` to support
  modular IIO builds, drop the redundant `<linux/iio/types.h>` include
  from `bindings_helper.h`, and add `rust/helpers/iio.c` wrapping
  `iio_priv()` under `IS_ENABLED(CONFIG_IIO)` instead of accessing
  `priv_` directly.
- Patch 3/4: Add `IIO RUST SUPPORT` and update `IIO SUBSYSTEM AND
  DRIVERS` in MAINTAINERS, make `IIO_VAL_*` constants private, derive
  traits on `IioVal`, and document its fractional value ranges.
- Patch 4/4: Drop `IIO=y` from Kconfig, align the driver descriptions,
  derive the angle mask and scale from sensor resolution and nano-scale
  PI, use `pin_init::zeroed()`, and add `drivers/iio/*/*.rs` to
  MAINTAINERS.
- All patches: Drop unreferred Link: tags from commit messages.

Testing:

Clippy and debug builds (`CONFIG_RUST_DEBUG_ASSERTIONS`) passed without
warnings on ARMv7 (`IIO=m`, `AS5600=m`).

Runtime testing was performed on a BeagleBone Black with an AS5600 on
i2c-2 at 0x36:
- Raw angle (including magnet rotation) and scale reads via sysfs, and
  ENODATA when the magnet-detected bit is clear.
- I2C bus disconnect returning -EREMOTEIO and recovering on
  reconnect, plus clean module removal while in bus error state.
- 10 concurrent readers, 20 unbind/rebind cycles with concurrent reads,
  50 rapid unbind/rebind cycles, and 50 module load/unload cycles.
- Module removal during active reads and with an open sysfs file
  descriptor, and writes to read-only angle/scale attributes rejected.
- KFENCE, UBSAN, lockdep, and kmemleak reported no issues (KASAN was
  disabled because 32-bit ARM selects `HAVE_RUST` only when `!KASAN`).

Muchamad Coirul Anwar (4):
  rust: io: add FallibleIoCapable
  i2c: rust: implement SMBus access via IoBackend
  rust: add minimal IIO subsystem abstractions
  iio: position: add Rust driver for ams AS5600

 MAINTAINERS                     |   9 +
 drivers/iio/position/Kconfig    |  11 +
 drivers/iio/position/Makefile   |   1 +
 drivers/iio/position/as5600.rs  | 201 ++++++++++++
 include/linux/iio/iio.h         |   6 +-
 rust/bindings/bindings_helper.h |   1 +
 rust/helpers/helpers.c          |   1 +
 rust/helpers/iio.c              |  12 +
 rust/kernel/bits.rs             |  29 ++
 rust/kernel/i2c.rs              | 243 ++++++++++++++-
 rust/kernel/iio.rs              | 522 ++++++++++++++++++++++++++++++++
 rust/kernel/io.rs               |  62 ++--
 rust/kernel/lib.rs              |   2 +
 13 files changed, 1080 insertions(+), 20 deletions(-)
 create mode 100644 drivers/iio/position/as5600.rs
 create mode 100644 rust/helpers/iio.c
 create mode 100644 rust/kernel/iio.rs


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.50.0

