Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797809025;
	b=ECsynnsj5+zDY+z1DkBhSUgzcCpAX1EkOn8aHgvbpA3EbsW3/eeDkJLAZO+/1X8ELGzU
	 w7kUEhNxotEfZ0uYMj5euosur7WrMWmsdJ4u289DVOUKNdBcv/RomGBEMnaP+2yx3I8mF
	 QTb/sgcreYF7UuQO95GhbnHBKf22TFC+J0xrdmh45a9yOtkSw5yN6PzXaMlfKfR4rlD3Q
	 kIOcx2qE4FbWTtvwrNoYPwbkL7ymABSBTadjxUnSUmMIrDxwPg+MyY5Og7iIcTZiOJi64
	 IrR+dfTNBn+aSa3WrKhH5JBpLqYMmF02smeIVVkHJ2k/xWmJFomj+YSJd8SJV0y33Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797809025;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Provags-ID:
	 X-Spam-Flag:UI-OutboundReport;
	bh=ChNDZhLCNOMaOrLF62gNftJIGY3i+mF+TzEa1jPi4ws=;
	b=AQagRftmNQd6Vwx1HqkScBqMEf5eltrl/KTAr3OlMWwek5fA7lvPq5NC3sK17zuwr3EC
	 qOsyfwiU+i1vXkSiYPt3Bs1FsdJtT1zaeM8e+mvsJLlWPBlK/96m0GKMcAf7tREFn8mm8
	 sSJa5qCrrd03tCnzIg0L1jJot5sxV5JWfqBT+exikJOtJspe6OMqlWMcHskRpddggMYc3
	 QwXoIdvBFaTX1ANYKB6OQKNwIAG/Nh9J4HzKW3AFBMvacWlCMCKNt10ddhCp/vVcK6vrC
	 DtRxgj1UhJjopnG6xQQYGuQB1R4f8rEEsbc0oaBOO9jhqyeAs7L/DH7eFL2SiYkqnBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jonasjelonek.de;
	spf=pass smtp.mailfrom=jonasjelonek.de;
	dkim=pass header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=hTmy6IIL;
	arc=none smtp.remote-ip=212.227.126.130
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A69A3606A686
	for <linux-i2c@vger.kernel.org>; Sun, 20 Dec 2026 23:23:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A69A3606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=hTmy6IIL
DKIM2-Signature:  i=1; m=1; t=1797809022;
 mf=PGpvbmFzQGpvbmFzamVsb25lay5kZT4=;
 rt=PGxpbnV4LWkyY0B2Z2VyLmtlcm5lbC5vcmc+;
 d=jonasjelonek.de;
 s=s1-ionos:rsa-sha256:WN9sNtM10jLXhv+gDsVkKTAdpS9f
   I6/pJNAFK1FrWM2VSi1zwKV5sTpx6AceRITULdPWIeKaIggR5g8ogHD7zAg72nXo883NmoeoZIt
   rcfIQQw9o40Bs0D1LzsxHONSQo0F5UNDbGzAiV5o7WRZ2n7MQ32f1kEvTx725ifWcfrnE1L+Fid
   RlAvdaaMyiD3eeKmdbrEraLwhf1P1tMdmWNqGFfUVkTvhDNc7K+nhgyVRRxLqSGnDwQoNlaJodr
   PElH+cFABSbXpxtfpie61k7CenRmwU1Z6F5arJBtFY2Diw4bUwfhWRPvEHN7P2G30kjizP84lN4
   Irud9zghvMkbww==;
Message-Instance:  m=1;
 h=sha256:
   RkajGvED+8W7RXZHa7CzGPdwZyRX4xq++fgIb+E/Xt4=:
   +n4HHYn74/+9QnRemNfD4vb3Pu3xDg11UBURRXMzYtA=,
  sha512:
   1Qzm3rWXoYU8bI+ANSde5lygVly0mDqHUhEk40B+lcMO2d/KBjdRnnWGejO6qY6lTL+Hvb2/lOWjShwFOmL5Cw==:
   NhuSGXvnf9EIIJfM7p46Zh5H0aKKQUphSkrJmbFvUu0r1EBQ4x0xeAe0oLiI1and090zm1gmqv82TTSdYybuTw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jonasjelonek.de;
	s=s1-ionos; t=1797808993; x=1798413793; i=jonas@jonasjelonek.de;
	bh=ChNDZhLCNOMaOrLF62gNftJIGY3i+mF+TzEa1jPi4ws=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=hTmy6IILfLBDdcUgKoPcKHgZ7TY/HFL117peXStIg7HBjiWx78GtKk+nOdVAVaTv
	 tSu0OO8t1cooY9PItjtRt59NLe7gK+um0fw6QFFoA4JDacmusc0tpQUGro05lNHZq
	 DFgDCZ+a/dJ5fCnb9PBsr+9dVPicGmpmf7tmE3QN15bzn5RMHfOJgdSVMCGzUSAIi
	 Qdy8wKpnVQdHMWmHw2MNtFcBsSUosScbRVwFue1O63LBYo1TdVV/EteLBWeMjCaUT
	 C12ajCKtsr4YHjp1sfDlAqmkgtueE1aQbh648jqkqo48MnVJgchIqQOKs7/9uzfDW
	 QpmQ8xUiaZObOKOv0w==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue012
 [213.165.67.97]) with ESMTPSA (Nemesis) id 1M3VAI-1xfyD52KNm-002DRo; Mon, 21
 Dec 2026 00:23:13 +0100
