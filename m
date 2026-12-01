Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796122015;
	b=wBTHt/Mj/7PGpmk4oM9wS+oQc+CfwI/8k+RMlGH/ESi95XM3pB6fO8RJM83zbAPZ4xgQ
	 sCAerKUcfPSAc06dqTsuYZu/DODHVFW9bJWjDvuhcIQhLDwhDvncC9m52SoJaImoMQTLd
	 VDjUcUMeFUByMrLgXoAoe5Fg6REoK7S9uCWhb+t05D0wqFpDgy4dg15crjlJmeTA4LGot
	 HSUHdhkYUOXKgjeAl3wR6XZuwBpzCMShHRy8DC2QcO0lDKEhowu2E9HZR83b/cMCRCGfa
	 z7mMffwl3vrSGthbj1QT9GbeBhNzSFrZvdtxEcoCFMINX7wihJ5iQB/GUUFnK9/9RPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122015;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=h4XA391/L5Xyk9+SxTWIdbmGbnoXotNNaZx9d3Gc11o=;
	b=dXBxQjSZVU+U6EXx0zpm8QgL0AlIlfWwrpIOQS0qAU5JsrrTsLx3PByw6cvsm/0u6Mz+
	 +V6Fy4dFCPow+kvgscKqAyxW/ZgIZHh98/LAw1wKLGrs0tFUbUp/KhfoefzOYdMDIs7bA
	 bqRjMhbVFMMyFNnhLyxveMds/Y1YvnL76Js2vcRyIYTj5Nsw7i9HkyHlfkSG6OEDK9tUk
	 eW0k6sDtzj7n1IPqZtpPqyqoF+g/Hi3XNCchv1QcYBiQC3HnkP15+BykJbq2vwUj+aqzM
	 yea2YTsanvBd4IohlwqcG8B7bhn37vzYEwKIqSYOw9WIO2nTCmUlggIfisVQdUehL3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZJTo/hQm";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F7EE606A31A;
	Tue,  1 Dec 2026 10:46:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZJTo/hQm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796122015;
	b=3AST4QlEbmJErWiGRRP/JNgz9TYVu3HrKvW+/Rgev5K+Y34ReMzhHK7NgfifPXDmCl3Z
	 nulfflbCXR2fT7tcccQEASKESk76J7bIXOo5yE6VAYXKIcknIZJk4h1Nom2G3xDL/HwyQ
	 LynziRL/ScnPpW+cnTRcbIWT6LZ2YVW4dKzP4PAVjBu4VQn74R6nTOGMdIsJf/ic7P3L7
	 hBNwKuIXnSLmZO+czDAR/KMUxURlAjnseTGxMxWm2rbXlBnw6We+LPCHsvtgvVxSvHq0b
	 fPbCCBP3I/5O907U9E6UW/WEpTPHskUwXUh4Ne1HVKWhAfxVioN6qKI/2MLgviZ8I0g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796122015;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=h4XA391/L5Xyk9+SxTWIdbmGbnoXotNNaZx9d3Gc11o=;
	b=SZxPkF4y7wBCwDKqVF525X37oECZdsIlKdoyqatStRg7zZ4KYATjyqGIVWcrsUSQOCXG
	 cjYturWGBKB1Ned7OQotywZc6htkOHho766JF7jYqCXTXpvK5jnw2R5GM0/4UuChMp6JC
	 TUeepMS3/fzOHzVqi70lU/LPHt+5SyhQck7tK1Dt95pa5FcBrHYEgbe6r/L8zNZ//8n9O
	 v37PgYzQQCWWJAIXh3c0/SKyR0+nSKJihDTnOB9hpq6OC+taW4PzoBpgehjReUWOERUbT
	 fZep52porayQIqOTrmvJGtxdmW2oOuGlTTLJIqvSR17DPm5LIewqk0Lt+Vg5bZ6aqbQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A41501F000C1;
	Tue,  1 Dec 2026 10:46:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796122015;
	bh=h4XA391/L5Xyk9+SxTWIdbmGbnoXotNNaZx9d3Gc11o=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=ZJTo/hQmjiasY3BHev77FQs0GcZA2EizEO9wIt1zQfTfv0kqdHWAyKYl69O1cAtv+
	 AnEwmOer0HKgoOmxLMTcrhId6f8TWq1zn8WYCxWdU6i5Z2QwxFb5yf2AAMDcAgLqMb
	 VF2qc0sWIQ8PVzFGX28jUSCA6uq5Q603Bu60nOrKkiMhTE2doa3K1KU62FXHhmmYHA
	 IzGjFjHsfqOujSVWXGGGeyj7xkGHwGizV15YjsF9H/XUr8g/C7/Hx7kaaHc5tuLA/+
	 LzCUbjFNTZYdJ4QIu4NJtLWGRu5ZXRUQ67OS42YvIxHNBbdMWl4eaU98QMsX6g27AY
	 sQxFcBqB2uAfQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 035E44ED2B;
	Tue,  1 Dec 2026 10:46:54 +0000 (UTC)
