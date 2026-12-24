Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798112264;
	b=pI/v8G5qkU+CC7Yn/VkKJlYmrN5YDTLGi2sYuKKaJSdawt9kyrIhlvfAsSgE5Ba6iOtr
	 vpJquDUMCTjPNjP8RCfLhOnfDOCbYT/+2KBmiDxpqyLRLJVJuozUHvu7jRdjvoRu3j7Rl
	 f0ImH3uD+DgNw/UUKyR3fQ+RavScY27ZoStIifb3Ofl/XOC1eRcILVacsykSsS8TlldWG
	 +dw6S6gme1AR2Xbo0urfVkaOSWhoROec7udHYDk5MZ7k8ED6O/bbG+TROspGcGmjankGl
	 ljd/hZWoTiwXWf1ZNCcLlTKR8V3ohP4Qe6BvGMTPlj30NwQe6Vs26a6hHe64WNXzQyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID;
	bh=1Od94xy/I7LXj/OEFabehiEdXUxVfgrAQZeHdA0TN5Q=;
	b=ZXg8NvH2+8mTelytPJmK+l1w+Ftrp+H2/4DH6AlcIvSxBtfh1Ie3sHcCFjFw6I9wsjMU
	 TwFf+DLvJMzBXf/86f5coVlvfJ9UxPKIlDtvcyALZK3+wX0sy/vrS6rttGTVXGBrglW1d
	 xKMg7HrCs4g4O5UbPFhVMMdcVZhNX/xOJJcnH1liqPHFI1BPCN+V9vM/d0a4LoojgfDzI
	 buDWvvMoU4ZaYVUGYQ8RI90GkwceKo/HQPi1esDeuLjt0JSRYcgyObZNIgxtdt+Cz2ofS
	 o7i3fGrzqZPwjQMkvUU36221ZtwPyrDAu23T4++FG5w3T2LsjzBMEkT8eS6X3wyxJAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=viajhp3K;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A5C8606A31A
	for <linux-i2c@vger.kernel.org>; Thu, 24 Dec 2026 11:37:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A5C8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=viajhp3K
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b542b4d7bcso1337145a91.0
        for <linux-i2c@vger.kernel.org>; Thu, 24 Dec 2026 03:37:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798112263; x=1798717063; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1Od94xy/I7LXj/OEFabehiEdXUxVfgrAQZeHdA0TN5Q=;
        b=viajhp3KKI16wE+rCuEJ7u9AJGQg1TMkfdpUoXl0+dueZo4iXyFkSIm6QKDF/M9Bb4
         I6pdUp0hBTtb/hU5GrIExwvThxkbQxqEwwk5OQW+YkbrawrkauhmIaoG3+OXbjpqb452
         Vl3s/sXofLQskCltNYzFmSeo5UDBy3Ccg2x03XbeO9BIfl3Wgzte2F80slLKcJGl1a/7
         Wh5c4FTCwAoYpRTjQrmQO+uPppIycQv9a+A0z6TSEuImjAWj7707EncbZmezenh/+ML3
         +xCu4HtpjYo6EM+TQqPY1imfjn4XMdwJqzL9VZrZ9rg2hb3K47dCoJFRY7poH7OF9F3o
         P0xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798112263; x=1798717063;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1Od94xy/I7LXj/OEFabehiEdXUxVfgrAQZeHdA0TN5Q=;
        b=C+MLF6vWhdCYJ3Noh/leinBUSiHsRCS8izCrQbukQgTPhIZnnVIwFztde/EPqRAiHi
         QYHjJykgX1KgT4VIlm1HHLA4ggQy7hlQFHzXtz9ryoZNIaN7UdAYEyuSgYJO0S6MoOt/
         fVVibPaNCWnHHzIylmC5RsOBznEKVAKYH3cE4jQsAsJAH2t0cY2w+xMKUfog3Uemp9Ik
         Fhivel2rSX/HF7k9+dhairdm653n1+pLds5uv/cAksCeCPWA65u5I5S1lHQoyY1pXA8G
         C+oP6HlNooEFIe5NxMmsqj0hoZl8m7cgPd4n5uMjq8BVswVuGDVjcm5IbmO0QuldSzxB
         ypww==
X-Gm-Message-State: AB4q+uEtKgeQbD4Y0R8daU5HAWkcuE6X0hVxYn/rS7IMmiWmwPeerWic
	txNNQ6RaHN9kHWP+MR1y5zA9S7Iv17RZeJS/NysjlDVi+pqqPmhhSYGu
