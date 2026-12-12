Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112982;
	b=DsHF0t9ROWzFlaCTUvGJxPmimdx64WFF/Qu33/Oy9S86hI0NbhcWweuPnnfoln2StKRc
	 M5GCWr+FMXmt5jmfaPDiyrmnxchxx3JfoyMZIkku9Fzjsc2S+O3onxELw+Pt+PdfaO3RS
	 VAOzYNw34Qac9nrp+GPj9aEXkooLT+K90Z3VL1fCT8AmVLNyToT22dbFkqlIL2/mmj++v
	 4G6nMz0NnB3MJzcMeIEmOHMMebP3bCzvnO2y1DRT/cLwzxIEtvr5IN0cnHoNNhmlSKtCZ
	 yv7QMok8TMjcnCJqSRMw8jpi25o6FpHxJ2a2vp7b7XrE5Z4hx+IYgjvaOqb1CBC4PNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QPBKyc7DV1zZYEd7qSwd11jAlxQWaGFeHO68anUhyxg=;
	b=ffioWA9PGjvrTV1ZX2dJfPXU3/ib0KoL6Mp62WEJEQkKjLAM68qjUOfjm1tw2kVpJUCO
	 IyF1ugtmFx3/O1AZ/oxm61ccd33yX38UBzRBzJaur9YLq+vBPPprlK8fk2ZgOwir1Okc3
	 hyB4VX8HnWZykU9h6Vjx9i7z2/mjCont4v/p0x8b1iPdwrwYHlSRj6RnV9OtjAdft15pu
	 50UE10xKSYhrSuc8/WQgiLpPgdIKStF2aH2gbldIWzEq94/1VBShfBYMG7ox8WBjWZRMX
	 FTVPkTHzhr3e6z8EhYH68Q/LVvFXvmxkxCANPVYNuEQbGMAEnj3BnnAv+JhycO9tE/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wUu0rdM6;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1481960A2634
	for <linux-i2c@vger.kernel.org>; Sat, 12 Dec 2026 22:03:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1481960A2634
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wUu0rdM6
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so1320723f8f.0
        for <linux-i2c@vger.kernel.org>; Sat, 12 Dec 2026 14:03:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797112980; x=1797717780; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QPBKyc7DV1zZYEd7qSwd11jAlxQWaGFeHO68anUhyxg=;
        b=wUu0rdM6YHf5e5+kSn1TELuVyFyTPFQuVhqyTa0W8WzNG8DjB1ycdZUlxG6LtT7IKg
         MrUYJ/a8YftMr8vQsJ2mX2ERqaDAE50aNMcEKIYi9K9TGkOXfL7L24sacHvYmtGmeq1B
         VS0WOOpJ80J9uAMSZJ7tG4kcRsp0XlvtIw7KZtgp2EGkUPuZ2D0A4RgVR+Ha31QToVUb
         5l6Rr7JVu0k2pt0hS1ob6wE/Lz8FLUq4xdR7gTBpEzztPgS7ZJW97/XCxQ8xJQDzUNzh
         tniG7D06jXHd9HNLuxtgf7g+5/ptTH9neiB9UxOU9Dr/xZ6aaiC7Zk7z4rMieNTq3bYj
         Gz+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797112980; x=1797717780;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QPBKyc7DV1zZYEd7qSwd11jAlxQWaGFeHO68anUhyxg=;
        b=B5hBwvmauZWuVGrbbLsMU5ijUJwB45qbnDZ2frqWafMhUVXMb4dM2linkUdRKLY7Bh
         jxNdONX2qXaI7XAelweKorLe8yQpL0Aqad+gXfFqY5lu6SKoLXisXsLEIcRXnUUW3ADo
         chgAizlzWKcjMozAOx9ujFCrqByqv5uZhhBk1WCjQKtpf3a4UdoZOuh4m5NQiImw/QMe
         Ie7MPQUJ78+Nf+RGvVopMpHRGRQAMPPR0qmpwfDi4CwM000paZy4TgdYyje9bajwXUrF
         ZTqr2AVd4Qovl+Lps/n+hyrbk4tww2GumkwFPsl8lEwnjiR4v+DSgaDHaVkTtphNpVzj
         zsNg==
X-Forwarded-Encrypted: i=1; AL+hErEAU5pv+xKLzWXfuIOBKSZswvvsLEFIGVwSlPy8nXakqRP0H2zsNPquqgzY3YYgIQMW6npPIaCE7PI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOsMKKDrXCe650Yh2r8C1IrmLOnfNnaxUVCZk15l+UwYbJYy73
	1CpBopzzX0dPUPxXgcLF9+av+DFdEVngE0fhdrZsRjPUrh1jc+CtG5mw
