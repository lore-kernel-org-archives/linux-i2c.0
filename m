Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798112346;
	b=1MFlhjNmzEOSNsBo5V27lNIKMz8xeAB8evNsAcnB2PbNBBjXxHoKfUXLm5OaTAWUQDYv
	 Cm2Vv74EjlgwU4XHec7mTE+jHGZ3/HTwEYUpuPhrqPmUjoouo8BoXCf7p5klbWAC6UASQ
	 he9BPHxNJmfGj8L6f9LtL1dpDCZZOLgom4ls7TZQrj7mjOciAZIIdjSffSAsrIfGaATwW
	 2WH7TctSJQWIe4YGdnAcwL0tKYsC4Fd1xQwfc5SYlhEDKAhFohym1QCTLhy4bY9u1/a3C
	 3+DQYtaXysDR/Avw3vbdohOUG1V401gfbUY9miTzrJQ1OIY25GYsWTK/aPX+LkRnWgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112346;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID;
	bh=MFtve3th1bLdMzWhMualJPSTAJatOMlkGFx34iEDwOc=;
	b=CA2qO62Y40/qqwB69XiaYoljgkVfhn8p/uGUKaMsWLpDyWHLtcYskQi0ZWISVdly3/mu
	 ae5i4zBolzGpiYyIDPEzb5igvZwi9EEbGWHC/3bqMLm1iHqP8TDR0GP3EwD4jwUzcrhks
	 ozQlSHXswN5J9mS72aTjt6VF0WbPkeNuRPrAPnEdeomPIKKATLS7cqsBqlV64qXbYkzPO
	 6B25kXil7+0bJfdJK+65r/PjgQnnMiNpb+y5BTbzjgHgFCl417CIueY4cf6cNktd0eMFy
	 NWxfWrusVqrBmTfcowptpe5T+/FboiN95MZ+tEfbusjKzFfhUrdTpF8V2GnjWjQCl9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A3cF1xCX;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3AAE606A31A
	for <linux-i2c@vger.kernel.org>; Thu, 24 Dec 2026 11:39:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3AAE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A3cF1xCX
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8b2382bf051so1512816b3a.3
        for <linux-i2c@vger.kernel.org>; Thu, 24 Dec 2026 03:39:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798112345; x=1798717145; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MFtve3th1bLdMzWhMualJPSTAJatOMlkGFx34iEDwOc=;
        b=A3cF1xCXVVuFDPMzrMJrY8VNAbK7dZZ5N3wXTq5VRsgn1f/eDDpkBlbi8gNweyKe6u
         zL3T3/9os9GHggMSwbyLIs812uzVSYP/pN3efWqveMn9vdOvhJu+KTYt2UVsKsiSQmqq
         M8SibM8sfwBrPqGXdlpAVihxovd57015bACYtW6PUXvCogl2kqn2C+Hh+UB07xH9AMkZ
         M4PCHCG6i9GaxtdVM+1IdCABEF9heWUBxcLXbXEo7h82r9/oysWzuxdmCR1HeYGKhFkD
         PLkRjPYOCuzhVk9TMG/UJWn3R7a7Y34MMIgKf+1Bt30HiFG9t0BYa4ieaCKjEkrwE/Ri
         WEjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798112345; x=1798717145;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MFtve3th1bLdMzWhMualJPSTAJatOMlkGFx34iEDwOc=;
        b=tXZofM3qez25YzUbln/0wECn8/6Xc4+hDzKxFWRxAqpNTL4u3JrtlyBkit9dhU3ZOm
         23AZwAsu3cTPgde9GohZpn7dDBxyXV81eU5oZO7ffBDo8DPdE0p4AKG+WHYz8XnpcLi0
         hFF9WNZAdQVAIi0CsV6eZ/jE39papobZnKqZWMVX0DkBJTF93Hxa8816tD3N3SeEY5fO
         8Id6jWSp1Oo7WYIJ6mxoZAwWmzlMzENWqGTAj8+EAUirckg/avHe4o6yVbU22343JrmC
         Ttqx72E0QOsV/uCgFOu+8bHCGIVEvjOU1KpAeGiAonaq4P8rvfW9sdvRXzizzo0DXVKk
         eBXg==
X-Gm-Message-State: AB4q+uFdbnX+IcVY4cTct/osovkRPGIDp6/OOOrxno8DuPV2QSuMR1gE
	RMCwAfCb8TRYMHNiJwxgxRTY6pBgY8LkZCQNiY/JedhPDewk2/MwLJnd
