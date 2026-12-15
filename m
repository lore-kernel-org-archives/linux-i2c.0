Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371464;
	b=iTPW8Jw+3zAyiUjvBikTW9L4g4/k8b+xpNedDmpok3xIO34VGvHnnq4ZUYt8oE4Mlk6D
	 Zhl5ua+qiRRVllCHECdSPdQZiBoLNkXNuqTMLLrGYA71QLumQNvehcpq9Q9DK+qrJ29dI
	 MiYk4DECgwe5J0Q7QtE9AAhdDkf0JSoX8nAdzQazcF/+OckhUNg2JzqY/RSotWG/gM3ZT
	 KIQc/OSjvsepseCNeTXwcNHANJgL3xbEeWte+eNCAtX8QLeLOZFaQ/Vb6B+vMSq7X84K6
	 sAk5xkGSaepRszmizDOY/BS5QXcqblfT1eNisIgdeg7d3I47bd4Z34dwtXJgztXg1JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371464;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=QsTaiHqsgoWowbsPDHst/WX5Tg8SpVhESi7W99HjJ18=;
	b=U1ixx/uXgP+b47vlDIJZsSdBGz1MV0iuYqvLN2hdfgeMXLvo2uLy2Sc5YBZaLpMBO+yR
	 ngUs/hk9Q+ujeXrSQX93NoqnUx6+9L3jj7KbhYu/X7FxblqqmKCar82z9M8qE9oCwFEle
	 MPu3C8pbrINvij6YaqsbD11iMZ2WBaJwKN+ScPRxRAoeiTTn39mlEMCojNOdFcquH92xW
	 5lTPW9ld/U+2QrxPBqSc4+33D1kKp+h4lXiciSMdwgLmI5b3YENhxn8teL4h7iVDWkvuz
	 UxBv8sW4br6V08t1n6/fBQ+p2gHtWl5/wwl1K+T53rPjFgf3Kape8SHWlK6M27EL8yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b="jy6bL/0n";
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB4B2606A68D
	for <linux-i2c@vger.kernel.org>; Tue, 15 Dec 2026 21:50:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB4B2606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=jy6bL/0n
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=QsTa
	iHqsgoWowbsPDHst/WX5Tg8SpVhESi7W99HjJ18=; b=jy6bL/0nqUVpXcspopQz
	VgGDoumP+vygCMfkjtD3ex4R0iQ06RpZzAeHP+KomwIPASgl87rNCTPFECMiKwaD
	3H7morvJazGSrzrXBshTqI6r+FQ3kxT/XFYla0dtCBEzPLNxO/+5RoiPSqrJOi6M
	7joD17o6eAadtWiXkdhSAVr5t+fAdEuvsJW05e2qgK42KDMMh2rnib/3VNlXiCHe
	nVyQS9HncQgwMfrNsJxZaWgftVTdrqi9zP+S71wWwIaMnMqByUR71IRIQUD1U1C/
	LRwpytPbu7iL4y6Dez26HuV6cdWgGCG4vmUHxWHVS/sxCLYW6WsvqQrcrl86UrOH
	yA==
Received: (qmail 782897 invoked from network); 15 Dec 2026 22:50:55 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 15 Dec 2026 22:50:55 +0100
X-UD-Smtp-Session: l3s3148p1@nJ8VJ7NixqoujnuH
Date: Tue, 15 Dec 2026 22:50:54 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: linux-i2c@vger.kernel.org
Cc: Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: i2c: use inclusive language in macro name
Message-ID: <ayG2PrDh4Hx_G5Vm@shikoro>
References: <20261215140855.7567-2-wsa+renesas@sang-engineering.com>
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
In-Reply-To: <20261215140855.7567-2-wsa+renesas@sang-engineering.com>

On Tue, Dec 15, 2026 at 03:08:56PM +0100, Wolfram Sang wrote:
> The official I2C terminology is "target", so switch to it while staying
> backwards compatible.
> 
> Signed-off-by: Wolfram Sang <wsa+renesas@sang-engineering.com>

Applied to my for-andi branch, thanks!

