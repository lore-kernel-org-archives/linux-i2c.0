Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.150.161.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124411;
	b=T9pL3Mz2819VVHO8JYdI+dnsRTXplb9vwBwCgTmXbGOCqfsccxfyBHUkiBvARGcvNDoV
	 VqCKo11nqiDgyzbryLP7ixyv3c7/NIA5/Mnmu0GGh2N/2rkEO2Pkw10APjiD8rui+QPwq
	 uHGZvQolefbJJOtFpH3fQ8H/A8+5o3PktCt8sxwBq854HsY/lPqsE/HuMIn2goEmI8Mqt
	 BnKW+rLVwEk7mrHvzsvv1hItnlq+jQAUoYaekt1a0w29VS71KMvOSmpSuneOxrHvcEGHd
	 M3MNxpCfmqSZc/iWwCuQX+3SKbpvdaYfiNHgrQsR9aUzWetc36PaKb8DdUzk+m/FsMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124411;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-OriginalArrivalTime;
	bh=egwyE22GYcVSKwxx8RDomzKB17P67BJ+qfj0w8XonhA=;
	b=bi0I25xzDhDgi4cdIQlhWlhVr/vLtL6u95oeRp6Vgmf7O7xIqWbK+DxJtbLQYyFwov5R
	 Atbeitz9rNgcjgcrVPCcjwmcd6x6xhQn8P1eX25v4vpFqjq96QD5NlTaq5lRHZv0gd+LN
	 yXZIz1yYXGIVwCpArsUNyyRsRS8qnEZqwZOf+rfCb3VtAQRIM1NYudmSFRnLGOViPsyhA
	 5phdG0Hn2c82TMSRSgMEwwDKtWOXeiSzWtPadBrC6+Sv797nKvDMwYFGRKsG6DDDNQGYr
	 Ho+p2bmvJh4geRX9v1XfF8ajKBIYwoQ+N6jX+KCsi0SiJKtuYbA5A3/MVSFAZX9MGcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=einfochips.com;
	spf=pass smtp.mailfrom=einfochips.com;
	dkim=pass header.d=einfochips.com header.i=@einfochips.com header.a=rsa-sha256 header.s=NAESA-Selector1 header.b="BowXg7S/";
	arc=none smtp.remote-ip=216.150.161.27
Received: from naesa06.arrow.com (naesa06.arrow.com [216.150.161.27])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71F15606A31A;
	Tue,  1 Dec 2026 11:26:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71F15606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=einfochips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=einfochips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=einfochips.com header.i=@einfochips.com header.a=rsa-sha256 header.s=NAESA-Selector1 header.b=BowXg7S/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=einfochips.com; i=@einfochips.com; l=1360; q=dns/txt;
  s=NAESA-Selector1; t=1796124411; x=1827660411;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=egwyE22GYcVSKwxx8RDomzKB17P67BJ+qfj0w8XonhA=;
  b=BowXg7S/Sj1c/0fpibZlxgJonp7ZfJiJnIgVgL9Y8VRah+PcM9JTmyYp
   63r+2ulhzo4m8m/AmbhnaakZTyRxJUDh46cglT+e3EVncUEpIBIbL6dTW
   0ZdR30Bv9j3ImAEK6NY1nMVuVSzqVwkzsyDVHRew/4kW9GqHMo+eqDdwA
   ECPtmu/kz/8VooEjzo1I8ZV+EDhOrFEMv/Mo5DU8tL6sSAE5GYVk916Uo
   rB7hCquSbkFll70jD+k+5FUBPpHVigz/KcWSKLSoVOzgh7f2qaQXSL2+h
   AM0xYguA8tigFOs1y1RXS8BRq+Aq0d+RLMB2w23Q8bEqR/OpJdq0BaPFr
   Q==;
X-CSE-ConnectionGUID: E03kLLj8Sd+Bu41GZt4LMA==
X-CSE-MsgGUID: Zi34aD51SWumV3xJmrom0g==
X-IronPort-AV: E=Sophos;i="6.27,244,1787032800"; 
   d="scan'208";a="70283488"
Received: from unknown (HELO eicahmirelay01.einfochips.com) ([10.100.49.50])
  by naesa06out.arrow.com with ESMTP; 01 Dec 2026 04:26:43 -0700
Received: from AHMCPU1888.localdomain ([172.25.5.100]) by eicahmirelay01.einfochips.com with Microsoft SMTPSVC(10.0.20348.1);
	 Tue, 1 Dec 2026 16:56:41 +0530
From: Pinkesh Vaghela <pinkesh.vaghela@einfochips.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Andi Shyti <andi.shyti@kernel.org>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	Mervyn Pretorius <mervynpretorius.oss@gmail.com>,
	linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	Min Lin <linmin@eswincomputing.com>
Cc: Yulin Lu <luyulin@eswincomputing.com>,
	Samuel Holland <samuel.holland@sifive.com>,
	Darshan Prajapati <darshan.prajapati@einfochips.com>,
	Pinkesh Vaghela <pinkesh.vaghela@einfochips.com>,
	Pritesh Patel <pritesh.patel@einfochips.com>
Subject: [PATCH v6 0/7] riscv: eswin: eic7700: Add support for clocks, resets, pinctrl, HSP bus, I2C and watchdog
Date: Tue,  1 Dec 2026 16:56:34 +0530
Message-Id: <20261201112641.493136-1-pinkesh.vaghela@einfochips.com>
X-Mailer: git-send-email 2.25.1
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
X-OriginalArrivalTime: 01 Dec 2026 11:26:41.0437 (UTC) FILETIME=[D671DCD0:01DD8186]

Changes in v6:
- Rebased the patches to master branch of linux-next tree having
  latest tag: next-20261130.
- Patch 3/7: include eic7700-pinctrl.dtsi from eic7700.dtsi (instead of
  from the board dts) so the SoC dtsi is self-contained, since the I2C
  nodes reference pin states defined there. Also remove
  eic7700-pinctrl.dtsi from board dts file.
- Removed stray new line after aon_i2c1 node in SoC dtsi file.
- Added "Tested-by" tag of "Mervyn Pretorius" for Patch 1, 2, 4 and 7.
- Link to v5: https://lore.kernel.org/all/20261015125454.1381941-1-pinkesh.vaghela@einfochips.com/

Pinkesh Vaghela (1):
  riscv: dts: eswin: add hsp bus node

Pritesh Patel (5):
  riscv: dts: eswin: add reset generator for EIC7700 SoC
  riscv: dts: eswin: add clock generator for EIC7700 SoC
  dt-bindings: i2c: dw: add ESWIN EIC7700 SoC I2C controller
  riscv: dts: eswin: add I2C controller support
  riscv: dts: eswin: add watchdog support

Yulin Lu (1):
  riscv: dts: eswin: eic7700: add pinctrl support

 .../bindings/i2c/snps,designware-i2c.yaml     |    1 +
 .../dts/eswin/eic7700-hifive-premier-p550.dts |   90 ++
 .../riscv/boot/dts/eswin/eic7700-pinctrl.dtsi | 1065 +++++++++++++++++
 arch/riscv/boot/dts/eswin/eic7700.dtsi        |  256 ++++
 4 files changed, 1412 insertions(+)
 create mode 100644 arch/riscv/boot/dts/eswin/eic7700-pinctrl.dtsi

-- 
2.34.1

