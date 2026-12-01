Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.150.161.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124413;
	b=oBGeF9+TjImJ+PAe4dbkSkdmEg4ThkY3Wy516uHelkE46Ge6CA0mBdK8QD3kZVtj3y+S
	 yt/rCY8MKJY7f1R0pRD+yFQVf6GMk4haWkKZs0feFMPXsY+a/JvNGig3uIAwo1Yh9Xrgo
	 L6hR0zzOU8sElVX9cwRXYRtr2j5hRpcYwUl3qste2xF9WDKu1lH+SXK/6AQy2ByJWQeZc
	 av1tEc2hpgh5NUyPd4J5FhqzV4KFgIMpIJbW2hure7Xg35SZdOah09i8CcvxVOlZgTsTK
	 vQBSx2hJMb3nHQ/EOWxUvqdcBXrTUQ9Q5i/IE0Lq/TOGANQRMjOe4k27D5DdoMlM+DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124413;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-OriginalArrivalTime;
	bh=nr4TPgOS7Rxfn1O8eSWuIm9jzs6mdU+sPjZWuIPsFr8=;
	b=OQ/GTEgtqekntnM3dH6rUlQZwJwWa2Vo4QDhwXo4CYJCs0byAH2CHAdyI1ezxwsQmLdZ
	 llf7FxzSKKlWhdJVStcivhIwEJjahF1VtxO0qMs43qVimXY4QOsN1Il9Fvdr7VDAEBtt9
	 w+TmVkxDOngdFg208DBbPqeagd4ITszAIBoo1j3PSa6be7MHxUsPc8IkwXH8RccNJ9Rc3
	 650w+/jzwEtQizSz97KrXdwndVzUDHClWiBdbxeC3gyiC16BuVsxmsTtbi6bkUC/7Maek
	 L9O6Y0mobFpYYp+Eo4gz+yRn8gup/DHauwQm6Xx9pcDUQ1tOL1Ak0QmMsTbqVBxH0EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=einfochips.com;
	spf=pass smtp.mailfrom=einfochips.com;
	dkim=pass header.d=einfochips.com header.i=@einfochips.com header.a=rsa-sha256 header.s=NAESA-Selector1 header.b=s10fIEF6;
	arc=none smtp.remote-ip=216.150.161.27
Received: from naesa06.arrow.com (naesa06.arrow.com [216.150.161.27])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71FCE606A682;
	Tue,  1 Dec 2026 11:26:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71FCE606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=einfochips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=einfochips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=einfochips.com header.i=@einfochips.com header.a=rsa-sha256 header.s=NAESA-Selector1 header.b=s10fIEF6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=einfochips.com; i=@einfochips.com; l=1059; q=dns/txt;
  s=NAESA-Selector1; t=1796124413; x=1827660413;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=nr4TPgOS7Rxfn1O8eSWuIm9jzs6mdU+sPjZWuIPsFr8=;
  b=s10fIEF6waaC3p12YZHjjfdKkVePkX9BBi2RbG+1IElRYQqZZ5feg13i
   W7MO6FN/L2is1vcPOQgRFz0TDpFP7z3bufkV22sc5CxlksNDon6C4pQzA
   qCXxHv8PYEqrfQsSwGTXQ70Ha+K09OiOJsltVH/4kXY/ayHe06Nse4qFS
   sa8dq/SGEi3f6H99jnwQWFQqxYUX0EgJ4AIFXUd/GhCIdQnGmVdA4vMfm
   EZ2DBvqisv/cg6c69E47ztgx1B685HYvK68hVcWm7vIdJqTTZ+yR/xwzd
   aLxT/dkZ4YOBSDEhUotCK+XWxuSw/ScD62tqYnhx6N+DYowZxrzu/1Wtl
   A==;
X-CSE-ConnectionGUID: Pm0SdDOhQc2AEoYWQ0Fuzw==
X-CSE-MsgGUID: 6Mfnx5nPRU+O7wkFKuR2MQ==
X-IronPort-AV: E=Sophos;i="6.27,244,1787032800"; 
   d="scan'208";a="70283510"
Received: from unknown (HELO eicahmirelay01.einfochips.com) ([10.100.49.50])
  by naesa06out.arrow.com with ESMTP; 01 Dec 2026 04:26:51 -0700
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
Subject: [PATCH v6 5/7] dt-bindings: i2c: dw: add ESWIN EIC7700 SoC I2C controller
Date: Tue,  1 Dec 2026 16:56:39 +0530
Message-Id: <20261201112641.493136-6-pinkesh.vaghela@einfochips.com>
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
X-OriginalArrivalTime: 01 Dec 2026 11:26:41.0703 (UTC) FILETIME=[D69A7370:01DD8186]

From: Pritesh Patel <pritesh.patel@einfochips.com>

Add compatible string for the DesignWare-based I2C controllers present
in ESWIN EIC7700 SoC.

Signed-off-by: Pritesh Patel <pritesh.patel@einfochips.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Acked-by: Mika Westerberg <mika.westerberg@linux.intel.com>
Acked-by: Andi Shyti <andi.shyti@kernel.org>
Signed-off-by: Pinkesh Vaghela <pinkesh.vaghela@einfochips.com>
---
 Documentation/devicetree/bindings/i2c/snps,designware-i2c.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/i2c/snps,designware-i2c.yaml b/Documentation/devicetree/bindings/i2c/snps,designware-i2c.yaml
index 56430a35e5d5..553b4f865ea7 100644
--- a/Documentation/devicetree/bindings/i2c/snps,designware-i2c.yaml
+++ b/Documentation/devicetree/bindings/i2c/snps,designware-i2c.yaml
@@ -54,6 +54,7 @@ properties:
           - const: snps,designware-i2c
       - items:
           - enum:
+              - eswin,eic7700-i2c
               - mobileye,eyeq6lplus-i2c
               - mscc,ocelot-i2c
               - sophgo,sg2044-i2c
-- 
2.34.1

