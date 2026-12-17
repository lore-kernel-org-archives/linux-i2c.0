Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.128.198.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514951;
	b=4PRGswe9KbvmPW20oZu7uTvjOebUfUb3U6n87icRQ8wnnrKEGgUTNO2intGm1u3nsXps
	 X3JJNSO9M8DhiFtBl3Djr5A1rWoCAmYrW/tSS8pW4EiManOJgA6Z82uIBBOFYxxiLIYQS
	 E5CivDeZaIfDd2X51uEeFeVxJq/4Sw61hCYD7YumM6DHkQrLxwY5Wi5PlObexdm+3cW4T
	 JzvfmKgVG7EsTzGGzhK11wgsRH8qc45PmUhQI7rycVWaHdEtzjP7F2GOls6SUUYvCyrak
	 kxdshITJfbGAVqkGG1nm6UKcydhuL39ngKtYbABQcNFVu91XXgVTLf2SkLGCZi6AE5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514951;
	h=DMARC-Filter:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-DKIM-Results:X-DNSRBL:X-SPAM-SOURCE-CHECK:X-MAIL;
	bh=fZgehVh4ktk8DDT/iRTu4pxSEnQDyAS+7xm8Lf6cZsY=;
	b=mTqZuZeOqX6wu6IQK8FNhllu58aBozNPt92Xygw/0OE6MkhMppjVoJPHrt11xhQOhfQ4
	 OOxPDBvQknmI1EpfG2F76GxUNEYw9pFjcdzI6xf/vyMV4d4bcborO5xhhGZMBwT9U6flj
	 RSchN7yJXT15TbdFNqBUWrYMNdbQwVGzRhGmK6DTSp/VEty0Q4g/omaJXJOPqSgZIW7Vx
	 P//wiMYoW99XNeXzfvTLJhGnqkZCGTvgpGmswTUrcDCRYoDYigTDzogH6KCWPMMJF26Xj
	 QVhFCwz/NvlMavLVr3w1Nw3gf4AsewUgryO99xSWuRF6rw2XRFhvLI80a2FtWbGT79g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andestech.com;
	spf=pass smtp.mailfrom=andestech.com;
	arc=none smtp.remote-ip=220.128.198.184
Received: from Atcsqr.andestech.com (atcsqr.andestech.com [220.128.198.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C10C606A6AC;
	Thu, 17 Dec 2026 13:42:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C10C606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andestech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andestech.com
Received: from mail.andestech.com (atcpcs53.andestech.com [10.0.1.153])
	by Atcsqr.andestech.com with ESMTPS id 6BHDfiTS036916
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 17 Dec 2026 21:41:44 +0800 (+08)
	(envelope-from cl634@andestech.com)
Received: from ATCPCS34.andestech.com (10.0.1.134) by atcpcs53.andestech.com
 (10.0.1.153) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.56; Thu, 17 Dec
 2026 21:41:44 +0800
Received: from swlinux02.andestech.com (10.0.15.183) by ATCPCS34.andestech.com
 (10.0.1.134) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.39; Thu, 17 Dec
 2026 21:41:44 +0800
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
Subject: [PATCH v6 4/4] riscv: dts: andes: qilai: add I2C controller
Date: Thu, 17 Dec 2026 21:41:25 +0800
Message-ID: <20261217134125.370158-5-cl634@andestech.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217134125.370158-1-cl634@andestech.com>
References: <20261217134125.370158-1-cl634@andestech.com>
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
X-DKIM-Results: atcpcs53.andestech.com; dkim=none;
X-DNSRBL: 
X-SPAM-SOURCE-CHECK: pass
X-MAIL:Atcsqr.andestech.com 6BHDfiTS036916

From: Ben Zong-You Xie <ben717@andestech.com>

Add the I2C controller node and its APB clock to the QiLai DTS.

Signed-off-by: Ben Zong-You Xie <ben717@andestech.com>
Signed-off-by: CL Wang <cl634@andestech.com>
---
Changes in v6:
  - Added a 100 MHz APB clock and referenced it from the I2C node.

 arch/riscv/boot/dts/andes/qilai.dtsi | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/riscv/boot/dts/andes/qilai.dtsi b/arch/riscv/boot/dts/andes/qilai.dtsi
index de3de32f8c39..52a26b7f16d1 100644
--- a/arch/riscv/boot/dts/andes/qilai.dtsi
+++ b/arch/riscv/boot/dts/andes/qilai.dtsi
@@ -120,6 +120,12 @@ cpu3_intc: interrupt-controller {
 		};
 	};
 
+	apb_clk: clock-100000000 {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <100000000>;
+	};
+
 	soc {
 		compatible = "simple-bus";
 		ranges;
@@ -182,5 +188,13 @@ uart0: serial@30300000 {
 			reg-io-width = <4>;
 			no-loopback-test;
 		};
+
+		i2c: i2c@30800000 {
+			compatible = "andestech,qilai-i2c",
+				     "andestech,ae350-i2c";
+			reg = <0x0 0x30800000 0x0 0x100000>;
+			interrupts = <6 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&apb_clk>;
+		};
 	};
 };
-- 
2.34.1

