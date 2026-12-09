Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827294;
	b=jiREehGuN6Fp+iFVu9p2BSMfQTUvd8qZX6FbRFshxWst8Ay055NBXpfYn0Xq3M+47uzH
	 0UGICFrPJyefZjgwNArJY0kfgrw5+/E1Y4AlnKAXTmmU2LyeVIg72hzQ3W9lHM8gSYhVm
	 DQLgfLzfoNvfWgC1f3jVWzIjMNXxxoC0cOrS7zcHP8joyLy7dLiMqn9sryLHDXzy6Oxm6
	 FvSrGY/MQnX+0dT7xh7nElqHSjfAvuZPpaLU9FokttMd/OK6fhEKcLYM805uiEk00BGph
	 8I0SV9FwOEiPXTfnv/vQ8Mk5Z2FMpNqnI3fZDpxc/QxTw1WDyPGuNlnTPGvZ/TZ0sJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827294;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=BsKgrdoM3HuIIl/d+tLU3jSCi7AX9WUTB42sirD8HR0=;
	b=cs4hWmbWkoItIiuOU0I37wW28ggMK+lwqIP7OzukVJKdXC4+BYuI0hGNP6eepaG0gi3G
	 f+2vU3zER/mR46CdhhO9u4CTkBrZ8mJx6hCFJ2wzMcSQhRfAfcNBhlFKuHmvxtstYMgXM
	 0aQANzYGMOzVMj/O1yKnAkopQjR/ikapW506pIBSkXdZcXAWhkPGI+417zrqbdiUpA06v
	 RSK5El5h8MU5XoQ/g1/YTWD21OaaOTtI7tjWKx03zjj0r7JnpDMYbVyGgyyaAVkkqJQkY
	 7wDXSZUi341VYZXDv7TTrwN5H5p8hLMu/GnLPudX2U5TAeeYZHtou7c8i3wxCbABOzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gUw3oVrn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1644606A31D;
	Wed,  9 Dec 2026 14:41:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gUw3oVrn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2220E1F0092B;
	Wed,  9 Dec 2026 14:41:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796827293;
	bh=BsKgrdoM3HuIIl/d+tLU3jSCi7AX9WUTB42sirD8HR0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gUw3oVrntPuc8aGg95qE8bfA4hR2rt5T36yA4EXYGRfU6YlL1SJqbJ1s+dc130H6a
	 /MvsLczwNNCUCG3Ct5WuZ3MjYr/wiU5Y42cQkvwvPXlCk7fBJpu5mfjTDM4yWjc1Bx
	 gQyW9T8+YHFzAQZExKD3bwKoeT5svUEhwHX5n3BGKS0aiaL8VBgglsw4t4ByRtwPlN
	 H86kX8F3h6yEc3EydogmHST8SHgrMdFkTX0CWXW0wJqpls8kc9qDhAzm3UVJ3Pc4YN
	 NGKAFJDKdQhHm2gu0W0R6Se4pYGZGE+62Td9CjEPmJt4U5AbMZwgvzfP6oeeyjoA+D
	 9PAkI0VWHEvVw==
Date: Wed, 9 Dec 2026 15:41:25 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: 1579567540@qq.com
Cc: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, linux-i2c@vger.kernel.org, 
	devicetree@vger.kernel.org
Subject: Re: [PATCH v2] dt-bindings: i2c: rk3x: Add RK3572
Message-ID: <axlogOQG7afizO6u@zenone.zhora.eu>
References: <20261203-add-board-ok3572-c-i2c-v2-1-507083440946@qq.com>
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
In-Reply-To: <20261203-add-board-ok3572-c-i2c-v2-1-507083440946@qq.com>

Hi Cunhao,

On Thu, Dec 03, 2026 at 11:07:26AM +0800, Cunhao Lu via B4 Relay wrote:
> From: Cunhao Lu <1579567540@qq.com>
> 
> Add the RK3572 I2C compatible using the RK3399 fallback.
> 
> Signed-off-by: Cunhao Lu <1579567540@qq.com>
> Acked-by: Andi Shyti <andi.shyti@kernel.org>
> Acked-by: Rob Herring (Arm) <robh@kernel.org>

pushed to i2c/i2c.

Thanks,
Andi
