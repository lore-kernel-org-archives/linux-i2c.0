Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343777;
	b=sR2NjXNf4HzYzxrPeajeXrdqlxiteDowJgMQbeZWYGYfx7jK4mdp1TBKMq9hWmCGWzEt
	 2Gtni1jDnLDbJx+XWvfO27or6/lCje5U/KgoduN/yETUYPlx7yRxSRmOOFxMZRDumvMLn
	 YM7+7dHsr+ielA+ZaERI7ofUpLKD7apf1PUj6HvFSofrHRtWD0sBjXTORtj/UZN3k2mvQ
	 Wx9tjs6SOJGqe9NVH3WOeXYeCX0RKjecp7Y2T3J2KUU+mKoXveTGhPGE78CfPXRvvfELz
	 Y5ggUkHQL8mit7MnDoCgUz2mRbdyUA0Qgvh+LWWpOI8fKR0ktzXttXVzWdgErYMl1OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343777;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=P5O8il5RF9qRyioUorca2DJUIlZFQ58oEszHt6/+vDM=;
	b=g7eKq4SDyBD2ZXGJBp8DChRpMxC0tr/kdAKNBFt0ejNExNYFSHEq6Da6mtB/T+wwvzl6
	 Af5IkDXhyItC4uQsjXHHwTPWYbb2YvRT2xA60chR46rp73YlZNvJHkfazr1Nh+0vwm+Z2
	 wEcbZr5EvTrWAFdWRoKjB+eihvfuWsuwI4zSCbQULQ+gP6sp7iTq5Fs1KCS5Eb1W9rLAG
	 7v728/dIKSTTNcKXbLGBFgPN87n6Ad6VTSJeXw501bPm79vcQllI09nuX395ybKPlukOG
	 JjxMSyuabyIk5lbZJyWFoSZxVurPGW2IOJEvYVs/ozQUaEy38+o8W4kTLSCpiMIbCfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=ZM5a5EEd;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB8E9606A326
	for <linux-i2c@vger.kernel.org>; Tue, 15 Dec 2026 14:09:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB8E9606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=ZM5a5EEd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=from:to:cc:subject:date:message-id
	:mime-version:content-transfer-encoding; s=k1; bh=P5O8il5RF9qRyi
	oUorca2DJUIlZFQ58oEszHt6/+vDM=; b=ZM5a5EEdH/Ks7ZHJbg0iMgWZZOr/EI
	M/pEulXtQXETlpNeHK4Mpf/kHjSt71BFnSb6dGSMCc46OVQdA3ts0eBElzyJl2So
	44ole61VO+BnFIqVqYb6eOTqwB1sDoqERMCh/v7YVRrlZgYmJvjF59WQ2zWqtEZs
	z84rFmlmWuh9ehcrIOp/zRQ88A1tTb38JcOFsLnm48wDLkeKfnQrQvo+SXnkCMiy
	qsAK3Uwr5Y/cK1h0NQF8Y8vavWgqq5N+lgNmljkrOVHv+eD1SrMkFkFqNqI0NY6E
	5cODPe4T7grlNwB39kjVRf+M04YaPm0DV4g3HQ9k0CJuOGn+BafQ4gCA==
Received: (qmail 658151 invoked from network); 15 Dec 2026 15:09:26 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 15 Dec 2026 15:09:26 +0100
X-UD-Smtp-Session: l3s3148p1@2HC2tKxihtcujnuH
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: linux-i2c@vger.kernel.org
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org
Subject: [PATCH] dt-bindings: i2c: use inclusive language in macro name
Date: Tue, 15 Dec 2026 15:08:56 +0100
Message-ID: <20261215140855.7567-2-wsa+renesas@sang-engineering.com>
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
Content-Transfer-Encoding: 8bit

The official I2C terminology is "target", so switch to it while staying
backwards compatible.

Signed-off-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
---
 include/dt-bindings/i2c/i2c.h | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/include/dt-bindings/i2c/i2c.h b/include/dt-bindings/i2c/i2c.h
index 0c12c38dfa2e..bbf5b40ee39f 100644
--- a/include/dt-bindings/i2c/i2c.h
+++ b/include/dt-bindings/i2c/i2c.h
@@ -12,6 +12,8 @@
 #define _DT_BINDINGS_I2C_I2C_H
 
 #define I2C_TEN_BIT_ADDRESS	(1 << 31)
-#define I2C_OWN_SLAVE_ADDRESS	(1 << 30)
+#define I2C_OWN_TARGET_ADDRESS	(1 << 30)
+/* Old and deprecated, please do not use */
+#define I2C_OWN_SLAVE_ADDRESS	I2C_OWN_TARGET_ADDRESS
 
 #endif
-- 
2.53.0

