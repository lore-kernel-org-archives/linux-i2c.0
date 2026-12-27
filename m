Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798351527;
	b=Y/554GacPfHlAOBNat5enTHf+yhwCQS3enV1GRVls0Ks6BAqN6RHKgvPccQXQprLTZnc
	 uci6FhT15BSJrcSECvWX+7BWFIo1wn+gWUOzteD7lFw2K4aucoUI/JK0Fk10ZNsMrtEPp
	 AigYzbpNwxFNcf3wH5VtfbTpywvSiAPS3JKTnhjQIVCxNRMj4M2x7pWBBAeh4Mbh4CZRP
	 ljdVQuhGBqGJ7rbqPVlPmqVajwpm2VlLn/TyPGSTbLv01KIcKc71uZJdkXnvHAzHSWWtJ
	 45K5maf8GxXh41iDGBXda1n8/Hq/+vnEYbinTAp32sbNWGaGh3d6Jrfc1LArtTpZ2zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798351527;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ic6FrWI5/zsBKyxIlF9931rpe1JeDY96eYSQwO6GJPw=;
	b=sbs7CTUT3YDShVYxiTC52jidCxKNZYPdIDFDXnUhyu6cGyxe7rqzgeNjaz1uEh+rLq08
	 Gce04LvC5uO8j4OctZN4i5c6hD1fte4etb1Vtpcv3FLD8XIMZIMZT2DjWX2JWnWd2wEsN
	 ZqwbWpilgv7AvxFuIwxrMeCubPdDr+AfzNVzd9uazNzFRUjPJZnD30iTl97QEzDb11wJ0
	 H55dOaTu913wr7bDt0ud7kXi0t9tt/WhmJshU2ekec7khFv1Ulqsme0+kdU68eZ+XwdYF
	 dd0riU56zN4uwwvDYJi3AHQaiLT0o2+VzPaLrOl1BF1aOW2dqtXyjlt4OWeSxBIev/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F8VYLBwl;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFEE8606A31F
	for <linux-i2c@vger.kernel.org>; Sun, 27 Dec 2026 06:05:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFEE8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F8VYLBwl
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f776e574d7so40283105ad.2
        for <linux-i2c@vger.kernel.org>; Sat, 26 Dec 2026 22:05:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798351526; x=1798956326; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ic6FrWI5/zsBKyxIlF9931rpe1JeDY96eYSQwO6GJPw=;
        b=F8VYLBwlsfeTKB/RB1z4iRNpF+ajccKlyiKZq4gkSvKZeTWugb6lewh1X2N9ezI0RD
         Ihr6+3qc15yv+GOQojdl3LS85pwBKua6EmGC1dLe1DZbaPGtT1dmqiin3dVUZc5/KkAN
         LTb5nPNnlIlIAoKIn2uWky44yOIUDuq81UE7YiZ21iSFp/z9ITiNT2OwfB3E0r1BEQuw
         Q7HrwWiUkFK5RLkAQ98j05+xeI1FWpAy5sL7IOdFytpMq0xFDNYZQXZzqY7M3otZ3y1S
         m/DYhCmlVQCk9iykhslC4S1JSJZf8Xv/u5zFpY7shA16ZruDL3HyIH13hm6bgRfwLkk+
         fIzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798351526; x=1798956326;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ic6FrWI5/zsBKyxIlF9931rpe1JeDY96eYSQwO6GJPw=;
        b=I0Terso9TcM8bPgOCwJSnUBJNPpS1vCPQFxPb7HaWoXzJUEgxOb1fz2dWNYrRBlz0u
         s28VJqwhB+B6IEsaS7VTRA8/muQ6YrsMCfSMINkNsqsluMIQSc4zW/ehjW8IWZAg7TmE
         MzA+jeSRhSdV7MSJdtTMknW3sjfp63H0n4gfoBZCRu3F7xdJLKe1YcfnwQBC+A9N7yNN
         azixetwiOcACGUM2kQQu4lxhlmSC/OJkobVuEjeT0d4PaIf0kjQGzOKBmQGP2Z7q3iGM
         L/4QZvnkZ6ZShBEFHoSKKCF9pwIGphJv06f4C+iFuDBXjmYdgvPVFrREbgmY9Jrde24B
         FU+g==
X-Gm-Message-State: AB4q+uFaisT3N8W0/nKN/qlfuH8PYVwGvcj5sclBiwH0nocZ0UUx+0SC
	D3ibh9yRbj3IX8V1nnBwhmm9ZHs+seRUZPrfqiZ8tFMFF0ixlFDJ6rAd
