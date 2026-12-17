Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.128.198.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514948;
	b=pIHS7hPRZZsEzKxgTCt3YHLI3OD97r4W07kFvlwmPN9RGnIVtuinS+DD5sAZ5LhibPqT
	 BhaLFtYvbVCsL6zyw5TXcCv6WlHdDk8xQ7DPot4g+SwvOa5yUeolOZpFPSJN5zbzbeSqP
	 8PH4u//r46yZoEpDgI7GGcNy8qwcxsJBPG1yVU1KOMJyydTfggeH7ZVW2yD0j6OblsgLK
	 YSMRYXMruBS7a/cGRuhZ7HLON68UHkg01mu3gDlnMFZR7bBHvqhWwrFNnB6sNtlLjSysA
	 Vovl05JUzRmdkYEpUPk1OcUG1xSJINSRsnxDUk9yxjVNBuCHrrQHtIIKgzm8NmpFMLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514948;
	h=DMARC-Filter:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy:X-DKIM-Results:
	 X-DNSRBL:X-SPAM-SOURCE-CHECK:X-MAIL;
	bh=nnlwhEgmYWD8JL/gdEMyw3BnXoQvYZEbpvqnXihW6Xk=;
	b=Jfrc5qxNbD1WrSu1oZ0uH1Y4o5HNBFzDkoe4Kcmto5QvYBhk+ceUdN/Wcgvz/y941shP
	 4Tqf4qYye76BZpDQ2wXI7wXcr2NkVx8Zvk48plOUnXFMWaWcEam3DcW0+UFYC1452+aXF
	 9n5PkWA4LI4kCbg8k61n/C49yvv9GqkifcoZvkXXZ7mlz0SwPOkv70nnaFBzQY17OoxWu
	 1O/kSRjucjx6/0Bx0wDj2fnoNl2OgzRPWT0VE/AEXp5t40jJpqtmrVPbYHjBVQ7LLhHAP
	 mP4Aw9Ru/ZJgrSd7bthlMaAMFnbWKocn+rXXmOi7fzwKil9AIzF+oR9sIMWipvMfNXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andestech.com;
	spf=pass smtp.mailfrom=andestech.com;
	arc=none smtp.remote-ip=220.128.198.184
