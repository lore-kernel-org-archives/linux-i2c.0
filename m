Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268854;
	b=LAA8xnwOZYs4J58Bp0MXgOG2DwNwGX+ej9APTqDi29hDiHxqTPl+nmH2Rx//nx2u4vRt
	 UBT4LsKoHutBfmAUzPAnR3XKf83Y1vx2sZYNya1pcuaJYiW+jTQCraP58BNJrDNxfqffI
	 zoqM1onPJ1V+TGM200pmtETp6Htb2FjCaxtepyn9EEfw8LA70+ktMl6353351/afJV0On
	 6c71BNzvZz65kNJoW1oxopzsu93+yJGnfFKyd2XGFcnmcepGr3PdJUMrwTivuL6sTauop
	 /F5Uw1yUQX1JQC7gceWquBLoTBzLImPgD/asyKaw90++jQYXmpKDcdfnyQjuSMzdj1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268854;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3Z+RdTkXhyWKu11CFeHSPrKcxtEJlqTl+a17ze2Gj4U=;
	b=0fCl9LAGKbdzEhB9hAkwUAYK7Mcnzkp6x8fTrwozxVO1/RForNGU4BoYpgA1lub4UQ/d
	 O4mtgK8JdbHumPrUps8TQah+9frlnnu8JJB7Vq1GWKJuSUuTe3QjdTiqzax4qNvJE/wbK
	 dg6fAll6UdLPGaOxn8WbRH0GOZUBgzgmpTCq7hvM7Y/z7XqrwtbSVXNPw1+zqn49Yu6oR
	 Mg1TWWUi1ldFaNMP7rc5MITZxeTnHmF7/prMJOwbXIfXG2Q7CVifBX/AtGjAx/E0gM1dQ
	 0i5x0ddB+e3b2Yvsuw1ilgR1ImK2g1ILwFsAy4kReoQ0GWzl63+CM9zTyS5ki8SzeEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A7m2UWLA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7002A606A31D
	for <linux-i2c@vger.kernel.org>; Mon, 14 Dec 2026 17:20:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A7m2UWLA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7918F1F00936;
	Mon, 14 Dec 2026 17:20:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797268854;
	bh=3Z+RdTkXhyWKu11CFeHSPrKcxtEJlqTl+a17ze2Gj4U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=A7m2UWLAHI7JKKd19ggobSwVuW06dVTwdY/0GPRUTg1P6DXsDwHiKTgRZkcgYiBID
	 QNYssLiq2pDYevLNzilL4NIXuzk22Nb8D7ZgrLf0G3/AQj5iqE/1LOrXDZ0iLgR2nC
	 MtLX1JJrjz8f1hghkWMp6TmWeDmqd/NOVk4qPV/HPhfO75Ks5TDc84M/9B/pbOVvLx
	 fTHZuB0tYEdoBdc9n4Qzy9S1R8e+6juMUQLSVv6YQKerYBNgnOtvCLzn1m3N4R8JWY
	 DxNQQtzTVOfHRMHXET+FoFARONeXEPFnpSKZWNe+OhcuD4ud1fNEpn60ScZy2pRb7F
	 teXZtyRcJZppQ==
Date: Mon, 14 Dec 2026 18:20:47 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Swark Yang <syang@axiado.com>
Cc: Michal Simek <michal.simek@amd.com>, Wolfram Sang <wsa@kernel.org>, 
	Chirag Parekh <chirag.parekh@xilinx.com>, Radu Pirea <radu_nicolae.pirea@upb.ro>, 
	linux-arm-kernel@lists.infradead.org, linux-i2c@vger.kernel.org, openbmc@lists.ozlabs.org
Subject: Re: [PATCH] i2c: cadence: Preserve control register settings when
 clearing slave FIFO
Message-ID: <ayAlIyDlsVhU7Pit@zenone.zhora.eu>
References: <20261207-cadence-slave-fifo-fix-v1-1-6b111a1cc8b6@axiado.com>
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
In-Reply-To: <20261207-cadence-slave-fifo-fix-v1-1-6b111a1cc8b6@axiado.com>

Hi Swark,

On Mon, Dec 07, 2026 at 06:10:31PM -0800, Swark Yang wrote:
> When the slave interrupt handler sees a NACK or a FIFO overflow or
> underflow, it clears the FIFO by writing CDNS_I2C_CR_CLR_FIFO to the
> control register. That write replaces the whole register, so it also
> clears the DIV_A and DIV_B fields that cdns_i2c_set_mode() programmed
> when it enabled slave mode. The controller then keeps operating as a
> slave with both clock divisors at zero until the next mode switch.
> 
> CLR_FIFO clears itself one clock after it is set, so a read-modify-write
> of the control register is enough to flush the FIFO and the transfer
> size register while keeping the divisor settings.
> 
> Fixes: 1a351b10b967 ("i2c: cadence: Added slave support")
> Signed-off-by: Swark Yang <syang@axiado.com>

pushed to i2c/i2c-fixes.

Thanks,
Andi
