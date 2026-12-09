Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843396;
	b=hnIV69egitlEeppr1Xrjy0oCF0PS8GPhD/7S/xgyTndSpB2hLy7aIZzFdz9fsg17SQU2
	 h6lUt06xpuqvvFGCA1BiZKqy3uCmeLS5+4vwg3GYg1MuqAUrY/ILAPdKfzc/zo3edU08O
	 t/xxDYpjxgM4gokcO2iioHFTZT1lukEPVZYBuJ1LHj4hFU9zNx+GC33x1+XEr0Z7HgVsy
	 FEdiSbGfbcKDy04dBox7oLVo9JZ3GXvvzE0l0rrY352Q4fDoA3Co6OYMvgp73P7ALJNJf
	 38L4Tnox4qrxpx+C2i4OJaMt0ibpWZlOE7ZAJ6+wGmeINiHKP/u0r1znytu7f5kZ38A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843396;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=+Xsiip1VAK7coiC9xdZyS4qDPFtGymovI5JRUg3aDRE=;
	b=3wsBNfWWY6yHsOSIYMODXxTCWqe69bFSQo36Vb2ikaw933EExwqpiewLRElCobVyURlW
	 03/uMBvrLXUbv23AEM6nydBoBQaPiUsXIEhZz7nbViHDXFQnuiOBWLmazOaV87G1O20Mx
	 JrIj/jzrdImjG7ajTD0nB2zlE1iUxEVi5pqVTeEQQSIFo5+zYWKSr85Ws0Ip4vCOTfzzG
	 4bQIQ5uXKYVMgDz4e0Nwez9YlEgue14mRrCwZQcLSOVNQYuHQZPxBj3PxdZrcuJ++yyDl
	 ErRPZx1oQhPwC83683ODqmNPn7ptPNCHr4K28fyGCAQ1HN3TTuxIwj93bXUe9lcbjtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=MAuOaJAD;
	arc=none smtp.remote-ip=109.224.244.16
Received: from mail-24416.protonmail.ch (mail-24416.protonmail.ch [109.224.244.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24126606A31A
	for <linux-i2c@vger.kernel.org>; Wed,  9 Dec 2026 19:09:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24126606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=MAuOaJAD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796843394; x=1797102594;
	bh=+Xsiip1VAK7coiC9xdZyS4qDPFtGymovI5JRUg3aDRE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=MAuOaJADbmVQ7wIJ6KgicQrfRZI7JlfB8IBbm7f/rTMUZOEJOkvrlzoZqzMrkCtEr
	 +yfesgQM6K30TC2Vfr1gtOn7Ho34JCQqlSHvkCEAlUl5S+sQNCiMJMmELNOLWTRMLV
	 VrrhyO8KauWj3L+m4rZHLIVjQKmJjtdEdEmSYgjQdBjNZjptHlgYlDxDiNfwcnke4s
	 QxSvw2HkFJhVRPMqOmDkev6MIYxBuU1Dd+uzeacONKrdb/sgWh605uWMmXdVic0AJW
	 GC/U8JDk+2fV0lSi2PjR9DyRjJttpMATUJNuB3I05YTU7fvcTNPdt5BHQR57tSzaKH
	 tuhCsZgBBFNGg==
Date: Wed, 09 Dec 2026 19:09:50 +0000
To: Rosen Penev <rosenp@gmail.com>
From: =?utf-8?Q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Cc: linux-i2c@vger.kernel.org, Jean Delvare <jdelvare@suse.com>, Andi Shyti <andi.shyti@kernel.org>, Guenter Roeck <linux@roeck-us.net>, =?utf-8?Q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Subject: Re: [PATCH] i2c: piix4: don't register SPDs on the AUX adapter
Message-ID: <d1h8j7i5kxnApotcXlWHPRZqOcwGHU17XckGWnrqdc4Xc55Ysqmq6QZks8gAOmmRRHVyzPeUn9E9RTKgQAQ8BJe1yWaqNumjYijvm4ZRQW4=@protonmail.com>
In-Reply-To: <fjJ79c5UIRXTGwRoG-bsonTCce8PfeIjTh2n0flwk_6hCed9eFiEranMDE7q7G-YqRu-PlClNqU5mCvC403cNq2xBTVEfv5DaFwsXRlt1JU=@protonmail.com>
References: <20261123041947.9411-1-rosenp@gmail.com> <Hxio4OISO4BpzufY_-NQWwSXJzWvlUG_t4VkubEIIcUHv9gDTwCKAn048_LYdOjwS23i87a90jQV4IINva4LzMPOev18nF0Orh9MrKVYbOw=@protonmail.com> <fjJ79c5UIRXTGwRoG-bsonTCce8PfeIjTh2n0flwk_6hCed9eFiEranMDE7q7G-YqRu-PlClNqU5mCvC403cNq2xBTVEfv5DaFwsXRlt1JU=@protonmail.com>
Feedback-ID: 19860221:user:proton
X-Pm-Message-ID: 3c407c2f09417ed8fd568ab15e9b0828ea808b36
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Andi,

Sorry to ping again so soon. I saw you're queuing i2c patches this
week, so I wanted to bring this up once more before the merge window.

The two fixes for the i2c-piix4 AUX adapter SPD probing, mine [1] and
Rosen's [2], are both still waiting. Only one of them is needed, and
I'm fine with either. If you prefer Rosen's hw_port_nr check, I can
send a v2 of mine based on it with a Suggested-by for Rosen, or test
Rosen's patch on the MateBook and send a Tested-by.

If Jean wants to look at it first, that's of course fine too.

[1] https://lore.kernel.org/all/20261112-piix4-aux-spd-v1-1-5b23f779122e@pr=
otonmail.com/
[2] https://lore.kernel.org/all/20261123041947.9411-1-rosenp@gmail.com/

Thanks,
Eren

