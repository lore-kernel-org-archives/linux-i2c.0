Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904407;
	b=xmYBVhpkAyEq+SilCnCRWBnjglsbF3rJVMbPtnGKQZjW1ctUXuIJDZIZdgW50Xf7kmYm
	 2sD/ZBYemzH9JkpJrLfVIN8jUkExLSlBxYl2UcKdU08J0t4I7hW0kYYPCd5vD2pa5UjDn
	 s4TKjsHJykQo7m9xR72Wz4OUMSISZTSioS365T5FZoOJV/hhJm+hMYfTyXS+zilXE7+An
	 nVdR6vMIMRPU6tBs5748i4TGiXhL9AbVqDojtChCpPA5lzi3Pox6Ifu5cjgbeqn3dphWD
	 T8FXB0IQ7EfReA/b+fwTk5snC7BClMG7tEgtxw83zbDaBxyBkm99Kh1+L3W9jpRrO5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904407;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=uYDyc0zrxk5/bAudY4uyrLC/Dh/DcuYyLwRqB7dsJy8=;
	b=DOxWTgcnuBcPn7Ad0oRCuweEpciaUwetsmi8MdITEWUGNV2eBcmZCxD/Ld2un1zuKo9I
	 L+Xz4/MNqwwll8yavJBCPLBLoMuuuiUXcbIocyBcAl5AGk1jJlrmGXLxFWaPsiRJ0PY1k
	 p7yl/lS7fDPnNrguODpSxRk58uF0NS+hYkQTS4VLC+Js5jt+cZzRBbJK2e3RAofFuMkg7
	 xP2/t/nY1GzcFX10881ODr9Rfa1rr7QFBtD46Zn/kdcf+/9VlIaDBk/3LZUN8m4XLceBN
	 r7bFgSd8bslPpWdhjaKFSqA0zcfwi+hTKI6+guU2+UcSyd+OLBLV6UGcd3jZRYqoafg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F7kqA0oi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68B7C606A31A
	for <linux-i2c@vger.kernel.org>; Thu, 10 Dec 2026 12:06:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F7kqA0oi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F1541F0092B;
	Thu, 10 Dec 2026 12:06:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904407;
	bh=uYDyc0zrxk5/bAudY4uyrLC/Dh/DcuYyLwRqB7dsJy8=;
	h=Date:From:To:Cc:Subject;
	b=F7kqA0oie1x7S1HqlY4tPqV/vGgZ1UlUvNDh8LIdQzHn3u9cs7ETpc4PCINP8k8ND
	 6WFv9Shji3itP/KSNeuUuS/cDyn43wv9r2iJKldGhcfRfjk3cby5IxClvP9tPMpph8
	 Mk8to6raZZGn+2Fxym1eafMTXgIDH0bnd53LBYwyzfS2D73AXHwz9J69w2gL9t5ZI0
	 hYgNYy8hsSYpJlUs/aK2tHFG0rqQbBNhcBY+HnYVuHjtfauRFhX7IglWobe5Dz5V65
	 LrseW2mG/47rgW7cx8KiX29kOvDjQo/yRIcAaI+0NaLn5S42vwsuKbXrhAhLhUImN6
	 mWRyZsizmOgKA==
Date: Thu, 10 Dec 2026 13:06:43 +0100
From: Wolfram Sang <wsa@kernel.org>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: linux-i2c@vger.kernel.org
Subject: [PULL REQUEST] i2c-for-andi-fixes-7.4-rc7
Message-ID: <axqV07PY30jDWPCc@shikoro>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="MrVljo99jGOVukG/"
Content-Disposition: inline

--MrVljo99jGOVukG/
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

The following changes since commit 292ac9b693fa0ccb541abb54c60a8507507ce364:

  Linux 7.4-rc6 (2026-12-06 14:33:56 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/wsa/linux.git tags/i2c-for-andi-fixes-7.4-rc7

for you to fetch changes up to e8cd356c55387d0713f613c906e535fe7fcdda5e:

  i2c: sh_mobile: Disable runtime PM on probe failure (2026-12-08 23:03:05 +0100)

----------------------------------------------------------------
i2c-for-andi-fixes-7.4-rc7

* riic: fix recovery
* sh_mobile: fix RPM ref counting

----------------------------------------------------------------
Ramesh Shanmugasundaram (2):
      i2c: riic: Fix the bus busy poll timeout units
      i2c: riic: Wait for bus free after bus recovery

Suyuan Wang (1):
      i2c: sh_mobile: Disable runtime PM on probe failure


with much appreciated quality assurance from
----------------------------------------------------------------
Lad Prabhakar (2):
      (Rev.) i2c: riic: Wait for bus free after bus recovery
      (Rev.) i2c: riic: Fix the bus busy poll timeout units

Wolfram Sang (3):
      (Rev.) i2c: sh_mobile: Disable runtime PM on probe failure
      (Rev.) i2c: riic: Wait for bus free after bus recovery
      (Rev.) i2c: riic: Fix the bus busy poll timeout units

 drivers/i2c/busses/i2c-riic.c      | 36 ++++++++++++++++++++++++++++++------
 drivers/i2c/busses/i2c-sh_mobile.c |  5 ++++-
 2 files changed, 34 insertions(+), 7 deletions(-)

--MrVljo99jGOVukG/
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmsaldMACgkQFA3kzBSg
KbatwxAAqu1xmpUJwc+HcIBcHRfq4XC3vlwDWkjAzdb+iCr2zAK304/kIU8wWeQN
yMZxqF+QH5Lx4BLJiLVGcHAKnmY/zR4hh3FIZBBN4lQ0Tgut8dW5Qa8G0dTfm/la
/+KD7P/Nkur1qb4D4rsM0lFmexeFV5oYxJfo4MAQ/B1sZpBuI1zVAZBNMag+vbuW
vhezyZ7QtPLFEbCaoqqWHszFUyy36PmsPXH5tWlh6ttv+qjvp2QuOYWKnjKttzu3
ZKq1ghcP2fXlcaHHzCz/Kmg6PWYA9rl6tsxhqgZLycauozXUL6G1yhKzIWqAclGe
bIQ7SLftsw/tyn+JGaeb5MQ/wC/znJGaHKw3jW4R95eJI52kfueHqGhRAcqJqyZL
pvIh0OzOQ8bsFiadWZj019H7EcLogE0dzsiL++yB4ZW/WtxuguJcb6cCZuyexaAF
axxRyt8rIkzubrRTlOK6O3vz+P1bpKjjEfhqWPsdEHik4kgAMr0evbmKVZSrHsTI
z6OGNEY/wY0DNgtY+4Tu1PSaL4SuFBtBrNA62ryEPKgK92MtZWscwmxnEgEfx4Ja
FC37KDjO0mwVQs84nqx9sdALr8rFYV+RRPm0DHWVca9yO87w8h02pR04yFwhKOqx
qwyia4dfBWYTxsWLaaA3r4UlH5KTartxGQDC2skuj/6Xs5lrQyc=
=pPVu
-----END PGP SIGNATURE-----

--MrVljo99jGOVukG/--