X-Gm-Gg: AZFdTZfLYALployLkCues0RbUVkIafvhOPkTgq5XEu0OAr40hb/ThC2cvgLxHmrr/Hr
	tW5cFEmIH301Bw1uwgxJPnGF/Woy9WJtLNYg+hO91ZdnsVcG9UHoj+U/qk+4ySq66ZGBpJGAqsu
	pM96z6KfoAI6se+6gA8fUfKYDihO8PiYIhCGotgRARUAMii6GXJ6F31R/a6/zLh3L4a1n9MKva5
	Fj9XESzavIxULEh24R9B4t6+LZDVMNqYyt7ikAV1VDxsZAsuUs5BA94IZU+LkYZLvleAx0Rlrjn
	p0avZsoPSoikgnpTo0cSw4Wt1HuMKgSlcdjzH+svSmArfJ0LNItW8wjE/s9lmh9a19Jue9FIluz
	svmrG9Py40eLvWRFuhgpBfvBOo/JM8CCbCxom76PPnFW+sv4A+fiElwVLMHnLc/E05SYwtEfmxo
	AbtWgnvpH3F7xqja2Hp17VU4jmGbtOcLV9vqoj837ZGnFieE9L+2sDRYA591L25umFW+1EMu5HZ
	0K71xvdCx1/i5PNq3K9O5dPl7JnWR8yLjt13St66c5d8s1zinLyjqpfl70ZgzpaqHhnO9S3wRDJ
	ELZbz7U0scOdap2REd9eL5pFFYM19zK6ruMjdeLfeGedC8qB+pKMwD1Nm0ZGlg==
X-Received: by 2002:a17:90b:4ecd:b0:3bb:a3ae:9d1f with SMTP id 98e67ed59e1d1-3bbbb451699mr7610868a91.12.1798112262879;
        Thu, 24 Dec 2026 03:37:42 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm23002919a91.1.2026.12.24.03.37.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:37:42 -0800 (PST)
Subject: [PATCH] i2c: pxa: recover the bus after a timeout in polling mode
From: Alex Guo <alexguo1023@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 11:37:38 +0000
Message-ID: <179811225892.3893601.9895985945747741274@gmail.com>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list

In interrupt mode, i2c_pxa_do_xfer() calls i2c_recover_bus() when the
bus does not become free before a transfer and when a transfer times
out with an active message. The polling-mode twin does neither:
i2c_pxa_pio_set_master() only gives up with I2C_RETRY when the bus
stays busy, and i2c_pxa_do_pio_xfer() only clears the ICR command bits
via i2c_pxa_stop_message() and returns I2C_RETRY after its 5 second
loop expires.

If a slave holds SDA or SCL low during a polled transfer (used with
"mrvl,i2c-polling" or platform use_pio), the bus therefore stays
stuck: every retry and every later transfer fails at the busy wait,
while the same condition in interrupt mode would be cleared by bus
recovery.

Call i2c_recover_bus() at the same two points as the interrupt path.
If no recovery information was set up, i2c_recover_bus() returns
-EBUSY and nothing changes.

Fixes: 7c9ec2c52518 ("i2c: pxa: implement generic i2c bus recovery")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---
    
    Similar fixes:
    - f8160d3b35fc i2c: ocores: generate stop condition after timeout in
      polling mode (polling path lacked the timeout cleanup the IRQ path
      had; same shape).
    
    Build: Compile-tested with x86_64 allmodconfig: drivers/i2c/busses/i2c-pxa.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/i2c/busses/i2c-pxa.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/i2c/busses/i2c-pxa.c b/drivers/i2c/busses/i2c-pxa.c
index bbc5a6141b0b..58a2ff372789 100644
--- a/drivers/i2c/busses/i2c-pxa.c
+++ b/drivers/i2c/busses/i2c-pxa.c
@@ -1186,6 +1186,7 @@ static int i2c_pxa_pio_set_master(struct pxa_i2c *i2c)
 		show_state(i2c);
 		dev_err(&i2c->adap.dev,
 			"i2c_pxa: timeout waiting for bus free (set_master)\n");
+		i2c_recover_bus(&i2c->adap);
 		return I2C_RETRY;
 	}
 
@@ -1230,6 +1231,7 @@ static int i2c_pxa_do_pio_xfer(struct pxa_i2c *i2c,
 out:
 	if (timeout == 0) {
 		i2c_pxa_scream_blue_murder(i2c, "timeout (do_pio_xfer)");
+		i2c_recover_bus(&i2c->adap);
 		ret = I2C_RETRY;
 	}
 
-- 
2.43.0

