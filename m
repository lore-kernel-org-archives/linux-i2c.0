Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225615;
	b=frTH9KG3wOgDzF+hDgEUa9DvcSo0K+ADcm9XAUen6NwNffxAmuedVqgVNDX94HNJEIJ4
	 iodskaLv0QtXBE5KOQidaRh/hPdD/monnCFPR1RSfsfM9MtNNW5xRS5yLQkiyeXqH31ck
	 RpGzL/7hQkYmdpeXrAA2CnIOgesC4vVPi9XurjV+G8G0whEkvgSeyZYyAx4BG+yXGFkEu
	 g8DeHD6n0OFl3Jrit8kgsZaaMWDm+6zlTCpBdgEtWppJzAATgiAq+8EPZDANMQ9vwQHz6
	 0Iz80AJCq6YMvFWcRIiwX3G4vh9VTxlMReOXPQqqPexXWpWHpx9+c3MhKpPcEomBaWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225615;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0yFvIakgRaIXjUsNxnppj7gN5AOMZf0hkeb2M8BnLrg=;
	b=IHpyIIzrJmIRyPbQhaNVgt093EiFm4kNGOdladZrhpT+r9+e92g27vpoKaClzbSzsq6U
	 5iO27EfGc3RFbrGD5Bmrz6OzBSb4zH7W1veZj1xj5KHJ9NFvRVAmJL/FJOwvPsa1XN+9z
	 U/+i5GcTlSQv1Quhkj5L51eoZE/Je0egH9Cz7XMngTYNO4+9zlkAS9DjkNByLlrQ7Tysj
	 FEeqNbFafekQqLcZxyBL+LRWOTDoBPGITRp2bd1GxfNSgIeBFG1cHD+zqEx58ddFw8qZ9
	 MB33nQL+AZ0gjx+yzJXptaHluhtvzVwzSUQYsuKCciJPNybRxYN9OGSACdxtf3te5CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="g3/vY8k7";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE650606A337;
	Wed,  2 Dec 2026 15:33:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g3/vY8k7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB7921F00896;
	Wed,  2 Dec 2026 15:33:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796225615;
	bh=0yFvIakgRaIXjUsNxnppj7gN5AOMZf0hkeb2M8BnLrg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=g3/vY8k72HnhBdKbocSNPU7FajbjQRo4wjZp4dZ5YxmUKPp+0qEMBFx8OkroDQwL9
	 EUPzSGq6he3vG2DopP4DDdQlDxqz3jHq4wOFG2Hv2IeW7BNyW3/4kb+fPaIs24XLjh
	 NGD0xaZaXajY7wJjOWfmeEpiBm57noiDowDPsLJO8bg5vJXso4e3eyFu5Q10ELXx2l
	 3EOOj+JR+3XbYeEHXOQYAloj/ueg+yKf/ajCM0LOeIwa2r9cGLudtehX+oTbczx3GH
	 eYEZiiMswW7q3iHiklOhVN8dSvMKCIhGcxe5TtEaiPv0e2ESB3ISEO348nPL0zxyCF
	 1wxUF1Qfj5Mjg==
Date: Wed, 2 Dec 2026 16:33:32 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Jiawen Liu <1298662399@qq.com>
Cc: Conor Dooley <conor.dooley@microchip.com>, 
	Daire McNamara <daire.mcnamara@microchip.com>, linux-riscv@lists.infradead.org, linux-i2c@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] i2c: microchip-corei2c: remove clients before disabling
 clock
Message-ID: <axA3zJ_0B-wRLxTK@zenone.zhora.eu>
References: <tencent_202F54A564BD43D13D24892EA0133020D806@qq.com>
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
In-Reply-To: <tencent_202F54A564BD43D13D24892EA0133020D806@qq.com>

Hi Jiawen,

On Sun, Nov 29, 2026 at 04:49:59PM +0400, Jiawen Liu wrote:
> mchp_corei2c_remove() disables the controller clock before removing the
> adapter. Adapter deletion synchronously invokes bound client remove
> callbacks, and those callbacks can issue transfers through their existing
> client handle.
> 
> Keep the controller clock enabled while clients are removed, and disable
> it after client teardown has completed.
> 
> Fixes: 64a6f1c4987e ("i2c: add support for microchip fpga i2c controllers")
> Signed-off-by: Jiawen Liu <1298662399@qq.com>

Please, group your similar patches in a series. I'm taking this
one only because Conor has spent some time to review it.

Andi
