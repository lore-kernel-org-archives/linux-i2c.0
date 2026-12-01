Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.150.161.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124416;
	b=KsJSvUt3rXP60WX7FJ0QS8HjbJtEyUWdGO0Ej3bn/YI6TOIYMwzMhl4q9jMdyOskotjE
	 /anpJ0PwUlPMjcy7oNKGhyOTc95eVYwcEIGOD49u0HKev1RkiuXMlpTvtoLjB/dc1ct3J
	 xUk9B6S1Zl1dynihUcWJjNLdWT9jzi63R2kP+ZHyiCVHwvz0Merlp4Q+ADaNSEtVQ7EMH
	 +SZDjgdnKpz/wISzeS8oGTI6TsbJFn5pzdACPtAiJ/DjN4lxZT8fKPw7GuMAUy7CVjt/Y
	 7vF0qIdkwatwjuMN0I8vqDOizm+GidMAbsSdI534DaRVrxdcOmwMdfBiBx5vWgWp2pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124416;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-OriginalArrivalTime;
	bh=Q+GgvTM1dkxlVYmekd3gr3uY2fF1Bb6BfroMeUk0Hkw=;
	b=pdWIS7BuSuD9iniy6+pUDIRuWUjf75XAvDs+m6FHtuuH87M9AZv1v1HY0YkcdLSPe2Rz
	 Ge7tDijOmDdpvM7Y91D/eunrvN5nuFeMrVXPFLoE5TSVUpEc/ZVjWpWL2fRKQgkaukbhz
	 /NTz1fPv4ZmgSA8djzAEORpD/xzR+zZ8vbfL2tJXIJ0ZCsWrrKDPZuFst7+s0rKfRuXX1
	 eR8xLV7l7xgTQUuwBsbGjvd8CirbKg0A4E5GuncxQy4ILK4IKBI05/ncDdHiVgwjI63BA
	 ulIQh80BdHqErs832P0jF6Z0P0VpkUtOuTp/NvHgZBB65DhF1rdjHKFpTUdim441GMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=einfochips.com;
	spf=pass smtp.mailfrom=einfochips.com;
	dkim=pass header.d=einfochips.com header.i=@einfochips.com header.a=rsa-sha256 header.s=NAESA-Selector1 header.b=nWzjdyK8;
	arc=none smtp.remote-ip=216.150.161.27
Received: from naesa06.arrow.com (naesa06.arrow.com [216.150.161.27])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5730B60A260D;
	Tue,  1 Dec 2026 11:26:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5730B60A260D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=einfochips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=einfochips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=einfochips.com header.i=@einfochips.com header.a=rsa-sha256 header.s=NAESA-Selector1 header.b=nWzjdyK8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=einfochips.com; i=@einfochips.com; l=2173; q=dns/txt;
  s=NAESA-Selector1; t=1796124416; x=1827660416;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Q+GgvTM1dkxlVYmekd3gr3uY2fF1Bb6BfroMeUk0Hkw=;
  b=nWzjdyK8wM9k9HMmPCXgLAdiY8lnn3FDR3f1oZ8J/QBIin/nWb/jrv49
   7X+l3iW10943kdxLt4wdfpdPDuJxZwBmpCv/6c/LRysjO4Fj73qmvvXgB
   ZNGVrOpEZ1vOwN/2SoE5jmVhRzcjForOxF/wcgEeKfpoudKDhgRsR6Fat
   OImRo72n5DGjpoFjK3bmFNBtXxNADFBsM6EAVE9Vygb+DzAnemACiag4R
   dLDYJTlI+0rPTL2MgrlXiocJ+VAUjqsaSGyVt5I8nHqNngIJlnG46cv0d
   JahBv0fYa01VqZzwWa4iOstJu8fH+lTyqE3uPDU+IDr1f7emS/n45eW5w
   A==;
