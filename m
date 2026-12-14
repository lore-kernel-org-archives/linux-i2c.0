Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797226898;
	b=HJ1egVMbzyNIkkzdAQd5dncMVKYc5YQ1/m2Qw6BuL1woQhJjyKzOO3twmeXteR6RA5r+
	 AErasu0iMaWXOKDUUX5KM0ipQeaBUcyL333LY1wqRYAFqPyJfmaRzb/mxGMFWPTf5q8WK
	 AvdVUrTW76vYQfmWiAqmx7RLxEVZFexDcWaCWrojYA0ZUB10sUuNF9Bvty556wggj0kZm
	 BdRGJSiSCtb0IM67U48P4ybFzHIZ+wGGLj7VeVMqn5c8MwuKfv1RbNm8xCnGpUqCzhAtZ
	 kRE2cNAqlV+R6ScS/vdZN+dFaA3P53aRGc6Z+O/ByIVaspp4h6d44dbDz/f4KKBNaUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797226898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=geQ/wm7oNcjQKwkRSVSxZLjabuOV4Lw0DvobrFIOfwY=;
	b=xuD+3PzwKExpA9n+T6FA8dqT7x5MirY88ofsNhj4KSwo8Kl3XZ07oJEZe+QidEgPRMlA
	 4chio8098IKxPjlsufex2BK1AYUAmSK1FeScJpd/4mOtxVuoo4uoTYVQ+hQ5Ou9Qr4pk/
	 yqT+UM/gUz5NY0SbR7I31pdyGxMHHPVHPNeLu0D2LTZM2uNR1Qgc+Qs0PpMyF58YPYc8i
	 OEdVpYzjbaAdoT/7eTjN7sVH3mL/6erASDPAjEy/gEBeP2KVytuvUew9+JQpmIxS8wX0V
	 6jdDqVr/LyILMkWhTl9rhOfazY/FL2YY/hfbnEedHg2uECqMv6aeVcGVQUHl/FmZtSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=K7MkZFs9;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 365BB606A33C
	for <linux-i2c@vger.kernel.org>; Mon, 14 Dec 2026 05:41:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 365BB606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=K7MkZFs9
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b5489c6b26so1231580a91.2
        for <linux-i2c@vger.kernel.org>; Sun, 13 Dec 2026 21:41:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797226897; x=1797831697; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=geQ/wm7oNcjQKwkRSVSxZLjabuOV4Lw0DvobrFIOfwY=;
        b=K7MkZFs9Upp7fqUg9QBEcfisZ2ACXdiiGmN9DlwRJkR+Nsynt1vc9mWG11X9ETBbhO
         ekHdDEF4nFG5mf1ppIHvq758tGDFp00pJ9oNsuN5Jp1l8vkOE7x/K0Psse7ya8mOAqB6
         2vI4pl7ZD2oplYeZhhr4lxGw2Z8ckV5RCkekZSigpqJaHfrYzk+CtL72Iwnvjscvaiwk
         b7kBUEPzkzBZ4ep8utAknsfba2k378Wfa5UGTRTsD0AnU0gUyhssjU1H774CteQ3j1LO
         ku6Sv8Zcph+qvw6tu8tJO4vAhlovS6rJoqv9UgYNMBKrSVbnkg4Nq9zhM65m3bf0snvG
         7OkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797226897; x=1797831697;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=geQ/wm7oNcjQKwkRSVSxZLjabuOV4Lw0DvobrFIOfwY=;
        b=1SDUd9IbNCV7lu/sVMAOePaXhj0fazxDMJMpvRrZXovmdv75AnDGFMiQ6augDf5Ebp
         rMsO8JmJKe7rlA6mZ4qAlQfLbftE+WdDTsULtvBCCYVv6InffaJxp1oADsAvtRntMAJ2
         Y0fMRNTD0/LDznWFK7riEHB1VEwtVPswx+pN+8Be+vTNDa4rcYwFNp3kkpKVy3gu/p5k
         BrCwam/TkIyQhBRiWY8e1fEp5MaBku/YamPK1A/I9AuKucxAIuaMMAwyrJaYFgn/vcuL
         q9knfsV4rH3XeDCNy/ea9jdQW+TO9MuYVBeZ3LT2+6RCFc3kGZ0OgvTQznKyP6rb64tD
         tiTA==
