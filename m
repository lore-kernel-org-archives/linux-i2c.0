Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221119;
	b=bQlOhtddKGPblc5I1aIdCL1k3Sh6t4MNpfW2YWbk2euV27iJ62okrKrBZzqinSV7kQYA
	 QNCxdOrPy8AkSqM3yWauuyXBQUY5hl+qZpFx5bCdGS83Vq3+CIo8hlReuJRYS/3L2oo0U
	 VOvNQsbwInu8ZDn3X4N86njIRf43bN1ngd6W5WL9K+tUuBVQQDEMQMvprT5PKGCWcugzH
	 t+1SU3cEJ68YTMGCOPmRENJM3RBBzYUXf3Pdf/BTg/CoJu+uOj3W8JM3cnuD+F4HH5pkB
	 Mvdm9ZPALnRQYvgeCvPwgDsOkvP8YrYU3Cm3tG9BZUILzss7HRv9XmZ71u53en7RbIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221119;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vvot0sHCSmmtRvjOHyf8sZKMvUYIwFHuWfzXUTp6+uI=;
	b=bCpRc+kYsNuM2Ttm2O7PEnhuCWTQi3Y7/0xzyItFWywPin5qJh6cOHr77euBbKOp3zda
	 7psmc9yWm5OvJhQbR0P75odXHJvbcz+HsX2E5Ei/hqLMSAhWAkYE2X9j9lkY6bZTYxkXy
	 cK9QaLVYbXrEq8WTkbD6pAZPyeN46BGvb1qpPwqF+dBzFe0NPfRikNWu5DX8pXSK4rovT
	 jiG8cJR/wElUHNWtIZ87zg/Sy6PGuoas1MT0K4XStXFyT2hvkyaMlsG8l2HQ8h2PUxqj6
	 fkV06CDBDjxt/Jy0ENuv/jr7+RSQ9QptTCMRIH8U1hOnUmzz67WKTwPAXr4ZXWu56NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=onZ3gWQQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C613E606A327;
	Wed,  2 Dec 2026 14:18:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=onZ3gWQQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CD6A1F00919;
	Wed,  2 Dec 2026 14:18:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796221119;
	bh=vvot0sHCSmmtRvjOHyf8sZKMvUYIwFHuWfzXUTp6+uI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=onZ3gWQQSP3sLH26Vm31YiwDIuTLAj2LQzPG8ICL+Fs63flDjFgP31CmJlcNpfkQY
	 Tfme+12qFNCby7NqazOy+IB3dmp8ZaaSIOI/c+4We9E7a0O9d4bfacWFs6VyKmFXSD
	 tGlMjHVF/TJn0x42HtVmkvassRsAv/vR/ISVxOfcYaQkxbyMEV5WA3sR1ZvQOuZGNW
	 BbU10oOQXnYMUh95nZb8CCU3zhjk2nvtWYYLviE6C0USnDbwHy+00gQWoBawroS8a1
	 lguzPIs7tBTaCoA9AFXCxJj4Xgw6FgxR2NpGAcvve3uyuLiTJSnkPyficSL5H9T8H6
	 jef7KTpo9cK0A==
Date: Wed, 2 Dec 2026 15:18:36 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: "Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>
Cc: Lee Jones <lee@kernel.org>, 
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>, Werner Gartner <Werner.Gartner@congatec.com>, 
	mfd@lists.linux.dev, linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org
Subject: Re: [PATCH v8 10/11] i2c: cgbc: Register known I2C devices on the bus
Message-ID: <axAoqmLzymXn8IE-@zenone.zhora.eu>
References: <20261130-cgbc-i2c-storage-devices-support-v8-0-83734a668a98@bootlin.com>
 <20261130-cgbc-i2c-storage-devices-support-v8-10-83734a668a98@bootlin.com>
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
In-Reply-To: <20261130-cgbc-i2c-storage-devices-support-v8-10-83734a668a98@bootlin.com>

Hi Thomas,

On Mon, Nov 30, 2026 at 03:28:18PM +0100, Thomas Richard (congatec GmbH) wrote:
> Register any I2C devices defined for the bus at probe time.
> 
> Signed-off-by: Thomas Richard (congatec GmbH) <thomas.richard@bootlin.com>

Reviewed-by: Andi Shyti <andi.shyti@kernel.org>

Thanks,
Andi
