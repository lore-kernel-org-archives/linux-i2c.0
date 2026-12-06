Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796517964;
	b=PE+kB+4+BCkBRfL/+x+kvQTykjDuh6DrLZvQpH7DsmLLcbE1bfa7cW8WsL270+QtPfPV
	 BARTF7AHC4XbZffHAfG2DSEyeaiK+JDm4E+GaXpinBRLGk6fXScvqD7f6f3eG3SdD2+G/
	 oUxDVMR/NnqueotZfbwLGi7JbNmPMtSeajo9IAG4errzKjbjkuTnIPhjCC4oj0Jn7nuWI
	 PaiwXt/n/l8qh/i9FL8MpniogyA6FBJguvokuWakbXZQzAGiahrHGPZWlMY1NCB0y3X3J
	 gcuO79pBRD2vVA3nRkpjWN+8CtGxxtBxS7iUTBJPy9LMVXDnw3KgpaDB6hQNwopeqSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796517964;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=9rmEW0WOyZ2ddFkP1EkNyYifbZd9gFLI+ZTIAs9CwJA=;
	b=QuE0VmEDwIHv8Z6UvbGYeQ+cw/QjdCiL6o/M62xNSXmHX683emjqakQJwC8TXRuhDE2z
	 DHxhTycAcsfmVoV4LeOppCwNGL6co+q0j4dGO6Th1gR9nCrHYtUOCRW3VXOumX9cBFE40
	 2jjuRAqydS3igw5iH0Q7TxcwLOwdObDq0m8CFN4LVM47ztyTBbLAo+2UajnzPljM9ubll
	 HCjE0SbXnvRofwNQclCzePMeTkGjt3gCwYkVrPSR/L8UnLvDhW7NjWDNMuPRJP++Cifd+
	 EAfld1vjXHhSOsRioQ5ZRMwdavU8JsvyGkkQmz6MWeiQNYAPHbdZyrFB1fEVtILNisA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OBrwBGhc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB126606A31F;
	Sun,  6 Dec 2026 00:46:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OBrwBGhc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6BC61F0093B;
	Sun,  6 Dec 2026 00:46:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796517964;
	bh=9rmEW0WOyZ2ddFkP1EkNyYifbZd9gFLI+ZTIAs9CwJA=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=OBrwBGhcGO7sPHCe2oj42e89J27GlFXt4ny+dMAYR3Gn9F6EFU1yDJ2xATdmvdAme
	 0GFXhrG0TpnI0YqqGCzdH7bBCuaruCjuKUp1YwdozTpJEPCs0EsJqfpxwx60fVR93i
	 GZTosFYE1FvDHU9U73UFZ4Ftbdr1dxQ+ga9owP4I0Nz0JoWA+gj4T832tQ2/qWk8JK
	 t4n9AZIB7QntYXjYJaEIbq/1sZLR6sOglbcE38DGiSQKnB+uVPgeOBThAW1yUfS3WP
	 OOUvC+hdBgsx1SK3Y6FcaBN6q+EqFb726JgfQ/z4sIL4nVcMkOqcJltmFB+PDOk270
	 mh/cqnoCISR9Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 9934C3808236;
	Sun,  6 Dec 2026 00:46:04 +0000 (UTC)
Subject: Re: [GIT PULL] i2c fixes for v7.4-rc6
From: pr-tracker-bot@kernel.org
In-Reply-To: <axStvxAM1iUGGBoI@zenone.zhora.eu>
References: <axStvxAM1iUGGBoI@zenone.zhora.eu>
X-PR-Tracked-List-Id: <linux-i2c.vger.kernel.org>
X-PR-Tracked-Message-Id: <axStvxAM1iUGGBoI@zenone.zhora.eu>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/andi.shyti/linux.git tags/i2c-fixes-7.4-rc6
X-PR-Tracked-Commit-Id: 956c5bf1c83eb222b603187cf5ded87215db7cf5
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 9d6d8bdd5ad5f97fc1894cdf89a6aeb3184d49d3
Message-Id: <179651796312.2417480.11080344004024035553.pr-tracker-bot@kernel.org>
Date: Sun, 06 Dec 2026 00:46:03 +0000
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, lkml <linux-kernel@vger.kernel.org>, linux-i2c <linux-i2c@vger.kernel.org>, Andi Shyti <andi.shyti@kernel.org>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sun, 6 Dec 2026 01:37:29 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/andi.shyti/linux.git tags/i2c-fixes-7.4-rc6

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/9d6d8bdd5ad5f97fc1894cdf89a6aeb3184d49d3

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