X-Gm-Gg: AZFdTZchfs06V1q2KyQ2rUpIPgTDmfeInhj25azsiYRycgO3mPmkJEQa4cvd1kdCDbw
	hfehYyzORWJHiV6WBPIzL8G/QqYzu4f//PHlFnZqbksLOGAHL+WAYaUhK8Tn6jHxgnGZV2a1lrh
	ZAeRcBVcNqA4oaBppoi9fszV34wlCpge2zAiXgT90HJwn03P3/EP0jVlK/0oi7bijJNSb2UAkQA
	AdDjsaqO/QLRHB/gT34ciYlr1aDj6xi/07Ss38MOF3X2ALN68sqjO0BrrII7MSQUHz/y+vSkCku
	MeZ3K9plKu2x8Dk/XOoB5Ojc06RBiBkaUm60d5SwML90C3bT+cUDx2TGoyHyPQ7GF+sBO1pEub2
	iur/Zt6MOqP6eqs05I4SbJB6eBKlbo0gM+6i9V7O3aXDzOvVrNL1mNf86R3VrkKWxRrPSWQTt/f
	WF7ykSdmIkGNmpsIpuIp1QWqIXTw30Sd3+YAF6ApNdtWgxVVO6okPLPJE+KVBPelHCYpkTPzmdX
	wx5hGl7wh98/NoCM57fd0KRperycjXRfPx9nLRXyBNO9wh315uOGii/iuJcaIA4YtoGuXf2A/Ia
	COiNVoZLtloZ+VRydSDwRjFOxobb8WHao1l3FRIrkUsse6aLBQ==
X-Received: by 2002:a05:6000:2484:b0:4e2:b959:d45 with SMTP id ffacd0b85a97d-4e55823f46cmr3213959f8f.29.1797112980509;
        Sat, 12 Dec 2026 14:03:00 -0800 (PST)
Received: from m2.. ([37.142.157.219])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e64c6d92a3sm32466f8f.21.2026.12.12.14.02.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 14:03:00 -0800 (PST)
From: Michael Zaidman <michael.zaidman@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Raman Varabets <kernel-linux-20260610-80b7ab08@raman.v1.sg>,
	Germain Hebert <germain.hebert@ca.abb.com>,
	Christina Quast <contact@christina-quast.de>,
	Rio Liu <rio@r26.me>,
	Bruno Giacomazzi <brunoceg1@gmail.com>,
	linux-input@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Michael Zaidman <michael.zaidman@gmail.com>
Subject: [PATCH v5 14/16] HID: ft260: i2c: fix i2c_reset sysfs store return value
Date: Sun, 13 Dec 2026 00:02:20 +0200
Message-ID: <20261212220222.26874-15-michael.zaidman@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212220222.26874-1-michael.zaidman@gmail.com>
References: <20261212220222.26874-1-michael.zaidman@gmail.com>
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

A sysfs store must return the number of bytes it consumed. kernfs
hands that value straight to write(2). i2c_reset_store() returns
whatever ft260_i2c_reset() returns, which is the length of the
feature report it sent, 2, not 0. The "return count" below it never
runs, so every write to i2c_reset returns 2 whatever its size.

A write of two bytes is right by coincidence, because the report is
two bytes long. A caller that leaves out the newline, as C and Python
code usually does, writes one byte and gets 2 back, which is more
than it asked for:

  echo -n 1 > i2c_reset   1 byte, write() returns 2, bash ignores it
  printf 1  > i2c_reset   1 byte, dash reports an I/O error
  echo 1    > i2c_reset   2 bytes, correct by coincidence

Return 0 from ft260_i2c_reset() on success. The value is discarded by
its other callers, ft260_hid_output_report_check_status(),
ft260_i2c_probe() and ft260_i2c_abort(), whose own four callers
discard it as well.

Fixes: 6a82582d9fa4 ("HID: ft260: add usb hid to i2c host bridge driver")
Signed-off-by: Michael Zaidman <michael.zaidman@gmail.com>
---
 drivers/hid/hid-ft260.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/hid/hid-ft260.c b/drivers/hid/hid-ft260.c
index ab6cf2539ee5..67b56e7c1273 100644
--- a/drivers/hid/hid-ft260.c
+++ b/drivers/hid/hid-ft260.c
@@ -595,7 +595,7 @@ static int ft260_i2c_reset(struct hid_device *hdev)
 	}
 
 	ft260_dbg("done\n");
-	return ret;
+	return 0;
 }
 
 static int ft260_hid_output_report(struct hid_device *hdev, u8 *data,
-- 
2.43.0

