Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366069;
	b=I0DLG+vo8JUMU8tJZafnE4oio2v/MaUBhkD99EiTaJSc6IZHmJQYwTU3gVN+Uxz0aalp
	 mzRtZjRWYDv2RmJWYvLDRI+gzKWLatkH2D8XmaX44PTvD6dFgNJOVBq9Ia/tvUNVAC2Zx
	 pr+n7T/Ia1tP/haSH2eAdMxdKl3AG9YfIFC3iXREA/HQbe1v112LMPPJ7KDCGfpE43Rqv
	 0fleLe45g4zZUxK1nNMRc6WSN218TVYztRuOkg0UilDpe+yhGkJyHcg+tKQKHO/XNfMKh
	 TJ0EIhN+OSzZcrRNk9u/7V71UOV7d/BL2sBjSFF8CgFDOQVXnny8GccnjdqiGHWgp7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366069;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=zoynkAemJXmXw1Fh4zYuidiF+x9o2deDI+/Wi22B9nE=;
	b=yHRniNcgdjUYGdkIZKfg4XIVfdPv/kcZdvoJzA0kk8SzVECpSqQdanDBRORxq70ymcdk
	 Ss2Cw2S+IW2H6MUi/axgortOwoNcliXicA0xJoXjsFnALGAfRs5cSG0WDec2bmhV7kv/E
	 muWNqFURu3F1vg5TBhLBwW2jYXdurZg46hvgwJNAyBwiiMnmMY01qZsQI6OYvJdVvp0vp
	 BW5NOiYLRXTsZvGWaavSykoigHCFZ1z2SnfwwmfyNuRM2VLHkkmLRqlU19TRwAwTIHVc1
	 cwvSFcYIofoRNmMbHuCdD70I7KKJIW828NTrd5OD7KrnFbB8ATwKktdwqnLl+NYgvqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PjlEKoKR;
	arc=none smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85B92606A334
	for <linux-i2c@vger.kernel.org>; Fri,  4 Dec 2026 06:34:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85B92606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PjlEKoKR
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c365b3a5f2so309443e87.0
        for <linux-i2c@vger.kernel.org>; Thu, 03 Dec 2026 22:34:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796366068; x=1796970868; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zoynkAemJXmXw1Fh4zYuidiF+x9o2deDI+/Wi22B9nE=;
        b=PjlEKoKRj26KIvnnbc/z8tvUHSs50z9wkqIm8b2qvmOLPsyJaDcwne6n4zjnGNacCO
         DT7lVumS/T7L3y+b2irXmOWhh63UCAIxkw/ofzZaYbnV2iM0fUPPgW2H3PUUmI8Wzuux
         t+MiJsXndeinhEuF1Y96CL5HcOBcVyNj32Njb+gvpsExMvXYpXEzGW2eodXN86quqi/Q
         iWROOYMkK5bVlwTU/AruzsIumIpB/XRbKhNcUoxEWkx4nSO6IT0DrguIqM1ojakVmrpG
         wdQm9aWccnE+OAaBwvSsfhB1qFkjs7Iphzet7bRS7sFzeRcyLYYHUskFMh0grrErYHsp
         vsrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796366068; x=1796970868;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zoynkAemJXmXw1Fh4zYuidiF+x9o2deDI+/Wi22B9nE=;
        b=YFGDXgBJRVdVataOoz+KULIUqTmM9P2XF1pW1rcvUkpBqOEst1J6S/MxZyNcfyaKCH
         pbhpjrnXsCTRkw4e1Qo4HY4k0GFTEFVbFtqsUlwIrP+xb0j4JymOBsCPKw6ub9oTlbmn
         CUyeKWVqGjOi3LbURz6TLS5AUV11PPJxUQkEoPVaLZnzKOG0f/w2JzHgpTj5Gz5Wfm34
         l3dgQWmBQ5kzGbLNYuI7gupEiWQRqfu8nTx07Oj4SU+0f/hzX0rz6+FoUOp2TU2WdtAG
         R0cZuKFwX8KfhPNNyZQbGt/JW/UNlkauZTokcZXI+FWaB8XczzfBMVcA/LlGyjulC4py
         yjBQ==
X-Gm-Message-State: APuU4Z9/TAbvmi3p1MrhfHGGkV0PppnJb31WcKwjHKJxjBYED20nFQad
	bLygDUugwTMv1DDdR/FKf6rrS8MT/9sjUgo5KNz4WTvJj3uAjX4HAfo8
