Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020271;
	b=QcAXV9x8dwutPMhj2xigh5q8cTqU0u27WDtc+XuJcI6JnK2Y++brMRyAR6w7EY3N4vP0
	 doUB5lxDDOO8214n92qo6RjN7qUk3MbDqpQrWqwabt+g8VkL4E9umAu6ft8i7EulngdmX
	 ZiNM8KicfYNOmoMCgUsWR+tqCfvu4n1l7i7PC0l1PsbcUiBPPtN3O/I1vZ06MiScjGPBB
	 ikF5Hm/usWS2d5MoYk3yzfsv+HSaja9AyepWVePeDNxXBs+15119Lp1UfOISUZeYJdXpM
	 6XDrKKUD8DyaUAAjt90VYAFVgw2jOYkG6+2n2ikNASrAGugNqkYXnDsEmv7l19FU8uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=guBnP2ZnkvBY0ZEutsX9AHATH2imQR21XRV70iY3n2I=;
	b=Nw0/yQcIlEUFmJlgovWi3hrU8c9g5AbfbZNrpMr8wxabmfGqzBCqWVjqPk3R0RiSe1l6
	 9xCPOwM7aVtmMT9VRhFMUe47dn/a/P0qR6kMNylMGnBH97qwq3GmV268j+bUYUOHgPFY6
	 J8rfnqa9oaAfe2ArCLh+fxGmbcWeWSO6LspoMlfKdmZRgw2YwmoZCgBH8TA05C44FumSY
	 6BqkO44QLd3bCSMm5J9uAxxFygo95a8L6ou55mxKTmHovH/mZfTEfKmpDU0L1E4BniHTZ
	 RK+N7azMI5hr+bjmAb2W+G29jeWe6o+fdiMaJgNr05mEpQaz8koF536ImD2ZbPVXaFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--atifashhar.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aakv+2+k;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54951606A33A
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 06:31:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54951606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--atifashhar.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aakv+2+k
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f04053e460so85914405ad.2
        for <linux-i2c@vger.kernel.org>; Sun, 29 Nov 2026 22:31:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796020269; x=1796625069; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=guBnP2ZnkvBY0ZEutsX9AHATH2imQR21XRV70iY3n2I=;
        b=aakv+2+kHLr+HWdqHZZ6Z+e/okI8BOPlMdBjWky62vIlf5nGYsTe820GJBdH/qZO/C
         qzmg76H7wTFcY9SWF91NJ/VNwpAB2tHYCI4V95pZXL6sBYHQHHn+okLZ8P0eSM6i11ph
         vnu/JT0+HconweNwlv3+bPsU0BMxqinjrw9hH4i3Lj2fBnV9ZOxcsbgxwZQ59FgOA9tn
         NOzHB0EvYcEuA9EiV1VxB6EgE8YKytuKaSseBm1HqF7skBOIciMVLvAnkY25wniUErfi
         2hWOtUaqWaSBTIaJGe0N0X4B4ihBWop0vxvslDCxLImn/UJtR98z34JZLoEZK+tuAXxR
         mkKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020269; x=1796625069;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=guBnP2ZnkvBY0ZEutsX9AHATH2imQR21XRV70iY3n2I=;
        b=M1D8ccYdoFdhLG6CArzfm6y47j5cLHoW9brI/0AMU8xwhWAYxEeUCAWQ0HXtTtfkfr
         QueeYM1cIOps2a+1Ur78gyreFYfRGRF3Cj51UjfA4E8U6MDBdYSwSe7p/b/IAJ9a6EBd
         KFO1SPOlLMVdBaIisT5iS25jlKbH/D8wY3Z5vEhEkPEDEqkWJfGmKGUvk+7hmO5h7FIj
         8bZ7rJtFu/O4Y4ByofYIQDiRdsIrLVl24rzHI/HzXOl6V17swkhbbqPSbq7mRUef2cAx
         4xUPM5uvpOyboA+Om/+LcjsUVBVEBakvzU5CiaPWA56lZycSGiVhcKqrMFGw1MchypfD
         kMeQ==
X-Forwarded-Encrypted: i=1; AL+hErEVIXxpeNA0uAynOyzl/za/bJtOoDx2280XlnMeqUhVzLFDatyC4rzfN6npzgYABcCtHuDjzF8CcEo=@vger.kernel.org
X-Gm-Message-State: APuU4Z92hH2mKKo+GIuIvHkjuok9ugZWBiCgHZ8+rUO9d+FdqYvL+jer
	bm94W7r9xHuZF2C66X+kDGhtrjn6EgU/HOJtAA1flNV2Qb69cb/cWt9SS7bMt8zCxxl8IMt/dFZ
	ar8nwcDic15mCxN+gFb9/sQ==
X-Received: from plog24.prod.google.com ([2002:a17:902:8698:b0:2f0:2741:753a])
 (user=atifashhar job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:d542:b0:2e9:6790:212c with SMTP id d9443c01a7336-2f03f190776mr338342515ad.30.1796020268333;
 Sun, 29 Nov 2026 22:31:08 -0800 (PST)
Date: Mon, 30 Nov 2026 06:31:07 +0000
In-Reply-To: <20261120125631.GJ229695@black.igk.intel.com>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261104133745.1432212-1-atifashhar@google.com>
 <20261112145238.3736264-1-atifashhar@google.com> <awBCclrtdWSNHl67@black.igk.intel.com>
 <20261120125631.GJ229695@black.igk.intel.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130063107.3947458-1-atifashhar@google.com>
Subject: Re: [PATCH v2] i2c: designware: Release slave SCL hold in __i2c_dw_disable()
From: Atif Ashhar <atifashhar@google.com>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Mika Westerberg <mika.westerberg@linux.intel.com>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Jarkko Nikula <jarkko.nikula@linux.intel.com>, Wolfram Sang <wsa@kernel.org>, 
	linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, Atif Ashhar <atifashhar@google.com>
Content-Type: text/plain; charset="UTF-8"

Hi Andi,

Gentle ping on this v2 fix now that both Heikki and Mika have signed off:

On Fri, Nov 20, 2026 at 01:56:31PM +0100, Mika Westerberg wrote:
> On Fri, Nov 20, 2026 at 01:52:02PM +0100, Heikki Krogerus wrote:
> > I don't have time to test this unfortunately :( But it LGTM. FWIW, if
> > it's okay by Mika:
> >
> > Reviewed-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
>
> Yes it's okay, thanks Heikki!
>
> Acked-by: Mika Westerberg <mika.westerberg@linux.intel.com>

Please let me know if anything else is needed on my side, or if this
looks good to pick up for i2c/i2c-fixes.

Link: https://lore.kernel.org/linux-i2c/20261112145238.3736264-1-atifashhar@google.com/

Thanks,
Atif
