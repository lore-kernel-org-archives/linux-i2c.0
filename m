Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287601;
	b=zu0qiGL3qmfTTaRSlVqG00nNw517v64E/PAMj1/L0qbKNH4i/QPlgZx/yrd+OP3SVLS3
	 0tYkmu1Cy7tbCW1c+83g7JiFxLK4dxMKvZkozea7tQ9cw2Dn4ViuMQnNaeFIuuZ2n0Zlq
	 OuEWJVsDsffI3OHhirhtcMbMdfJ8Zh/CjWmYbxC1Vyu2f/TzMFsny+9M7Ae07M+nRLMNW
	 ZMosWshKNjtT8TXem+AbNpNW/LB7B7mljEYYGokWZgF+C9rW9flFIqzZ9GQ3+lRcNR/fb
	 0V2W88ybs5gthXkSWdh7xCEp8VaB24gZ2lK0TYI6DXViWJvBS3JXhoKvXxVa9quCcmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287601;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FTSxk9pvDYcTYj7edGx3zhcttP8+JKReYfpLPDXZil4=;
	b=Jm5HPMpWBMUN+Pii6AuqsIIBeYUKEcXHYo78sHObQxFYt66kciVIDPtzzlKJRCudsDMe
	 Eh45AClHvkB6mVbcpNSAqv5Ozs7Ik0z2uurLTiIWcpLedgsrK63WRbmp/QuGWQMCJrSa7
	 xU3aOiHc4qEaBlcN5MrNpwL+aVJty6idbbHvJvEhCb0KKiu/MzLX+Ryo3ElQK/QUJ5Si4
	 8D4oJxud1nwQ/MreQlxMnnlcyboRm5jFnxPSU8u9j4oq067zsjXdWiycsDwiZyVjDC6iI
	 AMCpYWFV/xJXangOX7Rzi8VTFiL2yWGfCgpnp0EAFY2MY3EJzjhv6ZYGxfG0iz6SqTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IRzvSheq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7AB2606A31D;
	Mon, 14 Dec 2026 22:33:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IRzvSheq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 886271F01564;
	Mon, 14 Dec 2026 22:33:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797287601;
	bh=FTSxk9pvDYcTYj7edGx3zhcttP8+JKReYfpLPDXZil4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IRzvSheq8MAq2x2S9jJe2L4q0DKkY/6ZOuBYYDnvoaH7zyv//v59uoqG2s5ZZAEJw
	 akE86A3by94MKoBicqdl4pKOjuMeCJyH9tCKJrQP9ZLkJ+bSDtEiCVm4YIzikZBQTr
	 9PwL9rTm2FRRSUmrDGCMwO2aIHHhn1Be05CrEGQtqyNNEgIplGp59/5xTByBDuhWZl
	 4rcvH/iWGIqUqdBSHtWCu89AbxeN70K7UpNs87Iw/2mTg+8EbjWl4QmIcuFfZ+xiCI
	 O1V9Gl/OyjXtydsLiVEtaFuwpUKhrR9PwB4Cyyhw+8lH6jQVuFJRZTQfaIRSpn7/8L
	 WE3KX90YlZRBA==
Date: Mon, 14 Dec 2026 23:33:17 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Lingfei Cheng <chenglingfei@foxmail.com>
Cc: Peter Rosin <peda@lysator.liu.se>, linux-i2c@vger.kernel.org, 
	Phil Reid <preid@electromag.com.au>, linux-kernel@vger.kernel.org, 
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Subject: Re: [PATCH] i2c: muxes: pca954x: Free the parent IRQ before removing
 the IRQ domain
Message-ID: <ayBuW97fbPHnAm7h@zenone.zhora.eu>
References: <tencent_493C0A71123F99903960EB3A71A234D8AC08@qq.com>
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
In-Reply-To: <tencent_493C0A71123F99903960EB3A71A234D8AC08@qq.com>

Hi Lingfei,

On Sat, Dec 12, 2026 at 08:06:22AM +0000, Lingfei Cheng wrote:
> pca954x_cleanup() removes the IRQ domain before the managed parent IRQ
> is freed. A concurrent pca954x_irq_handler() can therefore dereference
> the freed domain, causing a use-after-free.
> 
> Free the parent IRQ in pca954x_remove() before calling pca954x_cleanup()
> so any running handler finishes before the domain is removed. Check
> data->irq to match the condition used when requesting the IRQ.
> 
> Fixes: f2114795f721 ("i2c: mux: pca954x: Add interrupt controller support")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Cc: stable@vger.kernel.org
> Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>

This patch is not required as there was another one sent
earlier[*] fixing the same issue in a more comprehensive way.

Thanks,
Andi

[*] https://lore.kernel.org/all/20260903234410.1896930-1-sanman.pradhan@hpe.com/