X-Gm-Gg: AZFdTZdgpTkVkHJqKTbhfHuqTznjP94LXTKZ51XMEDfRFwhQKsRzbKV9swxhCLAmC5t
	15d1gcH8nS/DBpnI+L2bh9Gt9X3tcUwOvRnNbRf1MJgblmgOeqjCQYqwoJ3DBWhijZrrfW1D5k4
	SBBXmFjnBfKFQ4tPMA5ysLmzt9VVY6ypU96saPC2teIGMB6WUiKor8zfLNXLs0oXTti4fh3YfMU
	nKgGwVC+g8NWHsNVbdPX/s8F8yA9gei5R7+7yg2xSfwLArfMGoVzUAMPXEynZlt+suWodVUh/1e
	J4Ygu624kZFnWcLECasWRN0S+4CVugYOI4imA/DKuNeuoNq61SH841HQPbIwnyCdGyFWBRynu13
	yN5624fZd8V9MNozvlP1rXYNN7qZYLnaNvjnBjGTLakJ9O9ZvjzEXtBfoc+qzqKYmhF2JYV3TBz
	0N25LVHTAjqw4Fjh6bZ+RJN3GchP3c/xzR2aAAzOMqqwanICpVt+M/TgAaueO5XgsRETNVuFqyj
	n0b7gplgiEl86JMWxFsFl4DCbDXkC4FBr18ESxTPblmOT2lNCfUQW2eqk8G5hxVV96dQ3M+coNr
	FbU+4rYdvwv6W7rezO3u2fJnTwRY9WLV3pmK9wY73hzdixpmPidQP/jThogj6R863yojsHqveu8
	RTxQUwGrFQQ==
X-Received: by 2002:a05:6512:108d:b0:5c1:597d:aa93 with SMTP id 2adb3069b0e04-5c386170899mr221866e87.24.1796366067554;
        Thu, 03 Dec 2026 22:34:27 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0037ad2adsm4446611fa.26.2026.12.03.22.34.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:34:25 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	Andi Shyti <andi.shyti@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	=?UTF-8?q?Micha=C5=82=20Miros=C5=82aw?= <mirq-linux@rere.qmqm.pl>
Cc: linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] platform/asus: Add driver for ASUS Transformer's Dock
Date: Fri,  4 Dec 2026 08:34:12 +0200
Message-ID: <20261204063414.63617-1-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ASUS Transformer dock used by Tegra-based devices has an extended I2C
bus where certain devices are hot-pluggable and their presence
is indicated by a GPIO line. The set of hot-pluggable devices must be
predetermined and static.

Tegra20 and Tegra30 Transformers have EC and dockram clients on this line,
while TF600T and Tegra114 Transformers have hid-over-i2c keyboard,
touchpad and EC here.

I have tried to submit this patch in more generic way, but I was rejected.
More details: https://lore.kernel.org/lkml/20251013060018.43851-1-clamor95@gmail.com/

---
Changes in v2:
- schema moved to connector
- added i2c child node into schema to describe i2c-controller part
- added port node to link to tegra USB controller
- added usb node to describe usb-controller part (hub, card-reader)
- added connector nodes
- added I2C and ARCH_TEGRA depencency in Kconfig
- switched parent->algo->* with __i2c_transfer() and __i2c_smbus_xfer()
- added gpiod_get_value_cansleep() check in interrupt handler
- fixed parent_np and parent checks in the probe
- switched of_find_i2c_adapter_by_node() > of_get_i2c_adapter_by_node()
- added gpiod_to_irq() chech in the probe
- added i2c-device parsing from dedicated i2c node
---

Michał Mirosław (1):
  platform/asus: Add driver for ASUS Transformer's Dock of Tegra based
    devices

Svyatoslav Ryhel (1):
  dt-bindings: connector: Document ASUS Transformer's Dock

 .../connector/asus,transformer-dock.yaml      | 171 +++++++++++
 drivers/platform/asus/Kconfig                 |  12 +
 drivers/platform/asus/Makefile                |   1 +
 drivers/platform/asus/asus-transformer-dock.c | 282 ++++++++++++++++++
 4 files changed, 466 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/connector/asus,transformer-dock.yaml
 create mode 100644 drivers/platform/asus/asus-transformer-dock.c

-- 
2.53.0