Received: from Atcsqr.andestech.com (atcsqr.andestech.com [220.128.198.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53545606A698;
	Thu, 17 Dec 2026 13:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53545606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andestech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andestech.com
Received: from mail.andestech.com (atcpcs54.andestech.com [10.0.1.154])
	by Atcsqr.andestech.com with ESMTPS id 6BHDfY0D036752
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 17 Dec 2026 21:41:34 +0800 (+08)
	(envelope-from cl634@andestech.com)
Received: from ATCPCS34.andestech.com (10.0.1.134) by atcpcs54.andestech.com
 (10.0.1.154) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.56; Thu, 17 Dec
 2026 21:41:34 +0800
Received: from swlinux02.andestech.com (10.0.15.183) by ATCPCS34.andestech.com
 (10.0.1.134) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.39; Thu, 17 Dec
 2026 21:41:34 +0800
From: CL Wang <cl634@andestech.com>
To: Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>,
        Palmer Dabbelt <palmer@dabbelt.com>,
        "Albert
 Ou" <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>
CC: <linux-i2c@vger.kernel.org>, <devicetree@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <linux-riscv@lists.infradead.org>,
        "Ben
 Zong-You Xie" <ben717@andestech.com>,
        Tim Shih-Ting Ouyang
	<tim609@andestech.com>,
        CL Wang <cl634@andestech.com>
Subject: [PATCH v6 0/4] i2c: Add support for Andes ATCIIC100 I2C controller
Date: Thu, 17 Dec 2026 21:41:21 +0800
Message-ID: <20261217134125.370158-1-cl634@andestech.com>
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
Content-Type: text/plain
X-ClientProxiedBy: ATCPCS33.andestech.com (10.0.1.100) To
 ATCPCS34.andestech.com (10.0.1.134)
X-DKIM-Results: atcpcs54.andestech.com; dkim=none;
X-DNSRBL: 
X-SPAM-SOURCE-CHECK: pass
X-MAIL:Atcsqr.andestech.com 6BHDfY0D036752

This series adds support for the Andes ATCIIC100 I2C controller, used in
the Andes AE350 platform and the QiLai SoC. The driver integrates with
the Linux I2C framework and supports:
  - Controller mode
  - Interrupt and polling transfers
  - Up to 256 bytes per message
  - Configurable bus speed

Changes in v6:
  - Rebased on andi.shyti/i2c/i2c-next (v7.4-rc7).
  - v1 to v5 were posted by Ben Zong-You Xie. I am taking over the series
    and will maintain the driver.
  - dt-bindings:
    - Added required `clocks` property for the APB bus clock and updated
      the example.
    - Changed the maintainer to CL Wang.
    - Dropped Conor's Acked-by because of the new property.
  - i2c: atciic100:
    - Renamed the driver to i2c-atciic100.c, the Kconfig symbol to
      I2C_ATCIIC100 and the function prefix to atciic.
    - Made the i2c_algorithm const.
    - Selected REGMAP_MMIO.
    - Reset and set up the controller before requesting the IRQ and
      adding the adapter, and disabled the controller on unbind.
    - Disabled the interrupts and waited for the IRQ handler at the end
      of every transfer.
    - Reset the controller on errors.
    - Replaced the spinlock with synchronize_irq().
    - Handled the FIFO according to the transfer direction and bounded
      it by the remaining length.
    - Sent a STOP only after the last message, so combined transfers use
      a repeated START.
    - Programmed the bus timing from the APB clock and the
      clock-frequency property.
    - Dropped SMBus Quick (zero-length messages are not supported).
    - Checked the return value of the regmap calls in probe and in the
      transfer path.
  - MAINTAINERS:
    - Renamed the entry to ANDES ATCIIC100 I2C DRIVER and updated the
      file path.
    - Changed the maintainer to CL Wang.
  - riscv: dts: andes: qilai:
    - Added a 100 MHz APB clock and referenced it from the I2C node.

v5:
  - https://lore.kernel.org/all/20260811-atciic100-v5-0-1d306c21dba3@andestech.com/
v4:
  - https://lore.kernel.org/all/20260330-atciic100-v4-0-d40822f63e4e@andestech.com/
v3:
  - https://lore.kernel.org/all/20260128-atciic100-v3-0-8c002fcc2bb4@andestech.com/
v2:
  - https://lore.kernel.org/all/20260122-atciic100-v2-0-7559136d07cf@andestech.com/
v1:
  - https://lore.kernel.org/all/20250207021923.2912373-1-ben717@andestech.com/

Ben Zong-You Xie (4):
  dt-bindings: i2c: Add support for Andes ATCIIC100
  i2c: atciic100: Add ATCIIC100 I2C driver
  MAINTAINERS: Add entry for Andes ATCIIC100 I2C
  riscv: dts: andes: qilai: add I2C controller

 .../bindings/i2c/andestech,ae350-i2c.yaml     |  51 ++
 MAINTAINERS                                   |   6 +
 arch/riscv/boot/dts/andes/qilai.dtsi          |  14 +
 drivers/i2c/busses/Kconfig                    |  12 +
 drivers/i2c/busses/Makefile                   |   1 +
 drivers/i2c/busses/i2c-atciic100.c            | 593 ++++++++++++++++++
 6 files changed, 677 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/i2c/andestech,ae350-i2c.yaml
 create mode 100644 drivers/i2c/busses/i2c-atciic100.c


base-commit: 7b3612147f0d23c50b2c4dd6d4fd2b02996d0b39
-- 
2.34.1

