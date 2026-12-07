Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663600;
	b=sFPHG0wAu1P7erjxQW7Qvxrrz2tUb6DthIyoBwWI/MrG5TIxWlAnX/wFEZdlocGQ5Wxk
	 miL6PcMghRNuGJISwcto48GX4dXe1uXKJGXuPlo2aE8kLV9ai9FKPKwj/S1TvffbCBgjA
	 K6hQ8IMw1EkaFDzbk/6CGYPKardbOTI5JV/XCq6QNZGlyX0APXzy7NF7YrV5dW0kx2KD9
	 wPvyNl8bNH5dzk74Es1QCmxji2H8uHdSLAPXIN+z3vvVxHvRaIlPAlJ80fAIN2x9tNIgd
	 AqgGennnP4tF5Gfp9NHRYXuhgExBgUpc96PH24Ofqn7PMi8lb3O2/4qnI5yBz4BsvVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EslYmH7sA91++LLrvZlhq1nCt3p1L1f+riIa7k1Uzgw=;
	b=lB9kVILaDrJYkv0W0pP3xHbNwUGcULh+UFY/JkHKTVQHBtvq4TTBUl6W4OGX5deMjWjl
	 m5up3LnkS7oXWHbOkGdcfka8iRVXsS8jn+8zQdRLJju9iarYCuP875c4zEcTdJLWaxwlN
	 Q9/6REHr/kaN4GgKXAaU7UQcGUMxqko9jFlxTFHEImJOJGb9ehyaeF1BPSgLZFABwrecg
	 tI58NWq78wX1X7DN3ZUgtUnoxMy9+Izzb2EP59jFKL9AI45zdCRC9/K0ZWLgAo+dv/Ek/
	 ujIMVAnNjiiamy1p2OJHFsm9M1ndkkjxv0fqLVBcJHwlOZ7KUoGjARpxJA6FgF8LJEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="WYNPH2x/";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7C84606A322
	for <linux-i2c@vger.kernel.org>; Mon,  7 Dec 2026 17:13:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7C84606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WYNPH2x/
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso30420005e9.1
        for <linux-i2c@vger.kernel.org>; Mon, 07 Dec 2026 09:13:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796663598; x=1797268398; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EslYmH7sA91++LLrvZlhq1nCt3p1L1f+riIa7k1Uzgw=;
        b=WYNPH2x/m8mCgqGvkDOgoiC2HDcvdt8eMJ9yw3zhwQK3hGldsJVRZztZ6FhncAKBrM
         OjR7N0vb0iwU645L0j+z7BrLgCqgEOBRZRwvIGZIPdarnHrU7Sx5GXzxgsAg0p2bAp3X
         PL6gYe0JTobLOcjfx3KKsi3H2mqivzFdugw+fdBNYiySq4k6tFRtLgMtvHJLcvXNT66u
         41qAR0y+dX99Bw9NM4c7hOlfPdCkr0WGorXHmY7BR873BP758Vp434UCZgI01uJgfym+
         1YXzILDv8iMmJwQuyQMj4BrCeUAw1sRuv1iTAfsTYPPUEXixC8f6Z5dn1nE1RD78d1IP
         JYtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663598; x=1797268398;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EslYmH7sA91++LLrvZlhq1nCt3p1L1f+riIa7k1Uzgw=;
        b=0z1mw294xWJ0agqCjz70ZyNUazUCTGoAxdrqzhfD9Z8/aleqKs7yvZ679ItrBk05db
         G1Qho1l2S/47bw9oltAzVVqd+OfBhj/UjAbwB7n1WeiCRWZRMebvWOHorXejo7Hl3ugd
         uKvhRt8wFmCfjCKcc0Zyz3lxlZWzmFKV3VeH1UipZaJvwnd1IgEevj2dh6goAqEO7ahA
         7kvxTfkxcs5+eS4FeTH0MFGVbJ0uvNoJJRjylP4LbuFbnToXYNEZDpQaS49ZT70KF3kG
         p8Nsq7/xL/mtGNZVvWqNNaFUUjkB4H6a8/mgM5XlP8kkqX4kZVuoQgyHa89WlrLEjRBJ
         T0Mw==
X-Forwarded-Encrypted: i=1; AL+hErEd2/xVB2eqEM5OVz5YWgjGTwTZTj0adgLR24wyVhy3H90OPq5W9M9gixbifas3/pgAG4iXhy/61nI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9PmJKgIjpBGjd2MxvY36eSTU5ojUDkCz8DeIVIWcRxKQLej6xA
	uzil50iopdFlZBesQDBhNtYXlU9j+u5qgprYettDI2G58kZZiIBQ6bvFN3gdyONL
X-Gm-Gg: AZFdTZd96k0IeWc61qAB5bbBPm2Qi8U6b5FWsrPRN0LdLSEN3+xgZMWtkyZFm1UM9jZ
	/1RWMEpB5lYwqg7dF4xeCjITov11K7jTaMO42DiQOpLxbeLbOYYfTEk5b5edvUo84gdvwZrAPRr
	sEucl6VscPruCWCvXrKkjCv9fA71uZnhfRiNhcKseVTIKtExBmuVnrBwfAY2fuIC/QK2F0hB1Im
	xIEmiQuJVsh10QOpd52sy/mD3crUDSA1gdD0Hm2AbbRSHTS7VIdvd9Ib1LVsoIqWT24dOK8APdH
	daRyB57+sOphNk+zRSdput59SIaaD0W8BkpF5tMHvnpaf3OEj9ZFGvHWE6yOMtEnK9PewY1EPCd
	tkS3tu3BplQnBMXUi+9wNMgSjKfOGnf3Y+0C5dmmCSG1YW+KvxlUVenONYfG357OXYu33lrzArm
	270EIq7P81yuZoe7LIwIcmQjt/BmleOuE2hfHWfXe2TBvNPWT6kTB8yjJTBYISEwC83TOe1mfes
	mcH8VEQcNxtycDO9qVW71vxk5ML5E2CDihNxlb3VnWdkXQsTlYuhWWgKrKUTSDfrbPTkSYoxGIe
	ppa3eYJ1JmDEDpsOq4Y11bx1xpnpCGHDbcM=
X-Received: by 2002:a05:600c:8b13:b0:4bb:68b9:f615 with SMTP id 5b1f17b1804b1-4bbeb8c9438mr235120675e9.17.1796663598117;
        Mon, 07 Dec 2026 09:13:18 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174c08b17sm25048756f8f.54.2026.12.07.09.13.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:13:17 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Frank Li <Frank.Li@oss.nxp.com>
Cc: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Yao Yuan <yao.yuan@freescale.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH v2 2/3] i2c: imx: unmap the DMA buffer when a transfer is terminated
Date: Mon,  7 Dec 2026 18:13:16 +0100
Message-ID: <20261207171316.3607343-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <axbfBYgaTqIhRzrX@SMW015318>
References: 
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

Frank Li <Frank.Li@oss.nxp.com> writes:

> Actaully, your patch have two part, first part add helper i2c_imx_dma_wait()
> to avoid duplicate code.
>
> the second part to move dma_unmap_single() to these helper funcition.
>
> Please use two patch to do that

Will do in v3.

Mehmet
