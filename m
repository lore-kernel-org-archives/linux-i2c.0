Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798237609;
	b=dkM7pLSqWqsfZJ+qK4WSNHbMRNIzhUSOk0JMmPe7wtBHFgKbkH7x+N+TR09hdz+dBN0e
	 Pf5DEzZcNgj/x7QQy/engI3HZKCckUGCPb8hhA27OvkxwLDmUXZ9U0ufAkWjLrtY707tg
	 6UtS4NhGDp3tqBtgFvQdD/bBfoJpTvzAyfLiuDME09VZAVLC98z6NL1FWfgxfBqpIrGXd
	 HM5OoEGqZ5z2XkJdGConUqjuABauDIP2bVt8hOaEAh7YXdVYv7m1EVnRdKUt0Zd2xJ0LU
	 +FaWeFajnteXnCPT1lJ18Y30GBFcPVv9TctKmv/90lEHLaeJ0xcG9CL5m+T2NtJ1KQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798237609;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Provags-ID:
	 X-Spam-Flag:UI-OutboundReport;
	bh=dz5gM1/jHF/QmwaU5ssRQUEj+dK9AQrL4YjChbo2TuM=;
	b=u4wWLdoaHYZiU0YpudPgof2UnVnyg/3+run40dOP9O+W/7iI+88Y3JTq3MeQCYoMpp9R
	 QYsyH5/eo0t4gVx7sHl2LrG4qFyPoe1vUQ0iUWxDhdcHOnvqsdZT6yJL+EyFlkE0ip4RQ
	 XunD/V9R6SWJiwrEBJtODnMcaonfQ3q4hWF97aredmFMMDa63C852nGY5QFilvDBxMM1g
	 o4FzgR9dNMVPJJ8WpAVYqYltd4zcNtAH9YijOChLvgHgPlpwBdHlMZrZZQbnWcbY+ZoM1
	 FGYuNGqIKxNAwrl7JEjoxchGL5mCRtWHQ7j2t0+aq74t4PlZb5QXbynV5wTrVCsJXaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jonasjelonek.de;
	spf=pass smtp.mailfrom=jonasjelonek.de;
	dkim=pass header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=NFMMxlsS;
	arc=none smtp.remote-ip=212.227.126.187
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.187])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90A33606A31A
	for <linux-i2c@vger.kernel.org>; Fri, 25 Dec 2026 22:26:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90A33606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=NFMMxlsS
DKIM2-Signature:  i=1; m=1; t=1798237606;
 mf=PGpvbmFzQGpvbmFzamVsb25lay5kZT4=;
 rt=PGxpbnV4LWkyY0B2Z2VyLmtlcm5lbC5vcmc+;
 d=jonasjelonek.de;
 s=s1-ionos:rsa-sha256:njJsULN+90mtcMeYPofjju+5fm3V
   UVQ3FwbrJl+v1fXH/oJxEfBAa/QjEM7k4wVuIBqRWGESvG/kxLPTi06n6xUI7g5Nciv8HjhdsRV
   yj9dHXjzEU7aa3i875okzAqbOi2nCgNI69Q3Pjx/q/ZAzWhzTC+oFNOFBb/qJfG0VGTDQwZDCxP
   J1yNV3O1qKmxa8t147+6gVf2UIAKjcxqGpWGCyPZVEj0NyTtYIZQp1A3vdDWdj96gKlayvmsfv3
   KBoXDEDATV7mQn1ZXH40TWzD1Q3mnKb6hVAb9gBk64Q2g033wltJsPusaRzPNefSErYw47Hmjkd
   7+8AmEQ/FGa1lA==;
