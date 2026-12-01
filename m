Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.150.161.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124411;
	b=SaqsUbZCp4p8CcDBI0GBZ3IkNpvmXsj5FBqO0kckoV9ml3gF5Sg5vZm+HWQViFyjcRaP
	 ELEF++0W/t6XJsRuBdyE1vBofL8slwvY3fA8tMb1sBk+0Dw+JXqrL9ckbCiVk7aYrCZUd
	 u++DUKwsfi7aKFERV3foEApze/HnNxz2VMuKuKeUnzGEIH9sFKuJs3h8NDpWOlWYvyugm
	 QOOgU+I9+peba9rgdkiRxZl03rfVbmUHbzAgstocKcM0a7tZ9jDcqJNn8IjHr2AZ6fPY8
	 oYZEys0Jv3WbUAOjFc9kZYPNUHHThq82gvlpMN4+WnXUnvqzHNiHnorZsfeGR3Uu/JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124411;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-OriginalArrivalTime;
	bh=X5b9ZzPVJjQt57bFKp9SZ0zKRZA7hv9xZ14WLMgogGA=;
	b=QX5rAM1Wj8hUX6SaNqTSgvROK+wEHhUEaLn1jAhnE9gEhJI09CiOQvDBpH6rrhEn9/k1
	 bpa9LMNIpsaIDvSXYGQ/eHC7KD0U+EfjI4+jdgtdV/zpw26FmpVojN4bTI9+Ulc5NYZqw
	 YiA5ACuTPfucSs4sTEYDDpLDI0Aa5BmIoXp53EpWnUxhWe1KxaJkJ8g0fdqn+MjL8Bp9Y
	 0kxs4fAIXen1YfXsyqn3ssPUdgBak7AXlvb9Nx3SepXYjuqd0iHYonQtgz2QHT3oZCrar
	 HzY5uX/pxKGWZr9zZFi/3bSo0WLeOtnsDoQE1b5RJe0eSZ9UWOnJS//ezxs9kTlyqIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=einfochips.com;
	spf=pass smtp.mailfrom=einfochips.com;
	dkim=pass header.d=einfochips.com header.i=@einfochips.com header.a=rsa-sha256 header.s=NAESA-Selector1 header.b="G/EiUI85";
	arc=none smtp.remote-ip=216.150.161.27
Received: from naesa06.arrow.com (naesa06.arrow.com [216.150.161.27])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BACE8606A325;
	Tue,  1 Dec 2026 11:26:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BACE8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=einfochips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=einfochips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=einfochips.com header.i=@einfochips.com header.a=rsa-sha256 header.s=NAESA-Selector1 header.b=G/EiUI85
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=einfochips.com; i=@einfochips.com; l=969; q=dns/txt;
  s=NAESA-Selector1; t=1796124411; x=1827660411;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=X5b9ZzPVJjQt57bFKp9SZ0zKRZA7hv9xZ14WLMgogGA=;
  b=G/EiUI855uXGOKmMXX48gNnLinzwBHY795PyUQHCWUfTkoARUPRjAEYO
   ozt0Jg4/CPDVgarcYG2UnlvASxxTK5R+I06kBH16Wy+V76qTkQQJ/JBZ7
   jbhNN+UdLobya3y/dmaGjuqXt6ylRcLYmHAvZuBTjjdksTWiQKD7ufyNQ
   JKPtV8DLQpbB5vF6f8J25vyAlufyDC/D0jWscpX23LV66lO94WnXQ9pkz
   reQLg7OLta9ZlVVzER1q8H3Q+rIYTKLIQ5lM+TBFnkyOBQT9DnhNQcJKG
   GznqPq+IYOVFQnMcBzpVmL0gnMd7ZqMdg4Cbtw7YWjmUfkEGxJ/hQrX5y
   A==;
X-CSE-ConnectionGUID: +ftI2X0bRDyFWmwn7iR35g==
X-CSE-MsgGUID: biWj9a1ARIqBTJeUYOnB3Q==
X-IronPort-AV: E=Sophos;i="6.27,244,1787032800"; 
   d="scan'208";a="70283492"
Received: from unknown (HELO eicahmirelay01.einfochips.com) ([10.100.49.50])
  by naesa06out.arrow.com with ESMTP; 01 Dec 2026 04:26:44 -0700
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
Subject: [PATCH v6 1/7] riscv: dts: eswin: add reset generator for EIC7700 SoC
Date: Tue,  1 Dec 2026 16:56:35 +0530
Message-Id: <20261201112641.493136-2-pinkesh.vaghela@einfochips.com>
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
X-OriginalArrivalTime: 01 Dec 2026 11:26:41.0500 (UTC) FILETIME=[D67B79C0:01DD8186]

From: Pritesh Patel <pritesh.patel@einfochips.com>

Add reset generator node for EIC7700 SoC

Signed-off-by: Pritesh Patel <pritesh.patel@einfochips.com>
Tested-by: Mervyn Pretorius <mervynpretorius.oss@gmail.com>
Signed-off-by: Pinkesh Vaghela <pinkesh.vaghela@einfochips.com>
---
 arch/riscv/boot/dts/eswin/eic7700.dtsi | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/riscv/boot/dts/eswin/eic7700.dtsi b/arch/riscv/boot/dts/eswin/eic7700.dtsi
index c3ed93008bca..430a210f01e6 100644
--- a/arch/riscv/boot/dts/eswin/eic7700.dtsi
+++ b/arch/riscv/boot/dts/eswin/eic7700.dtsi
@@ -4,6 +4,7 @@
  */
 
 /dts-v1/;
+#include <dt-bindings/reset/eswin,eic7700-reset.h>
 
 / {
 	#address-cells = <2>;
@@ -341,5 +342,11 @@ gpioD: gpio-port@3 {
 				#gpio-cells = <2>;
 			};
 		};
+
+		reset: reset-controller@51828300 {
+			compatible = "eswin,eic7700-reset";
+			reg = <0x0 0x51828300 0x0 0x200>;
+			#reset-cells = <1>;
+		};
 	};
 };
-- 
2.34.1

