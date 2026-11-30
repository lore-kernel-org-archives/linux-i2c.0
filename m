Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042196;
	b=WgZ+UYpmJ1MBRWF8UGIU0C8Cx1AhUUC5nRqu12x5xM1o88dockMfRXfOkfUUxocUFNNC
	 8RefWQB/svrm2GaZ4YGKSVpnwd0dUBNEbujs0sz6x/yIw6/ZnAKq9ugHnw8xkVADpQJVp
	 IGjyHHxZjjVbAEzvp9rSNmI7c1oGBtWYlq77OuLqTkL5rQhHepEvjI2kmONZw2qY5Tci6
	 5ElkPb/3/AfMjA094R+P9Lypuc3SdrxpgYvHiYH4yAxpT71J95a5e8NTJMyJwzv7w2wug
	 XdK9K92LLMlqCoJ4PBlgIrucgEUGfVvIb0anRScJaDY9hzd5YuuXVs7fsXxzzorfQOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042196;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=6KlVNI76yWbkVoOv/a7QFtjpi3CvhG/TsW/a0ut2xHA=;
	b=a0j8fBaLPeMj+7g/pefdNfLPiD2F2ie0/Hkwa38Bpag5MHRJ4qaELBaZBleOJgq2gjDT
	 90J8STsE20rci6jUtHslBVRtFhmoO2PYUpR9QNbnGNkhDg9RzNgqcnMqpK2IUwimPFfFq
	 4UCPT6ul7CbRRWWeII/od6ukyg8CgXIJADWpAuVRt/44sa0mWG4fmDL7JgJI5Z7F8Ly9D
	 WdMTRK/T7Lnx4EKlzZqTK4d+inQ/u9mbNd5Or6EpiXsKVIPjKtxNH3Mi4M1vN2zrBIeO+
	 88W0cL46doK5twMuxzRhRpmL/nWBp7q2wAdTyCHzPLa+4A9qaa8j6uUBqOyZevsc3Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bRirOhxT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA896606A31C;
	Mon, 30 Nov 2026 12:36:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bRirOhxT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDFC71F000C1;
	Mon, 30 Nov 2026 12:36:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796042196;
	bh=6KlVNI76yWbkVoOv/a7QFtjpi3CvhG/TsW/a0ut2xHA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=bRirOhxTN2lyBIq0ySilFXV5YPh8bcm68x7dCzwuZATO2euv6QRqHmL0JeH/mrUey
	 15jdgkpQGzoeEmejbVyLUECw/c4EOPhVIeMILBLgKMQfbrGA2v6lU4ZNsYP8fVzbyZ
	 a7ywhkchjxLLmYD1Xok1u3fz+iDFIhy/2d5HHeTxGyNhLrLxTMgbhKh6pvU+RZy0Wf
	 FIV8JccAmnz+PeRaMEVHuRauq51zh9a3MtfeDp1yIh3HYlMkN8g0U2IyIbx6ogiLgq
	 1Ummer21mQI3OcBIA+M+cEQWt7JgZyKztn67hdb+JONUAcakWw+TTcShE7N2+lmzTl
	 LkXqOxGZueEiw==
Message-ID: <d3c8ba6c-583d-4578-bb23-b2d0698fcaef@kernel.org>
Date: Mon, 30 Nov 2026 13:36:31 +0100
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH 0/6] i2c: remove redundant
 pm_runtime_dont_use_autosuspend() calls
To: Michal Simek <michal.simek@amd.com>, Andi Shyti <andi.shyti@kernel.org>,
 Oleksij Rempel <o.rempel@pengutronix.de>,
 Pengutronix Kernel Team <kernel@pengutronix.de>, Frank Li
 <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>, Chris Brandt <chris.brandt@renesas.com>,
 Pierre-Yves MORDRET <pierre-yves.mordret@foss.st.com>,
 Alain Volmat <alain.volmat@foss.st.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-i2c@vger.kernel.org,
 linux-kernel@vger.kernel.org, imx@lists.linux.dev,
 linux-renesas-soc@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com
References: <20261109-i2c-remove-dont-use-autosuspend-v1-0-49a08b8daf36@kernel.org>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261109-i2c-remove-dont-use-autosuspend-v1-0-49a08b8daf36@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 09-Nov-26 21:50, Joshua Crofts wrote:
> Since commit d1706f9da9f4 ("PM: runtime: call pm_runtime_dont_use_autosuspend() on reinit()"),
> driver core is now responsible for undoing any
> pm_runtime_use_autosuspend() calls on driver exit.
> 
> Remove the redundant function calls.
> 
> NOTE: Some drivers in drivers/i2c/ still keep their calls because they either
> rely on pm_runtime_dont_use_autosuspend() before pm_runtime_disable() to flush
> pending autosuspend delays and trigger synchronous runtime suspension,
> or operate on a parent device rather than the platform device itself.
> 
> Signed-off-by: Joshua Crofts <crofts@kernel.org>
> ---
Hi, another ping on this series!

Thanks!

-- 
Kind regards,
Joshua Crofts