Message-Instance:  m=1;
 h=sha256:
   BLizS/GuVqoJHyOEDuMemEYhskPHlgSG8XyEahc392k=:
   Jufve4LLMOzwobXzYaGVOsy03TwnQA/OozJh+AFejbY=,
  sha512:
   uq6jPxb6WkBPwa2V1RBzw7FefEqfM+fXqtqsxhhd/kmYL7gGYlWj8I5cNFI8WJQLcCeX70xfmpvfIxuPpkI5UA==:
   058WYmcik84Ur66T9upnxepeorPKTe3ArNRp2aWYQnM0AnZpAVSsYji851pLHXdwPc2VEZ3L6j7qcrbXyh2Dkg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jonasjelonek.de;
	s=s1-ionos; t=1798237584; x=1798842384; i=jonas@jonasjelonek.de;
	bh=dz5gM1/jHF/QmwaU5ssRQUEj+dK9AQrL4YjChbo2TuM=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=NFMMxlsSjt0XurEJThIGD1rHIUJmFQywOeutDbS90ZImj8qZtifmxpEtGvnoe5dD
	 8aH4uTOU71XneDSaUj7xNZ0ROhyx3c18jcDgIAEtAjfXnm2qizcnqTl6kxcgwHR2r
	 57iVKGeN/euqTkI7tW16sUcip+JjRYweK8zwzIqDdLsBdr2rdIdS4DtBUuBdwzYwV
	 VRc1m9Gvm0hsKFyrxNihbmGaB57o1eqRlqhbF86fNz1t0QpN7PhlRaz0PgOcYX7zh
	 NLJbqVIpDK8cQ/h/86dbSCUleu1a+tPdyMImnROe6w4yeeJWOkhpCqB5BDiaYczhV
	 3gBp2IoCW6K0NVPWjQ==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue012
 [213.165.67.97]) with ESMTPSA (Nemesis) id 1M9ZRc-1xkX7k17fI-008H6H; Fri, 25
 Dec 2026 23:26:24 +0100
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
Subject: [PATCH v3 0/9] i2c: rtl9300: add support for the RTL9330 family
Date: Fri, 25 Dec 2026 22:26:02 +0000
Message-ID: <20261225222611.470496-1-jonas@jonasjelonek.de>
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
X-Provags-ID: V03:K1:Gq2JukUx+2S6cngRNOJgH4OOrcwzC3qDhTIcaINf/uvvLSACPjD
 McP8XOZ8EBl/b5Z4uiOqDaKL+grWnEoBsRCq7H/eltcf4msz8NkfPGCzjeFUZbHAsffNn4T
 3qaY/AXFns8GH0W1uNcXhbAY+nPmBjI8f4QSUYQn0kBRE6/k2+enFJ3PhBl7DR6TC04oKDl
 yKf3ifuodfR0LGHyo8PkA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:hBZxZqDK6sg=;4BnSypMa+1+fNmwmeq/lVZPfL7r
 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

This series extends the Realtek I2C driver to support the RTL9330 family.
These SoCs have one I2C engine containing four independent controllers
with dedicated SCL/SDA pairs. The engine is represented by one node with
four bus children identifying the hardware controllers. Clients and
clock-frequency belong below the corresponding bus child.

Patches 1-4 address existing driver issues and can be taken independently
of RTL9330 support. Patches 1-3 are functional fixes; patch 4 is a
non-functional const-correctness cleanup. Patches 5-9 prepare the shared
driver and add the RTL9330-family feature.

Fixes and cleanup (patches 1-4):

  1. Select the required syscon support so that the driver does not depend
     on unrelated configuration options enabling syscon and regmap.

  2. Initialize the hardware before registering adapters, since adapter
     registration can probe clients and initiate transfers immediately.
     Initialization errors are also reported before exposing adapters.

  3. Skip disabled bus nodes, restoring the available-child traversal used
     before the fwnode-to-OF conversion. Keep adapter registration
     consistent with the available-child count used for the channel limit.

  4. Remove unnecessary casts from the OF match table. Its data member is
     already const void *, so the driver-data pointers need no casts.

