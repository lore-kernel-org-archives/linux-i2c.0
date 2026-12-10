Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907055;
	b=UjI6WNDME1Ihspl3SJtB1PeGlmhtd70NPmszVae6VWWauSb9BQDcRqxy5ooS+JzP1T0x
	 JGfFGIGb/Dq7tDl0EMJiMnt7uafwv75iCzFfcHW8HInLmSaj4hsf/L4TQKqWFmAXTMI1P
	 t4hmcK5ZgSMeFpX0rrwgWD00T5k4HOSXlub63yaStIG2dWiSDynOYva1Y7h4pJryD9GJa
	 +5yYYxlBvPMXBrVN7liomsjUO+HUJY7iVE3iqldpbKSa6OkJK3SEJBUybNihY9o0dXVay
	 YARYNYyD23dRzfsHXwTUX1k6SW/O/XTbghgL8A66bQ2MwJN290YO9q1xTswZP8hQb/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907055;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=j1MegGXO7kWtmZQvs8O9WuVrErrRmtPFTbWFqDATVQI=;
	b=nxmRJtyUACTvPxQT374ZdQpqZrZzTa86TtBKWIqO2egFdBA19nZcQ7pQVM8vpQH87gAR
	 eMwplX1PM4SmaM7tdQoTlYCP0zMYGCf1yoJP1cPhplYq5BPrbCf0XGFy1dZ+gGF6rlZlE
	 jNKhPy0uUYSO+cptTekkyxM1iWxRRDcBIAor3xg1Gli6Z1GvfUcR3jCuICjA6/ylEfnVt
	 GutYJjKtWNQnkpujatYovlXaAl/XmAum8rBuhlqED3lpKXaIl9DEvewmL8c4C3w9u5jpS
	 sVnaxj91xHAVd7POnvxYvwKsvWT3ZLc1wsrmAdfiDuT/BbwCHeurGkPxO7hqQdOAb/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FVrYh62T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3125606A32E;
	Thu, 10 Dec 2026 12:50:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FVrYh62T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 744091F00936;
	Thu, 10 Dec 2026 12:50:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796907055;
	bh=j1MegGXO7kWtmZQvs8O9WuVrErrRmtPFTbWFqDATVQI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FVrYh62T/EWT05icFGmmwLccps9wI77qOtyKxOrDqKGLRNCbTqC+jyFKlbuDPoL7M
	 g82XtacQSF6kSjd0oSF5NNjhuVWvPmI767y1FBxdj4SjFLgfzrCqfLE/7PBJ/YViUj
	 ckD+7BqwVyQHDEu1BH9FsJUvZdm4A+LsIypzIkvuntRi3mScQyAiAqn1/vGDJPrbiA
	 9qENXdPB08U7TVnwtajBWHUFkL+2P4M2KdA7HXg7DQ1RnLtNN1Qf+3OlAtfNGH+vaW
	 pAcZtd5DpXNCCh3Jj9Lg7QMr/5/wkwkGBWb1OHQGp27ZfDVYHESpul7xHKaHnBpPHz
	 8nhwRTREyWjgQ==
Date: Thu, 10 Dec 2026 13:50:51 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Paul Cercueil <paul.cercueil@bootlin.com>
Cc: Robert Richter <rric@kernel.org>, linux-i2c@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
	Sunil Kovvuri Goutham <sgoutham@marvell.com>, Umesh Kumar <ukumar@marvell.com>, 
	Shashank Gupta <shashankg@marvell.com>, Tanmay Jagdale <tanmay@marvell.com>
Subject: Re: [PATCH v2 0/4] i2c: octeon/thunderx: Fix DMA mask + improvements
Message-ID: <axqf6j1MZSsKKt7b@zenone.zhora.eu>
References: <20261113134128.58826-1-paul.cercueil@bootlin.com>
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
In-Reply-To: <20261113134128.58826-1-paul.cercueil@bootlin.com>

Hi Paul,

> Tanmay Jagdale (4):
>   i2c: octeon: Fix infinite loop in clock divisor calculation

I applied this first patch in i2c-fixes while waiting for your
reply on the rest of the patches.

Thanks,
Andi

>   i2c: octeon: Add error state recovery
>   i2c: thunderx: Set DMA mask
>   i2c: thunderx: Use polling with delay in HS mode
