Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796165372;
	b=xdPZpEDpP9GRZO5nENgBkVN/L6Fdos8H5FFr48p9c+OtEaNmwKYJxX9pfbPMGWJ0GsYI
	 4fBZ1BStXBS/C1kJaz+yMlHB+KxnhXrZVmjCtidJFkiBZMhXLMCMFc3fzrzPYI+Y+u8PT
	 TjJewh+UNCokJWv9gW59/Ox2Sew+rNLOnkVSvWItmK0tBMVh3BocXwQKqEFepmKJTOWgZ
	 98S0cNoJjNtkP0AfJ1KDwxu8WRSqgoCmGX99xX8QIDXNcex8V5wh/CeGHqSTBDRBNQmRs
	 0pk3FLAPAqYZnMhTI+eUJOxejxWfV+SA/6+WPR+1MUvzfemlTodqTRbBlxslR8fvdKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796165372;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Uh+7hVg0bUaZfZmKgbTIYozIuPnSRSBBYSXOOmJFQvg=;
	b=y+zbLe3/zzx1u+P9kZM/QNiBh6ajEp30sEQGkXg4h7B6xEb+NnJS/up5zVAdcfXk5pJt
	 QJKK4MwY10qr6u0E8R+nF7RQztZRzWTo+uPf1a8b1jsya1Sd/KvZgxoVdnG67yqSCwGS8
	 8qKzK6u2uZbVuYfOCgoJxRMNe5QhF9JVbH6XKlWAbFZ5Mrlf9qN64JDAhRMxz1jPcR+DX
	 /8BWgoay8T1T96b9lmp3J13eV+lr+f/Gg0FkFOnyQmqfLPiyK4EB9tZUV3EQXXhaD/LBw
	 7wrX+ybyqxlI7+NqW+KB/XzBFJvUKbvwtVEyhX14IUg+0IhAl0lvu9JpIv0hoSj/JHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=BtXPYJ+u;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B9C8606A322
	for <linux-i2c@vger.kernel.org>; Tue,  1 Dec 2026 22:49:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B9C8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=BtXPYJ+u
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=Uh+7
	hVg0bUaZfZmKgbTIYozIuPnSRSBBYSXOOmJFQvg=; b=BtXPYJ+u1CkJMM8Mfrmr
	7Kn3fmaQR6M2OmJZWstMlx7+s8b2rotc5hds8v2vL4AMG6ND03R6KsD1fJLxUvag
	AFPToyfqs07v12XFxIvOW/hiAd232zQf9LMhznnW5md214u7fdMcbd7bwnEzsPMv
	aXsslXBzDC2znK+Q+ODlM3F2IFZGmizYvnSzirB0eTM4cisxvxSj0XEBXqxqQ9uK
	Z13YcqSjw7AEVBDeitsq8xoQMdipLxKqv9ts1BtHfubQ2Wiayo/m3pyNoxQ4ASDs
	UmnsRfI4tKSNpABIIuZH05j/wdNouWAHHRH+N9K12YAYHukvLhblRVRqPdlI2exk
	iQ==
Received: (qmail 482860 invoked from network); 1 Dec 2026 23:49:29 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 1 Dec 2026 23:49:29 +0100
X-UD-Smtp-Session: l3s3148p1@puDNVpphHrUujnuD
Date: Tue, 1 Dec 2026 23:49:29 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Peng Fan <peng.fan@linux.dev>
Cc: Andi Shyti <andi.shyti@kernel.org>, Lee Jones <lee@kernel.org>,
	Support Opensource <support.opensource@diasemi.com>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Richard Fitzgerald <rf@opensource.cirrus.com>,
	Chanwoo Choi <cw00.choi@samsung.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Aaro Koskinen <aaro.koskinen@iki.fi>,
	Andreas Kemnade <andreas@kemnade.info>,
	Kevin Hilman <khilman@baylibre.com>,
	Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>,
	Matti Vaittinen <mazziesaccount@gmail.com>,
	linux-i2c@vger.kernel.org, mfd@lists.linux.dev,
	patches@opensource.cirrus.com, linux-kernel@vger.kernel.org,
	linux-omap@vger.kernel.org, Peng Fan <peng.fan@nxp.com>
Subject: Re: [PATCH 0/2] Add subsys_i2c_driver() helpers and convert MFD I2C
 drivers
Message-ID: <aw9O-ewp8xc3IiKT@shikoro>
References: <20261201-add-i2c-subsys-mfd-v1-0-e7b1db408abf@nxp.com>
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
In-Reply-To: <20261201-add-i2c-subsys-mfd-v1-0-e7b1db408abf@nxp.com>


> Because patch 2 depends on patch 1, I can resend the conversion after the
> helper is merged, or the MFD maintainer can take both patches through an
> immutable branch.

I'd prefer resending conversions once the helper is upstream. Do you
know other subsystems than MFD which could make use of this helper?

