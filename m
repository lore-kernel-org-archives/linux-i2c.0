Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941952;
	b=etT2Hjt+yF530lMrCn3GYg9w5yxM+O5ipgYXakkRXSMe5BV9GAAfFK7Wqi8cR6YchQSD
	 dv3OKUo7FwwVIOUEX5zW/022xmptaocVUUIByzu0iWbXN+YJ4D9XWtr2IMOThxXOF05uS
	 dEDRpBt99udSIiJ9OTBKeNJNhSQ9outOU22xSvcKR38+5uYtV/g+0XwMCgeGYc7i7tRXk
	 IRby5hYR2Q3U59MRrAezeh/VU7UYtaBSoJrC5i9t/sbxwTzMAfUUz5435gZBNHWl+SPAo
	 sHtRtnLKOk4dZln7PYVhuj/R7nFKPHTrudGm/kDVpT1nGscX1SFmmCa18Y59EwMN25A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941952;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=aBDUdGj7PvsNRFuy6HV5ScV0k32yqLIkICOBWQDbyOI=;
	b=GorjSbEkcZr7QTTJBlzk9YLk4BHpUjvjwXulCwJL73bhftFCzTBQLkBDsk8y47EHDLqV
	 1gu+/rl0o+mBlDba7XAQkzYzL7S+45cTTe7i1s0QAl0Nr59zNhL7kb91cAtjroVDzDkj0
	 VcsXOznzXIIobVRU1gZULYx5mJ1QyZm1Qjw2w4yO+9iaqAqtyRDicA7G2DGOEm2lk8w0K
	 y9+N40Vh3nbf+CX490QIytRlQv5qi/H6Fqgv2DC3BjBxU3nqTUvL3Z3tRf8YfyRy62AC9
	 6Tb7D6l7y4ODZMWIVpMv9v8Gkl5eROZaS36JCJUPgiIHE+NuEU+HfFyGBSCFEmFZ3wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iy3OXEAx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63B09606A329
	for <linux-i2c@vger.kernel.org>; Thu, 10 Dec 2026 22:32:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iy3OXEAx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B12E1F0092B;
	Thu, 10 Dec 2026 22:32:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796941952;
	bh=aBDUdGj7PvsNRFuy6HV5ScV0k32yqLIkICOBWQDbyOI=;
	h=From:Subject:Date:To:Cc;
	b=Iy3OXEAxGAZ3LmpeICsOEnxOvYsPdzLRHpS0x5JxkR0RjVRs3LmJc+kjnCQLiwvCI
	 LPfawCi2TlMkMvNx2LJcFuk3ZQiKoL0JlqDxja+vQKt/baZox98fIWfptiThC1OpPw
	 zOBEAUYRqDOMAR4qqQoZZ+nb7q+VbVpK6uufNzMZ6C/VZw/FAzJcGxABME7bDbnNgK
	 keEIuPycn8bcxgPOon+keGYsAzCA21ZbG0No9QrA6j01lAE7ebSEVZrCrDmxHFrJVG
	 YcgH5ORARI9788C1ksxITp7l3uDCmnhx29UOssAUnI85Jd3jgX55vt9oi9kCyC+ZNV
	 5S2esTuhFShRg==
From: Mark Brown <broonie@kernel.org>
Subject: [PATCH 0/3] i2c: dwc-adv: Add Arm AGI CPU support
Date: Thu, 10 Dec 2026 20:23:08 +0000
Message-Id: <20261210-i2c-agi-v1-0-619a45558b36@kernel.org>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAC8KG2sC/y2Oyw6DIBBFf8Ww7hiKCNZV/6NxATi108RHAU0T4
 78XtbM7ybn3zsoCesLA6mxlHhcKNA4JrpeMuZcZOgRqEzPBhboKXgEJB6YjKKsCkRcKrdIs2ZP
 HJ32PpkdzcpjtG13c43/D42dOE/HUmDUBwY19T7HOFp1L8E7tao8hmGO7zo7ldBBbU0qYpxA9m
 v54ZCmBg6i4kUbrmxXyHilPhazZth9W1gOU2wAAAA==
X-Change-ID: 20261208-i2c-agi-583ee036eb67
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Aniket Limaye <a-limaye@ti.com>, s-jain1@ti.com, 
 Breno Leitao <leitao@debian.org>, Joyeta Modak <Joyeta.Modak@arm.com>, 
 linux-i2c@vger.kernel.org, Mark Brown <broonie@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1323; i=broonie@kernel.org;
 h=from:subject:message-id; bh=2gtRAPA21ALkuD9BLeXu0SOlSkFj8OPs9N/uuVsPbkc=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKlNWoa4tMOsGvVbfXRnXVjnna2bLHpS+01fjuEj14Kt
 i+/18jWUcrCIMbFICumyBKXxf2yvuT1Gr6DC9tg5rAygQxh4OIUgIlk/2H4H3iQw2fTy6Ztsn93
 vJ31SJfnu6PLKoUtkddCZWeaPa188ojhf8jrm/o1H/5f3CmuJFRk7JN53rfr/K/z9mKb3I8IKR1
 p4wQA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

The Arm AGI CPU uses the new version of the DesignWare I2C controller IP
supported by the in flight i2c-dwc-adv driver, add support for it
including baseline support for ACPI.  The patches here are based on the
series for that:

  https://lore.kernel.org/r/20261111-tda54-upstream-i2c-v5-0-280a4a779b24@ti.com

and were part of my testing for it.  If these are OK it'd be great if
they could be rolled into any new versions of the driver.

Signed-off-by: Mark Brown <broonie@kernel.org>
---
Mark Brown (3):
      i2c: dwc-adv: Allow clock rate to be specified in match data
      i2c: dwc-adv: Read ACPI bus speed limits
      i2c: dwc-adv: Support the controller on Arm AGI CPUs

 drivers/i2c/busses/Kconfig       |  2 +-
 drivers/i2c/busses/i2c-dwc-adv.c | 97 +++++++++++++++++++++++++++++++---------
 2 files changed, 78 insertions(+), 21 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/rafael/linux-pm master
change-id: 20261208-i2c-agi-583ee036eb67
prerequisite-message-id: 20261111-tda54-upstream-i2c-v5-0-280a4a779b24@ti.com
prerequisite-patch-id: d2b8dc87d418c82e7e58aabf15de0dac9d09d15d
prerequisite-patch-id: 4a993f5cba22b3509e8eb6e0736d9095b70cebf1

Best regards,
--  
Mark Brown <broonie@kernel.org>

