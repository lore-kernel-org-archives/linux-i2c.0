Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796009062;
	b=kQ4Kq3Wf9/CU+nP0l5PwxD6U0fJoornozpgZqf6PE74pfNYJnqJXd9BMwJcwTNjIfQIs
	 YVZhg8sudvXW1Q4PTriE75Eh5/O9otIz1JA0+37GHEZmNaJCSbyaA1emb5KgTlZnlWnZ7
	 YrFhsvx06rwtzZVu7df7ijSkdjgsvK73AZP/vh90WxN1lsuE+FqosZ3bJUqLt0FXBvplk
	 +sLZIUkeTq9w6bg6uuk+EryRyBcciYrDtABjQO4+T9e2SV08SnV4fyrgOF2S5grjxDMs5
	 uByFnBZTd3uEm46Dlznp/DphED/L2i1oevOshnsd/c1jApzLCG6vx5mYVBsstL3OGkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796009062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KjOU7YARtrXAbkjxgoW/D83MupO/fBHcHqOARUheMbc=;
	b=pUsBqjmW6w//egeQZzfuqEF8MdysvxZ1uGRkoQYsfrSPzVTFxqdriHpw9EqtUsLTbdyV
	 bFoRtc5Htcbl/StW0jg58kOSnFFvMBCYiXBVLQlw01FQZd3hJni/3SkubdjKKTCtJNd4O
	 UvG1Os3FcWlzS7CIv+O26eMSKOzrWFccJZasAL7Z9quqVk95YJtWF8hzT4VAQGvcxbatN
	 K0aYDAWwhlW2oFttQWPvYkK/QJCpE7dqvh+tHi4jJ5AiEDA0etbjr3QMCrO2LBGtYznPP
	 VybvenPtM268/rbnj4whou6FsIdDNmHRs1KRhCRUtJXna4wwdRDsbqYFWaFbXu7jCdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iJ0KXfti;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 991AB606A337
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 03:24:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 991AB606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iJ0KXfti
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cde5a7d7849so4263588a12.0
        for <linux-i2c@vger.kernel.org>; Sun, 29 Nov 2026 19:24:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796009062; x=1796613862; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KjOU7YARtrXAbkjxgoW/D83MupO/fBHcHqOARUheMbc=;
        b=iJ0KXftiaWJbiNxhrObk97PgqtEN6JUmK9R+iG4OJ1yB5B9fFIEbz703KfzGbIF890
         ZRH+AAiNFqZtNqasiZbReXNo7uJt5ehWZOlUEzQ843e2mvV9tPJ3pl97MAU5794ixPUH
         bWuhL6eAAqPvee5fWjQ+d4ta7HODV7325eazKDux8EgogrO9Q1o4HsQhqbX6S30Ed+Lr
         t3q6aYu1jqTQJ3wgUbMnuTj58YRZpVasA+GtqIOOUTMbd5ym3mpDl4B7ZKjYMYn2rgIH
         /4PE3wrMwobIbuolJyBQm+NDgBRP4CIujknFTi+CU/ptS8nrJwcIv/BTjCeaD2ubVF45
         99vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796009062; x=1796613862;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KjOU7YARtrXAbkjxgoW/D83MupO/fBHcHqOARUheMbc=;
        b=XJOTcwwv82S8/FNWKR/5maDY83xBqRmqknfEN2IcHbZoqaZdTC8IhnJA+v/RSNtME0
         AByMTK0a7fhOr6AAtf60tbj/0j+bjQs89dlMd/5owBOAtjkTR1lzsaUjJIB2bssykCBu
         tf6HcsWOqUrc2ce0MW8miFqhEJeFSSJOPgkouoVNMXylyUCLiwPSPs39kpjGYMKD/ql2
         mqdc8J6IoLzZpMOOGbnhciX9nql7JIQsZgS1tna8qiYqUveC1jK1Z7aDfWItn2pCETmP
         OhAWW/XnE9HjkcEI27oYsd9CAL9GK/1oAG2jFrOB9hodB9mlHgpsOPMlwql0l8nmSAX8
         Z2pg==
X-Forwarded-Encrypted: i=1; AL+hErEjFxgwbsfQ5ggay9lbai6flzVGXMu8EOc3M41nBjKpBJ1sYeZBN+Trm1gL0PeDicyD2K6mIdkx/Q0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9azckjwag9Kbh7R9mf7q6ZUnuIsoUCDA8oxjSkK2qxxTnoE3iA
	+boPDb95zQTPUK7Td8wIz6sqD+1eKzdEVp6uGFa7ALtA9+6LhFsZAJeO
X-Gm-Gg: AZFdTZdJut/uoc9GcyQdyYNA+btl+acpxt0MIxJmDQZTK9d6DCbknb9HvX8wkL/3JyM
	aVMKQa86YL98+erV/joPOKapOaqwwUnk1SKV54BzkcgI5azWBOHkRrjOWWQzDfS7pBsuWfIbtHg
	2RnqEV9bX5xEqI/os8722rZY1sSSJ1MgjFYx4gB123Gjcg8e1ovE0ilBRdIMEb9uhFpzV4BXl5h
	1iSC5AWiu4d+HzGa5iUTGxDgb/Ykrmxhq4F//UgSoUgSpDwDjez8/0ZriGIGDETLfn8XwQP2/tZ
	kUf2j/8UCRDrjHVtvw7h3CGif8jiv/7jshi/jB8hCpUvJI5NtehVeAaWT91yuV29PZrgys3CL2N
	hou9km1u5tOPOx/9ED5Kk5M7xZjbKjkr4gseA3EA/yVNGbUDW8acVJYRtX89sUW2zNEE7WML7H+
	5vZOH/PDYc7HRCGL2PUY3VH43rLvdl5QtJKcpAstZVtKSdP++C1tbu6J3P+sXZr/Jq4QBbFb2im
	mh+0jCarvFlOmH8ecZ/tgVqOMR7xRWNBB69oueNfs8xc/YT6O43npQSNHLtRMwYvrxVmPP7RHcS
	gWxSRiQVqxP1D938q5JQzy/Yn80Xv3yLKZXUQBGXe8BkQ9oLjVx2fvWegnCOGMNfa5A4xbR5KxT
	oJmgcQY89MkM=
