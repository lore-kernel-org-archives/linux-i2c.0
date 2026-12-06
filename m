Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796517453;
	b=cD1NpEWaK4M57mE8R+LunV4Dj48P+6QcxCmMkiOI3VRNvgT5/iVHT2rO2ctiHr4tJE2f
	 OV3Z2Wxt433VN+pYtyRLNVc+7iowZqUFRWOYE0M6LODSUTW31+K64XNMmSoPOOERJ3mYS
	 nahzDl7GIpgXbr4k7mxkJUyeGgik3JuCpcvyGozyG2Fz2jwXHIr9nK+ALvSM4rFOgCmsa
	 HbLInRRDAE0iPPxKgUDmsFWW2VWO8Zr23gmoY1tb7dRGvapoP6Umsk2WhTBssNoRrRzT7
	 bQ8y1mXbDmQ5ZYjQxQxMJ/rynBaGi5JUDTj0qGlr8C/70dDW3vvnsTYoQLKc5TsTEaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796517453;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=D9vlapDYzgEO+Jz2ObuJ0OSC8ODb9eBTKwnhpp3WD+M=;
	b=aRkvxdZhnXl0PTFabAom4XpLWNbbxP4Go4lEwbLnILtJY7AGROT4e9Q8E2XHuVdbZeK+
	 jpU01wSkIUCjo9swyDA8pp0XTPIRwvBSAL4EmsRK1P1T+lbUeQ257TFjBokmiu3gv1Grz
	 bR1QuY5RCFAjeGWidSnjtltEesMonwHmeUqxo4Enn/nVaY9h20eXYMPc5L8EoXk4tbkfM
	 IuJv1vsIO/3cIb+GIljrTYQNZVYWQa0I6trFybHJFgR+R+OVDNzd50iXykIVj23jg2sZ1
	 yfSsnQXk6WR8ETh+sHGuo4KOmL9a/0m+fFm3sWHTS7I2HbRUbFyCTBG1Az+UyuZFQeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k9w1fv84;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B661606A31F;
	Sun,  6 Dec 2026 00:37:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k9w1fv84
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 455071F0093B;
	Sun,  6 Dec 2026 00:37:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796517452;
	bh=D9vlapDYzgEO+Jz2ObuJ0OSC8ODb9eBTKwnhpp3WD+M=;
	h=Date:From:To:Cc:Subject;
	b=k9w1fv84qr9kf8lTvRq6HFVy9lVmCUrjbBhQL61tKmypS/nSF6u6irRf887RsLMnW
	 iu2IQJsGAc37IAsHjW3S9ioa884G+nUm3h0WdFcOfy5bS6UePC5IMwAqZhXHbuMGtU
	 vDCWTt8JLpWn7JCcyuAi6GYvMPkxJBaisa0oTqZnA9rr+9rMD5w6z/jv/yUPq2z/zF
	 psh8XkVlnefPqOSPJGeJOh1uj1/+s9V3T1+x1lZZUrVhQ6n1IwI+pnMLoZTP/PiUsZ
	 lpdsGLXSwrKDnEcSmOKpRRp25QzQOHK0XNPO67UWFmeHKOtjuuQqLE2mYWx4mnZ0bR
	 d1qFRQzLlxU4A==
Date: Sun, 6 Dec 2026 01:37:29 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: lkml <linux-kernel@vger.kernel.org>, 
	linux-i2c <linux-i2c@vger.kernel.org>, Andi Shyti <andi.shyti@kernel.org>
Subject: [GIT PULL] i2c fixes for v7.4-rc6
Message-ID: <axStvxAM1iUGGBoI@zenone.zhora.eu>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi Linus,

here is the I2C fixes pull request for v7.4-rc6.

This round contains three small driver fixes, mostly around
initialization and cleanup, plus a DesignWare maintainer update
with Heikki Krogerus taking over from Mika Westerberg.

Thanks,
Andi

The following changes since commit b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f:

  Linux 7.4-rc4 (2026-11-22 14:57:40 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/andi.shyti/linux.git tags/i2c-fixes-7.4-rc6

for you to fetch changes up to 956c5bf1c83eb222b603187cf5ded87215db7cf5:

  i2c: rtl9300: set sda_num before registering adapters (2026-12-01 23:48:54 +0100)

----------------------------------------------------------------
i2c-fixes for v7.4-rc6

Three driver fixes around initialization and cleanup, plus a
DesignWare maintainer update.

- omap: avoid deselecting the mux twice on removal

- rtl9300: ensure the controller is configured on first transfer

- spacemit: use an atomic-safe delay during bus reset

- designware: hand over maintenance to Heikki Krogerus

----------------------------------------------------------------
Anand Moon (1):
      i2c: spacemit: Avoid sleeping during bus reset in atomic context

Cong Nguyen (1):
      i2c: omap: do not deselect the mux-state twice in remove()

Mika Westerberg (1):
      MAINTAINERS: Update I2C Designware driver maintainer

Stephen Howell (1):
      i2c: rtl9300: set sda_num before registering adapters

 Documentation/devicetree/bindings/i2c/snps,designware-i2c.yaml | 2 +-
 MAINTAINERS                                                    | 2 +-
 drivers/i2c/busses/i2c-k1.c                                    | 2 +-
 drivers/i2c/busses/i2c-omap.c                                  | 3 ---
 drivers/i2c/busses/i2c-rtl9300.c                               | 7 ++++++-
 5 files changed, 9 insertions(+), 7 deletions(-)
