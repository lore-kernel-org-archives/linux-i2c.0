Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798331604;
	b=EbjPaeKe2M+bTAOjh3GlONcONUzZ/R7RazB1NPm4++T002qTpVWp6mNZSuigeaIgF2+e
	 HsLDU5b3pNd8ZrQKD8zHo5ZyfCAKZ32AtjcTW8H3RJXiLlWWOTdscCBI3Itn4vxg/FrWn
	 h+wcUA5RmBmlGFtvuVX6E93kGAUdk/Ye5ZnPxgug4mLtZuQjWQTiAwtl24+u6KYEo87Q3
	 61fnICq2yIp9V6bIfs/0bprLaMQFW6vtUOPccWuMk3ZN3FkgZNg3SproM7xTQg1TJUxwD
	 XU/fzverZ257lD4myr8zQYd6aerzUkTyXXmAkZyaChbSlEEwpH8bZdXpb8+OUo6vrMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798331604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=4evJGE+QHZmodkQf1C8WShuT2rxqRZKmii4Hmyz4Jz0=;
	b=2zzPPPvmzuppEvgIQCpwccbCPDM7kw1WXv9nn2tk2f/pn5u537iTCA9Paywn1iObl2EN
	 mUM29fXCe8FobR91XNi2eC5YLTFlE5stAZSnkbU4mhYicsNNA7JR3u75wHjPtJc+rQsj1
	 Ic3CTM/5IDnTu/QBfPL7V8LVihgoa2GTG9fxTWQxmBahZImlznV9CNsQBfTvO6YjliyMk
	 mOxUWd7SeQeTvHgIkLkxxlPzdWJ+xZ2wJACKfkAjczDHNuftgUFIoIhzD4Y7vmQAwU9yj
	 +dRxNVY3VDmpdQx+kuSSfXuXc9ZmfOlLdec3ZKpv+b2zQ9Cqxz4eHxImecMJtlTVOVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qPPTx/A8";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EB2B606A31F
	for <linux-i2c@vger.kernel.org>; Sun, 27 Dec 2026 00:33:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EB2B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qPPTx/A8
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3c31049793dso28344561fa.1
        for <linux-i2c@vger.kernel.org>; Sat, 26 Dec 2026 16:33:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798331602; cv=none;
        d=google.com; s=arc-20260327;
        b=QJ5gtWG8I7GK8V8fGityo+j3oWJTUR2hqgXMuehAKABz0s8XIn0i7O4D/cq6SvibHo
         RwB4WX4I8XvwAbkn60N1G04SCcLRB4ze04mTwQNV58w5snOc6ivauAy6A6uNEJdQRRmR
         +6UQFbn+01bTBewC4n5TMhXtiJP3VeWSCbD7OZ2SruCcAgWPIsEQBlebUthuQM8t5Yze
         5DlxRe92m0a0aHcXo/gZpKFF/4tQjV1L/vnkxfM+U3BTNMXvC4II/UcWeibL5dSczDg6
         sTE++GG5PHpr39d8t08hWfBjNn34/6+7XMndSZDxx+DW79RT057oLfivNFVSFaCYbYhG
         nAeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=4evJGE+QHZmodkQf1C8WShuT2rxqRZKmii4Hmyz4Jz0=;
        fh=nF/YADacSoCJTgKjI2G4AJ3qYnLpZyUEa7uJMwBYsdU=;
        b=mtJLwtbzfL4P0rIeQmE8/yOnhirlsEUB2x0+N+Smf1v1RufaaGKqSbPUQtSzCk0M6y
         /kWfzHyDJKj1NoKvexy+OlYpHSeUc333SsCgeIuFzvj2oDCg8f0gfBY94ad2hioQTDZ1
         kiyHzkzZfVb+lqmyoDnk/NGi1xaldrDzaKl1obMf88D0x7R6Im6JjK/Nf67q+41RGfaH
         WZ72kxBwwch26zlNEMgKrKfjixRyfF1Rugkzi3mIcz5H9Ify4dwvqIDn7HzMb4Xwq01h
         S/fACfgg8eDrYrazjciEA9kkhKefcVNE4Zn6CmvNuvJLEmF0pV8tlEHTl8XtVq7So6Oa
         bRMQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798331602; x=1798936402; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4evJGE+QHZmodkQf1C8WShuT2rxqRZKmii4Hmyz4Jz0=;
        b=qPPTx/A8O82Zq5XHoSEMXMHjmC2gF1BbaCwm8gPYcz47XEu5b93mb41+cqCqa6USIo
         uztQ9smPFo85EWtHtmGV/JQHtT59guk4Bro2BzcwEsc8O6yYq1Jvs1MkfIIeIDev5vmd
         T+vdvsBP8DMSvNGAZzNVdaPp0AX8XV63i7l/zS0lfIewYmg/1B/0vj5rdgBYk2iEr67j
         WQTNMo8Uicg+8/L+Tm/wLaQ03I6gtkkZTLGhBO2UzqFnDWVH6bhtzD6ezK8HpPPswrLQ
         3lv7GJkyUnqFOzVYoS3/+FLDvnXPKjJMl/sLKhb7xGAfUn9aZu1AzV3hBf8cDuNhs1WG
         8gBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798331602; x=1798936402;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4evJGE+QHZmodkQf1C8WShuT2rxqRZKmii4Hmyz4Jz0=;
        b=cdbQiIpng+ffitZ3fTHUZw4LF0Fn3kl5I+88H+Vje/jzj4NLpCY4l49nH3Z60sRudj
         Wc5zERe+iVyTlkUcFxUNN4D+rlJmitij39dZuL1xBJeXCd/9xJs+s8KbvG9KoMtP21K/
         MYZediG4TAXeF2cd5sdxGa60xLAmAQYP7jAQEJ08e72GbAzvalI99Vben9CWvyPGDPC7
         JcIBoi5qsIxGHzVI680Er2yYGxE7H/M+cplcoJtGBPezDjkFfKekW4phD9jsaX+LxBZH
         CbSIMwlxJa5jqGdojrzmJKhFvnIpqqz1XGXJnMQAgGfyiMIxI66tiFv0jMOiTHD9e1OI
         TG/w==
