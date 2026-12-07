Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796654570;
	b=vnKAAgkZWLfdjHIJ6aolrAx1IDEcZPkVMg/7JLTYDfG43gfHJGV25zygaxKgaGK90/Pe
	 cW5KLrOoF2uDTE5X4u24MVZnSq8skkAzQsZ/EYZgSoMRMIDmVLz2WqpzJP7ZYlSiqmAo5
	 u4824fBXjip31psz1UBT1zzVzZV3JXVHvCqL0BfkWp3yx9ocq1gX0pBAV1TLBgL/sUmQ2
	 iad/SqxZ4jXdGf7j3pYHf9YdtpShiax8Iid39V3Jhp/S4hENCLkgqGPJYyUEvxqDDvXQI
	 BhwGlByirPOXcm15+eJrl5FbFzUSME1Uxywx6P477zCPfSfYkmu3H6pc7RV59LLbP0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=78ubRaJNjMWqqL0g5+ULLTwlVotjycqykBxJ4bd7w/Y=;
	b=4OLqFQ4r9v1AyC1AegS/Iv+Qin+FGN8wKx+W9Ui02LYlFnpdc4YFFG7m7FCzbUbit0VP
	 FDjc7O3hITtO5serHfm9ITIKhr2GfuUCFOiqJF93q0VlbzHC/t+AQ7R3p3yj3GjDJH6Pw
	 R8vHP5XnJa8zPBAq6kVpyxxG+9jek+Rz5okIdD4nDrJfRfXYuAfLbYf991XDyDNC0DhS0
	 v/dEhbjYHDiBP5q4aSCeIt9gNuFdNFfLOlSLmJV9HqaHlTlaYGuGXldZjIOPHMk7t1Cbs
	 J0if0Oyn7OLHnO1+ZuZGYavwZ/qHIS0JCgGZGMC+KTsG3gJkbX3gX581mxSE0gStziQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AGTKdDyR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D871F606A693
	for <linux-i2c@vger.kernel.org>; Mon,  7 Dec 2026 14:42:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D871F606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AGTKdDyR
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f11330e550so21200685ad.0
        for <linux-i2c@vger.kernel.org>; Mon, 07 Dec 2026 06:42:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796654569; cv=none;
        d=google.com; s=arc-20260327;
        b=g3OjhWmREBNbgnYhXnAJBgIwhQ5dlUrJxhNJEj9p41LGa6HZEaY3UBBGFDaei2VdWH
         Tvv6yeupt9I7pneqJd5ysCLaocYa3SAAddmI5IN59KUHrBBUB8VzgWBsqXYSKCN3v4Qx
         4L98IYcHKSq8GHlvBtJjjVxnHubvo/0muJvfjFyB85xaib9F7WRHvoivZbuCUQn9FlYM
         40BzLUEUNtCm/fHQToueUFnclqK4o6LOqgvQYkrLHHOSl3+10l2WKhjkRq452h9MkrU6
         /lpLxXINeQCH0k2akhZE4UG8m0GsesEzz3kApWR0G2JqPdZrDbuX6eug5uEhkPLUyVH+
         2k0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=78ubRaJNjMWqqL0g5+ULLTwlVotjycqykBxJ4bd7w/Y=;
        fh=Wdb4kTqxS3ssH7bo9ed0KLMI6JusKVjDMeAvUCpd/C8=;
        b=HlbgBgb5KNVaxmsLLr6o/8bCoufSL+5VS1vLETjw6AKAr+gU0/WKYvEscWVMVxcAbR
         t37o7HN9uazBQWysa/0hUIOSoKu9jSxP6puILtiyaQO4/HAjkqeFHza0MmLcWbcnqDmE
         ML1fFYkU+eQUkE+cJ5xnxfKOCQ8erq1kctZTPsCHLB0yLchUKdc6TKp3AAqnZUM0AFN/
         xi+Of2tzRZHP5ReZ4gZ+/Ppb7R+ICkFKmdlsRCCZAENA+C1EilvMJKdzSXMDy663IqTM
         +Qg1Dn29uERtjDzlkUibubfqU5hBfnivzXH+v2BVJQduCbKdDcRl8BCjIknUTPVq9Je0
         UMTw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796654569; x=1797259369; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=78ubRaJNjMWqqL0g5+ULLTwlVotjycqykBxJ4bd7w/Y=;
        b=AGTKdDyRavaKJBknl/QoYoh5IAbdqIgkFMj6FVf1Z2zafwGDdmlz+aLBPQDu4Nt3Fx
         penX2CO2Ix3SgT6Izo/Qyl6Fiz7YhyZYZrfJ3omlKkzDzYOnzWr5Z49YMUl64f3LQ+RU
         X2EW/2O/qXyGKdKiL5dgfDF1QfTzvnZKEHYIsDZHsqB5cXY8BJ2neKqZoxo7+r/l9hsz
         ko0CYFhamIPnb/d42nhfpiTmnA8M2wsXiGK/dR3LS+XKYvvCBsw6m8VsDvpAzSZFviml
         OW2GJrFo8XIqLPbLNcd3tho1GGWTrtbqcji6w2Sh8Pnhsd9mner2bF0bAmVGo/Kc5Pnt
         jGQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654569; x=1797259369;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=78ubRaJNjMWqqL0g5+ULLTwlVotjycqykBxJ4bd7w/Y=;
        b=I/GA/lzeUSRh7oqUCCsKddFWJwEr0HmqbZitZML+MUMxp4v/HY22eXxxCF2TZ1EPeA
         Xy0bQkbo6rGkhvFHf51rEUaDduDDdx1BruXwvy7Jn40gDiu+meAQtQJ+TzDo5Y+PEcB9
         o/2eu+xZ5LZyLxiYPM1uQNTgQq6Q6RMGZd46C8+ItVn4J81/dT/5iRmptiexA+ZtxwXM
         BB3CCClh0tjaYld/DqqtQTkvwL+J9lEqvZ9lAyelfxQGmJs5koKZifthaCld7dfqrmv9
         fAKBxK2RdFL6U0t3+ZAsz9Mn+eNmHFNK14/LsNawb47DnhL13PAeVF32qlzCSCZOfvD0
         oBdg==
