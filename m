Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797465628;
	b=XEdhKxdztqRBrNQu0ja+eMR8n2YUk5VzXGMcbwTuTxWwaKUT6rgb/hriDlpIKGGHmMKP
	 BHk/J3BOmjEN2DMg4tMNq4nEKIEaX8DAm+wcFp7VTuWCsbf2e1qoytO1vLE1wY4ErlugJ
	 0/2JA8t1KgKishh/obZIbUjE1gTIKzbquoVeFvWllzf+e3yvkkAQ6mW7g4KV37S9yQA9f
	 lb9nrjIQaQdDYSf9ZWrR67GRwKdEw6TszNvAiPbRwlzqIzxAzxo478XGM3zNMPJEcVc/9
	 6juArs7lziTWzr+ydvS9QIBkIGqu4UyHg8+9cp6GTJeCHuk21h8K/jfM9ZPdnX0l22w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797465628;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=P9J1XBEGRUZrwy9IUaKOaJQZCsGu5EZkO49wlD+DGFk=;
	b=2jmw04e9ct7bAMY/Ab1BCG5P5lhVYZa6iJDA+S57xwIfec1AhHb9Lp/g9eixl5cwkHEc
	 MG+0Nxaw5B5yrLLFjrXldkqEgkkmAt7e2WB5BcmWZTSuJ/a2NqZSYseEyQqaiGQ4orKF4
	 RiHR13pzlUaCXjyS7i89/nANNsOro7+7Ev+bNL8OEFmPKRWOaVlTzp5DBd3Gj97sDFjeb
	 tA3UPjQreg99LejzI3LBy514KtwnBYYzQw/wNUH9yfQMyYmZn0AXtvpAJgbSaOyAgj7vZ
	 AjRif+zIijXMO+Bcmfue9rXL9dgri54U2OtsMmYFFA1hcUC2pzyeu1yzxhVAV1M73LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VI3hnVDg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2969D606A322
	for <linux-i2c@vger.kernel.org>; Thu, 17 Dec 2026 00:00:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VI3hnVDg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0ADAC1F00936;
	Thu, 17 Dec 2026 00:00:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797465627;
	bh=P9J1XBEGRUZrwy9IUaKOaJQZCsGu5EZkO49wlD+DGFk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VI3hnVDgvahWcEY9w8Bfu9A60tD7ZfZsAL4Uvo0VmDaUgzHLxXpon1N0CPKD6Mm0Y
	 RbPiTCwgFqrj+do9COizYG4Y9kO6UPCIQj9mx+izEs6AqLZjDImxhHWRh/ui0xwgaw
	 h2BykYUysdAovGlmRd05RQ7GBKSXyna6G1Nz9lS1/zk9oNVHyDZvftrGOv3V9gZ9wx
	 yL1ZKuJHBJCZ2V1ZAuq4gTj4kOrBuzHbRsZ+mOVfSsyUK0TmEzAhew+iY1pre7axgC
	 Cx1SRbukms4alSRRqp5noBq1Tq2uf1PZCfYgoNF7J1TgKU0sTilq66dvVF7lOpmV3H
	 FtrzRUbQN6q0g==
Date: Thu, 17 Dec 2026 01:00:23 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Wolfram Sang <wsa@kernel.org>
Cc: linux-i2c@vger.kernel.org
Subject: Re: [PULL REQUEST] i2c-andi-for-7.5-part2
Message-ID: <ayMk2qUUAIUIymEC@zenone.zhora.eu>
References: <ayG9Lf2OA4Xw6fBz@shikoro>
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
In-Reply-To: <ayG9Lf2OA4Xw6fBz@shikoro>

Hi Wolfram,

On Tue, Dec 15, 2026 at 11:20:29PM +0100, Wolfram Sang wrote:
> The following changes since commit 177501be260dae21d8b095a4ec4c98714a4d9c68:
> 
>   i2c: diolan-u2c: Use __le32 when reading serial number (2026-11-30 11:58:32 +0100)
> 
> are available in the Git repository at:
> 
>   git://git.kernel.org/pub/scm/linux/kernel/git/wsa/linux.git tags/i2c-andi-for-7.5-part2
> 
> for you to fetch changes up to 9d76d69940287e57484472df14cbe18e5883a7ca:
> 
>   dt-bindings: i2c: use inclusive language in macro name (2026-12-15 22:49:25 +0100)

I had to cherry-pick your patches into i2c/i2c-2. There was a
minor conflict in [*] with a patch in my current i2c/i2c-fixes
branch, so I rebased everything on top of it.

The i2c/i2c-2 branch is the one I normally send halfway through
the merge window.

Thanks a lot for collecting these patches. Your help has been
really valuable!

Andi

[*] 98297faf2513 ("i2c: use dmaengine_get_dma_device() instead of chan->device->dev")
