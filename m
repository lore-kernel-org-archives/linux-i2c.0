Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.29
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109770;
	b=Anly3iKviQj49qqIHeDt7XL9OozjvGToeGE2BQnKLdVsbPsbanRD2k5r9rgjueN5mHXM
	 rxd1BjuL20nEeS+wl5pEgik1A3A1uKDkYBORo5mVPSdk2IIS1sxu4YDWSU9+b6EvE7AYN
	 Wi9kclL6REzGIJOe7OFjVHmXYcKUbVbChn9gUiMajiu0s0dVkq/+A4pMGnILBUAlRX9zR
	 kIDULSIj9xYm2tz9IwSE/fK3UkDQjBSAiIeiu2OqPvL9A20xmAf48EtJQ9Wwv4jrXD6CE
	 hfxQLjr4GDBRzO98hfoBJ7ybOMoayv27tmnvthc4X2I5noUdgP4KkiB5ETff64ZlxQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109770;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=6Ikb2uiTNtKBKP+BrsRp7YUVx4Ti5CS3dmp9b1qECu0=;
	b=OiA0k87yqDaWnwusrHgT+CZtA6jyoXFBlhujLfm8qx31LK+dHd6rCHW8BS2XvWHgb1mw
	 nwUR7/VyvHmO48zL/oAuSRuMLxQLVgBLrMJtFPviK8j/r5D5CZXJ7C7fNJK5uRhl79M64
	 v9YoK+uG9rOohWryunLsZnmB/8qj9MjHRwaTvdIqFT8YmkCTabzaBaCEwSMcyc29tqvp6
	 0vtuF21NO3kddyj1ZfkS2eGMPHmrVR5yCzhFanShyr9r5ZsJa6gGBn+8P0+dzNKKTLGpW
	 RsT7Ym6bgSjk1VWsDDWbdSE2/t3KBbHj9oEVoee9TndJk46YyNDL5TpTvFsX02BT8sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=qhTFJ7Lv;
	arc=none smtp.remote-ip=79.135.106.29
Received: from mail-10629.protonmail.ch (mail-10629.protonmail.ch [79.135.106.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90DA0606A68E
	for <linux-i2c@vger.kernel.org>; Tue,  1 Dec 2026 07:22:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90DA0606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=qhTFJ7Lv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796109767; x=1796368967;
	bh=6Ikb2uiTNtKBKP+BrsRp7YUVx4Ti5CS3dmp9b1qECu0=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=qhTFJ7LvF/68Le722tEkutKYgDRxjxz+3MiWftyBZI+X1FBCiQ2Grbquc+eFmHufx
	 RS9wXDbMVZcQF8bIGSLau+D1gMK0f8E0rsKc2rP7LdfvuZS6tR7NLvt6UwT2d1RTL1
	 LN5fwzXXfvhs26BAWpkprINwfbbk8c8rttjslYFIduvNM9gofPjo7cEqWh12XqcyO5
	 CQv7TB3ttsy0QnIaYTfpUCz6WXmr13LaTElYbHYyGRgTJAWlbjYyI9UftnFDDFWVua
	 kylbIYOYkNwwr4x1r5Xb2Cfqf9ioCFnT5vU72fQkNnWoVmAf7sv675NW4UIO10B2b0
	 pD2RAskPDFypA==
Date: Tue, 01 Dec 2026 07:22:43 +0000
To: Rosen Penev <rosenp@gmail.com>
From: =?utf-8?Q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Cc: linux-i2c@vger.kernel.org, Jean Delvare <jdelvare@suse.com>, Andi Shyti <andi.shyti@kernel.org>, Guenter Roeck <linux@roeck-us.net>, =?utf-8?Q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Subject: Re: [PATCH] i2c: piix4: don't register SPDs on the AUX adapter
Message-ID: <fjJ79c5UIRXTGwRoG-bsonTCce8PfeIjTh2n0flwk_6hCed9eFiEranMDE7q7G-YqRu-PlClNqU5mCvC403cNq2xBTVEfv5DaFwsXRlt1JU=@protonmail.com>
In-Reply-To: <Hxio4OISO4BpzufY_-NQWwSXJzWvlUG_t4VkubEIIcUHv9gDTwCKAn048_LYdOjwS23i87a90jQV4IINva4LzMPOev18nF0Orh9MrKVYbOw=@protonmail.com>
References: <20261123041947.9411-1-rosenp@gmail.com> <Hxio4OISO4BpzufY_-NQWwSXJzWvlUG_t4VkubEIIcUHv9gDTwCKAn048_LYdOjwS23i87a90jQV4IINva4LzMPOev18nF0Orh9MrKVYbOw=@protonmail.com>
Feedback-ID: 19860221:user:proton
X-Pm-Message-ID: b21920a3fe3cb3c80dcd0f58c3190a62fff0d6c0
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

Hi Jean, Andi,

A gentle ping on this, sorry if it is early, I know you're busy queuing pat=
ches
for 7.5 right now. There are two patches on the list for the same
i2c-piix4 bug (SPD probing on the AUX adapter, which ACKs addresses
where nothing is connected):

  [1] mine, sent 2026-11-12, skips it when padap is &piix4_aux_adapter
  [2] Rosen's, sent 2026-11-23, checks hw_port_nr =3D=3D 0

Only one of them is needed. Could you let us know which one you'd
prefer? If you want Rosen's hw_port_nr check, I can either send a v2
of mine with a Suggested-by for him, or test his patch on the MateBook
and reply with a Tested-by, whichever is easier for you.

[1] https://lore.kernel.org/all/20261112-piix4-aux-spd-v1-1-5b23f779122e@pr=
otonmail.com/
[2] https://lore.kernel.org/all/20261123041947.9411-1-rosenp@gmail.com/

Thanks,
Eren