X-Forwarded-Encrypted: i=1; AL+hErFVMxBxxMJkGnJIdBomVHZcDJqn2iWHgkJTSEXG4Hc2W6QEVigLAz017ZmavIsjAmzd3A3ykyltiSo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtBRA2c8yTu/eR/cOPe9fZqiE9uELKYK6bawPbyU+AJgELY8QQ
	byW2YR8D0QH5sNf+ndqn+7N/fIC8cfp5VCkdg/IWuJBjFwIyz2a5ivMhRpD7QpA8nwIUtkySn1g
	Tun7ugfeN53XJCNCkLr/HivgxGVbOe1MBbQ==
X-Gm-Gg: AZFdTZfR0MI9IQ9IeqYCvCPkafRNxFHaqppPPge/ENjSrQR3aEpXfXHOjRHPdhcle4o
	QNi4Ebrd6ZW8xsNlc/Mn9ZGmNb/fSwjISdpjb/6I4xGWiCnxP7U4wtkfGCTL141rR4QRi9RVSJX
	Tju+85MAx6mc8/R7EXuii/+XQyJmUmxpogEMPEVn4fnZ663Y3QsMYDnkJhTgD3kPr6lIfHFL3c1
	kg6bXFo88ChnZDmE3MfvJxp+J9EJ2Pf+QsNiE1axFxLj1mCg0onBVbxuQ2Df+8LdnLMmCL+7/0x
	d/t/qLles/9wPXxa9bCPg86+fRFV29c2Nrhyj6IxrHToNl6WRBJI2ee+JV3jn8oplYaSSggCkh9
	BWfezGR/FC8Ren9Zf1Mc42+/03wyaRZ7mugsV2bs=
X-Received: by 2002:a17:902:e5c2:b0:2ed:790:b8f8 with SMTP id
 d9443c01a7336-2f1b9ec75afmr110421035ad.2.1796654568869; Mon, 07 Dec 2026
 06:42:48 -0800 (PST)
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261027130315.390-1-ale.sarick@gmail.com> <auujutmzEYNySrGV@shikoro>
In-Reply-To: <auujutmzEYNySrGV@shikoro>
From: Sarick Ale <ale.sarick@gmail.com>
Date: Mon, 7 Dec 2026 22:42:36 +0800
X-Gm-Features: Aa3M54rZmSij2FrmVGUatfckhKjqW8-Vy5tftQFqMXm77jD3btJbupJKX0OGP_Y
Message-ID: <CAPpMoEjvGBq3iSFXa-VXUXDMp98D+NV3SW0rxJTDp6r1K8Me1Q@mail.gmail.com>
Subject: Re: [RFC PATCH] i2c: algo-bit: return -EBUSY if the bus is not idle
 after STOP
To: Wolfram Sang <wsa+renesas@sang-engineering.com>
Cc: Andi Shyti <andi.shyti@kernel.org>, linux-i2c@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Wolfram,

Thanks for the detailed review, and sorry for the late reply.

On Wed, Nov 4, 2026, Wolfram Sang wrote:
> Basically correct, but the check should not be applied after a STOP but
> before a START. Remember that I2C is (theoretically) a multi-master bus.

Agreed. I missed the multi-master case. I will move the check before
START in v2.

> So, in your case, if the check is moved to the beginning, -EAGAIN would
> be the proper error code.

OK, I will use -EAGAIN.

> When to do recovery is a question of its own. I would leave it out for
> now and tackle your issue seperately first.

OK, I will leave it out.

One question: if SDA gets stuck low during a transfer, the check before
START cannot find it. From the code, I think this transfer may still
return success. Should we handle this case too? If yes, I can test it
on my Raspberry Pi and send a separate patch.

Also, I wrote "udelay 5 us" in my test setup, but it may be 2 us.
I will check it before I send v2.

Thanks, and happy hacking!

Stanley