X-Forwarded-Encrypted: i=1; AL+hErEjjCx4oBhB6eoMeoOuakowNv9q5oXelKXYbVScByVYQthcsmJQgzqStuFThU8pkt97LtIXwJ+wEqA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLI5/opa0lMjnADj3EUiC1xs9n2PWIHCTWMPIRCG9FHmXvEbtU
	EJHlE+1SWiFj22emjnwLNVnU1h680yenxyd2d8lufrctBRzOFCnUd4zE7qCAZNuSsww=
X-Gm-Gg: AZFdTZfIJ58UDGIJjSVtSHTxVTMyz7/OWuKqrV0fImpbjWkKly3Rdqjxdf3kqvP5EW3
	eF7Mu8F2d9hxm+geg6MNn92oLKQbVipG+ZuOE6GE5i9TLQB8STnajJxZaBQz8J0Dam59M0HDZ0H
	xO9EVWgRgRqZV3YFwFbZJbQzPJBKrAnc3FuInkgtQ0vILFmCzggrNMPE1LbfOK7IFzPob3dlw0Y
	gTaTansfSiwU1aC2dDeuTGA7ubeonHJjVu3O3wkVknGN7Q6SQPxG4z5TfshMm09sYYu90b6nQAG
	qyztRzckPke9Mc5ehy9qZER9bKfzBWszmCAzRb0tsRs5H0pu+oHllrclIoaGfeTKRE4pBYVjsbH
	3jX0wFEnpXe/Byrm9bOVDkWQRqUiHbdFNDxrGyxMzg79chiwvYMp9Gx/fbyWhrGfl6IUVF99xyN
	CzQEHUdpLKcjY4oEeQpi8es771mnivmWebdiEpDCHteIUaBJVA3EvYrKXdF9XotjSg3KAHQaitI
	Nurc49Q7g/zGGOzCj/dmhdMbQu262/IrfiUgfY1P+XVA9NKY/RdLJLTGdyBtB59yVR33HepIz6S
	eSwe96upFisS9iCKiH3aOZzWWOLgSg==
X-Received: by 2002:a17:90a:d605:b0:3b3:fc1f:a5c1 with SMTP id 98e67ed59e1d1-3b8e9fd4070mr3314360a91.28.1797226897300;
        Sun, 13 Dec 2026 21:41:37 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b907039a38sm3695204a91.4.2026.12.13.21.41.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 21:41:36 -0800 (PST)
Date: Mon, 14 Dec 2026 11:11:34 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: "Cohen, Arad" <arcohen@akamai.com>, Gavin Li <gavin.li@samsara.com>,
	"andi.shyti@kernel.org" <andi.shyti@kernel.org>
Cc: "security@kernel.org" <security@kernel.org>,
	"Morag, Shahak" <smorag@akamai.com>, linux-i2c@vger.kernel.org
Subject: Re: i2c: virtio: buffers freed while device owns them after signal
Message-ID: <ax-BjoG3RstEuS0x@vireshk-B250M-D3H>
References: <DM6PR17MB3946A8A6E1893A4AB8FCB141C7512@DM6PR17MB3946.namprd17.prod.outlook.com>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DM6PR17MB3946A8A6E1893A4AB8FCB141C7512@DM6PR17MB3946.namprd17.prod.outlook.com>

