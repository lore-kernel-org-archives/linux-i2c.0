Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798589442;
	b=mAPyC1XDgL7tkQX+UH0a2bY5ja2BU8f69DyCDY+BXG7p4KsbQYlp8bP5zrZQXjjBo4sB
	 DWIYvJci8GFu3hF+VuuuecFx71z0Rycv14V9VfC1Ro5Grtq31wWQvmO4QnUP+HaH+4lSb
	 cXupsb4mF/phfOPysxZZYFGjzqYxJsI34cfAwxB4eTjPxn9qT+NChqWowI1875KdAW/5z
	 EPk2tmNSspLdLth7ylmCJjx5N4Z5X3rBKNnLoGBswZUpnaZY4On3p9gar29BUfntgymaN
	 p0V1N2pfPKm6vQQieSKgbu8uy128BUmlLGAc44qFXA5lsLGnKsIFPO7mDIY4wfGugUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798589442;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=fNt60D4ofhpZLEJuOLTOw/qpcxF+5QlwGMhjXIdNBYM=;
	b=3SUxxc4YWkMlNS51gQCh3WN1X6oSgTC3NgaprxVqMZbwQMxGaZ2NQ0K3Wb6wZZZvZylc
	 Zv3rWUJdRZsYenCbQDesLlTFCF06cChogFeqp2fyxYwzbNzNZjPTenzw6hQV8Z4hiC8C7
	 f/JX+GzyyjIwLM4W4dVx/yMViP+BD/f9hNpsH0vHsCvO35RsBQ/BA76VEoS1q07t57lYv
	 KE0wbLu8PqmufLbBetEeOZ7UnRyA+uPbrILYhXJXgadu6kGX6NZk669fZbebw7aZ4CoHX
	 PG5MTFCCD/rj1hUDUSqjdb57GjjhiPVbbuGHFgkiMJdVseKs/tFp36K6vTt4ZU/sXFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d1QqK1pH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F07D6606A31F;
	Wed, 30 Dec 2026 00:10:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d1QqK1pH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 381431F000D9;
	Wed, 30 Dec 2026 00:10:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798589441;
	bh=fNt60D4ofhpZLEJuOLTOw/qpcxF+5QlwGMhjXIdNBYM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=d1QqK1pHCZMjv5JlzLjOAENFsuYDnvq9Q2kC7zshmqVgY5Cn/I5lQBSJLp0VUCKK2
	 gcUb+oDR99buOO7uaAJXYoHGj2VST7YSnrhIhVNhOdL6OMfx8xvWfm2P9O6AGtX5fp
	 GhCYR9Fy8X2cqL1tbCbqcF0GxtGe8UKwbgeuy3l+oAIRmGzsjc7Q48/c48ASh5XtMK
	 6JnFeu68xxU9wUvaRnzILfa1dN/2EGHsQIEPyeA8A8FwZgYzKXX+Psy8SB9nYXxFe3
	 vAu1OChCBKNG7NH4xm/Q4oDDpLlgzT7V8T/th/SMv1JN3MjLhy8QcR+mzkwdu5NkAv
	 UhiWlSKYX/KGg==
Date: Tue, 29 Dec 2026 16:10:40 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Kenny Hsieh <kenny_hsieh@jabil.com>
Cc: "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
 "jk@codeconstruct.com.au" <jk@codeconstruct.com.au>,
 "matt@codeconstruct.com.au" <matt@codeconstruct.com.au>,
 "andi.shyti@kernel.org" <andi.shyti@kernel.org>, "peda@lysator.liu.se"
 <peda@lysator.liu.se>, "andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>,
 "davem@davemloft.net" <davem@davemloft.net>, "edumazet@kernel.org"
 <edumazet@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>,
 "willemb@google.com" <willemb@google.com>, "linux-i2c@vger.kernel.org"
 <linux-i2c@vger.kernel.org>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH net-next v7] mctp i2c: add sysfs control for mux child
 netdevs
Message-ID: <20261229161040.7fa4f922@kernel.org>
In-Reply-To: <DM8PR02MB808785F9994004A682D1B74F8E22A@DM8PR02MB8087.namprd02.prod.outlook.com>
References: <20261221083509.162474-1-kenny_hsieh@jabil.com>
	<179810137864.179043.5098738201634974812@kernel.org>
	<DM8PR02MB808785F9994004A682D1B74F8E22A@DM8PR02MB8087.namprd02.prod.outlook.com>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 28 Dec 2026 02:40:56 +0000 Kenny Hsieh wrote:
> > - [Medium] A sysfs write can create an MCTP netdev for an adapter whose
> >   device_add() has not finished.  
> 
> Same as on v4 to v6. The probe walk has the same window, and the
> proper fix belongs in the driver core.

To be clear - it's on you to fix driver core if it's not able
to safely support the feature you're about to add.
And the whole dance you're doing seems odd so it'd be good
to CC driver core maintainers on this patch, too.

Also, net-next is closed now. Please don't repost before
second week of Jan
-- 
pw-bot: defer
