Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798126485;
	b=Pr6D3BGTkSUjWJd5sYKiwMtKEbVCTMlA+LuXo5WSKoAn5VsP7b2xKWCAChyGwiQfe544
	 ckyojImkUgaQ49prMRbfV+2K3+qGcXwx7QkZ2dAsVtziOjwG/+4yvM1tSgN29z4F6AeUt
	 HxlSswa0TPYxULYNrgkmb/ohZXJSlnwAzEBBdrMcOExjTVK/KN/yktjV0da+j2Sxz6RaD
	 d4IsCQp5gXfo/zK17V62irrwOHQo43ZwwlRyi8Xrn0dUwSKx8lz7JZjo1+ZVgC7K94KEV
	 w/tUZL9VpudYFlw3mwyiUYKdmvW78IOBzaXckfUMns5JwKSZXCEyAm1mXyottO3Hamw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798126485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EOcDGvayWE/Yhf937mX5VLQzh6fkSA2BOzE6m5di5v8=;
	b=AglAYT/doWDwdTCyOFRrCNvBa8RmrL5+Byz/e28fGXJfqvQr5yHhDE/2Vske+1/Pp2BL
	 6OtbBBmtQFFvlvxWNFPSTFBKxvMRouqLTHsNJHHcZ4LIReW2ldChroKFOwInmOyQo19Wr
	 9e8V/m6IKCOBRvwMaii63F6RhH4tGTzvOE65qRCLdoKGtvEL5bD7QwZORBDiODVTFGuse
	 /ajnIeAXtHobd2CaGLldP3euAwCqhfftufV7GVEL8mMa0YBgpZYgnJji80Xu4kpwQfSti
	 zEt2k7QL4ONu1h/n+XXOMQE57nU+G/hoGkDS+O0VRLeuAV0PV9ajA48M28mdvzIuJjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hcsZ9YzX;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F83D606A31F
	for <linux-i2c@vger.kernel.org>; Thu, 24 Dec 2026 15:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F83D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hcsZ9YzX
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4eff4679153so2297506f8f.2
        for <linux-i2c@vger.kernel.org>; Thu, 24 Dec 2026 07:34:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798126483; x=1798731283; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EOcDGvayWE/Yhf937mX5VLQzh6fkSA2BOzE6m5di5v8=;
        b=hcsZ9YzXyuuPSoTOcCWWIS049yDMs2NZHqc4jzge+JiEZmBrVk2aZSQy+Yu3U4hUEo
         JsWTBuL+Oe1nh+tufB2/E3dmxBBPrVWOA+wRLzIPVjJQc2gLIG4LFCXqml3Y5KXlmaHA
         R0ILxMTQ7tVQn0b1RfC+m/z/sHlxt58IBByrYO7cm6yz/rUrnkgHeQoH9upfxCD2aaOl
         0Bulcn6NOBieEAlDKaVEq+R0ntw/S5yV0SUpwBaRMBsS5hMgWl5YkVah/jmk3H0aBuyT
         k91BJBLfbzCPXQ8PM7g5150sFq7NKoPZaI2LYeuaMLZ6FnSv9m13sKwvcarMxyAO4JwI
         nlaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798126483; x=1798731283;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EOcDGvayWE/Yhf937mX5VLQzh6fkSA2BOzE6m5di5v8=;
        b=yR0ikckGbzNQwDvBl8wvW7/pyTKIgw1iQlNLNn4YpcKWloqYqAXK8Nr1Qz9oAPfMjG
         yxProta+TpmtGxMjBjrDQTGBYFDI8FEOQ1IiSK013LztLzukOkcR+DcyLAldxmEPJFFo
         ZUw8vMSqkY3nOr6K1poovLk1GasvEPE84nNqnddV3eX5ItvAXs/WAppRINkfJp6vKTeS
         AjzJPLdJN0tP0V0h+VyJu1e7Tqt1+jwWFTzfXDRKzcRnSRJvs2zm8/gAVuBE5GPDViPR
         MTnl4zAwudvrhzElE4dSC/ksJoIH9kvZTVZwy4p4Gf6wCbLyheGv/DQ8ypV2/kQniPNM
         xdgg==
X-Forwarded-Encrypted: i=1; AL+hErG+JNWbWvkMnQ5QEqPwB8VVcovNYiJq3QMXKIFumfbLmg/e4Yuc075bg+EpmMzUhCXH7y6MrEWuM/g=@vger.kernel.org
X-Gm-Message-State: AB4q+uFShldtzQF362ZZwybK7y5fDTmC7oDClqnNkMiZm0zRqw7YkfJT
	A4heT5JWw6YxzR7KCUNuYxCZbVvlEdiNpMejPkPJc9veMhrZPLsL7Wx1
X-Gm-Gg: AZFdTZfNBA2G+hP4fUCtwFaih3bilROw+UJKxGUB40mlOEVNAb/7U/Mcooox3bMDyL9
	jURuWykazevWnUmHsFDZ1fFGK3RYEJGZW7W/bL/Yuj2Tjud4R1Reur7BJWXSpYytPBwp2J4IUQz
	LAcXO97S6UqYLDKPNau4HIr9C0vyUQSCW8/oZO/M50NUJkcvfxgE9YWcdK+JR/LO03cTOKtzu4O
	/UHPXw578foITZpliIYny2z8oqGB8gFn8ayQIm5o8dPVjFebZE/Hqb4rE52mAyNzTnt7cEnGNRM
	nJ5QamXwAwK/bkT6qpR3fnFLT0hSmqQ3ln3WB+4paOvv4An/WVEVqelKtycaB9qI8P+hGPUvFAE
	7VL4+ozE6lQPiCVNnr0DSVt92X85CE3zcXM1ZTmZngfOJ8DCMKI/IIvCOf+07etTX8tO+fd8jro
	rAgGHgdHSBPVPKqDNS8JfAZe2bOJs4DleK91I2TY8O5CPK2vabEfRJdJDMw89OOUSC7XsuZMRQR
	jiprPCE9img0o+7vTeZUUOIVvyv+k9S6XwHyh8/cq9b/GB1+/YC+8yX6Fg5upOkFyzOmVqilu6S
	NqWJXoFiXLcZ/zWEi/1X/hPwCv4AoF97ejYHLNlLFJ/xYs4Mwc+38opQ
X-Received: by 2002:a5d:588d:0:b0:4ef:d915:b534 with SMTP id ffacd0b85a97d-4f00deeef8cmr17334067f8f.34.1798126483314;
        Thu, 24 Dec 2026 07:34:43 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm29877944f8f.37.2026.12.24.07.34.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:34:42 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH v5 0/2] i2c: imx: fixes for a DMA write that is not acknowledged
Date: Thu, 24 Dec 2026 16:34:38 +0100
Message-ID: <20261224153438.320788-3-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <aysH9KUSoq7pmCxs@zenone.zhora.eu>
References: <20261215182952.2883404-1-mehmet.fide@gmail.com> <aysH9KUSoq7pmCxs@zenone.zhora.eu>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Andi,

> Sashiko's review's still make some sense to me, can you please
> check them out or at least reply back?

They are right. I replied to both, v6 follows.

Mehmet
