Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181885;
	b=2eHZWib46QYsFEhxwa9ok6GVTyQIDq6ocS3eS9ZWnE5zDHZnTXy1vpmW3kOa2VhEvsgx
	 pkADFWGcPiQ1JotaI93Nb5S6Jh1uKpG0KIGDAx0S1KtFwglG1Aq0y5pg3HO4QLYxbJ1a+
	 FODpzmvAjIVJNtVjR4iObW95huGxxcRbIPNQ4WqeoGbUxsenh5uIAX4tI4Li0FhEdcZvs
	 Swd5sU+JSjJmJqA5s9q6V6XhOWYUfmQgy3s4p9lnel61M6wiL1gahB3fI0QlQPObnXUPr
	 APFnHj+nP+DTKfnvK34pZG1V1wTsdlC/4jcmvUye/12+izBfcA5ELevuec2qi7UjjRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181885;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=DdY7VAWIRXhe62vrSVXgTIGBgDnxs3c5R3R6FN7P9QQ=;
	b=mz6m+iiatvNDOU7lBYu14bovFB/CIQdGOnZkV6jEO3vxie+ltzu4Y8beNujjtr+vGWLw
	 81fjJ8ohY0pFgBWlyRowOHymnQa7QYASx1V86ZtRRMCwm1D9fdJXE31veOvgx4gzYERKy
	 uQuUwPVLFo9xnmBrgJtDMrl/3EBYKHlrqmtexgp4AY8sSgFJEUqEKX1INoq44Zrx4iOUM
	 cbeBL+ST4ir3gGdJLoH3+37uQEUbJ19qAUVZzaBTtiwXfCovzwZtz089l7EK+VRB9yffH
	 CNd1UcZMhTap33dp1ie443oXqpOjf9ZwE26z9cIWW414aPrypHmsdA49WvuYzHRzr6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZWr6SE74;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54D93606A31D;
	Sun, 13 Dec 2026 17:11:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZWr6SE74
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FAE91F01563;
	Sun, 13 Dec 2026 17:11:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797181885;
	bh=DdY7VAWIRXhe62vrSVXgTIGBgDnxs3c5R3R6FN7P9QQ=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=ZWr6SE74fhKtLZTFIWyOHx8PO47LAh9ETWarpDl+t/IxnySIdTDvodSg+99q3VzQu
	 Y9C17Su1M1/eAbAlfBVKdsvDubyM2hlw/Yuxm7vcIJo7lu7dpCrON9MevXP0OI95ui
	 kxEOVPVu3jw2kzEBSMZdlFDGJwc76P/5P2EpB8UhHrIwpnuOOC1jwPjvWRZxwUaWoD
	 UW+W+QEsbTBIZ8U20U/yx21ScbCDXfSZzrJ/VIegapRxiC1pZJdwkLh9Rw4wg+68P4
	 3kKL58wqpCf9+iR2bk2YykwqYxIW8tqMlHYuSaQqfQhn/IJGjNnQlZoFgpTC8u2AgU
	 RVd5sIrQoDCrg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CC013808236;
	Sun, 13 Dec 2026 17:11:25 +0000 (UTC)
Subject: Re: [GIT PULL] i2c-fixes for v7.4-rc7
From: pr-tracker-bot@kernel.org
In-Reply-To: <ax5M--DMjTQ-s9KK@zenone.zhora.eu>
References: <ax5M--DMjTQ-s9KK@zenone.zhora.eu>
X-PR-Tracked-List-Id: <linux-i2c.vger.kernel.org>
X-PR-Tracked-Message-Id: <ax5M--DMjTQ-s9KK@zenone.zhora.eu>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/andi.shyti/linux.git tags/i2c-fixes-7.4-rc7
X-PR-Tracked-Commit-Id: 05095bfe7562ed171e2b1154139dd70f3f63117f
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: c967b865a59c17f94380695f066ed4d6fdc579ad
Message-Id: <179718188373.1906911.11117030940830130049.pr-tracker-bot@kernel.org>
Date: Sun, 13 Dec 2026 17:11:23 +0000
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

The pull request you sent on Sun, 13 Dec 2026 08:49:58 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/andi.shyti/linux.git tags/i2c-fixes-7.4-rc7

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/c967b865a59c17f94380695f066ed4d6fdc579ad

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
