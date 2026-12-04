Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796351312;
	b=B8TZLquUl3kxfD0Pq54H+vfUWPxJ5UoriJo4xAA4BAajlKbgEGpc/XUbuMyWt3kFXWpn
	 qYnaXArPk9O4rCCtCgWOUOZeKdyjGxg3ASa/Oh+lLBygdQfC3KOwstSeiWwySpUcjiLfP
	 dan36lPgqplcHpoSHFMNhxOSfjNtKzmpZ8AlB68NMpUGP5/AjZIIrxW1b0UoyXmA1Kv6G
	 UbJbawXlb7P96lkejYuB2EWU8j4FdtaCWgwjsdYHUbK7G2c4WWQ11keUPGr9DTS6dDgQD
	 Yq5yDSqpznqywX1sGp5CiFxOAXXy2CBzx1OPwcs0rGECb2Z31bGmnhEQNHcgZf1QcIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351312;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=AMQIPzz0vdGk4cqfkfjUcK5rojgYF2NrCdmevzKZaSQ=;
	b=SXW+cM30RVKuk9XUVO5nWONXahhqRED+cC0o5CHt6TTSPKAOMkCRwNbZtwmBC/YvNz92
	 cEuqSQgDTKxTy3kdShQ+CTHAiOMprHHcWQu3+8Kl8KRywU+XBNrrDwaDVVGJW7B/6PNVm
	 dBoAebiw7CCXY6d+T/a0hC9gMd+n2tlNNPgpi+QHonhzKRgr/r2y3zzdZ/YAqZ6km4J5x
	 MFLn4c3RNp2iBwyWyFALIUBkjFURADu1BAV5hO/xWCnVrC172A0JhdmF0kY129UA03YzU
	 N/pd1u01kFkq3S+UCO1q4osDcxkXC2I+3OfcoW7TvQPfmg9dl6ATKMQ2773f3uVYx3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jnrJ1XVf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 953BD606A681;
	Fri,  4 Dec 2026 02:28:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jnrJ1XVf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E8941F0092C;
	Fri,  4 Dec 2026 02:28:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796351312;
	bh=AMQIPzz0vdGk4cqfkfjUcK5rojgYF2NrCdmevzKZaSQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jnrJ1XVfpVUhyQl6YNJ+dbJPq2HWRhtTNmJ22HcajB+mPlye8Z2vxxd3GhWsccgS3
	 N1P/785PFmPeei4lhNU6qfuOx05yBO3iPHJSiUQ4vBKmDOBQ22bashg/2uY+nSnk1C
	 9upGRhb2XKKPe0d6cuYBPCFfwEWhz1+BOmN7kyeoCAid6FinjvXPvshtnYX0xnNQq5
	 KC+2yT1m1LMTHZA+ghxqJ3jMHjRLryxLd9ir5q3+tL0LwtRUYgr3Ax2xGqhG6VQPUj
	 DoCjc/MQakRHXTqhl8BWbFPZDBaAoO5wC5AsWgp9wklO87QrD7letYLq0PnJQhzyoS
	 NcH0wegDgG2pA==
Date: Fri, 4 Dec 2026 03:28:28 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Birk Skyum <birk.skyum@pm.me>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>, 
	Robert Foss <rfoss@kernel.org>, Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>, 
	Saikiran <bjsaikiran@gmail.com>, linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] i2c: qcom-cci: Retry a timed-out first message
 after resetting
Message-ID: <axIYw-ZchwsmFUim@zenone.zhora.eu>
References: <20261201-i2c-qcom-cci-recovery-v2-0-48042f71b624@pm.me>
 <20261201-i2c-qcom-cci-recovery-v2-2-48042f71b624@pm.me>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261201-i2c-qcom-cci-recovery-v2-2-48042f71b624@pm.me>

Hi Birk,

...

> @@ -529,14 +539,14 @@ static int cci_xfer(struct i2c_adapter *adap, struct i2c_msg msgs[], int num)
>  		goto err;
>  
>  	for (i = 0; i < num; i++) {
> -		if (msgs[i].flags & I2C_M_RD)
> -			ret = cci_i2c_read(cci, cci_master->master,
> -					   msgs[i].addr, msgs[i].buf,
> -					   msgs[i].len);
> -		else
> -			ret = cci_i2c_write(cci, cci_master->master,
> -					    msgs[i].addr, msgs[i].buf,
> -					    msgs[i].len);
> +		ret = cci_xfer_msg(cci, cci_master->master, &msgs[i]);
> +		/*
> +		 * A master can stall on the first transfer after a target was
> +		 * powered down while CCI stayed clocked. cci_run_queue() has
> +		 * already reset the controller on -ETIMEDOUT, so retry once.
> +		 */
> +		if (ret == -ETIMEDOUT && i == 0)
> +			ret = cci_xfer_msg(cci, cci_master->master, &msgs[i]);

I think this check depends at what point of a write the device
stalls: what if the target has already accepted the write, but
the driver times out waiting for REPORT? Wouldn’t the retry send
the same write twice?

Andi

>  
>  		if (ret < 0)
>  			break;
> 
> -- 
> 2.56.0
> 
