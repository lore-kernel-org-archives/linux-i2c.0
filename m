Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797036268;
	b=wkyqNH5WBgdavPSfALPoamfGMkLEVvjoZtp6jbKapRgyKB4rn0iMrtCR0T9QujldLRn4
	 /aaHbuzl9mJ3LXCEInm+p6TJE13gXvBjBpc/950AUlS4t5jowZK30CQ/0zpo1R4U5vACh
	 KYFKmEGdYDBF1WmiuNxaaRKkRPEROXjpAXV6KFGnlTRNWwAf7g65E9Pc/8A9w1S3HLbzv
	 orQHFd4kz0JJJUOg6KWZOcDuo3aJhu2rLkn2JvSzD7TApDMzeet7x+zIL6801hvOq1Xco
	 30zjr6/6o5UeDELkIiq5XtrSe8lSLsKVU5CwWLZImVnGt+XPSv4JFz/7ix6AHwmzeMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797036268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ggRggF9NL/IpuZvMQQyuWB6GD6O1TSS6utObhC/qj2M=;
	b=qGguq7KHZVi1Eg+c3GxtOWCoTzkqwIsOyo9+H1OYxjnIAOUL7csO/2gzqGsA+DS8JYl5
	 EZSEnF+KLdu78vywOsGwy2HPwerFQbvhWgPkj7FOllWQFea3z/5OBftKG2S+dYhe4g2gy
	 RaDaQqjc/Yk57m/BXLsLmTSGD2B4xeEGYmaFPol7HJQ8iNZ/H6ifAUnnMYmDXZTuCh5/j
	 qgihoqG2F2mfkwZVUc0fvxaqXK8ok3VgLB5rhXxSDmz0xajlQDJGKwVja3Y4KuURwPLHD
	 SsLXuscX2xEH+fdYMa5R0VR/dhAFKy09Pq698JHMI4qQp0VgEBshpxt044/WE3DvrlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YmiaXcL6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28F64606A31A
	for <linux-i2c@vger.kernel.org>; Sat, 12 Dec 2026 00:44:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28F64606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YmiaXcL6
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cdac6d19ddaso705661a12.2
        for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 16:44:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797036266; cv=none;
        d=google.com; s=arc-20260327;
        b=Yde47Ry0heTFVaoztZRsWR4XyNM4uTHmLfLeamfxzsMl2ML1QUbm6UKjOv9EfGqnMy
         8la0ZtX1kaWhZ2r1fx+a4JsFeJtAAK0t4HFO628iOpBNMZYOcDbXVc0Qb/6Cvq9Gdgb9
         RLEEhUW4MHmG1axo9iE/8ARmqw+azZXu/haqbR5x5vp2+kSyTtPud4hFx/rhDkN+P/PR
         RwXIQ60F6VweFIeoaIs0N8BbUJcB8LsIl2fxjGzJWQKunRr34JSmAbe6Jkd5XoxUSnRe
         Px9yKCLfxPeDwQAvzcDptfywj8gWKHD/7YBdFTRNaWfuWthA2/AXJ8ToceCsNf1OnG37
         IvBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ggRggF9NL/IpuZvMQQyuWB6GD6O1TSS6utObhC/qj2M=;
        fh=dqb/MLuLigiQDai0IJIKImj0VqCj+vhECBKYkUdGPPM=;
        b=eQzcLSFf/56cEadvQXBpemn+GfeX+hACajRvDmer0e/H09BLOSYWIh3brhbHzCflV+
         xQyNi7DP38HusX9pFB9x/HHHOjdm1F9qiPlaWA7M9+HeHiPz4jcFwLYE/8x/ClSF8teD
         if0v4FQBoUQ49msJJxZFAJrNYySP5ZjjmSYhAcmTYuQaTs/Vc2UvL8qAl6f3g63i/NIm
         MbvdsqpL0VtECCphmK/1F7EN2V0b9TieDD+8gySB0ZHA7GGxPvOpkWRFMQsKYGG9TIDu
         u9ZOfG4ldoutA0e9gBABHYV5MfF6IiZ4QYMNxOubR/XoS9W5Zrn/k+U1egPp49Gy6tyd
         bYew==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797036266; x=1797641066; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ggRggF9NL/IpuZvMQQyuWB6GD6O1TSS6utObhC/qj2M=;
        b=YmiaXcL63yAUF/Vio4/UUNiDFERg2TM9wZKRriJ7RctMgaatxDE5PCvA388HLT+a7s
         bVmHX7QKvwoK+Gv2oDItHHTbC2V7gmHYD9jliMNJr4n/mqrB1q3Snk8V+G119ykfxBRT
         yhJcZ3qv6xNlfQW/RNNvqvICRQEXdpCFwYJCGd5820GcNY1kBndzwddAG5Dww7PCyBdc
         70Ic22x63dotCNrrsY1WlDCwmMXHle2Fidw4eI3OUF9D7tM0JrcKWdq3Yy6hrAVTRSAI
         dLdUhNWg8HDfzn6O/+u0IG3Lp0+u2Tta0xGqXTBFrQjtanDWUVww2pfT2ZfizoEC2aGD
         K6jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797036266; x=1797641066;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ggRggF9NL/IpuZvMQQyuWB6GD6O1TSS6utObhC/qj2M=;
        b=QKHupxrsYkNAsNoI8NWEgxDfOFZ3c9NGXc1Ri/jGoIChtHAiyUNsQbYn5SPGIbWr3/
         zbPGe+HjREavsOK71nWmEOW9sw9rwio8RY9tUdEwn44vlmi+uIhxhTf8tBK9mB/Xg8kX
         fSV143fMiGz0KK2BlOLiiALE69rlxce7a7u/aymG0UeBGHmdIqinLv/vcBfJGaOoBiKv
         lI7PTdugivyoORe2X3Quj8f1fZUO6PXGlTRKl01c52BbsfQ3gvtyxNZAHrPb03qXhMg9
         +gHPMPZMXaM8hdct5FVC7x9g/L5wv194GpSJbrnvvmOf3bU1u9YEnuPKhzbsLB5AXIwf
         rINA==
