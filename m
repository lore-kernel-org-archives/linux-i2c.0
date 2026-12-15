Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371040;
	b=QKJ1RcwrElJHHZ1bY2gXek0QFswwi/0KJsPJApLJh6W8zy73Kq6ib8145gehDk32zUrr
	 YOIdRapRCtMdvWlwRxF7utimyv4w7SQ4kyM58LeRuMEY/e1b7+SGYkn9yHCg2KXbgTvBD
	 INz0UxUXqDBsiN5KxyOpTf67lVxMTqm6ow3l3F4hcde5Ja6WycQCdp5807lxT+dqEisHL
	 dWOcNStGKAoVrReEi952Jdt2ky8DRmoQygaBh1UWdOS3sUqeg3HG7Byh4zfLVqgXPhyLB
	 BbL24Tzanf1nq/8+59mryT96QMFqACp2Mhlq+ohuDyge5zKlecED5tYKwAKDW7Ti10w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371040;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=bE3IUl6cNEXhoB+ZZIXwDH7xh15dDTaKCuRZyJu9FfI=;
	b=Ych394/wqW8dVK1n/NNoDuHNDTBPXpqcwc8FjJ6cS0nAcoQvrErTQazPIdQUlVRFurTG
	 KfRQAFpDeqqpWwUdPkbTtBkULz/R0ZGPWSXhjj+/9Gyk5rNAKr9acMeKsMU4yrhfd0VlA
	 WWs+aO/sN8vEj3UiDmmz3MM4Baow497Ed8k7C48luaXCHJ/HPk2iZ4ETv8vyi4ldMCokx
	 IZCvSFENCPI0C2VhQGp8WM0qR8OdoImkTAAkVavGSZzgtiuu6Fixd70cV/6ISLrtEyQCg
	 3i4SI2Xb16OZ63Di4VvepWeN66imBeTud5PKImle7NjiimtE+QHNTvn8xM+a9wzPwGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b="Gg/XthlR";
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36B0D606A324
	for <linux-i2c@vger.kernel.org>; Tue, 15 Dec 2026 21:43:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36B0D606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=Gg/XthlR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=bE3I
	Ul6cNEXhoB+ZZIXwDH7xh15dDTaKCuRZyJu9FfI=; b=Gg/XthlRVSglJOz8XMVw
	f1Sr1EUm6TZXggtOe4qWDhlzRdZmRW0XK8VRoKp1ZreZ9/81lpwM1XgJJ1+FqUec
	Ib1UsSfV+CQJgx39taW6etyDNdNMA6/9G8lNbNEy0Pm4T/Ak+nA4zwzn9V+2czT3
	Gvdo4lXZ4ejkAyLEkoeIoXzTz/feLTIkWYnvXe8ju8cvh3tu+ALJ24c8HE0GKq8X
	mBAUdGXNHCEf2sn8vMqMFBFZM/bOkw7xUrLroKOKbYe31uIizmgOrKN7fVBWPvnK
	YKc7dhgnHmEcho0ZrMXUbtk+kkVCThzgn2g7DnfobmfHCP4vf/Bca7jI+X52WCZU
	/w==
Received: (qmail 781012 invoked from network); 15 Dec 2026 22:43:56 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 15 Dec 2026 22:43:56 +0100
X-UD-Smtp-Session: l3s3148p1@T+sqDrNicqgujnuH
Date: Tue, 15 Dec 2026 22:43:56 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Yige Jiang <yigejiang86@gmail.com>
Cc: Andi Shyti <andi.shyti@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-renesas-soc@vger.kernel.org, linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] i2c: rcar: release DMA channels in probe cleanup
Message-ID: <ayG0nBw49Jjx7hh5@shikoro>
References: <rc-vc182-v2-20261209-20f566d68802@gmail.com>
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
In-Reply-To: <rc-vc182-v2-20261209-20f566d68802@gmail.com>

On Thu, Dec 10, 2026 at 01:55:38AM +0800, Yige Jiang wrote:
> The out_del_device path in rcar_i2c_probe() cannot leak DMA channels
> today. Only a Host Notify setup failure reaches that label. The driver
> disables Host Notify on Gen3 and later controllers, and earlier
> controllers do not support DMA.
> 
> As Wolfram Sang suggested, call rcar_i2c_release_dma() after deleting
> the adapter. The call does nothing on the current path. If a future
> caller reaches out_del_device with DMA channels allocated, the same
> cleanup will release them.
> 
> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>

Applied to my for-andi branch, thanks!

