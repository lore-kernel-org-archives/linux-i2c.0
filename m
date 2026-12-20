Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727387;
	b=v4z8HmiM0kloUfcF81lrNfhgYfoxL1HsqyPhEt+kp42Er3h1kOVGlBY9Uvp5mtsU1//+
	 rxeyJoh0gK83nkY5lwRw3vu79nhWyt4+O+vzjbCJVu3cuqKawVaBKB9kNAvgVEgWA2VfR
	 InkFwfVzJGjxLNdd6hiAPEQuw93kFd0D2sRuld3Ny9L7AUC3TVKZlACJVGSvdN+SQ2zZi
	 zC4qhy+nvdh88wFmf/VqiBkGEfTz1LunLaaLlvceFgQ18w83SMcu8IRsndO7XZxvreRsk
	 ARzVhvnhjQ0+HPMCFtObqS1OTJuKE4m7FF+13WDAUbi6lGHZJP7FOURUZ9uHL8LQyGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a6hKRgarnJqSANGE9ZeZ9jzIKkUWiBLv/STB1eRbL98=;
	b=W2KuMvua4+pOWYNRjoso8hAOHzFh2P5OEMAaHGfwvoifD9TbzsIIzxj6L0+ik8/52pgx
	 5F5Z+llFijHvRpXxDOUgoslYHoRxm0/CUcAVTGxRDak/CuSDJcEbrvBb0zyfZMhXasCH1
	 dD4w1KojroDYGtVl7GJ2dSZ6GPhplWymmCKP6TYgpx1fPA1+bIzxbc/5dCJRliGH+tE1r
	 Zu/hiGipMnHeVedoLr85JiawykWOC5zkPo9UhXdewIcYkK6SN4sivUf1XnK0e04iXpcz2
	 5GbonmaMie6Tj3SalzHVzTsp8i/dh+l91+S7rTSnSILowDrWFh2Iyc6pOkiCk5TxASw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Z/BaYWIt";
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8052D606A33F
	for <linux-i2c@vger.kernel.org>; Sun, 20 Dec 2026 00:43:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8052D606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z/BaYWIt
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce3ea79807fso2521240a12.2
        for <linux-i2c@vger.kernel.org>; Sat, 19 Dec 2026 16:43:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797727386; x=1798332186; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a6hKRgarnJqSANGE9ZeZ9jzIKkUWiBLv/STB1eRbL98=;
        b=Z/BaYWItF5R1O+qFgAdYJwXKGmfECW9UP1cq27Qpx0ZOMGLzftjkuOmFY2eRBGGvfv
         3g5Luq7o5aQ9HTNvJ6k66NMJ80/PL+vPiwce4XaOmBrxwNJq9gZKJa09DZVCk/xFtgxD
         TJvHvKuq8eI6p8YhLwC2xxJ4oUrkfP7Pw7R6kVwKz0Fq91JuUX1uq8edJPBcbQ2Rynew
         2WALs6PGgwCqkZBB7oGj54po0mAt1/lHd1/7MYx2MyIvcii1PanaUPu6xcnMKxlvAM2Y
         gML44P30WnudUQ6C7II7pi9etvd4hLbmP0lc1DSdbIIMBS4nn581RvHkdcVDSbMTu/DN
         ZhPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797727386; x=1798332186;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a6hKRgarnJqSANGE9ZeZ9jzIKkUWiBLv/STB1eRbL98=;
        b=zzKGpOnFIb7cHkvW5s6k8vYSGG9lFg+OQIOYDONz9L0Nm4+S1BOm7qa/obbG+/6xvV
         hXFAxN2c0tHqLG/cCAzoybuBn4yERbfWnWOkOG78Bcjl20x1RxOdRET1jtuZUOPw1Q+X
         BzQegXduzc7mteReP9UG+0bHAnARUfiR3sNy8Hx/rmXc4uFekSb99y3vi9e5xLWBqUNT
         nwG3cqaQaHwDzSFTU4k0/RR1R3VBgZAiRe99A3jFQOVXbYQxOUXYaIfqNV18s/VFEMmb
         4INUMUXw26vOTLn2/zqmhiykJ8eJRu3GL5hlKSrfaHib78ZRoC7F3Fss9QuuTXSZl/BY
         GuFw==
X-Forwarded-Encrypted: i=1; AL+hErGpn6RpemhfVyH0+ShcDS7fMvACeSUhQqJXk7KBh4CUz11lFPHNPUFJgX2Qs2l3+W+ktiTNp0DPTo8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHezs2DXBtwDKxg/EuWLnG/0svibPKJvMJ8nOwvsz9E1Aa+5aNA
	3fg8pAGfC9aj58zODYUB0WHWFxOgi5kPNjXQa8TnXO1MzvcQ+f3yCX8J