X-CSE-ConnectionGUID: bfljhOYFSXi498w7C0vEQQ==
X-CSE-MsgGUID: 8KtIUHaoSyeuriP/ifJBdg==
X-IronPort-AV: E=Sophos;i="6.27,244,1787032800"; 
   d="scan'208";a="70283514"
Received: from unknown (HELO eicahmirelay01.einfochips.com) ([10.100.49.50])
  by naesa06out.arrow.com with ESMTP; 01 Dec 2026 04:26:54 -0700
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
Subject: [PATCH v6 7/7] riscv: dts: eswin: add watchdog support
Date: Tue,  1 Dec 2026 16:56:41 +0530
Message-Id: <20261201112641.493136-8-pinkesh.vaghela@einfochips.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261201112641.493136-1-pinkesh.vaghela@einfochips.com>
References: <20261201112641.493136-1-pinkesh.vaghela@einfochips.com>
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
X-OriginalArrivalTime: 01 Dec 2026 11:26:41.0797 (UTC) FILETIME=[D6A8CB50:01DD8186]

From: Pritesh Patel <pritesh.patel@einfochips.com>

EIC7700 have four DesignWare watchdog controllers that are
integrated to SoC.

The controllers use only SoC-internal register, interrupt, clock and
reset resources and have no board-level dependencies, so describe them
as available in the SoC DTSI.

Each watchdog counter is driven by its corresponding LSP APB clock.
The NOC_WDREF clock belongs to the separate NoC watchdog and is not
used by these controller instances.

Signed-off-by: Pritesh Patel <pritesh.patel@einfochips.com>
Tested-by: Mervyn Pretorius <mervynpretorius.oss@gmail.com>
Signed-off-by: Pinkesh Vaghela <pinkesh.vaghela@einfochips.com>
---
 arch/riscv/boot/dts/eswin/eic7700.dtsi | 36 ++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/arch/riscv/boot/dts/eswin/eic7700.dtsi b/arch/riscv/boot/dts/eswin/eic7700.dtsi
index a1575d1ef226..30497f838884 100644
--- a/arch/riscv/boot/dts/eswin/eic7700.dtsi
+++ b/arch/riscv/boot/dts/eswin/eic7700.dtsi
@@ -265,6 +265,42 @@ syscon: syscon@50440000 {
 			};
 		};
 
+		wdt0: watchdog@50800000 {
+			compatible = "snps,dw-wdt";
+			reg = <0x0 0x50800000 0x0 0x4000>;
+			interrupts = <87>;
+			clocks = <&clk EIC7700_CLK_GATE_LSP_WDT0_PCLK>;
+			clock-names = "tclk";
+			resets = <&reset EIC7700_RESET_WDT0>;
+		};
+
+		wdt1: watchdog@50804000 {
+			compatible = "snps,dw-wdt";
+			reg = <0x0 0x50804000 0x0 0x4000>;
+			interrupts = <88>;
+			clocks = <&clk EIC7700_CLK_GATE_LSP_WDT1_PCLK>;
+			clock-names = "tclk";
+			resets = <&reset EIC7700_RESET_WDT1>;
+		};
+
+		wdt2: watchdog@50808000 {
+			compatible = "snps,dw-wdt";
+			reg = <0x0 0x50808000 0x0 0x4000>;
+			interrupts = <89>;
+			clocks = <&clk EIC7700_CLK_GATE_LSP_WDT2_PCLK>;
+			clock-names = "tclk";
+			resets = <&reset EIC7700_RESET_WDT2>;
+		};
+
+		wdt3: watchdog@5080c000 {
+			compatible = "snps,dw-wdt";
+			reg = <0x0 0x5080c000 0x0 0x4000>;
+			interrupts = <90>;
+			clocks = <&clk EIC7700_CLK_GATE_LSP_WDT3_PCLK>;
+			clock-names = "tclk";
+			resets = <&reset EIC7700_RESET_WDT3>;
+		};
+
 		uart0: serial@50900000 {
 			compatible = "snps,dw-apb-uart";
 			reg = <0x0 0x50900000 0x0 0x10000>;
-- 
2.34.1

