Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969420;
	b=b5sDl/7QfgR7hWlhyN5Md3+7a+9YqYQqo30+IMppuOltmrlguo8ds8w7VSBzxGXRKi06
	 ER2EoSacyEZ6XVTTPj9W/YAi6O3XtLEhG7ceiKwe2+0Ldgr0SzCW+5sIwM2MBn4FvgXFH
	 fMSUEpBgp1WxA9qamd5hVUeNN9kAsVuG5yfOFKo4l3GT3rj6g3QHIisWUT67mNjukW1DG
	 Js91oUIBAtm0DJAQ1TGFaHGke6aFLXyqoygORBU/84nz6qyIGGXq2yNaUDCsny4S3KhT0
	 LUBya0LQLDgHczYXhwo8wCPk+M38lyvyC1kUOdB+J7MeAnEFdkuwfa4962RRSCqenbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969420;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=cYjBgsZ1vQlQDp8HSD+SGMjN1eEGRKHt6tDrHd1Idjc=;
	b=DXhDUpkl+pAjAXyvGdFONxSyE1JnLEQSZ/jqMubggtDeaNgIl6/crdiuGV00NFtmnU9k
	 kQpguEq/NBlXX076UYRfV7wJMoxErF0gZNBCIUeUoMTdobJHpCIUC44de0WnKVQ+cNFNv
	 aw8gfj8YR+q0lzvxRuCQdW3kRaYUDH6on9lt32X+UOWXBg++MWujYpW9TJDi75qbtk6YG
	 zqn4uzqcpmrKaiaxFRzcBRbNec3x9JYegaKd8Xi8ziEic6pPFPE5tZ2mi32L8A05mqib/
	 e/bZGq8jmCC0WJV+YRqDIWpsU9P9qPBvutc2TeCh696tmz5UUQBsdaMmkG6g1xmD/3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="O/pj0H3S";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0AB4606A334;
	Tue, 22 Dec 2026 19:57:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O/pj0H3S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C20B1F000DA;
	Tue, 22 Dec 2026 19:57:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797969420;
	bh=cYjBgsZ1vQlQDp8HSD+SGMjN1eEGRKHt6tDrHd1Idjc=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=O/pj0H3SInrQFktAILOBMGkGNiRPaq88XD3e76IesN/zvCVTUBqtLFDGpBPrtjzIF
	 u4Y9kNYwVW4nreFqrl6y8AlRWJpPJlVwUDCOJ+/AYKCbv1fFYhBDtqr+B72qQUxfMx
	 8IuO2Sdqn4sOB6B6h+32xB2NyYx8B3m08ADBiPw+xiSdjtlv/vGLY3WVEz2lbDekr/
	 hKHPtH8uVAxpewZJk2eEUMSRjK+UCUxB1L+LCcvLH3/DCxvmrRcbtCdvh/eajyYrCO
	 GVDUma7+bJ4ZUg5Ht9m+6IKEjuwQEEbgPaaCk4WZwIF09mtiXvYuqKuJ9vO/n7SGiP
	 MkTFaPWMo761g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FABE3808236;
	Tue, 22 Dec 2026 19:57:00 +0000 (UTC)
Subject: Re: [GIT PULL] i2c for v7.5, part 1
From: pr-tracker-bot@kernel.org
In-Reply-To: <aypT13gs1_xrGG-s@zenone.zhora.eu>
References: <aypT13gs1_xrGG-s@zenone.zhora.eu>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <aypT13gs1_xrGG-s@zenone.zhora.eu>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/andi.shyti/linux.git tags/i2c-7.5-part1
X-PR-Tracked-Commit-Id: 95793dd6f77dffe55ebc81c06df5880a5af88126
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 10810086dca85c9193a4dd5465615f7c30eff784
Message-Id: <179796941892.1166485.2622705356386456856.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 19:56:58 +0000
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, lkml <linux-kernel@vger.kernel.org>, linux-i2c <linux-i2c@vger.kernel.org>, Wolfram Sang <wsa+renesas@sang-engineering.com>, Andi Shyti <andi.shyti@kernel.org>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Tue, 22 Dec 2026 11:48:01 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/andi.shyti/linux.git tags/i2c-7.5-part1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/10810086dca85c9193a4dd5465615f7c30eff784

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
