Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.150.161.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124412;
	b=Iz/ltEksoyKS1zdkeFNEaMqzEfhUrzyK0Yyi6mXaveMMCFzRJNER4heg8jSdjWAS8KLF
	 UuHIH63eVhtmsUX7o+dJAxdEQA6TEU8mGQqZs6hF0chsdztfLF0Uk3vI7OKH9RzmC4XID
	 OfRyuhVQtQKDKHdS3jfFHfc49cD8r1Dm3K4EMbHo072Z720opOue4OYlhzoK8XPB51549
	 euoGV2UwJ0YqaLn4cH7WApiwBnbfZ4TfRYopNmC7z+RPG/5jYGM40hCN82gN0hg2+eULG
	 JOqz5b7ogsgq/mpp2oddAOrfTLqnxOUNArezezI76ajwGwcexL1PtsEbNjD6dcShPNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124412;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-OriginalArrivalTime;
	bh=0J4sn9pWnZ5RItVqbc3AZtNVCybvTAmnQmHNmJSC8+A=;
	b=oBGph07bzFde1ollP9GCbWrdACxJ5a+SAUQJHNJcrSOe9xAD7YFqKzZJylbqlu9KC+ZF
	 7DjnMbK1NxHl2jxfVe7cwYUVrPcx+mn5uAh0GrtAPPWZTMzE6s3xPTHut5oV157MgihVE
	 JXQ4Ptyrq+7V3UyUndpEZ16OARpENmiYGwHguOBhyo5Epx+1xhfoS6A4IDksddp5ldPDT
	 TggSeW3UlhB9/Jd8lA/lPnbkwYYQB2T4ThBcdLp0jDdjzaMhrPvxM4E7U1S/kCG+6xh2N
	 s3kSpthV7Hjrm8OSu94GFFUVD9Hegd4q3cpuFfoQhoZbgjM1CFarZA8MZJM/9Rp1R4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=einfochips.com;
	spf=pass smtp.mailfrom=einfochips.com;
	dkim=pass header.d=einfochips.com header.i=@einfochips.com header.a=rsa-sha256 header.s=NAESA-Selector1 header.b=WizX3v42;
	arc=none smtp.remote-ip=216.150.161.27
Received: from naesa06.arrow.com (naesa06.arrow.com [216.150.161.27])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30731606A33D;
	Tue,  1 Dec 2026 11:26:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30731606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=einfochips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=einfochips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=einfochips.com header.i=@einfochips.com header.a=rsa-sha256 header.s=NAESA-Selector1 header.b=WizX3v42
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=einfochips.com; i=@einfochips.com; l=1196; q=dns/txt;
  s=NAESA-Selector1; t=1796124413; x=1827660413;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=0J4sn9pWnZ5RItVqbc3AZtNVCybvTAmnQmHNmJSC8+A=;
  b=WizX3v42Qs3f6mawfTpNAxJPjFqPhCe4Luzf9vLYwYQnzWtSI3+iwVKr
   2ru4qwWZ0jObMWst3W1Q3Lv2YYKf3CFQFEqP5SZbtkyRriuTpROpA/uhj
   Mi803HBFWK3DQb2wrcF58rOwcd0xJh8P4p7uS5WiaZysNE9lrJ0VApy4P
   YyqEb5M1Czy7JZDdkcP6jJOZXfMGgF+EK4Jq7K3rB+t3HaQCaJq+G1Ree
   i9olSkYheX+PKlTqC7qIpI3jBcS/qRmLC6ebLz5W+KAm2pmEx/kq38J4m
   fJ3sqVix0vmRHilrh3/S8nWM5LvBr/0YZWZvI1V+hDVQyYL+sVWJQ1ygB
   g==;
X-CSE-ConnectionGUID: 1uNmZvcrRo2f2VEvwcBtcQ==
X-CSE-MsgGUID: aWvFMn82R42jaTZjs/OxZA==
X-IronPort-AV: E=Sophos;i="6.27,244,1787032800"; 
   d="scan'208";a="70283504"
Received: from unknown (HELO eicahmirelay01.einfochips.com) ([10.100.49.50])
  by naesa06out.arrow.com with ESMTP; 01 Dec 2026 04:26:49 -0700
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
Subject: [PATCH v6 4/7] riscv: dts: eswin: add hsp bus node
Date: Tue,  1 Dec 2026 16:56:38 +0530
Message-Id: <20261201112641.493136-5-pinkesh.vaghela@einfochips.com>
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
X-OriginalArrivalTime: 01 Dec 2026 11:26:41.0656 (UTC) FILETIME=[D6934780:01DD8186]

Add an HSP bus node to manage the HSP CFG clock used by HSP
peripherals. This clock is required for accessing both the HSP CSR
registers and the register spaces of HSP peripheral devices.

Tested-by: Mervyn Pretorius <mervynpretorius.oss@gmail.com>
Signed-off-by: Pinkesh Vaghela <pinkesh.vaghela@einfochips.com>
---
 arch/riscv/boot/dts/eswin/eic7700.dtsi | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/arch/riscv/boot/dts/eswin/eic7700.dtsi b/arch/riscv/boot/dts/eswin/eic7700.dtsi
index 4288def33b8e..4ebffe52a34f 100644
--- a/arch/riscv/boot/dts/eswin/eic7700.dtsi
+++ b/arch/riscv/boot/dts/eswin/eic7700.dtsi
@@ -252,6 +252,19 @@ plic: interrupt-controller@c000000 {
 			#interrupt-cells = <1>;
 		};
 
+		hsp: bus@50400000 {
+			compatible = "simple-pm-bus";
+			ranges = <0x0 0x50400000 0x0 0x50400000 0x0 0xa0000>;
+			clocks = <&clk EIC7700_CLK_GATE_HSP_CFG_CLK>;
+			#address-cells = <2>;
+			#size-cells = <2>;
+
+			syscon: syscon@50440000 {
+				compatible = "eswin,eic7700-syscfg", "syscon";
+				reg = <0x0 0x50440000 0x0 0x2000>;
+			};
+		};
+
 		uart0: serial@50900000 {
 			compatible = "snps,dw-apb-uart";
 			reg = <0x0 0x50900000 0x0 0x10000>;
-- 
2.34.1

