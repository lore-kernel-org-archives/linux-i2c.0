Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943089;
	b=ho0YIYoc36qrtkmdMAW/fm6bCkQdR+T38WTt2NUCcnqoN6B8fnuViWy9jnmWiRIDwqxW
	 AAZSLbJS/rFwOSif7UDYDOQci/vmzQ8v913cbdmQCc3J589hLPa4hzJY4rbD5W2fctoXj
	 ziuASUaMQcDDAlZHhx5QUY45EUdbBTsP/QDWAIpqX0PFHr7wx1bGVZVtPu4D/LMmbFUgu
	 1LpSBw2BIQewjI3snJp0Fx+LdawfPnUKeWgbTFyoZZ1DO4xDc+R9n45A08SHTmb14ItLs
	 +QotWD9/yfYsJ90mdGjbj0MT9UZ+oTAilq/boIuHhaiYnHFSuB/VV2kEjQ4aKPpZZ/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943089;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=4n+y+NRJa01eZTQznXJpw+NdSmqTJ84bDVoLt5/WiBU=;
	b=Ur70ipQxLtwYg6yGMvJLK6wPQ2bOCifIvTr9Xl7+0s3w5huZHvtRRJSVqy5K24O7rt+C
	 S3UBoRlBbErsK6i9wSfObQyPbnEEUVeH05BFNkk6qZLcOyRCPNiR/u1wNs1ZVJ/e+p4MW
	 6fXmL3h40YXDGBIPvUuB1+L15cGFXxByoGW43xHkqGRKzNEFYz/h0kFhgZJNb4A+Jd/L+
	 2c9typR98ETfZFd8QQsd0EsUfrw2x5NeuDq4kydTojaUaBan2ivnPs3fBzTjB6dBL24el
	 W7LJblzVrr7Guq2fGHyVX4QzSIAY9VtJcgmrFxhY4gEQrj4S0EuqU/KbRbuA9FwMDRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=LR+iWml1;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A6A6606A31D
	for <linux-i2c@vger.kernel.org>; Thu, 10 Dec 2026 22:51:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A6A6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=LR+iWml1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:content-transfer-encoding
	:in-reply-to; s=k1; bh=4n+y+NRJa01eZTQznXJpw+NdSmqTJ84bDVoLt5/Wi
	BU=; b=LR+iWml1A8UPaQq77kXQMbMCiSNStyN2F5t2BUDVvvcUM2g1OyuXAozrr
	Gb0yv3omXKqhiiQ5IPNsaiTQYMyXRQGTCGuHaplddJ4bI2KuWNzdS2ZOyzeeFyrm
	yTeSiKSyFFyya/73st+ZH7UIjTE1LwoN4UPk1lW+BYBoQ1R2AHdC2MiaHwM6uwVx
	sZX+JAoUvJy1za84Q1zvfrFGi4tQUJKxPheELZGCI58+eyE07ae59GEMWVwXaf5Q
	2hFzn2HkTqrJ8SzMatiiZCcUmnMtdIzbhlB8hbEgNBLnALen/VBsUi46yzCLEdKq
	zAIBL1woA/s/tKmnOIqd/wATYzsuQ==
Received: (qmail 944136 invoked from network); 10 Dec 2026 23:51:25 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 10 Dec 2026 23:51:25 +0100
X-UD-Smtp-Session: l3s3148p1@W99Hak9i1pkujnuq
Date: Thu, 10 Dec 2026 23:51:25 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Benjamin =?utf-8?B?Q2Fiw6k=?= <kartben@gmail.com>
Cc: Till Harbaum <till@harbaum.org>, Andi Shyti <andi.shyti@kernel.org>,
	Fabio Baltieri <fabiobaltieri@chromium.org>,
	linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH RESEND] i2c: tiny-usb: add Zephyr Project VID/PID pair
Message-ID: <axss7cRmeGkEdtX5@shikoro>
References: <20261125195236.95816-1-kartben@gmail.com>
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
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261125195236.95816-1-kartben@gmail.com>

On Wed, Nov 25, 2026 at 08:52:35PM +0100, Benjamin Cabé wrote:
> The Zephyr Project ships an i2c-tiny-usb sample with its USB device
> stack, which turns any supported board into a USB-to-I2C bridge. The
> sample implements the same vendor request protocol as the original
> i2c-tiny-usb firmware, exposing a single vendor-specific interface
> with no endpoints, so it can be driven by this driver as-is.
> 
> Zephyr in-tree samples must use the project's own USB vendor ID
> (0x2fe3) rather than a donated or third-party one, and product ID
> 0x0013 is reserved for this sample in the project's VID/PID list.
> Without an entry here, users have to bind the device by hand through
> the driver's dynamic ID sysfs attribute.
> 
> Link: https://github.com/zephyrproject-rtos/zephyr/commit/281b5743d183
> Assisted-by: Claude:claude-opus-5
> Signed-off-by: Benjamin Cabé <kartben@gmail.com>
> Reviewed-by: Fabio Baltieri <fabiobaltieri@chromium.org>

Applied to my for-andi branch, thanks!

