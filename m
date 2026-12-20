Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728126;
	b=We5lvaGUFkpcSbGCXnUnyfFim+beIo5L1o4CNQmN2JyWWdaydnjj5Iwt94JYg/oM6E47
	 pYi9VCzvv7ZSmhe+Vu1g7vbcv/icei26xNSIyJL6uD+Uh9j5boa4VvGmPZ/tuYDDDO4Zs
	 FDPii8P/+YMndcmAVjF+54/Jgwda0OTQi10B+yKwz3oy/u3WSkbYt0/0gdflgPXP8weuY
	 KdGZNPDzfvtn+avJPQLhVRkUNItMLxZlah6WpdVVMWGIHdZWoNqp43lCiPng2f/X6RI1l
	 zaU6bTQoVXWQrJY0eNJdEM6QsDDk+PL1VBn3eUbzvJ83f1x8Yky5RURv3trp0wJ6tHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728126;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=6Tn4JW0UN20Hb62jQB37kpZCMMNK0rJk3b2y+ouFMro=;
	b=WiFg6KTjKS0NBdR0Ey9vXSG+RjRsR0qHWcygSDkDGU1auHue+cBY9uqRCJ9b2YXmnvOi
	 NfHaab3N5NJtQ6mYHoMufaZ+uQ6GoJUuGa+bplqb4hgT+EZDPZmgzX2XMDZGTcjAjGnu5
	 dmWgZfPYAcC/Y0DPJlE0k/q3yLiufMzj6LueDCmr7mWp7eaJtIrkocubTHTin5Qc0TGz7
	 p7ZINOl2PagP8LYSywiYprmpYjRG5gYbwd+NYhNmxj75YOQQrwyup2+cWw2uCQiZOvzcu
	 aFSr3fBGnS2e5hejZGAim/JUzsffq6bzF8Rr3t4eP4V3VnimCTqSfrruxWWlV8tIdmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ctSJDkpT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEDE6606A33F;
	Sun, 20 Dec 2026 00:55:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ctSJDkpT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF5CF1F00AF0;
	Sun, 20 Dec 2026 00:55:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728126;
	bh=6Tn4JW0UN20Hb62jQB37kpZCMMNK0rJk3b2y+ouFMro=;
	h=Date:From:To:Cc:Subject;
	b=ctSJDkpTQ44gPDYGDlw+A95i8zU1nvMGmxeivm/qpNBigorDBClfJ+vmKX/1yYreB
	 gveJigDcLoOznzO+tJRK0gLncRW5/hTsRnKAjl/z5vAb17onTVyEZxiixtDo/x9yMj
	 Q9r7ugj9g97TvCiLFJkDWyEedIM3ywLJgcC9PkfiJj125E438JcCQ5mAPGucTGx4Vx
	 nAlF0QoM/FNVW2CwBGkp0JQAKZGPdphd7k1ZkBe/qDWIeiebPMJz/h5Hddk2tHrRLi
	 D8xi+YfIwXPEB+mII0qoM2hIAoGHTPcqDu/e8gULzEvLOHBFo8LBv4dZ85TL8locJ8
	 Vsx+cfBb/3o4g==
Date: Sun, 20 Dec 2026 01:55:22 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: lkml <linux-kernel@vger.kernel.org>, 
	linux-i2c <linux-i2c@vger.kernel.org>, Andi Shyti <andi.shyti@kernel.org>
Subject: [GIT PULL] i2c-fixes for v7.4-rc8
Message-ID: <aycm7b5ApqOXq-wd@zenone.zhora.eu>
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

here is the I2C fixes pull request for v7.4-rc8.

A slightly larger round of fixes this time, mostly addressing
long-standing DMA issues across three drivers. It also includes
a revert in virtio to prevent memory corruption and a few
interrupt handling and teardown fixes.

That should be all from I2C for v7.4.

Thanks,
Andi

The following changes since commit 0c2bc7e77f8a46125d6da37a048612fe7dd4be24:

  Linux 7.4-rc7 (2026-12-13 14:02:06 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/andi.shyti/linux.git tags/i2c-fixes-7.4-rc8

for you to fetch changes up to f874f151d44b4468be3bd7c547535ee71ad055ee:

  i2c: mlxbf: Avoid out-of-bounds read in mlxbf_i2c_smbus_write_data() (2026-12-18 01:08:05 +0100)

----------------------------------------------------------------
i2c-fixes for v7.4-rc8

Several long-standing DMA issues are fixed across three drivers,
along with a revert in virtio to prevent memory corruption. The
remaining fixes address interrupt handling, mux teardown and
controller state management.

- cadence: fix unintended clock reset during target FIFO cleanup

- imx:
  - clear stale interrupt status before starting a transfer
  - refactor DMA completion handling and fix mapping leaks

- mediatek: fix DMA cleanup ordering and failed read handling

- mlxbf: avoid out-of-bounds reads when writing SMBus data

- mxs: fix DMA buffer handling on transfer completion

- pca954x:
  - keep the mux powered until child adapters are removed
  - release parent IRQ before removing the IRQ domain

- rk3x: avoid sleeping when disabling IRQs in atomic transfers

- virtio: restore uninterruptible waits to prevent use-after-free

----------------------------------------------------------------
Gianfranco Mariotti (2):
      i2c: mxs: terminate and unmap DMA before releasing bounce buffer
      i2c: mediatek: reset hardware before unmapping and freeing DMA buffers

Ian Rogers (1):
      i2c: mlxbf: Avoid out-of-bounds read in mlxbf_i2c_smbus_write_data()

Mehmet Fide (3):
      i2c: imx: do not carry the interrupt status over to the next transfer
      i2c: imx: wait for a DMA transfer in one helper
      i2c: imx: unmap the DMA buffer when a transfer is terminated

Sanman Pradhan (2):
      i2c: muxes: pca954x: fix cleanup ordering in pca954x_cleanup()
      i2c: muxes: pca954x: free parent IRQ before dismantling IRQ domain

Sebastian Reichel (1):
      i2c: rk3x: Do not sleep in atomic polling transfers

Swark Yang (1):
      i2c: cadence: Preserve control register settings when clearing slave FIFO

Yuho Choi (1):
      Revert "i2c: virtio: Avoid hang by using interruptible completion wait"

 drivers/i2c/busses/i2c-cadence.c    |  3 ++-
 drivers/i2c/busses/i2c-imx.c        | 43 +++++++++++++++++++++++++------------------
 drivers/i2c/busses/i2c-mlxbf.c      | 11 +++++------
 drivers/i2c/busses/i2c-mt65xx.c     | 36 ++++++++++++++++++------------------
 drivers/i2c/busses/i2c-mxs.c        |  9 +++++----
 drivers/i2c/busses/i2c-rk3x.c       |  2 +-
 drivers/i2c/busses/i2c-virtio.c     | 15 +++++++--------
 drivers/i2c/muxes/i2c-mux-pca954x.c | 12 ++++++++++--
 8 files changed, 73 insertions(+), 58 deletions(-)