X-Forwarded-Encrypted: i=1; AL+hErHWzpE2NBs4SFCQ/3hqteQsi1ZROEx/ik7RycPWy9m2Px0p//8PRMr8IrIZEWG2uC5/uovjZl1w85Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uELjAkgSqbL9iB1xEPjpdWnLixOeziaNBEKg00/zVG/F8r858h3
	bTF9T6V7J3nmh0l2F8eSldSpyLlL+FNQ8uj1QRuPSaLSdBgt+8+eztwuU3d7CZTri6mgDdyRhrn
	H1/5ohHak24S0m8dpkzc0J4QHZAWPoE0=
X-Gm-Gg: AZFdTZeJUy/yTg0imBNUhccB+SzR0BHz3qG4DtX8OuLwdL682ULUA1r95DmQHdAQb+e
	/gg7onHIzXeOfZN+aIeJG8eZegThVJj+LCVUr4QfYbclJSIF9ycM+N8z9Jm4kvx2JvidSD8xc2o
	deL+el5ktTw+QXyqUOHJCc1y/1HsqWf5R1KxSbyBNswlfn/I5vj+f/6XmORq8L9QRTAFuqTMziK
	aWdyfGkFCxYJdANrJfibb3R+muPVGRtvW/UyyEsC7MhoI3uCrRn3EssZsjuRM2dqNkjdC1sBx/P
	p+CU416ZFyH23dWmVh9efRee84EKl/4lnENe+mXTm2sjyfQTft+uhKVZOF86CFhWBzyR2YNVQI1
	PzdAtz5AiiEcLjUwggBQZzIQ83u16czjHWHyScnu/WlwDlKM0ZCoLiVaMfc7dcCKf+sx/8KPrrD
	w4rSRqeFw9cQjxfy8Xyd62VquBqvMzIA6whkV97MroOWpM+8YxVQ==
X-Received: by 2002:ac2:4e09:0:b0:5c5:ccbe:306e with SMTP id
 2adb3069b0e04-5c5ccbe324dmr2241303e87.2.1798331602055; Sat, 26 Dec 2026
 16:33:22 -0800 (PST)
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: "Pino M." <piinostudios@gmail.com>
Date: Sun, 27 Dec 2026 01:33:11 +0100
X-Gm-Features: Aa3M54pBETIq1TLXaQooKAoctqQ8jsB49ZSqGfDHYtrerErwnG4FiwEYungSRd4
Message-ID: <CAMSbv=78da4TBE-Sjn8wS-b+fNtrPFnRNWbQ9-Zc1GpO1c24TQ@mail.gmail.com>
Subject: [REGRESSION] i2c: qcom-geni: 02d9f7b8324d breaks I2C-HID
 keyboard/touchpad probe on Honor MagicBook Art 14 (X1E80100)
To: andi.shyti@kernel.org, aniket.randive@oss.qualcomm.com
Cc: mukesh.savaliya@oss.qualcomm.com, linux-i2c@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi Aniket, Andi,

I just updated my Honor MagicBook Art 14 Snapdragon (X1E80100) from
7.2.11 to 7.4.0-59.fc46.aarch64 and lost both the internal I2C-HID
keyboard (a84000.i2c, 1-003a) and touchpad (b84000.i2c, 2-005d).

Both time out during i2c_hid_probe_address() with -110:

 geni_i2c a84000.i2c: len:1, slv-addr:0x3a, RD/WR:1
 geni_i2c a84000.i2c: I2C TXN timed out
 i2c_hid_of 1-003a: nothing at this address: -110

Looking at the qcom_geni_i2c tracepoints, the 1-byte probe read hits
the new 300 ms floor from commit 02d9f7b8324d ("i2c: qcom-geni: Add
dynamic transfer timeout based on transfer length and frequency"),
while the device actually answers after ~496 ms:

 i2cget-6833 [009] ..... 524.783092: geni_i2c_bus_setup: a84000.i2c:
clk_freq=400000 clk_div=2 t_high=5 t_low=11 t_cycle=22
 i2cget-6833 [009] d..1. 525.091211: geni_i2c_err: a84000.i2c:
err=-110 msg=I2C TXN timed out
 <idle>-0    [000] d.h2. 525.279880: geni_i2c_irq: a84000.i2c:
m_stat=0x08000091 rx_st=0x90000001 dm_tx=0x00000000 dm_rx=0x00000000

Setting I2C_TIMEOUT back to 1000 ms via ioctl on /dev/i2c-1 and
/dev/i2c-2 fixes both immediately.

I also opened a Bugzilla entry with the full details:
https://bugzilla.kernel.org/show_bug.cgi?id=222489

Thanks!

#regzbot introduced: 02d9f7b8324d3a09b01c9a4c0ab0e6846e6691dc
#regzbot link: https://bugzilla.kernel.org/show_bug.cgi?id=222489
