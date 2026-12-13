Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148202;
	b=mxyvh9ulA1IAFf9EKdfIBt7NYWkE99dgBgwZcaP/MdxY0xVCRXSsHa8SDs3W9sDYFYCG
	 u2b414rbwtH/tZKl7AeDmaZr1CQSW6ZMR8GUJvPa15/wVQ/hbhoayJX8YusQA6TH719m9
	 Snbz2rl20r1awBCJz4a0roBMVdBzTOtaLcWhIl/H9YbWy0vaR7hjs/FbwVMUl2j55or+X
	 h0cVXrhwwqisTKC8x0IFAhyixdye4FkkL7y79etuTHAdcGhKVQuNii/Xj3dum28XTbrAl
	 gB8UsVSDzXmiFY4xJmQmRBVfb7cZ3UEHEmDYaxug9wEuJ60x8wmh35qux105fXsSijg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148202;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=Nc8CzO5z/yjXfLXy6Vz5UBQaXkwuojD/WVDhUe36wso=;
	b=NBBd3BLnHcQjawiEoQbluxtTxNt3WpIAGTZ/cg6fNFIBdyVurpOaVJIyFZRazbqcypE1
	 x2baQ2mEsBWQZYzSA3EDZs9yhTzzMFIxn+6aL6A6VUIaSaw/zD5R2sjeIdTtOtKxkMo+a
	 RDFWvsqOy82D2XKKKF0/gSBV92GeQfN30r7Zu3yIn1qwRNBXwY1F7MOFc9n+VrZj0pnzM
	 j7xmRTOk4A5a3bpoSewwU4zA+WcYLvi7J61yavKn7BAq0qrCr1VxrkUQwgl0c0krd8NzR
	 KPXLMFgLJDxzIPQO2d/R0VjGn0V9SIfn0KwDLVmkSFWrhy28Jt54tWEvyZz6VFmA0CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dAXTPHOt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC568606A31D;
	Sun, 13 Dec 2026 07:50:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dAXTPHOt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 025261F00936;
	Sun, 13 Dec 2026 07:50:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797148202;
	bh=Nc8CzO5z/yjXfLXy6Vz5UBQaXkwuojD/WVDhUe36wso=;
	h=Date:From:To:Cc:Subject;
	b=dAXTPHOt5OZviMa7rH+7CpJSeJDgRBFa4/7co2IrizUuNp3jsVCGlvsYONfdbrLaj
	 sVNX98nx2argzdJKFkEPzPCFPGa8eSj48gw65vaay0vyH3qQ/6AF4ioWPN6kkGs1xo
	 wDgBxXY0HynsCn29/IZ7wSCC00gfeqTqr+WtS4n9GCksEdsXlL9tnG0wvpppfmty0j
	 5Ikix3gwx2AYv2lcX5vpEkXV5LT84XgTZonMGikieAcnlL0c7p47t8fe52FBH4zRoG
	 Xkb7XbQ0w7SWByVpObK+odSik9XIVy+0KOB5KWeOQWW243CfrEnsq+Nrv43H1qWGPC
	 zFlCFz1GLoQ1Q==
Date: Sun, 13 Dec 2026 08:49:58 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: lkml <linux-kernel@vger.kernel.org>, 
	linux-i2c <linux-i2c@vger.kernel.org>, Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Andi Shyti <andi.shyti@kernel.org>
Subject: [GIT PULL] i2c-fixes for v7.4-rc7
Message-ID: <ax5M--DMjTQ-s9KK@zenone.zhora.eu>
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

here is the I2C fixes pull request for v7.4-rc7.

This time we have a few fixes for transfer error handling,
including two potential DMA buffer double frees and an infinite
loop in the clock divisor calculation in octeon.

Wolfram helped me out with a few patches this round. I've merged
his pull request with two fixes for bus recovery in riic and a
runtime PM cleanup in sh_mobile.

Thanks,
Andi

The following changes since commit 292ac9b693fa0ccb541abb54c60a8507507ce364:

  Linux 7.4-rc6 (2026-12-06 14:33:56 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/andi.shyti/linux.git tags/i2c-fixes-7.4-rc7

for you to fetch changes up to 05095bfe7562ed171e2b1154139dd70f3f63117f:

  Merge tag 'i2c-for-andi-fixes-7.4-rc7' into i2c/i2c-fixes (2026-12-11 11:49:41 +0100)

----------------------------------------------------------------
i2c-fixes for v7.4-rc7

Fixes mainly around transfer error handling, DMA buffer cleanup
and bus recovery, including three patches from Wolfram's pull
request.

- cgbc: properly check transfer status and propagate errors

- imx-lpi2c, qcom-geni: clear DMA buffer pointers after freeing

- octeon: fix infinite loop when calculating clock divisors

- riic: fix bus busy timeout and bus recovery handling

- sh_mobile: balance runtime PM on probe failure

----------------------------------------------------------------
Andi Shyti (1):
      Merge tag 'i2c-for-andi-fixes-7.4-rc7' into i2c/i2c-fixes

Lee Jones (3):
      i2c: imx-lpi2c: Clear rx_cmd_buf pointer after freeing in lpi2c_imx_dma_xfer()
      i2c: qcom-geni: Clear dma_buf pointer after releasing DMA buffer
      i2c: cgbc: Propagate hardware errors when polling read status

Markus Haberlander (1):
      i2c: cgbc: Fetch the status of a write transfer

Ramesh Shanmugasundaram (2):
      i2c: riic: Fix the bus busy poll timeout units
      i2c: riic: Wait for bus free after bus recovery

Suyuan Wang (1):
      i2c: sh_mobile: Disable runtime PM on probe failure

Tanmay Jagdale (1):
      i2c: octeon: Fix infinite loop in clock divisor calculation

 drivers/i2c/busses/i2c-cgbc.c        | 43 +++++++++++++++++++++++++++++++++++++------
 drivers/i2c/busses/i2c-imx-lpi2c.c   |  4 +++-
 drivers/i2c/busses/i2c-octeon-core.c |  4 ++--
 drivers/i2c/busses/i2c-qcom-geni.c   |  2 ++
 drivers/i2c/busses/i2c-riic.c        | 36 ++++++++++++++++++++++++++++++------
 drivers/i2c/busses/i2c-sh_mobile.c   |  5 ++++-
 6 files changed, 78 insertions(+), 16 deletions(-)
