Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.128.198.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514947;
	b=5kFYrd2rWPRgxyaVf0YBlyHFjJD/bHjmRQ4aN9Fio1QNMcu/EOFjQSH46X6KK7hA6JBF
	 srjFjERVDG1Z1CKGmzJWGU7dUlG90GEGHTOWcn60oA6wi1DNep94d+lXcNoKuLhiXAYUM
	 Lyi//uNmohEctzQ6vmFkphYvWtHQHR6Kw5E2xmbPUBOAU87oxYoAQeWBFRIzGKg1YupqK
	 gMjfJuQYLt09XuSXi+mKrH+LXsLbFGgdLpHr0orv7GSxSdrdcrQ1Zii2GGFc1+wnVHeOi
	 5khlFhLoK6HdN52JWrstvFOd6fAwWju5rSqHAyFgw1Wrm7gqNAL3Yu+RuQwsPtSdkyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514947;
	h=DMARC-Filter:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-DKIM-Results:X-DNSRBL:X-SPAM-SOURCE-CHECK:X-MAIL;
	bh=aXrs0STG17mp6yA7cvEA9e7dT3PhIwXoFYrZNm1zxCY=;
	b=AgRfgh++ZdYhAzLGzaF+gZHd7MpA9ixIdXEIkY/yJpAN5Prv0wDouYRVIxMCGPQg3euA
	 ddviApOsLUvQcV8khg+jRMamtAuSKGAJHSuGDqG9v/fuQwcqIo36RGAywdCXZRyb2fEZX
	 TQ6HBim68IaeB0qM0HGqcYR5vMnM7VfE16bTo5XGGDkoDnJdxS+hPbfDdcfbb2Aj+9KR7
	 Dv+ueWqiFI5eZT4jAelA/eveYZp7ewpMUrfzuIfb1GWAnMR040Nz9wtx4oTqQjTSvgmpB
	 Pat8uJdnNzQDk5RI/Vai7HSkD6JZR15w60o4XY+bgM/23yUyxtdS8GtTS77wBl6ITJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andestech.com;
	spf=pass smtp.mailfrom=andestech.com;
	arc=none smtp.remote-ip=220.128.198.184
Received: from Atcsqr.andestech.com (atcsqr.andestech.com [220.128.198.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53528606A683;
	Thu, 17 Dec 2026 13:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53528606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andestech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andestech.com
Received: from mail.andestech.com (atcpcs54.andestech.com [10.0.1.154])
	by Atcsqr.andestech.com with ESMTPS id 6BHDff88036855
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 17 Dec 2026 21:41:41 +0800 (+08)
	(envelope-from cl634@andestech.com)
Received: from ATCPCS34.andestech.com (10.0.1.134) by atcpcs54.andestech.com
 (10.0.1.154) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.56; Thu, 17 Dec
 2026 21:41:41 +0800
Received: from swlinux02.andestech.com (10.0.15.183) by ATCPCS34.andestech.com
 (10.0.1.134) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.39; Thu, 17 Dec
 2026 21:41:41 +0800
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
Subject: [PATCH v6 3/4] MAINTAINERS: Add entry for Andes ATCIIC100 I2C
Date: Thu, 17 Dec 2026 21:41:24 +0800
Message-ID: <20261217134125.370158-4-cl634@andestech.com>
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
X-DKIM-Results: atcpcs54.andestech.com; dkim=none;
X-DNSRBL: 
X-SPAM-SOURCE-CHECK: pass
X-MAIL:Atcsqr.andestech.com 6BHDff88036855

From: Ben Zong-You Xie <ben717@andestech.com>

Add an entry for the Andes ATCIIC100 I2C driver.

Signed-off-by: Ben Zong-You Xie <ben717@andestech.com>
Signed-off-by: CL Wang <cl634@andestech.com>
---
Changes in v6:
  - Renamed the entry to ANDES ATCIIC100 I2C DRIVER and updated the
    file path.
  - Changed the maintainer to CL Wang.

 MAINTAINERS | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index ce3843db600c..a450a6f60839 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -2041,6 +2041,12 @@ S:	Supported
 F:	drivers/clk/analogbits/*
 F:	include/linux/clk/analogbits*
 
+ANDES ATCIIC100 I2C DRIVER
+M:	CL Wang <cl634@andestech.com>
+S:	Supported
+F:	Documentation/devicetree/bindings/i2c/andestech,ae350-i2c.yaml
+F:	drivers/i2c/busses/i2c-atciic100.c
+
 ANDES ATCSPI200 SPI DRIVER
 M:	CL Wang <cl634@andestech.com>
 S:	Supported
-- 
2.34.1

