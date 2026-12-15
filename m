Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797311455;
	b=tIfFAGecNhau1VlPVyN8ha+5h4FZFBWJNyJxoc5ndRpnplhNwa7Z33JGQ5I9FcBoElIj
	 bQXvrC4Ub+8BDudfbo7dhxVjC3hTDhBkg4FMaziQzIQhK5rL2ZJk2bZdgLKqa94pKDkKo
	 KlZtnMwdt/74O2lXbXB3B0mkqgSZvik3b2WJoHsTZlx5M+os7t+nzs1doGqJjxZzEV3te
	 qOTc1Q3BR7kfbNh0eVY+yzn2NL7tmvsh21AyGPglJjEQfe7tNfLbi30hrZCX5QDE+Enzh
	 cguXQd5sNMfbJgLOqUmXSa5qbXkoklskKhtX5Sl+AEKW+EaPZBI8GPN2vqwhUksWyoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797311455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=7yizy2bRQ2vplxDYRqbulDN9IOWiA+r95GO2ElCor10=;
	b=RyQD+2YMcrmBXp+p2S/VgRpwk/8yWy4qrQaTOxMyvzDannLzBxnb6TxlWos+S5Oug4Jo
	 Ut6u9eoBis8uisMWA3wUUNDumjRF+ezuxjLf3/83oxyrzVViJ9b7E3vNH0L8HJZEZ7sjf
	 fhyMRdHh6CnvPcSdA83nxSJbSZlVWo46pWzQ6q0IGyxlksNfOAzb8a8FldkfyhIqbImKO
	 F7tOCuxt/SCschDBErkZrcRntL4n2IdsF1c7U1wqpPAI/p8h7GhtG+S5t7gGgwB5fE8dP
	 kvKHOIXfQfuyryAJwt/pd5BY26hp0Wv7a+G5ktOmKuf6fyvx4B7SHyo7md9shdWxBMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FlwDCA8E;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55F38606A31D
	for <linux-i2c@vger.kernel.org>; Tue, 15 Dec 2026 05:10:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55F38606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FlwDCA8E
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce1af1d8f9cso203071a12.1
        for <linux-i2c@vger.kernel.org>; Mon, 14 Dec 2026 21:10:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797311455; x=1797916255; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7yizy2bRQ2vplxDYRqbulDN9IOWiA+r95GO2ElCor10=;
        b=FlwDCA8ERxkvMrPwCfbB2LXWiEIctf+6xZT24MHK7HMFrMA3msni7F15oJqLT3m4H7
         BJ1Aftz6nNNPO5+Qbn3Mfd6Hx8+RQKIW57TDj/myCADVlW+DiKdt39X+cyQEwLBVyt/l
         yyjrj9paEvsuKwLNExV7hFRmJI+Ma8mS7mpS9ub7Wq2YchJTloLEMgTwoRkN6y17dN8i
         jBvqmpSv4/2eskoC2FV6O5Ui/HJB+mZhAEmNYxpkIK+yQyZsMOqvxuXBpxrkynE5v+ye
         w3dMDmzwd5lZNFOjeZskaLLSVsodvVLj8QqaKIp16AfpQzpz6s3sgQ2JEWfDlosbw3ry
         OwSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797311455; x=1797916255;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7yizy2bRQ2vplxDYRqbulDN9IOWiA+r95GO2ElCor10=;
        b=FgEK4V1cyF8+Ly3ibnCgrrYfY6LVufWMKC8hAHFsx3NfTUPYnU1u7NgRd6lHqcsXEw
         Hiy73FpyEsi73ktMcG/5Z3+v0N7jxGERjKNbIEW8aqbQDWDw1jswgS9CI+yaRN6T3nkd
         ug3Nqx9pTSRFYva1yljmh/rOCDzEMpas/KZk93ZpfoP13tryaPTvDgiAJSJSOI5h28yC
         5EORCjRiGep7gxBxultwU6eFPEa93GMASC0VlRCmSFD6QBQiq26oKRJO+wVVk6PhZr/0
         JgkyrcER7xEmIL2zPoWVFG9t6B8gAeyTflVMXE0VHS1cBxcj+uG3fS2mDCICshWAuiok
         Q+CQ==
