Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225679;
	b=G9EVNRKRfoRQX57VcivT0u77MmMdCXx49iwaid5uY/Mx7M8v33PorZurUj0Vjy9n0MBx
	 LtA6fn4fZ/EbIYPpf8moqNk7mLseNUA8sNCXV3ZXz1aYsTa26VPHi/b6TGEo0vhWj9q7p
	 rJbIWJQphXqGqSLBb9XrnDyMkZcw8RpOy5IX4MTovEF6kXgP5tIKuJ3CLn/trlN8iKOcJ
	 Hk04j0hkiHHWXVJC8oszVxSWSV4YOK/BfJ+KfJ8Xt98H0LDlyCbxkjDiMcJnBOR5wBb5P
	 Xa/DVnyilC3Ivo27+iFABBTe6AK9aGH4QGxFuFdKzh4syO4vcqaV3saDJeiA4GVXdWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225679;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3Ldf205IWzh0AQ6N5gLFGoad2KepdrBnn2qYDLWK0MQ=;
	b=j5u6tmTy+zpsujCqnehzWaXNFZjwJWwQKF4gztoDDfP+mHI6Mnv/LcOtmJCKRNmvNwyP
	 Y9WkL8S2ZW6ygNeL0O9KZwfWOGWwq0NBUVFyuHMscFUXzHDvJuHVR02NSsCAZUApVVwON
	 hJ47zrUAIJLDPRKrKjrrbqi1N3DKaXyw6VmFQC/hubhmnfWons+lupgCTg1H/OuDJhOw4
	 e5fzzkrrevfDnex77/dcHTrkmQM9E6hFx9pHaJ5xGZGAIHcwSeIUaF9hUWEZWZbxnyQdi
	 eMWlV2t/eejMOHLPWJAqb70aEIDfJoAcAV0/dvxWD+X772NCrusqXOBIBiB4dXTCwQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZYE9BLeE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84217606A31A;
	Wed,  2 Dec 2026 15:34:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZYE9BLeE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CD251F00897;
	Wed,  2 Dec 2026 15:34:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796225678;
	bh=3Ldf205IWzh0AQ6N5gLFGoad2KepdrBnn2qYDLWK0MQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZYE9BLeEVuIXkRJtdZoK8GT0Hb5w6jdRyHRT4OD1eilEVVOR5ZThCyUIJe4Fl/MOJ
	 70oFlUyblRdCsnYyrZ7Iq4SYsbu4eZr5pttNfJTro4oqDPq2jRHFBGqfa/aRaQTuZQ
	 /vFy7d8grM2yzYnZTByBEt/Wvs6DcCYk/prYHEvlT09c/QX9k5ltYYD66/aaHW6UhV
	 JgfvZhT58TrIACo56JHWIGrYY6SX/Gw+/HJytv3LNUKtE0sVGq95H5Zx6u+YlbWKO/
	 OcuIfO+TVHF8VSXkhuHIf/D+ixAICC3b9GiXnHc/YOlD33xVZF3dvFdBMdH09SHmva
	 oH7UPmgWgj+CQ==
Date: Wed, 2 Dec 2026 16:34:36 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Jiawen Liu <1298662399@qq.com>
Cc: linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] i2c: axxia: remove clients before disabling the clock
Message-ID: <axA6YXBMJed175ft@zenone.zhora.eu>
References: <tencent_07223EC83BDD68A779C0865FB0CAD77AF707@qq.com>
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
In-Reply-To: <tencent_07223EC83BDD68A779C0865FB0CAD77AF707@qq.com>

Hi Jiawen,

On Sun, Nov 29, 2026 at 04:46:47PM +0400, Jiawen Liu wrote:
> axxia_i2c_remove() disables the controller clock before removing the
> adapter. Adapter deletion synchronously invokes bound client remove
> callbacks, and a client may issue transfers through its existing adapter
> handle until its callback returns. For example, m62332 turns off its DAC
> outputs during removal.
> 
> Keep the controller clock enabled while clients are removed, and disable
> it after client teardown has completed.
> 
> Fixes: 08678b850cd0 ("i2c: axxia: Add I2C driver for AXM55xx")
> Signed-off-by: Jiawen Liu <1298662399@qq.com>

please group similar patches in a series.

Andi