From: Long Zhao via B4 Relay <devnull+longzhao.ambarella.com@kernel.org>
Subject: [PATCH 0/3] i2c: add Ambarella IDC master for CV75
Date: Tue, 01 Dec 2026 18:46:37 +0800
Message-Id: <20261201-cv75-i2c-v1-0-729176f61836@ambarella.com>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAI2lDmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDQyMT3eQyc1PdTKNk3UTDJKNk4xSTVNM0MyWg8oKi1LTMCrBR0bG1tQD
 W+b/+WgAAAA==
X-Change-ID: 20261124-cv75-i2c-a1b2c3d4e5f6
To: Andi Shyti <andi.shyti@kernel.org>, linux-i2c@vger.kernel.org
Cc: Long Zhao <zl020895@163.com>, linux-kernel@vger.kernel.org, 
 Long Zhao <longzhao@ambarella.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796122012; l=1579;
 i=longzhao@ambarella.com; s=20260730; h=from:subject:message-id;
 bh=sjkc4BEIIpL0AWZ9Lr6A6XnEzRqNV5V1Aj8r41Njoa4=;
 b=/mg8+FgDBf/KsMYX5jcP9oxvEG1Cvw+xdVFjnXEBVZNk73HReBmUkpsepQfCi7UhH47ELdsnz
 cforfSfw/PFADl7cCf1afPo+Xl2AMSmu34BzgKsFxXbz1AMaj6NFCRJ
X-Developer-Key: i=longzhao@ambarella.com; a=ed25519;
 pk=/xGhPTOX0/eYsyTWzyjjgAIW1Z/YD+IlnOnvcdRozow=
X-Endpoint-Received: by B4 Relay for longzhao@ambarella.com/20260730 with
 auth_id=903
X-Original-From: Long Zhao <longzhao@ambarella.com>
Reply-To: longzhao@ambarella.com

Add the Ambarella I2C master binding and driver used on the CV75.
The driver supports standard, fast and fast-plus modes, 7-bit and
10-bit addressing, and repeated start.

Please take this series through the I2C tree. The CV75 SoC and DT
are already in linux-next; this series is the I2C binding and
driver only.

The SoC support, including ARCH_AMBARELLA and the RCT clock ID
header used by the binding example, is in the arm-soc immutable
branch:

https://git.kernel.org/pub/scm/linux/kernel/git/soc/soc.git/log/?h=ambarella/common

Tested on the CV75 EVK via the local cv75-mix branch: the board
boots with CONFIG_I2C_AMBARELLA=y and the four I2C controllers
probe.

To: Andi Shyti <andi.shyti@kernel.org>
To: linux-i2c@vger.kernel.org
Cc: Long Zhao <zl020895@163.com>
Cc: linux-kernel@vger.kernel.org

Signed-off-by: Long Zhao <longzhao@ambarella.com>
---
Long Zhao (3):
      dt-bindings: i2c: add Ambarella IDC controller
      i2c: ambarella: add IDC master for CV75
      MAINTAINERS: add Ambarella I2C controller

 .../bindings/i2c/ambarella,cv75-i2c.yaml           |  63 +++
 MAINTAINERS                                        |   7 +
 drivers/i2c/busses/Kconfig                         |  11 +
 drivers/i2c/busses/Makefile                        |   1 +
 drivers/i2c/busses/i2c-ambarella.c                 | 469 +++++++++++++++++++++
 5 files changed, 551 insertions(+)
---
base-commit: 34cf6dafc47441dfb6b356a095b89c3585a93714
change-id: 20261124-cv75-i2c-a1b2c3d4e5f6

Best regards,
--  
Long Zhao <longzhao@ambarella.com>