X-Gm-Gg: AZFdTZdqSS3wP72txSJW70HyVv6919VVfSdo/jxn4WtJOxSzkSzBswnJUxUqEvcvNai
	gkd0XmVjodWmWJtB8uPjymaqQYf3dHbEZMxOOUmzx8wRHQfXpv7PTksf6PYfI8oUlenlc0+x/k4
	IRK4lZyrlgHV7vFaRUXUMrMkrTFdiTz9qps0bFPZsL2wmFJ/nuEHn/A4x3vTxZYZaZCOgcAGmu5
	jkTWCox3V2QzfU1WzN4Tf/IhlHZl/lwSraaUqyotrdSrJVUHPHvHCi4Rjw2D9GMphBYUSDS29Xa
	yDa4k119GARuPCq2ZnTszuKR8go+3snQllrfmp7erpGBh+txbHhSFtig2R2j9AwvHmRWrvk4Osp
	kVC23eadeQTXXzAvNGv16Mig1t/K6taRRjpGt4Xcw8TUCB3O03jFQXxxbyr03AGA9cw3tjOHj+u
	+NPhMhVYjxb4ckGv9NItNTcWvt9F2TTw8Qqt5Acpg/v2N2RgQSRHnv9uoBZAUClN6oh3Q7dWCkP
	ooxX/6Trtgcry3J3Mbwy9kBU9vv4f5ukiUjbwauJHxywtH2US5raAa9YOyvwhNyNdY54VUOVsFH
	M6Dj7lSHuy3xFD9dhqJcY1mXC466OLCNm1ph8QilRM8usQOIius/iVxud+qdeRHr0X3VZDUUpE4
	to0QDNo/BhTK9HRUkT2/rrrldEKgtcPqPqvwnuegnn76UlDM5kK7FPXWdzaPk0gPSR3QyGrH6bU
	DkyZpihyUEU6MfDpD+02tWLkDoXiQ9EzANavVFifFxASoJ92rWE2jKRyzQGJeqlKvJtmwxfaoy7
	SOp1JQk9Cs=
X-Received: by 2002:a05:6372:45b3:b0:3de:8ee8:8323 with SMTP id adf61e73a8af0-42cb679ab5amr2889888637.29.1797727385820;
        Sat, 19 Dec 2026 16:43:05 -0800 (PST)
Received: from localhost (c-76-105-152-216.hsd1.or.comcast.net. [76.105.152.216])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4264993fcsm529386a12.28.2026.12.19.16.43.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 16:43:05 -0800 (PST)
From: Bruce Robertson <brucer42@gmail.com>
To: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Igor Korotin <igor.korotin@linux.dev>,
	Danilo Krummrich <dakr@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andi Shyti <andi.shyti@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Mark Brown <broonie@kernel.org>,
	Joshua Crofts <crofts@kernel.org>,
	Markus Probst <markus.probst@posteo.de>,
	Shuai Liu <847807867@qq.com>,
	linux-iio@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Bruce Robertson <brucer42@gmail.com>
Subject: Re: [RFC PATCH v8 2/4] i2c: rust: implement SMBus access via IoBackend
Date: Sat, 19 Dec 2026 16:43:01 -0800
Message-ID: <20261220004301.57285-1-brucer42@gmail.com>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20261201165508.39336-3-muchamadcoirulanwar@gmail.com>
References: <20261201165508.39336-3-muchamadcoirulanwar@gmail.com>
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

On Tue, Dec 01, 2026 at 23:55:06 +0700, Muchamad Coirul Anwar wrote:
> Implement fallible SMBus byte and word access for bound I2C clients
> using the generic I/O backend infrastructure.

Back in July I offered to rebase my SMB347 charger port [1] onto this
series and report back, since unlike the AS5600 it writes. Sorry for
the delay; here is the report.

I applied patches 1/4 and 2/4 of v8 on their base (v7.4-rc4,
b6a9fa34ce41) and moved the SMB347 driver from my own SMBus helpers
to smbus_io(). Built for x86_64 with gcc, then bound against i2c-stub
in a virtme-ng guest:

 - try_read8(): the three power-supply properties (status, online,
   charge type) read back the values seeded into the stub.

 - try_update(): the config-unlock path does a read-modify-write of
   command register A. With the register seeded to 0x02, it reads
   0x82 after probe: the allow-write bit is set and the neighbouring
   bit is preserved.

So the write side works for a second driver.

The driver also needs the new Sync impl for I2cClient<Bound>: it
keeps a &I2cClient<Bound> in its driver data for the property
callbacks, and with that impl removed the build fails with E0277,
since Data must be Send.

Not covered: word access, a real adapter, and error paths (i2c-stub
does not NACK).

For patches 1/4 and 2/4:

Tested-by: Bruce Robertson <brucer42@gmail.com>

Bruce

[1] https://lore.kernel.org/all/20260708214738.25008-1-brucer42@gmail.com/
