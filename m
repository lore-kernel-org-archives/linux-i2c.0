Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583212;
	b=SwzzugbZqK3cvcy1T11ckzPoowbB2p66TYcfic4sfeDsNNz4ialNHNrX8CWH5vJSFSLb
	 2ZE3AibOkPcBPcZ76h7U2T7xkAyKKULVt+xrINTxm5a121auM8JbL78oSvLwYzrSMkcqh
	 E3ZN8M2NZVwIaX7i0jKSoiIMjicSIa67+6ZsVccl1CM58TUBUO/WfZl60fZNh90ECBz64
	 pBN+XH/MjCg8icL1uIrNwFTGrraGGzRD5kpz4pwwfxU6aHNXQ4IV5n7v2ZnW6vsqAWGvX
	 6AWtgcfoaQgHwzZXOE/gkNHPGrlE5k+Wn7Z+2cYzAPS1rfVIhzqaL1YpIcS6GivNU4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583212;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=PMjscrKbhpty+FB1gE2GrcYI7Z85QouE8BGC2pBEda0=;
	b=yEfcd4rPl1pJcysouGuwRbyfBPpyD515mUVz0SEVfNT8s1/xkfyBDrYwHUB0Dlztv7Ht
	 LJ4OZD9G3WULth3aQuJUr1Y4LKpu3RDbPtdnVXYMI4LwEyz6+OQs+GjGXifQU16S/XXhx
	 yBJp9DY5Am2pjSpYhLV0lp1jUGNYiV4g+4AvAibHTDMTQqFZ2lad2Yw2RKNNr84y8m0FC
	 VRbJ7vyvZh9bk0eWxUr6r0CQdIOn2YI3y9eNrXZVlEdqu3SsAbbIyFN1FN7skwfjPNw/J
	 0DzwOVOpYov5tS+Rv6pxvUzZVK3eUnjdcYoGmHNzR0TQnu+NUk8Z8Y6SqmJOIdhfSTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=Uq6uPlls;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48990606A68A
	for <linux-i2c@vger.kernel.org>; Fri, 18 Dec 2026 08:40:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48990606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=Uq6uPlls
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=PMjs
	crKbhpty+FB1gE2GrcYI7Z85QouE8BGC2pBEda0=; b=Uq6uPllsqC1SCkaTkIUW
	9GdM/N7zpGsrbl0OzUcjYoD2uD5zcKHB/ILujYxp3qMBGddC/Td4Wi/4AVm5Qp9L
	J+4Gptohyi7EbNUe4vXHI/iHd2Gt8V9DLIIP/QenLfobOuUaLVk75hLdQdFozFEk
	AGCc4HgeWia7R9Ds1PuWsXjv3BCupzKgd5X91yXa23Hbq+qUFaBe5swqv8AfzGF+
	7uFQ/evAfZdhW+3YsuQfGAUKR2yN33ca7bJHt4pkKTJICbHlDmbJyBciALGNdRsN
	3Ul3prZ8TCaX09VHtmR1i0Z4cSrhC9kPgtBZRXnnl+k/u1ZDLphk5X8jM6+KXzS6
	eA==
Received: (qmail 220163 invoked from network); 18 Dec 2026 09:40:09 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 18 Dec 2026 09:40:09 +0100
X-UD-Smtp-Session: l3s3148p1@9omedORiLIQujnuQ
Date: Fri, 18 Dec 2026 09:40:08 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Marcus Folkesson <marcus.folkesson@gmail.com>
Cc: Michael Hennerich <michael.hennerich@analog.com>,
	Bartosz Golaszewski <brgl@bgdev.pl>,
	Andi Shyti <andi.shyti@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Peter Rosin <peda@lysator.liu.se>, linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v13 2/8] i2c: mux: add idle_state property to i2c_mux_core
Message-ID: <ayTxaFVixpolwF0E@shikoro>
References: <20261015-i2c-mux-v13-0-778a12cfe93b@gmail.com>
 <20261015-i2c-mux-v13-2-778a12cfe93b@gmail.com>
 <ayGx2ThOTEi75Ubq@shikoro>
 <ayJBCq0d8AGd9F_I@gmail.com>
 <ayJnOxvoc3Jw1YXu@shikoro>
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
In-Reply-To: <ayJnOxvoc3Jw1YXu@shikoro>

On Wed, Dec 16, 2026 at 11:26:03AM +0100, Wolfram Sang wrote:
> 
> > The reason for this choice is to remain reasonably consistent with
> > MUX_IDLE_* in include/dt-bindings/mux/mux.h.
> 
> I see, makes sense.  But then, the default value should be something
> like -65535? Otherwise, a new addition to the DT binding header will
> break the above assumption.

Seeing this comment in patch 8

"/* I2C_MUX_IDLE_UNKNOWN is internal to the mux core. */"

we should maybe move it out of the header into the core source file?