X-Forwarded-Encrypted: i=1; AL+hErHLuojPpea/CnWzgU7VxbIhsIUjtwnT78BU591Q6H3DPOka8TiqCR7dbPdaHXhgRc3EhFOLpt0oxqE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyOeTfc8uFPDUqD7LRTrUxI6VQ9sqhC3d6F09z0J9HYnOpU3Jj
	/pqr145eL0eaCOwt3SyTz+UyCdTPvZ8gMHyLuzzLA54dcj2KQ10ct4GGuVao5Wt8Xt4=
X-Gm-Gg: AZFdTZcYmymtSkK2KFL0TRwP9FRhlk5HE35I0sQIhfJduYtT/11T4pw5QBvlMJgorJF
	wp3e1Si1V+tFxib17dm209A8nrUVGxS38dcdvpNoMQVHAHzsR/MXsUv69SfEq0Fj6l1eI0boGbQ
	eKdidZ3x2dqQCiTyhD62agZuQ5vZGsBxmWjfxQ0e+09DXqPT8NQKHmM4sN3I764Fa8AAQCJxphd
	ZfhfazZa5V+zQX799Ywv4BNnveEF7/U1VQ0VQ6lWuvjM0v4q91uClAd8nB3DAhZ9Cce0Z0m6NCE
	qWXOlMf5IX2ksrHq5dnrUoJWmyQKu2s46cDdU6m2vPx/st3CXvFpgfGxD9VnKfq+9ZbCL88AgJG
	pLyYhFr9WXRCLPeObjtbmV1Sduwh0CD1eAr7Ac7wX08zcaL2fL3W0u58OFOk3MCBqZ3X6PF/co4
	wZz4lvM8Ydx4aILlBQ+zp71oOKRN+ig75Iw0xMI4wOokXST0DHhSyuuYYRtdJUl4LXtoHDdhvmr
	XGivU+yNWyX9dh4EVXrhgDQzL+38MV1PiRkwMAWVp5fL6rXa9vNg4ZfyGJ4D2K0+guu5wr4rSw6
	Q94O7Z++km7QgYlvWrZzsV79olohMg==
X-Received: by 2002:a17:90b:5583:b0:3a4:f8da:2478 with SMTP id 98e67ed59e1d1-3b8ea002959mr6646110a91.29.1797311454345;
        Mon, 14 Dec 2026 21:10:54 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351ed91esm1218909a91.7.2026.12.14.21.10.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 21:10:53 -0800 (PST)
Date: Tue, 15 Dec 2026 10:40:50 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Gavin Li <gavin.li@samsara.com>
Cc: "Cohen, Arad" <arcohen@akamai.com>,
	"andi.shyti@kernel.org" <andi.shyti@kernel.org>,
	"security@kernel.org" <security@kernel.org>,
	"Morag, Shahak" <smorag@akamai.com>, linux-i2c@vger.kernel.org
Subject: Re: i2c: virtio: buffers freed while device owns them after signal
Message-ID: <ayDL2slzdnB6vmKV@vireshk-B250M-D3H>
References: <DM6PR17MB3946A8A6E1893A4AB8FCB141C7512@DM6PR17MB3946.namprd17.prod.outlook.com>
 <ax-BjoG3RstEuS0x@vireshk-B250M-D3H>
 <CAKvMnUVBFpCbDf5sp1G_N41QRcXgOooL1c+KJ4Hhjw3Q8KaaDg@mail.gmail.com>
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
In-Reply-To: <CAKvMnUVBFpCbDf5sp1G_N41QRcXgOooL1c+KJ4Hhjw3Q8KaaDg@mail.gmail.com>

On 14-12-26, 15:38, Gavin Li wrote:
> Hi Viresh,
> 
> I ended up putting into production my patch that simply replaces
> wait_for_completion_interruptible with wait_for_completion. This sufficiently
> addresses my issue of preemption via SIGURG when using i2c via Go.
> 
> This seems like something that should be addressed by the host virtio
> implementation rather than the driver. Adding a timeout here hurts actual
> use cases where a slave device emulates clock stretching for a long finite
> amount of time.

Lets get this merged first then. Thanks.

https://lore.kernel.org/all/CAKohponsF=v6SpMP_kRvr5ZtAjra7mgWpsPNSV6adUud=v8N2A@mail.gmail.com/

-- 
viresh