X-Gm-Gg: AZFdTZfotWcysYj6WoJAAsS+w1YdvIxmysGiTb7aPb4H0Y+IKKRp15GPZvDfdkpDKL6
	JBb8LS0GbfrbS9JKqfP2wGraw6S0GLrks2C3ftv/utl4Ompz8pyUANaFvidA3VRx8Xu6UBdmRQF
	vMiOPfRuC8UH+AgP1IpJ+mlIcxZAglEsY8UmHbr0gsMxKqK7x5ZUURcJucJi1S0HxpSTawFlpDM
	DZdDjbWtIv+veA/iDp9kfElQTbWJzbxa6uobeCj0jtRzglJW5wxlIt6I5ny2WT7aXegFO6vmxM2
	6NVyLX07tnmWiuOL8BQSQJE8V937PwlDVTyZeAvSdh8l50f3DUcvn5d1P3OyLUrd3GcpN8+scWI
	bkd3V11AgeCScdzie6jIkymLT6ru5OyCH4pYdpz8zat2hBXPhSZ4QULt1GZNTbn5TziqTN/SF59
	nPiVoswjDr0prF8HGIYXlMtu9IBR2pMtek/02pBvV3nQj1GUwx2fvfIHK1/wtPTdVrdetyuNczJ
	dY41ZVDE46bdU5/1rj3Ckvln18am8AxT0k9clL5BI0QiNqEQsQcgiaoqN4iZmIJIkOimGrKcsNJ
	HTEdydxB+dmy4vbWAX8jORSuJFci6YtjyHe7ewJE/PpLtXxmNJp3Pr6MeRh+CQ==
X-Received: by 2002:a17:902:cec1:b0:2f7:6742:1caa with SMTP id d9443c01a7336-2f772124a36mr135256565ad.22.1798351526086;
        Sat, 26 Dec 2026 22:05:26 -0800 (PST)
Received: from l3g0land.localdomain ([49.47.195.249])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f746e666d6sm127211375ad.56.2026.12.26.22.05.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 22:05:25 -0800 (PST)
From: Saikishen PV <saiikishen@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: linux-i2c@vger.kernel.org,
	Saikishen PV <saiikishen@gmail.com>,
	linux-kernel@vger.kernel.org,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Wolfram Sang <wsa@kernel.org>
Subject: [PATCH 0/2] i2c: core: Handle SCL read errors during bus recovery
Date: Sun, 27 Dec 2026 06:05:12 +0000
Message-ID: <20261227060514.2259-1-saiikishen@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Generic I2C bus recovery can report success after failing to read SCL.
The first patch propagates the read error through cleanup. The second
adds a KUnit suite that can inject the failure on a chosen clock read.

I ran 14 KUnit cases on x86-64 User-Mode Linux under WSL2 at
902b6b938e50. With the test patch alone, all seven cases that injected
an SCL read error reported false success and failed their assertions.
The seven control cases passed.

When the first SCL read returned -EOPNOTSUPP on an adapter without SDA
readback, recovery issued all nine pulses and returned success. With
the fix, it returned -EOPNOTSUPP immediately and issued zero pulses.
An adapter without SDA readback still completed recovery after nine
pulses when all SCL reads succeeded. All 14 cases passed with the fix.

All 14 cases also passed with CONFIG_PROVE_LOCKING, CONFIG_LOCKDEP and
CONFIG_I2C_DEBUG_CORE enabled. The run produced no lockdep reports.

I built the test as a module with W=1, with I2C both built in and
modular. Both builds linked successfully. Each emitted one warning in
drivers/input/mouse/synaptics.c and none in the files changed here.

The test uses simulated SCL and SDA callbacks. To repeat it, enable
CONFIG_KUNIT, CONFIG_I2C and CONFIG_I2C_RECOVERY_KUNIT_TEST, then run
the i2c-recovery suite with kunit.py under UML.

I used OpenAI Codex to help draft the fix and the KUnit cases.

Saikishen PV (2):
  i2c: core: Propagate SCL read errors during bus recovery
  i2c: core: Add KUnit coverage for generic SCL recovery

 drivers/i2c/Kconfig             |  10 ++
 drivers/i2c/Makefile            |   2 +
 drivers/i2c/i2c-core-base.c     |   7 +-
 drivers/i2c/i2c-recovery-test.c | 169 ++++++++++++++++++++++++++++++++
 include/linux/i2c.h             |   5 +-
 5 files changed, 190 insertions(+), 3 deletions(-)
 create mode 100644 drivers/i2c/i2c-recovery-test.c

base-commit: 902b6b938e50b59e47d86d701f9ad36f24d57a48
