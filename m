Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013053;
	b=QspETwL3lFP+OEAIv+UHmLx/emBtsHpjCaYvpHI2Z6LuhvisW5BFu0/tMxmSiV1xy8cb
	 +a6Jp5InHZaJXerm0lxfkevuKuW2BcszttFP23yNi7usalseNsvXjp6ONOZ59tlLYR0zx
	 M1Bidzpi4qPcNsC9/zy/Lh+6NBiHiw3OjbiVxMU+zGMoaKGNsfkFiArKQ8BAfUN/LK/j/
	 SQuCR+RO+5Yghf9SzB/eDsmCBPn8FauvpiTU6iBVIY3nTdDPeC0BeFqOVk35pCWfQXRN2
	 1hwvms9Pbq24Ra3Z3FNeDdh58Qq+fHdOy5vHLt0WL6ofXfmd9AK9ehFnerBorjd0p/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013053;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gsP2lZIfUCvCZRftsIYXs4YxwvNmajc1h2LFotjJu24=;
	b=vzAH7dsXQzjMOpKt28Bbh8YRP5BU8mllcGoMsSkk0RtM34Ja2hVaG55ci0O8kO8KXm4I
	 bgUKneFscHrtLVR31h9WTx0Vx8+L5j4LwRNGOHXAJnA9n2Qn9g2oQX3iq2kFtMQtzft39
	 QHzG0BsvEc1WDUqbNyrqTHhrU5iWPOwkmnw+TfG7zCoE7gxU9v1ypIJkMokJlqfh2X8mn
	 aTOQNhxp39xBc+RzShcGokec/qgr+7tO20pSfvZd8lKB77mDxc0Ts2gAr3uj6Qa/5yKlH
	 W0v/DQftSBRchUGxN017fvz6YUEAu6XuD7QMSzf0r6rs39jAARM4wm+wXir+3fF0N4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ePAkd7Ds;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF6DE606A31A;
	Wed, 23 Dec 2026 08:04:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ePAkd7Ds
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5ED0C1F000D9;
	Wed, 23 Dec 2026 08:04:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798013053;
	bh=gsP2lZIfUCvCZRftsIYXs4YxwvNmajc1h2LFotjJu24=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ePAkd7DsLjh4QZuSo2msNiwprFA/xJOey0OXCp5jjoLXkq87qSjGqKUWOBzwGgT2J
	 OgQ07fyv6tyGRy4sJ6FL6UDw5aJU7AAVvcYtQorOYXzOfO1USgtksoWpzssCH5UURJ
	 PN8OL0Bx5GfBhRbyQE++43kij8geZ1S7MWDKoX8ZBEoCi7dbt/jgMJQWI1k88PvMVk
	 ZVoTiWYTcUTTII0Yq2IBr4Gx3Z+X6ggiW03MvO4yQ8cvQEnSPAiCH3lWpQ6BOfovT1
	 tTYd25qCF7NjNZVjs/avssDQK6DWhkn6t9q+ctmlIVEpU0BHWrWIzAVcof4ibFSxkR
	 fw0H2+NnDg4Xg==
Date: Wed, 23 Dec 2026 09:04:09 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Mehmet Fide <mehmet.fide@gmail.com>
Cc: Oleksij Rempel <o.rempel@pengutronix.de>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Fabio Estevam <festevam@gmail.com>, 
	Stefan Eichenberger <stefan.eichenberger@toradex.com>, Stefan Eichenberger <eichest@gmail.com>, 
	linux-i2c@vger.kernel.org, imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, mehmet.fide@screeningeagle.com
Subject: Re: [PATCH] i2c: imx: keep the error of a failed read
Message-ID: <ayt8_a0UDoGJroBl@zenone.zhora.eu>
References: <20261116125940.1368194-1-mehmet.fide@gmail.com>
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
In-Reply-To: <20261116125940.1368194-1-mehmet.fide@gmail.com>

Hi Mehmet,

On Mon, Nov 16, 2026 at 01:59:40PM +0100, Mehmet Fide wrote:
> From: Mehmet Fide <mehmet.fide@screeningeagle.com>
> 
> When the count byte of an SMBus block read is larger than
> I2C_SMBUS_BLOCK_MAX, i2c_imx_isr_read_block_data_len() sets -EPROTO and
> fails the read. The read of I2DR that took the count byte has started
> the reception of one more byte, and its interrupt comes in while the
> state is IMX_I2C_STATE_FAILED. i2c_imx_master_isr() has no case for
> that state, so the default case replaces -EPROTO with -EINVAL.
> 
> Ignore interrupts in IMX_I2C_STATE_FAILED so that the first error is
> returned.
> 
> Fixes: 5f5c2d4579ca ("i2c: imx: prevent rescheduling in non dma mode")
> Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>

this issue became visible only after b126097b0327 ("i2c: imx:
preserve error state in block data length handler"), as the error
state is now preserved and the next interrupt ends up in the
default case, hence your patch.

Please let me know if I'm missing something. For now, I've pushed
your patch to i2c/i2c with the new Fixes reference.

Thanks,
Andi