RTL9330-family feature support (patches 5-9):

  5. Extract adapter registration into a shared helper so that controller
     discovery can evolve without duplicating clock and adapter setup.

  6. Separate controller state from shared device resources. Each
     controller owns its register fields, buffers, channel-selection state
     and transaction lock; the device retains the regmap and clock.

  7. Prepare the shared driver for multiple controllers per device, using
     counted flexible arrays, hardware controller IDs and separate control
     and data-buffer strides. Initialize controller contexts before
     registering adapters and propagate clock-configuration errors.

  8. Add a separate RTL9330-family binding, leaving the existing binding
     unchanged. Describe the engine's complete 0x74-byte register block
     at switch-core-relative offset 0x1000 and bus children numbered 0-3.
     Add RTL9332 and RTL9335 compatibles with an RTL9330 fallback and
     document the supported bus frequencies.

  9. Add the RTL9330 register layout and callbacks, selecting four
     controllers with one bus each through variant data. Configure the
     supported 50, 100 and 400 kHz divider encodings and allow the driver
     to be selected under ARCH_REALTEK.

The existing SDA-channel layout and DT ABI are retained for the other
variants. RTL9330 controllers have independent transaction locks, allowing
transfers on different controllers to proceed concurrently.

I am adding myself to the existing driver MAINTAINERS entry to maintain
the RTL9330-family support and am listed as maintainer of the new binding.

Tested on RTL9335 with successful client communication on controller 0.
Controllers 1-3 register adapters, but scans found no responding devices.
Their board routing is unknown and the signals were inaccessible for
measurement. Simultaneous successful transfers across controllers have not
been verified.

AI assistance was used for parts of the driver, binding, documentation
and validation.

=2D--
Changes in v3:
- Add a separate preparatory fix restoring available-child traversal so
  disabled bus nodes do not register adapters and counting matches
  registration.
- Represent RTL9330 as one engine node with four controller bus children,
  rather than separate compatible-bearing nodes with four ranges each.
  Put clients and clock-frequency beneath the corresponding bus child.
- Describe the complete register block as <0x1000 0x74>, including the
  slave-control register, which the driver leaves untouched.
- Replace RTL9330-specific register-layout validation with the shared
  register-base path and variant-provided control and data-buffer strides.
  Derive register addresses from hardware controller IDs, preserving
  correct addressing for sparse or disabled bus children.
- Add two preparatory commits separating controller state from device
  resources and introducing generic multi-controller support. Keep the
  final support commit limited to RTL9330-specific additions.
- Initialize all controller contexts before registering adapters, ensuring
  controller resources outlive adapters and clients during teardown.
- Keep transaction locks per controller, not per engine, and use counted
  flexible arrays for controller pointers and channels.
- Move clock-configuration error propagation into the shared preparation.
- Move the OF match-data cast cleanup before adapter-helper extraction.
- Drop the unused optional clocks property from the RTL9330 binding.
- Use four-space indentation in the binding's DTS example.
- Rebase.
v2: https://lore.kernel.org/all/20261220232305.2548219-1-jonas@jonasjelone=
k.de/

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
Jonas Jelonek (9):
  i2c: rtl9300: select required syscon support
  i2c: rtl9300: initialize hardware before registering adapters
  i2c: rtl9300: skip disabled bus nodes
  i2c: rtl9300: remove unnecessary casts from OF match data
  i2c: rtl9300: extract adapter registration helper
  i2c: rtl9300: separate controller state from device resources
  i2c: rtl9300: prepare for multiple controllers per device
  dt-bindings: i2c: add support for Realtek RTL9330 family
  i2c: rtl9300: add support for RTL9330 family

 .../bindings/i2c/realtek,rtl9330-i2c.yaml     |  99 +++++
 MAINTAINERS                                   |   2 +
 drivers/i2c/busses/Kconfig                    |   5 +-
 drivers/i2c/busses/i2c-rtl9300.c              | 418 ++++++++++++------
 4 files changed, 396 insertions(+), 128 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/i2c/realtek,rtl9330-=
i2c.yaml


base-commit: 111c5758f04db99006081b2d7401fc5278d7e0a1
=2D-=20
2.53.0
