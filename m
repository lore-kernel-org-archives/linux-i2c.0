Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796166324;
	b=WT2qCJEaFmMeGrfr24PZfjKhdxwhxTxzczGxUnI6mUVLvSignAVr5xQJuXAuNPRTHKso
	 hMtICCS4HSWt6jK6bz4IvHQkfi/rXPBBIzlWbVzLehg/ak7+Fqao74vyYNUHNX6AVkC77
	 KIafCeri5xUPvtsPV6QC7eLxHjvRBevKmQhy9obzAj8u3ro49ynOnKfN1BVrnz3GYrhfD
	 oJSa5pmubZcHWh3tWi4svrMa4B5Vgs9RUD/WOOmD1rthFzxFF5umpkRbFtf4pG/amZJUz
	 foeBXijQ3mXjWSbPAxctfipQpjUOAShLKHXRuD1QbZVZEvgBnorHdHv49TIzPNdscYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796166324;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=HcW/2K6kf1Z9SAeL6rJPV7kDwLsjjakNgi9gDupimks=;
	b=gctQDqOQWoYUGGcex5SQC2lqPvyG78uVlinnvHkp5EiM2keCQV2902tEZmzBovGg6rYb
	 RZtKwHbeW5ldfLcbq6+14FCLipgFrVVXuF5OuG0o9GOUkAZ3S6iTZfRS7h1gQ14zd0+tP
	 ieLEE5fN+1AEBBHswYBDE9g6nyPiJuWueAmwUg5R3kzSbdItBdEYfQpNGvglqUmcHeSYn
	 CnmAD24TCfwk+rhSQS5Ythz5EJdWYkvupskQL+8IofQsGKOpuUKFX/9PKqH2GptFI1Kvs
	 l6cObcHwT4PfUS4gWBu45KWmyFvofS/1bFSO/Qbkn4mXvtSnhaYcvq9+1c/s98XHTMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=Myr5JBc0;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A755606A323
	for <linux-i2c@vger.kernel.org>; Tue,  1 Dec 2026 23:05:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A755606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=Myr5JBc0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=HcW/
	2K6kf1Z9SAeL6rJPV7kDwLsjjakNgi9gDupimks=; b=Myr5JBc0Kk/mXD9F8WLA
	uA/uJAZdFnFNk2WHQ9v6K+iqqT1KLcP+pcc94VM/K/qw3IpI5HF0/uf9PmecKDjf
	dqRF9vr1MgEAGihg0VYD/cLtwjH5+XdgcOgKQNjjB0bdhDhE5YUp98urro8anPsD
	3/TNlJy4ErHUaE7MEEYCxND5J0pEgGlqmVmpPaDS4wLg27kjyTQaISo4oDE+5Rzg
	nyN+d/NGo95luViv1kOF/jt5A6n4vX5FqUPtaheyCGRjpCRTut1HSG0QJZwahVuy
	OWT+QRcNpXZExaaPiJ2EifJaJqeoVwVGrj2EkG9jSM8vKPgMYfOWasZHAqaetLJR
	Yg==
Received: (qmail 486242 invoked from network); 2 Dec 2026 00:05:20 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 2 Dec 2026 00:05:20 +0100
X-UD-Smtp-Session: l3s3148p1@gel/j5phvqUujnuD
Date: Wed, 2 Dec 2026 00:05:20 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Joshua Crofts <crofts@kernel.org>
Cc: Michal Simek <michal.simek@amd.com>, Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Chris Brandt <chris.brandt@renesas.com>,
	Pierre-Yves MORDRET <pierre-yves.mordret@foss.st.com>,
	Alain Volmat <alain.volmat@foss.st.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	linux-arm-kernel@lists.infradead.org, linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org, imx@lists.linux.dev,
	linux-renesas-soc@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com
Subject: Re: [PATCH 0/6] i2c: remove redundant
 pm_runtime_dont_use_autosuspend() calls
Message-ID: <aw9SsF7wLtCAeOHH@shikoro>
References: <20261109-i2c-remove-dont-use-autosuspend-v1-0-49a08b8daf36@kernel.org>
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
In-Reply-To: <20261109-i2c-remove-dont-use-autosuspend-v1-0-49a08b8daf36@kernel.org>

On Mon, Nov 09, 2026 at 09:50:01PM +0100, Joshua Crofts wrote:
> Since commit d1706f9da9f4 ("PM: runtime: call pm_runtime_dont_use_autosuspend() on reinit()"),
> driver core is now responsible for undoing any
> pm_runtime_use_autosuspend() calls on driver exit.
> 
> Remove the redundant function calls.
> 
> NOTE: Some drivers in drivers/i2c/ still keep their calls because they either
> rely on pm_runtime_dont_use_autosuspend() before pm_runtime_disable() to flush
> pending autosuspend delays and trigger synchronous runtime suspension,
> or operate on a parent device rather than the platform device itself.
> 
> Signed-off-by: Joshua Crofts <crofts@kernel.org>

Applied to my for-andi branch, thanks!

