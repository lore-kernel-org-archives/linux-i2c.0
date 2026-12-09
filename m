Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802291;
	b=Cmurkv/k+fFfCle+5SJIKuqF6/r1BTHPWVDKgIU8MEi6M4tchMSaxBbxfhgHV+eWX2PP
	 a85AdS1tSBnnJStESnD2JeyalUyKcLb2gAfjnSkuxcn1DXvoijW4XeNxxhrEBM8SPXphs
	 guXXXL6LiSjnVLCKQv9mWX2HAMQMEptMZtBzXewgD0vSynMi93RwUtSfhY7V5wzuE13A/
	 mQRrfDr+pGlGZsK5btqVkmMD6ejv8uFD4057keW+B/u/IZi9rC+ciLECnWShM9nAq9Qmo
	 R51BfqOOm2H1dE5fJngp5c7+aqa0OkflejkkUHZ8B57f2zSA3M/RMlVt2XJmiS6Y7Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4/qMRjFT7nFlhmgT1l0HOYmI4pprfg/2rFa/Ho9VEiQ=;
	b=LyfYXQCYe56e9tgPpVAIWLRDUIYimCM9+dlcA5AfMmyiDKONFlpmfI9nvPnltzmYaPS3
	 yOtAC1aes7wR79+wwWvep36qpUE7Wz+Au2ZNnP176uwYROm6gLFTup0CbXG/bRYi8+fzY
	 Flb9lJ3BAW4QSUGMNRWd4yeBBrw93Ctai9WISOUXEMmoGObZEQlulvvCFJiCfNSNablfS
	 1ivjnwzBZhKOlOju1MjwLxtFcepOIV+qHqgzyAq+KC5f99qPt+qdE/4UqaBbqT4nxqiSR
	 BkOvN2QJq8qSTAAj6IdvOFgamqC0MRxSzTaUNZwWRuDlRY6PW55mGcvhYUMTU3tRzPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R4LTm46Z;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C895606A32D
	for <linux-i2c@vger.kernel.org>; Wed,  9 Dec 2026 07:44:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C895606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R4LTm46Z
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f02f04a426so6304525ad.1
        for <linux-i2c@vger.kernel.org>; Tue, 08 Dec 2026 23:44:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796802290; x=1797407090; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4/qMRjFT7nFlhmgT1l0HOYmI4pprfg/2rFa/Ho9VEiQ=;
        b=R4LTm46Zm4nV3cQhSmqwY2uMbnLX1B1qZWRJAvp7I3YM/8VDXuVFFeVDzuZAWHa1Bb
         li/4z8zxBh3Ta2Eb+1HwQeRFTLFgcW8bJY3MyZb4Ea3MlhvyqOC2eObjWTfypH7py/no
         6l/OGwGJ8MXi60+qqRWCJRjUZjrTPsOeT28o0cUfSnHH2+jHtFaN2f/C6XuyS1ERIu4Q
         00G+nGpLz2H7eohnyr9iaEs3WUYi4G8TbAwEtXBkhgG65Uj0aYC9HxPxwWuMRUXQANc1
         YOzBmRfMVXi1JJ/hGlxwm+v4SQbOx0/VTYImWwuZ+EeVx4VA7hr7oRM21jKqlU+dh07U
         iKkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796802290; x=1797407090;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4/qMRjFT7nFlhmgT1l0HOYmI4pprfg/2rFa/Ho9VEiQ=;
        b=1k6Uir7eQ1IPb8RgWENSBgMEqygu86F1r8ceI4wFtwIRLgQ6EGGSSfiRFK3FVACcio
         K0EWpeod44mopyBHD+6+uVSWyHcvy/29oFLHQu3ubPBL53H/CyUzPo3/oKlEAef29kMN
         g8xDj0Lt90YSn/3HmMHXstF3C2cHtBafGrWc1LtM4i3uGdFrDz7G229x9KrF6zNfAe8M
         5atpfuDsh9v9YocVoyuaQZSFHkROW6fiUKVx1R7fjAnYZ3rlr46NfrbnDoarmyrAp+Ul
         4IVqrhm7H3N8vhbgPtaHdHFaCMZ0CNrKlgs82c4VppoEwz03SMSHK0FiixhGjL/uIi3P
         6UFQ==
X-Forwarded-Encrypted: i=1; AL+hErE9irgqvSZCoV+Ufrl+o5xaGnBiAY9kdaf2RaxmnB3t+lhcTqRAoELafXgQsSXpkt2lg6d4oQh9sko=@vger.kernel.org
X-Gm-Message-State: AB4q+uG75o4rqf9nzKfhLjzryYFrtbZi4OBARbHAl1EweX9mQ7WA9Sya
	Q29vjgI1F47fR8q2kYibO8xxF4VkY9WGYTnxxiMBTDiqRwBiYbXTasXf
