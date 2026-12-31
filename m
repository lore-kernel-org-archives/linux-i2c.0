Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798737887;
	b=TNJ5NwulpzOK7150xRUzRvjM0p6fV1Yix6ls3Xs8HhmVw72Ec6xd02wOSyXD0zJejWLJ
	 Ts8AA39J7NnuB6nmWLWTcqb5AQeU28XmowD/3GlEtgO5S8rEMBJOpRsf4FRzRW0rVLVbE
	 Gexo7Tw54/bVSOd7ls8lYlVKYQQBCUL5RO5KSZU3FxTjmliR0a2XqNl98DpcqDa1raFfH
	 U3IcickKybbRgX40f+whbanHI3vd54eao+VQg1vHTtxB4UfBw1/vg6ktAYj7BSKO0VQcW
	 5RnGLPjvft4sAnAgkdtSmcbrKT6LFaQkU6SjbpPS5+ZUdQsRNVJFs50yeXolu4zk9oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798737887;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LDqQxlxMW6Zi0ye1vKavhGMN2Rn2qPpzgvTiDC4MI8o=;
	b=nusbdNKBD7aVUF4I8MmlqVzM9XbBJUYHWe1F7UQ8zriOX8f8WkNrDdga7Kxb9KA0+C5L
	 ecuHVCIcVR22yNLfpRzSvCGKfSYrqhH55AmsLw/EMsIbsr1DdYvy0wjdMSeTwjA94jobI
	 HBCEuHtLk53RccQpU2JtXn03CK4GqaRo2sY2U+1Nx//LT7nOpM3yVPW+BypAZF1O28gHP
	 m3By4UmLkBxqe1HPtnG1n/5SgS284K5TK9dl2tVK+pvzUg455DYLQMLossBDVrFAi7EYV
	 ixNR7qh3ENId16oBK4aXjbomkzEa4dWDlLgLHreNKFUJNDXimYgoogpHI2sxcBTXcVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NXTfAlbX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40D69606A31F;
	Thu, 31 Dec 2026 17:24:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NXTfAlbX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09E991F000CA;
	Thu, 31 Dec 2026 17:24:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798737886;
	bh=LDqQxlxMW6Zi0ye1vKavhGMN2Rn2qPpzgvTiDC4MI8o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NXTfAlbXWtKJDMfMJKzmKp+1lWCPx07CHFm4xTShOgzMEBUjoWaOmXp8E1d1c/cbU
	 N/BYFeorWCJd8WTzzKkDtjh3lk3VKWLMMnQHLLf7cwTH74RRFufFsGUMEUM0l7v2vy
	 LCnAd9QXjfWFZKn/iO+kOpHy/kbVQuwdLNWf67BPw37JzokxNAtNAqb25XWdNKQvNV
	 vxaG/ctwxQTTVii2Uk578odvnCxs2WzRQWvfoCrJyYfGcZMOTZIGG5yyjWnwM2+Oi5
	 m87we83VTi2hOyIb4U+bPagqouBsqCnCgEgfxZ+o8G+RpnUAN6tyrCOTxd2vq6czLF
	 CDYKlJeXnrtNg==
Date: Thu, 31 Dec 2026 11:24:40 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Shiv Prakash Gupta <shivprakash.gupta@nxp.com>
Cc: peda@lysator.liu.se, vikash.bansal@nxp.com, krzk+dt@kernel.org,
	conor+dt@kernel.org, devicetree@vger.kernel.org,
	linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org,
	andi.shyti@kernel.org, priyanka.jain@nxp.com
Subject: Re: [PATCH v6 1/2] dt-bindings: i2c: Add NXP PCA9641 I2C bus master
 arbiter
Message-ID: <179873787973.506133.10065544255092148725.robh@kernel.org>
References: <20261231082253.1969712-1-shivprakash.gupta@nxp.com>
 <20261231082253.1969712-2-shivprakash.gupta@nxp.com>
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
In-Reply-To: <20261231082253.1969712-2-shivprakash.gupta@nxp.com>


On Thu, 31 Dec 2026 13:52:52 +0530, Shiv Prakash Gupta wrote:
> Add device tree binding schema for the NXP PCA9641 2-to-1 I2C bus
> master arbiter.
> 
> The PCA9641 arbitrates between two upstream I2C masters competing for a
> single downstream slave bus using a lock/grant ownership model. The
> binding describes the optional INT0/INT1 interrupt output, the shared
> RESET and VDD pins, and the INT_IN interrupt input.
> 
> Signed-off-by: Shiv Prakash Gupta <shivprakash.gupta@nxp.com>
> ---
>  .../devicetree/bindings/i2c/nxp,pca9641.yaml  | 120 ++++++++++++++++++
>  MAINTAINERS                                   |   6 +
>  2 files changed, 126 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/i2c/nxp,pca9641.yaml
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

