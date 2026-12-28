Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798486349;
	b=Mnl8PflBUdqPsXlQrjgoKUvcZjdGtdj3OIH6HtUX2Jk9GkNUr2O/mLsET56Lw2DWsKMU
	 cXTcBlrcJ7QXOuHCRJabwVQ0DWsW2EHq0ooqR4fgSAPvRrLmaJIHxGC0IV3AazTvhLf5X
	 q4BEb/O1wDKxAHke6BWwmw4gg68ONvd5BIymSHZZk8yM9xJIXCDnek2kmYWMdpFoY+cQ+
	 sezecreWodJIFddqrYLCmi4i5HvSUMpXMbWbs+RXxQbSn8tAH0u7hswjk+YSJCe8n7sBA
	 kRi1Qh93teS6h9mcbOmSMTwUEzaL3AIOaLLj6pkIC4Lgv4sNOZFG6cf8yhtYFh276AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798486349;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=EwCjkbuEq8KTUGSN8rpnhwj2Pbo8yNZuSb1rC4k20FY=;
	b=ubGTg+Y93SsBRk4wxT7791x5oakpTchfdYb403KMtE/TucDT86rGGn6r00+ssmB1mVD6
	 6UT2ohaj2Sb5Kgy0Bg7DpqJuKWU1bOQ8LPwg9nMuOJR1AWKJ+TWJffE5X70iXmzzDArU6
	 IOQilOmGrAvahTlMCYMkHWgrSde9GfoLr5KcjQg/wChWe/vIeWB+yNPenQrGiQun8j6D+
	 2iPJToa0j7T10F4pzii9M/LKv4ZfLbOWFjSIKsV8kcQOsBv6ohB4HpoYxxDPRbhZW5UWV
	 rMKNtBphK5xGetwHBOIZLGn7qyK/ihXBb5eUsrXJXdVlFZYm29glGebYNoVM0Ev5D0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VcziRCGK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B96DF606A6A5;
	Mon, 28 Dec 2026 19:32:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VcziRCGK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96B261F000E7;
	Mon, 28 Dec 2026 19:32:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798486349;
	bh=EwCjkbuEq8KTUGSN8rpnhwj2Pbo8yNZuSb1rC4k20FY=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=VcziRCGKARN9Sz0wi3LXS00G+Fht7Ul3mGEpHSM08Fq30dPHJcjSX6MhbX+aTR74F
	 eMqc2YT6O6bmcur/1DAg906i9jRrrMUSXAgZ0ANH0WVwWkUMIRZ1Vg795iPP+KMl/r
	 54BjZ8YEFL1QdpSpZpMS1jB5xidPIzNdg82C8lwdr+qzM0RJ1i58oWNCFwyDu+1NbX
	 /bu759btw64rdO8kM+DAhUkDhnpf4cAakj5IQDVHIy7bp3hp7GVxQAEWqnNIBcEuAp
	 2QZDtWat8CHESYPZZH+TA5ZIflb7qmFxnT9/gi0SExUslVqqURFNJU26gh9Yo1jgyj
	 eeX1fAarpnF4g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 8CDF43931061;
	Mon, 28 Dec 2026 19:32:29 +0000 (UTC)
Subject: Re: [GIT PULL] i2c for v7.5, part 2
From: pr-tracker-bot@kernel.org
In-Reply-To: <azAcK1Wjt9JKc1Je@zenone.zhora.eu>
References: <azAcK1Wjt9JKc1Je@zenone.zhora.eu>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <azAcK1Wjt9JKc1Je@zenone.zhora.eu>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/andi.shyti/linux.git tags/i2c-7.5-part2
X-PR-Tracked-Commit-Id: 111c5758f04db99006081b2d7401fc5278d7e0a1
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 69f3c82228c459545d24bba5726f2c5f136a4857
Message-Id: <179848634830.1943044.14771521253718037894.pr-tracker-bot@kernel.org>
Date: Mon, 28 Dec 2026 19:32:28 +0000
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, lkml <linux-kernel@vger.kernel.org>, linux-i2c <linux-i2c@vger.kernel.org>, Wolfram Sang <wsa+renesas@sang-engineering.com>, Igor Korotin <igor.korotin@linux.dev>, Andi Shyti <andi.shyti@kernel.org>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sat, 26 Dec 2026 21:13:21 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/andi.shyti/linux.git tags/i2c-7.5-part2

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/69f3c82228c459545d24bba5726f2c5f136a4857

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