On 13-12-26, 09:44, Cohen, Arad wrote:
> Hello Viresh, Andi,
> Since a663b3c47ab1 ("i2c: virtio: Avoid hang by using interruptible
> completion wait"), a signal during a virtio-i2c transfer makes
> virtio_i2c_complete_reqs() stop waiting, but it still releases the
> DMA-safe bounce buffers, and virtio_i2c_xfer() then kfree()s reqs[].

This has been pending since long now, I think we need to get something merged
first.

This was the last discussion we had around this.

https://lore.kernel.org/all/yaeiwzxxh42y3oxiro5uxaxbvralwqxweb6cx4vzwx4y7nards@cysus3gbvple/

Either we implement this (timeout) or just revert the commit.

Gavin / Andi, are you guys still willing to fix this ?

--
Viresh

> All of these are still queued on the virtqueue. When the device later
> completes the requests it writes into the freed buffers, and
> virtio_i2c_msg_done() calls complete() on the freed
> reqs[i].completion. This is the same buffer-ownership problem that
> 84e1d0bf1d71 ("i2c: virtio: disable timeout handling") addressed for
> the timeout case.
> The same happens without a signal when a message of a multi-message
> transfer fails (e.g. NACK): since a663b3c47ab1 the later requests are
> no longer waited for either. I found this by reading the code; I did
> not reproduce it.
> This was found with AI-assisted code review. I am reporting it
> privately: the proposed fix is attached
> (0001-i2c-virtio-keep-requests-alive-until-the-device-retu.patch)
> and has not been posted publicly. I can send it to the public list
> whenever you prefer.
> The reproducer is attached as well.
> Affected versions
> Tested on mainline b83b037f934e (v7.4-rc6). Introduced by
> a663b3c47ab1 (v6.16, tagged for stable v5.16+).
> 
> Location
> drivers/i2c/busses/i2c-virtio.c: virtio_i2c_complete_reqs()
> (wait_for_completion_interruptible(), then i2c_put_dma_safe_msg_buf()
> for all requests), virtio_i2c_xfer() (kfree(reqs)),
> virtio_i2c_msg_done() (complete() on the returned token).
> 
> Conditions
> 
>      *
> A guest with a virtio-i2c device (CONFIG_I2C_VIRTIO).
>      *
> A task doing a transfer on that adapter receives a signal while
> the backend still holds the request. Via i2c-dev this needs access
> to /dev/i2c-N, which is root-only by default.
>      *
> The backend completes the request after the guest gave up.
> 
> What I observed (unmodified b83b037f934e + KASAN, QEMU 8.2.2 TCG,
> vhost-user-i2c-pci, backend completing each request after 3 s)
> [] round 0: I2C_RDWR returned 0 (errno=0 -)
> [vhost-i2c] completed head=0 (used_idx=1) after 3.0s
> [vhost-i2c] completed head=1 (used_idx=2) after 3.0s
> BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x38/0x60
> Read of size 1 at addr ffff8880107c3020 by task swapper/0/0
> Call Trace:
> <IRQ>
> _raw_spin_lock_irqsave+0x38/0x60
> complete+0x1d/0x200
> virtio_i2c_msg_done+0x66/0xb0
> vring_interrupt+0x268/0x560
> vp_vring_interrupt+0x82/0xf0
> vp_interrupt+0x5b/0x140
> ...
> Allocated by task 113:
> __kmalloc_noprof+0x299/0x6d0
> virtio_i2c_xfer+0x92/0x1c0
> __i2c_transfer+0x4e5/0x1c80
> i2c_transfer+0x174/0x300
> i2cdev_ioctl_rdwr+0x2e7/0x5b0
> Freed by task 113:
> kfree+0x301/0x570
> virtio_i2c_xfer+0xc4/0x1c0
> __i2c_transfer+0x4e5/0x1c80
> i2c_transfer+0x174/0x300
> i2cdev_ioctl_rdwr+0x2e7/0x5b0
> The buggy address belongs to the object at ffff8880107c3000
> which belongs to the cache kmalloc-1k of size 1024
> This needed kasan.fault=panic: with kasan.fault=report the CPU keeps
> spinning on the freed lock with interrupts disabled after the report,
> and the report never reaches the serial console.
> Reproducer (attached, throwaway VM only)
> slow-vhost-user-i2c.py is a minimal, well-behaved vhost-user i2c
> backend that answers every request after 3 seconds (like a slow or
> clock-stretching bus). poc.c sends one I2C_RDWR with two 512-byte
> reads on the virtio adapter and interrupts it with SIGALRM after
> 300 ms (no SA_RESTART), then sleeps until the device completes.
> run.sh builds the initramfs and boots the guest:
> ./run.sh /path/to/bzImage
> Guest config: defconfig + kvm_guest.config + KASAN + I2C_CHARDEV=y
> 
>      *
> I2C_VIRTIO=y. Build: gcc -static -O2 -o poc poc.c
> 
> Fix (attached: 0001-i2c-virtio-keep-requests-alive-until-the-device-retu.patch)
> "i2c: virtio: keep requests alive until the device returns them".
> The requests and (now always used) bounce buffers are refcounted,
> and every request the device still holds keeps a reference. So an
> interrupted or failed transfer no longer frees memory the device
> still owns, and the wait stays interruptible. Tested in QEMU on a
> KASAN kernel with the reproducer: the device completes the abandoned
> requests without any KASAN report or hang (3 runs).
> 
> Mitigation
> Do not give untrusted users access to /dev/i2c-N of a virtio-i2c
> Adapter.
> 
> Thanks,
> Arad Cohen And Shahak Morag