X-Gm-Gg: AZFdTZe/FVjxgFl2bFS2I2KzpCyUbkJOyFvdYX65g2F4pKPf2NB8Bf8L3CFOPrXTyOh
	qKnPMtkvkUsU/vN8hbUVAJIsfedK49TuNdAQysyF2AWuR7wON2SgE+dZzzMtECwaBfLvpjndXJI
	TX/YDZJ8UGP9JFhjYlLAbQ3hBz3LB5Gc0XTsQSFTgMXNt1XFwQwDG2o6XuezAKhxxOorwMNP05o
	w+1nQTqDIY8R+w0qpQfRdGzFTapoJ9kVgu0PX3QWG3l4GKMcPPqVMNdT1juj/02aJ6uDXqekppX
	NVcaW4xIJ8H6nILuLhmqJ9LMDLk3X6hKKlkY+KW7XvgtdRRas3HopS6RH7Izcd6Pjgnzl6bbZFC
	ftzR7UZJwkbdgwltHdAgKdaKSGg63YrHhcYxif3FJUfYVR1rk/ARJFfbwqL+huj4V9CAwtPNeOm
	0p3E+jEUrOOzU/W+Hv7FsFHKsiyiR8NqDoIWHggiM4LL56TxJfBXuhMciJEAmvmm2mGdamjd4eP
	NB3c0vtIO8iywASn0CxX8kUa54y00OVlxxt1VOspeD1Nc8qrUXVSGa6Ty4i5iBzw10l+CAioBsW
	bX7R+fxOh3orZXHWKp/dJI2Vs7lBKdDMjekOvtp1X0q3402vdde+cdM1nGvJ6Q==
X-Received: by 2002:a05:6a00:4396:b0:8e0:3da7:811c with SMTP id d2e1a72fcca58-8f274c64e8fmr7366444b3a.11.1798112345127;
        Thu, 24 Dec 2026 03:39:05 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246264551sm13015994b3a.30.2026.12.24.03.39.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:39:04 -0800 (PST)
Subject: [PATCH] i2c: stm32f4: stop the transfer on timeout
From: Alex Guo <alexguo1023@gmail.com>
To: Pierre-Yves MORDRET <pierre-yves.mordret@foss.st.com>,
 Alain Volmat <alain.volmat@foss.st.com>, Andi Shyti <andi.shyti@kernel.org>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: linux-i2c@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 11:39:00 +0000
Message-ID: <179811234022.3894394.12417291015487664109@gmail.com>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list

When wait_for_completion_timeout() in stm32f4_i2c_xfer_msg() expires,
the driver only returns -ETIMEDOUT. The event and error interrupts
enabled for the message stay enabled and no STOP condition is generated,
so the controller is left in the middle of the transfer.

This happens when a slave stretches SCL longer than the adapter timeout
or otherwise stops responding; the I2C v1 block has no hardware timeout
of its own. The next transfer then fails in stm32f4_i2c_wait_free_bus()
while the bus stays busy, and a late event interrupt can still act on
the message of the transfer that already returned, reading into or
writing from its buffer.

On timeout, disable the interrupts and request a STOP, as the interrupt
handler does when it terminates a transfer
(stm32f4_i2c_terminate_xfer()).

Fixes: 62817fc8d282 ("i2c: stm32f4: add driver")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---
    
    Similar fixes:
    - f8160d3b35fc i2c: ocores: generate stop condition after timeout in polling mode
      (timeout path returned without generating STOP)
    - rk3x driver, drivers/i2c/busses/i2c-rk3x.c:1109-1119: on timeout it
      clears the interrupt enable register and forces a STOP; same handling
      as this patch.
    
    Build: Compile-tested with x86_64 allmodconfig: drivers/i2c/busses/i2c-stm32f4.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/i2c/busses/i2c-stm32f4.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-stm32f4.c b/drivers/i2c/busses/i2c-stm32f4.c
index 48c95e09e86e..5a9bdecf97b9 100644
--- a/drivers/i2c/busses/i2c-stm32f4.c
+++ b/drivers/i2c/busses/i2c-stm32f4.c
@@ -706,8 +706,12 @@ static int stm32f4_i2c_xfer_msg(struct stm32f4_i2c_dev *i2c_dev,
 						i2c_dev->adap.timeout);
 	ret = f4_msg->result;
 
-	if (!time_left)
+	if (!time_left) {
+		/* Stop the interrupt-driven transfer and release the bus */
+		stm32f4_i2c_disable_irq(i2c_dev);
+		stm32f4_i2c_set_bits(reg, STM32F4_I2C_CR1_STOP);
 		ret = -ETIMEDOUT;
+	}
 
 	return ret;
 }
-- 
2.43.0

