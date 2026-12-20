Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797732227;
	b=iPd7IdruQTVMY87CriEDKsphlY+jfjLq9sdn301elnEDh2qgMcQfAYEvh2dgiGbeOtZr
	 6n7ItS7Q4uCN9kQcExIs9Di1YXb4F5BuX8ET0iEk0fWopBqyPhLRid+mp36iJI6O20OUT
	 cFk1dSB6p/FuH2vGAr1uzXw/ydOkDnHIjLvq7tYscCqY0cDc3xi3raD4oqt9GfTby3FcY
	 uLS6RWSh2pNGn5lPMil5K6f918AU2F7AQCj4d2XdjvGdKsOs6QlwMvi73kMi/eow9g8J1
	 +JeLYIhDoSnjFbIJuKYkSUm4Xa6W8O6yeZjt2WtgCp839X6SZZ0ZX7QTjfeU4//woWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797732227;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=9d4fZ+BGxewciBSofpTsywgcGYqaPmWta5/BVeDTD/8=;
	b=BW9O4imNXE/H/HLzxKqa3U+bZNHegpbRnebun77StFpFkWx7WAOHW3/k4YNdOkvb0PVE
	 jEZWJzxFK48cyuHxc+Qhqm4Q0miFhps9bbgsuZ+tURzXqAGUJPDrRHrVDlPZUZWjvTG4O
	 1jKXoMaiMYiJtq84sLz8vigM7L2vQZhyTNb/csHzzQ3Aqo3eBcAOH7lg3GnuBGS6PC4cl
	 0AQNeNyWXTZdQqdn5FawliC9FZOWxsq9jzVWs/0L/+tcIW/z7So+Rp61QBWKFbmSpi9nS
	 X5vEQxAP4qdRjgW5Uyv7qE32zfvQ8lXGJv0gsOJ8izqWu1se0liWIjtypCIo/EooNhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oo72VhTB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1192606A32F;
	Sun, 20 Dec 2026 02:03:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oo72VhTB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7994E1F000D9;
	Sun, 20 Dec 2026 02:03:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797732227;
	bh=9d4fZ+BGxewciBSofpTsywgcGYqaPmWta5/BVeDTD/8=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=Oo72VhTB9qLVV4vWSTTADPxgPJbHwYmqqWIZHY4SKDWfGClsI3N99gjOvhHxo6QMG
	 6LrH7fYYE49DX3SXyngkE0P37q93Pm2HmaDX8tBuW991OGrc6yu9kwluHW3AmhLv1H
	 pnraCt/wcwaz1VAaI3LUU5Rv2h8XpiM5ciSMFOTRKZX6yEABwvZGlT3kNVSCRRELMg
	 zea2Xir1K+9SnzPs7hxBjHk9e56uKfkgchMZbcth7xnrIjnFcdxCEV5aIR3rzi5cLM
	 /qYX64TPbH3QPZuS+CcYSpm/HYsHKoR3Cw+uOwfdnnZccFO0aRConmViekJPrMHbCK
	 s7W2FheulbTEg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FE0839D5FDB;
	Sun, 20 Dec 2026 02:03:47 +0000 (UTC)
Subject: Re: [GIT PULL] i2c-fixes for v7.4-rc8
From: pr-tracker-bot@kernel.org
In-Reply-To: <aycm7b5ApqOXq-wd@zenone.zhora.eu>
References: <aycm7b5ApqOXq-wd@zenone.zhora.eu>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <aycm7b5ApqOXq-wd@zenone.zhora.eu>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/andi.shyti/linux.git tags/i2c-fixes-7.4-rc8
X-PR-Tracked-Commit-Id: f874f151d44b4468be3bd7c547535ee71ad055ee
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 1e61db4fe7c354e8414e0ea90424301678ab0d41
Message-Id: <179773222591.2571121.15291678438797047506.pr-tracker-bot@kernel.org>
Date: Sun, 20 Dec 2026 02:03:45 +0000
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

The pull request you sent on Sun, 20 Dec 2026 01:55:22 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/andi.shyti/linux.git tags/i2c-fixes-7.4-rc8

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/1e61db4fe7c354e8414e0ea90424301678ab0d41

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