X-Forwarded-Encrypted: i=1; AL+hErHxo8zX3wVB9o//eviVC8jyB76QMAb/bPYGLTv+CHvVXaY0jd2INWUcgDGupsLoKvt4EperMOK8T2Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z+3DsqEroY/LQXER193bJsrRiutla+aylBbyir4eKbb+OdNDnYR
	UC7eT7T1XGX+cWfAXRX+YqXcPtQ9luJmIipacrP9OLUNR+/MD9j1KAU44JI5MmOrWn53naRpxpj
	W7pNSsyIWLJa0pbbR8c+iTY/opVLvQcY=
X-Gm-Gg: AZFdTZfMT+aWm87KuqJTDIytAuBScxOGWOyq16YUte8QppDg8Ux7L/LgHLYejUELl2M
	0m1p+xXPv6+0wVMQ1matodBO55x1jgi5EGJjOGrKMP+aamdyouLJU0OHnxmuQrx66ibJYOIAbUq
	LsZNxaxXK88Ig72SUynDc+Uj0hL/UOE8hRgD2z9e45Rf5gQNaDC6LA11nvL3QOqEF/DaW0MhufI
	TJzGQMSdzTXod5pKa/IW/xzU+BRwDLs2MOY/KJyobm1ALiAa6prmW5dYlKWAMERHXlTabqSZh92
	gwGKJffkbjOMzUEl+cN35qwNt/iggFSI5+kAKg7C1pNOdqP1G9/io1mQOywrrYOJUrpAEQviedg
	M24rOs14+L5OzE4pbut3Z2JurBBL2kVslCIp4GSC3ONUJZfvU7EME+KXl+ckFu/mcqfkXtFWq5p
	7TWqabDgfG87SW
X-Received: by 2002:a05:6a20:4305:b0:3e2:7c10:d482 with SMTP id
 adf61e73a8af0-41f310801a9mr4735323637.16.1797036266435; Fri, 11 Dec 2026
 16:44:26 -0800 (PST)
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261012100816.331033-1-pmazzini@gmail.com> <20261012100816.331033-8-pmazzini@gmail.com>
 <axyQiPfPj8tBwPPU@zenone.zhora.eu>
In-Reply-To: <axyQiPfPj8tBwPPU@zenone.zhora.eu>
From: Pablo Mazzini <pmazzini@gmail.com>
Date: Sat, 12 Dec 2026 00:44:18 +0000
X-Gm-Features: Aa3M54pqWbgDnRp0lGnRzDfCc6Pu5PtUmqomHV0xkrRmUtSH0l5bKNlRmlAmcu4
Message-ID: <CAAxh=jt-0NguWrP66Vm_Xxk9fR9COp7x-e8U+JsKfyEt+vVQBA@mail.gmail.com>
Subject: Re: [PATCH v4 07/11] dt-bindings: i2c: mv64xxx: add Allwinner B288
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Conor Dooley <conor+dt@kernel.org>, Gregory CLEMENT <gregory.clement@bootlin.com>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
	Andre Przywara <andre.przywara@arm.com>, devicetree@vger.kernel.org, 
	linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Andi,

On Sat, Dec 12, 2026 at 01:09:05AM +0100, Andi Shyti wrote:
> pushed to i2c/i2c.

Thanks!

> What's happening with the rest of the patches?

The pin controller needed a pinctrl fix, which Linus applied this week:

https://lore.kernel.org/all/20261210182619.377618-1-pmazzini@gmail.com/

I'll send v6 with the rest after 7.5-rc1.

Pablo

On Sat, Dec 12, 2026 at 12:09=E2=80=AFAM Andi Shyti <andi.shyti@kernel.org>=
 wrote:
>
> Hi Pablo,
>
> On Mon, Oct 12, 2026 at 11:08:12AM +0100, Pablo Mazzini wrote:
> > The B288 controller follows the existing Allwinner variant.
> >
> > Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
> > Acked-by: Andi Shyti <andi.shyti@kernel.org>
> > Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
>
> pushed to i2c/i2c.
>
> What's happening with the rest of the patches?
>
> Andi