From: Jonas Jelonek <jonas@jonasjelonek.de>
To: Chris Packham <chris.packham@alliedtelesis.co.nz>,
	Andi Shyti <andi.shyti@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jonas Jelonek <jonas@jonasjelonek.de>
Subject: [PATCH v2 0/6] i2c: rtl9300: add support for the RTL9330 family
Date: Sun, 20 Dec 2026 23:22:59 +0000
Message-ID: <20261220232305.2548219-1-jonas@jonasjelonek.de>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:y7WQAy0Dh/KmTQ6G/hZadRaMAakK9HX5T04yKcW4MvmvcjbgWDl
 IbDeHp3hm3SI0WhLiEpbe7n2V68B4qHLHIaKCX71bZMqj+DbDzp3/WJTaxgOQ/l8YIL1da/
 k8Iz+8V08NxkTHbYmWv3RRVu10z45fST6mCvDWUcTcYRC/yorEtBVNevRNN0AmFYzwLCpvY
 b+Y39ufde94ISxwTk0pbg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:bR97SJKxfgA=;6ECXBheRDNA7Vc8QD3E/UkbFrcP
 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

This series extends the Realtek I2C driver to support the RTL9330 family.
These SoCs have four independent I2C masters with dedicated SCL/SDA pairs.
Each master is represented by a controller node with its clients directly
below it, unlike the SDA-channel layout used by the existing variants.

The series is organized as follows:

  1. Select the required syscon support so that the driver does not depend
     on unrelated configuration options enabling syscon and regmap.

  2. Initialize the hardware before registering adapters, since adapter
     registration can probe clients and initiate transfers immediately.
     Initialization errors are also reported before exposing adapters.

  3. Extract adapter registration into a shared helper so that both the
     existing channel-node layout and the new direct-bus layout can reuse
     the clock and adapter setup.

  4. Remove unnecessary casts from the OF match table. Its data member is
     already const void *, so the driver-data pointers need no casts.

  5. Add a separate RTL9330-family binding for the direct-bus layout,
     leaving the existing binding unchanged. Describe each master's two
     control registers, memory-address register and data buffer as four
     ordered switch-core-relative ranges. Add RTL9332 and RTL9335
     compatibles with an RTL9330 fallback and document the supported
     clock frequencies.

  6. Add the RTL9330 register layout, per-master data-buffer addressing,
     direct-bus registration and clock configuration for 50, 100 and
     400 kHz. Validate all four register ranges and their sizes against a
     complete master layout before controller initialization, and use the
     matched data-buffer address. Propagate clock-configuration errors
     and allow the driver to be selected under ARCH_REALTEK.

The existing SDA-channel layout is retained for the other variants.

I am adding myself to the existing driver MAINTAINERS entry to maintain
the RTL9330-family support and am listed as maintainer of the new binding.

Tested on RTL9335. Additional verification:
- Driver object builds on x86-64, ARM64, ARM32 and big-endian MIPS with
  W=3D1 and KCFLAGS=3D-Werror.
- Binding and example validation with dtschema 2026.6, including targeted
  processed-schema checks rejecting incorrect register and buffer sizes.
- 313 isolated initializer tests with mocked OF and controller APIs,
  including all 252 mixed-master register combinations.
- All six patches pass checkpatch without errors or warnings.

AI assistance was used for parts of the driver, binding, documentation
and validation.

=2D--
Changes in v2:
- Add a prerequisite fix selecting MFD_SYSCON so that syscon and regmap
  support are available independently of unrelated configuration options.
- Add a Fixes tag to the initialization-ordering fix.
- Introduce a separate RTL9330-family binding, leaving the existing
  RTL9301-family binding unchanged.
- Describe all four register ranges per master, with explicit ordering
  and sizes (4, 4, 4 and 16 bytes), instead of only the MST_CTRL_0 offset.
  Document switch-core-relative addressing, with one address cell and
  one size cell in the parent, and require the I2C bus cell properties.
- Validate the complete register layout and resource sizes before
  controller initialization, rejecting inconsistent master resources.
  Use the matched layout's data-buffer address.
- Add myself to the existing driver MAINTAINERS entry for RTL9330-family
  support and as maintainer of the new binding.
v1: https://lore.kernel.org/all/20261214103439.870334-1-jonas@jonasjelonek=
.de/

=2D--
Jonas Jelonek (6):
  i2c: rtl9300: select required syscon support
  i2c: rtl9300: initialize hardware before registering adapters
  i2c: rtl9300: extract adapter registration helper
  i2c: rtl9300: remove unnecessary casts from OF match data
  dt-bindings: i2c: add support for Realtek RTL9330 family
  i2c: rtl9300: add support for RTL9330 family

 .../bindings/i2c/realtek,rtl9330-i2c.yaml     |  96 ++++++++
 MAINTAINERS                                   |   2 +
 drivers/i2c/busses/Kconfig                    |   5 +-
 drivers/i2c/busses/i2c-rtl9300.c              | 225 ++++++++++++++----
 4 files changed, 286 insertions(+), 42 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/i2c/realtek,rtl9330-=
i2c.yaml


base-commit: 38feee41d117c94c2450b7b44bd748366ee424ad
=2D-=20
2.53.0