X-Received: by 2002:a17:90b:4ccb:b0:3a0:7261:d58e with SMTP id 98e67ed59e1d1-3b41c8dc8aemr31953218a91.22.1796009061898;
        Sun, 29 Nov 2026 19:24:21 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b409330ae8sm53207150a91.7.2026.11.29.19.24.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 19:24:21 -0800 (PST)
From: Zi-Yu Chen <zychennvt@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Zi-Yu Chen <zychennvt@gmail.com>
Subject: [PATCH RESEND v12 3/3] arm64: dts: nuvoton: Add I2C nodes for MA35D1 SoC
Date: Mon, 30 Nov 2026 11:23:46 +0800
Message-Id: <20261130032346.1720769-4-zychennvt@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130032346.1720769-1-zychennvt@gmail.com>
References: <20261130032346.1720769-1-zychennvt@gmail.com>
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

Add I2C controller nodes to the MA35D1 SoC dtsi file.
Also, enable the I2C2 interface on the MA35D1 SOM board and
configure its pinctrl to allow communication with the onboard
NAU8822 audio codec

Signed-off-by: Zi-Yu Chen <zychennvt@gmail.com>
---
 .../boot/dts/nuvoton/ma35d1-som-256m.dts      | 20 ++++++
 arch/arm64/boot/dts/nuvoton/ma35d1.dtsi       | 72 +++++++++++++++++++
 2 files changed, 92 insertions(+)

diff --git a/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts b/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts
index a029b660e8dc..488567f830a6 100644
--- a/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts
+++ b/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts
@@ -57,6 +57,18 @@ &clk {
 			   "integer";
 };
 
+&i2c2 {
+	status = "okay";
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_i2c2>;
+
+	nau8822: audio-codec@1a {
+		compatible = "nuvoton,nau8822";
+		reg = <0x1a>;
+		nuvoton,spk-btl;
+	};
+};
+
 &pinctrl {
 	uart-grp {
 		pinctrl_uart0: uart0-pins {
@@ -100,6 +112,14 @@ pinctrl_uart16: uart16-pins {
 			power-source = <1>;
 		};
 	};
+
+	i2c-grp {
+		pinctrl_i2c2: i2c2-pins {
+			nuvoton,pins = <1 8 4>,
+				       <1 9 4>;
+			bias-disable;
+		};
+	};
 };
 
 &uart0 {
diff --git a/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi b/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi
index 7228ad4735b5..28488889f564 100644
--- a/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi
+++ b/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi
@@ -372,6 +372,78 @@ uart15: serial@407f0000 {
 			status = "disabled";
 		};
 
+		i2c0: i2c@40800000 {
+			compatible = "nuvoton,ma35d1-i2c";
+			reg = <0x0 0x40800000 0x0 0x1000>;
+			interrupts = <GIC_SPI 13 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk I2C0_GATE>;
+			clock-frequency = <100000>;
+			resets = <&sys MA35D1_RESET_I2C0>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
+		i2c1: i2c@40810000 {
+			compatible = "nuvoton,ma35d1-i2c";
+			reg = <0x0 0x40810000 0x0 0x1000>;
+			interrupts = <GIC_SPI 69 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk I2C1_GATE>;
+			clock-frequency = <100000>;
+			resets = <&sys MA35D1_RESET_I2C1>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
+		i2c2: i2c@40820000 {
+			compatible = "nuvoton,ma35d1-i2c";
+			reg = <0x0 0x40820000 0x0 0x1000>;
+			interrupts = <GIC_SPI 97 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk I2C2_GATE>;
+			clock-frequency = <100000>;
+			resets = <&sys MA35D1_RESET_I2C2>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
+		i2c3: i2c@40830000 {
+			compatible = "nuvoton,ma35d1-i2c";
+			reg = <0x0 0x40830000 0x0 0x1000>;
+			interrupts = <GIC_SPI 98 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk I2C3_GATE>;
+			clock-frequency = <100000>;
+			resets = <&sys MA35D1_RESET_I2C3>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
+		i2c4: i2c@40840000 {
+			compatible = "nuvoton,ma35d1-i2c";
+			reg = <0x0 0x40840000 0x0 0x1000>;
+			interrupts = <GIC_SPI 123 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk I2C4_GATE>;
+			clock-frequency = <100000>;
+			resets = <&sys MA35D1_RESET_I2C4>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
+		i2c5: i2c@40850000 {
+			compatible = "nuvoton,ma35d1-i2c";
+			reg = <0x0 0x40850000 0x0 0x1000>;
+			interrupts = <GIC_SPI 124 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk I2C5_GATE>;
+			clock-frequency = <100000>;
+			resets = <&sys MA35D1_RESET_I2C5>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
 		uart16: serial@40880000 {
 			compatible = "nuvoton,ma35d1-uart";
 			reg = <0x0 0x40880000 0x0 0x100>;
-- 
2.34.1