X-Gm-Gg: AZFdTZeTFfCj2eIhMBnGJwHuZ9rXjByglJ8bohRBEz0U+3+ucOzZI6bNVhG0lCcl+X3
	Jo+I3efLS9tbsCmXPtjg0quc2L+u6j5wgHpFlHNe11FHm/EQ4LKZu07qCwd7f2GCGLELLIRrIkB
	sFdgdmiDEsG+nfuq93z2fC1MRxjk2BR1+DWdSd31dOEHDP5I/wQ/aceoASZRNV+N2RlZdQ03Evw
	DTXQGI8iO7VzWWsXqj71bH3QOotc2c9/jDfsRets8XQphc1oWTOVrZNaSJBAjBBAZa9a5aVDMSk
	VZa5gcE6h0w2Fhe2RJKVjGaETv8nhoZb2s49VayB4xq+CpU5FmRgLsm4F8DlahD+asmf+woJO8M
	+mp4DidDpuTGuLOb0LhivmoeCX84EiAvmsHyGFYvAgv/YIu7Q+FD+hqGOaTFRPlqxid2Ovrksth
	Cau8FoRnd+dhHUHeClWC+ohjoM6gWPWgMt6JErBQpdWftSeNe9o9LOahI4ClM623QPPuFloGNGz
	4CKkhRv6mRnIG9Wac5qw4p8tDkC2IissobLSNcs+RhPgSh/a757ILs0pnUKLwSV8JVE8yG1Ca82
	1AZ3et13l16yQVqNyRk0j7kgrIwlN47WsZo7j18AA+MflLD7a/fleFyDP/U3M9ZoQJPRNUHw5N2
	1WWveiDYGsZk=
X-Received: by 2002:a17:903:291:b0:2e9:8ef0:cf6c with SMTP id d9443c01a7336-2f42c53fba1mr21116295ad.26.1796802289881;
        Tue, 08 Dec 2026 23:44:49 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3de2f9sm10265935ad.45.2026.12.08.23.44.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:44:49 -0800 (PST)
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
Subject: [PATCH v13 0/3] i2c: ma35d1: Add support for MA35D1 I2C controller
Date: Wed,  9 Dec 2026 15:44:38 +0800
Message-Id: <20261209074441.2726458-1-zychennvt@gmail.com>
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

This series adds support for the I2C controller found in the Nuvoton
MA35D1 SoC. The driver supports controller mode, optional target mode,
and runtime power management, and is intended for single-master buses.
Multi-master arbitration is not part of this series and can be added
separately.

The implementation has been tested on the Nuvoton MA35D1 SOM board.

Signed-off-by: Zi-Yu Chen <zychennvt@gmail.com>
---
Changes in v13:
	- Use devm_reset_control_get_exclusive_deasserted() (Philipp).
	- Use DIV_ROUND_UP() for the clock divider (Andi).
	- Fix target-mode races and recovery paths: issue STO on bus error,
	quiesce the IRQ in unreg_target(), and send I2C_SLAVE_STOP on
	target data NACK.
	- Drop the arbitration-lost target handling (0x68/0xB0) and the
	redundant zero-length write case.
	- Misc cleanups, including I2C_FUNC_SLAVE and the Kconfig wording.
	v12: https://lore.kernel.org/all/20261016010448.324856-1-zychennvt@gmail.com/

Changes in v12:
	- Synchronize IRQs while initializing transfer state and issuing START.
	- Clear wake-up control if enabling IRQ wake fails.
	v11: https://lore.kernel.org/all/20261001075101.489660-1-zychennvt@gmail.com/

Zi-Yu Chen (3):
  dt-bindings: i2c: nuvoton,ma35d1-i2c: Add MA35D1 I2C controller
  i2c: ma35d1: Add Nuvoton MA35D1 I2C driver support
  arm64: dts: nuvoton: Add I2C nodes for MA35D1 SoC

 .../bindings/i2c/nuvoton,ma35d1-i2c.yaml      |  63 ++
 .../boot/dts/nuvoton/ma35d1-som-256m.dts      |  20 +
 arch/arm64/boot/dts/nuvoton/ma35d1.dtsi       |  72 ++
 drivers/i2c/busses/Kconfig                    |  13 +
 drivers/i2c/busses/Makefile                   |   1 +
 drivers/i2c/busses/i2c-ma35d1.c               | 774 ++++++++++++++++++
 6 files changed, 943 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/i2c/nuvoton,ma35d1-i2c.yaml
 create mode 100644 drivers/i2c/busses/i2c-ma35d1.c

-- 
2.34.1

