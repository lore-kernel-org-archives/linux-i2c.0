Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798151180;
	b=oE5owtz2XfctE9TYOkxhQQFG5BjlXGv9DmZSS+9/0/HjiLwfZpQhvRN3nI7Z3XclMdob
	 2Wr59PMATPMUf4TY3DIoPW13GQ3JhP9XS+xCAvSTDM36eywdRgXUuD5J+XaMH2W7lCdz2
	 ZeO9TNMaER4cNrYxhU839xP4jw4qKQ2PS7YUGuKW+/xTPRNo4lpHXBxSZdP97ouvfjJHL
	 IS8vLHTVqXENInAeJRXLOlXWX2UOm8fBhkHEOfyHt3lhZu5cgpwTlBOkipnGwOuQA8/q2
	 9ukyO58fKbKDOHfvrAJhTIJVh+MN+poETD+MlJ79gljMhteLRcf8kOb9yFLybTi26/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798151180;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=reteWXtDpQoGHd4JdgG+HFSpHZNs4+Jf9PSh31oidEE=;
	b=0qk5zyUqpiZIp6UWVVwqjSIiFF37UxkJ5jXw5HKy0Xr+Z6yD1xTm0fUBivlEENVSI9RE
	 5/Jra24c2jZKdWFaaNOtPFtAfroLcirhmIsA4xGD+lbJltcbqZaHdQMEjr9kp80xw/AxN
	 utdpwg6FTX+rUxHTW58dRaeqNLv0JPS/wbTJDK+VZgcNCJN+zwtCoq4h8yTyjJlD0kWR5
	 rGYTWUb4N6FXuGsaUxs0YpgfTJYbIbe5uGt0WVGzcnDClY0WSa/WWa0fTXJJa9LP/63Jf
	 tjWv8+Gyb/Ac7cBqUw5i6pUgW+ihG2LeJ9To+Wdf9BTyj6ty/fPfHxnhwv4ju6jS18Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hWWnDTkj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EA00606A31A;
	Thu, 24 Dec 2026 22:26:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hWWnDTkj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22DCB1F000DA;
	Thu, 24 Dec 2026 22:26:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798151180;
	bh=reteWXtDpQoGHd4JdgG+HFSpHZNs4+Jf9PSh31oidEE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hWWnDTkjmiGojQO3g5Qy4kXBjOyafpssSMxzdr5TGnKgn09t8zguNEt8G0UHqSPh5
	 ej0rXfly28GYcXK+8VF8ig08hecz1LeX1SHB3wsU9l32ijUZ8e/DODLljWu+TQXJdT
	 o+3Ol1vZ+RyxqDSfLf91uPNxccFZXLtkKeHVC3NS6hlEXZD7NhIJGH73sj5hyLkhhe
	 hD5o76rAhMK8yqD2yNTouEPoOuVHVjL6AGisyrL4nZBUEpHU05MJw57G3XfsiYHOL7
	 GFR8V6S4X9dFXBV7XjY6HfKmW1IyehW6mTXgCWf54UOeaGnAjgSkKXsb6xAFn3nAXQ
	 rjzVX/xZ8ZM7w==
Date: Thu, 24 Dec 2026 23:26:16 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Liu Zhenlong <dragonliu2018@gmail.com>
Cc: chris.packham@alliedtelesis.co.nz, jochen@scram.de, 
	maddy@linux.ibm.com, vz@mleia.com, piotr.wojtaszczyk@timesys.com, mpe@ellerman.id.uk, 
	npiggin@gmail.com, chleroy@kernel.org, grant.likely@secretlab.ca, 
	neelegup@linux.vnet.ibm.com, benh@kernel.crashing.org, wsa@kernel.org, stigge@antcom.de, 
	linux-i2c@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org.
Subject: Re: [PATCH 0/5] i2c: fix device_node refcount leaks in 5 bus drivers
Message-ID: <ay2a8DAIZUaER0yc@zenone.zhora.eu>
References: <20260815181204.2321-1-dragonliu2018@gmail.com>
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
In-Reply-To: <20260815181204.2321-1-dragonliu2018@gmail.com>

Hi Liu,

On Sun, Aug 16, 2026 at 02:11:59AM +0800, Liu Zhenlong wrote:
> This series fixes device_node refcount leaks in 5 i2c bus drivers that
> share the same bug pattern:
> 
>   adap->dev.of_node = of_node_get(pdev->dev.of_node);

we can just drop of_node_get() altogether. The platform device
already holds a reference to the node and outlives the adapter.
This is also what many other I2C drivers do.

Please keep the commit descriptions short. Don't use an LLM to
write your commit logs. Write them yourself and use the LLM only
to fix the grammar.

Andi
