Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798024337;
	b=cnIi6hUe9LxxpNXxCq22EgQ0lhfyDOoAP6BPiti1zddtj2q+2ZVavn6ftK7Cq240a074
	 /0TStyJlfiR/wfDMuir4Bj4an9g1zoX+T/o+s99wvlhwHrQpG0nAXf4PiZLYdoYdhgsvX
	 vEDsqjZ9Tiq5q63UH7IJENNwPfGJfP4S5lrUs/zqSzhOAR1M4Jn8HN+yiYhf5Sp4QaKMN
	 erORYdSJgtnGH2Sak5KHSX8P65DteLafFAUGvxFGKcTRITyajkJFPuWD5XcyzZiL27Wli
	 JVIzZG76oFPPdlWGieOmoBtKlSVSSGhsxKEuPasiu2zoc5OxKpRzCHxyLyhyPnUji9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798024337;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=/Imh9oQcTmmFne/mwzxAh+suREPE3WOpsDftgxsbaHw=;
	b=sj0uTArLODVC1ZWvxGA7a375g+WGjjm1JRggAQ46yB4xurMbQ9PkPSU8qlc6piugPGTs
	 gLJ0zC3FnHJDkLbeHSbBRQ7z0XRLn1qrX2bt3AFK9nAh9uexXswumJ2f+8J6PlmsViqSA
	 qXOfmrcadUqniJO1txH3MTTni4Z7PE87i3txO54YY3pqAOxCPg5aL80q1AsTvD9OyHa9S
	 Vg6GZZUQfkBkw8NZe+jXvCVHBYbZ6N5uPCzQPBG1Wdp9b51BkPLX4SavvarRDE8nE3IyG
	 inKOP61vqXF4wDVe6QwWXCUBD3yAeypSFKK6ryoeZLq76i3Q+QobTEU3HiFqt6tM6Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=OrryOn5V;
	arc=none smtp.remote-ip=185.70.43.16
Received: from mail-4316.protonmail.ch (mail-4316.protonmail.ch [185.70.43.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92834606A31A
	for <linux-i2c@vger.kernel.org>; Wed, 23 Dec 2026 11:12:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92834606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=OrryOn5V
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798024334; x=1798283534;
	bh=/Imh9oQcTmmFne/mwzxAh+suREPE3WOpsDftgxsbaHw=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=OrryOn5Viekx7bS/kdCPjAIYfzn9+QyBZ4uAz6mqC00j8na+46r48SSE2/1BSmugh
	 5TFlFUEMCLUkXAfbHsoLlZNRDJJwlWxzInxSWKyP/QOeUzVvw2E48Aj8ZUTtKddyTI
	 dn9OzTlTCX+d8QJFTLzvXU4wblY2uTtmMSdnL1zmmCJQXmpErcGy59J8jVqDztrFx2
	 G09U5MxkSeD99I9jp8bieqNtzRt6IZu+nrWy18mzo67xVEUL6I5jA3eICc7Q6nZZNv
	 kMvZjn0gDDUf8pT8HJGrbTZeko3YsvWY7qNaXgZJAvoXWRoDAEsZ3FD3nB7KcpAMgr
	 NpdZl0T5IxjTg==
Date: Wed, 23 Dec 2026 11:12:10 +0000
To: Rosen Penev <rosenp@gmail.com>
From: =?utf-8?Q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Cc: linux-i2c@vger.kernel.org, Jean Delvare <jdelvare@suse.com>, Andi Shyti <andi.shyti@kernel.org>, Guenter Roeck <linux@roeck-us.net>, =?utf-8?Q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Subject: Re: [PATCH] i2c: piix4: don't register SPDs on the AUX adapter
Message-ID: <ympQ9Q4QF9V_0-yxKB5o_Fr81a6WTG_3imGkF7eG84cJQUBiX0R7Cwen_bM50K1OH2z-QRzlbOeiNzQd3o0dGO0otUsUuTTKRe8J3RZDfxY=@protonmail.com>
In-Reply-To: <Hxio4OISO4BpzufY_-NQWwSXJzWvlUG_t4VkubEIIcUHv9gDTwCKAn048_LYdOjwS23i87a90jQV4IINva4LzMPOev18nF0Orh9MrKVYbOw=@protonmail.com>
References: <20261123041947.9411-1-rosenp@gmail.com> <Hxio4OISO4BpzufY_-NQWwSXJzWvlUG_t4VkubEIIcUHv9gDTwCKAn048_LYdOjwS23i87a90jQV4IINva4LzMPOev18nF0Orh9MrKVYbOw=@protonmail.com>
Feedback-ID: 19860221:user:proton
X-Pm-Message-ID: b6f5f92deff11ce10dc50e4ae043b5290c90fe22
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

Hi Rosen,

I tested this patch on the Huawei MateBook 16 (AMD Cezanne, FCH SMBus
[1022:790b]) with the Fedora 7.3.10 kernel, i2c-piix4 rebuilt with the
patch and swapped in at runtime:

  stock:       ee1004 at 10-0050 and 10-0051 on the AUX adapter, all
               512 bytes of both read as 0x00
  patched:     no SPD devices on the AUX adapter; the SPD probe on
               port 0 of the main adapter still runs as before
  stock again: the two ee1004 devices come back

Tested-by: Eren =C3=96zen <erenozen@protonmail.com>

Jean, Andi: this fixes the same bug as my patch from 2026-11-12 [1],
so please take Rosen's patch and drop mine.

[1] https://lore.kernel.org/all/20261112-piix4-aux-spd-v1-1-5b23f779122e@pr=
otonmail.com/

Thanks,
Eren

