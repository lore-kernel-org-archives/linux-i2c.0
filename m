Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.6.130.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797216711;
	b=viDP9vSL3jgdNjX0rIbhmbcijgwZzaIlc/+FTM9JuqiA2ayfAKtsZdS5rx1xTM2SNV3p
	 MBbx7h/OVRLz0Yt9/WFGuqx+SinPy1OtHZMqvLPRYCRAb9nZRIY7oK/lc6xzxYLkTJral
	 bKId+Iizs7HohRZqGfol8630I3g5amaRCJMCrISoSReg9klvvrKC9xScR9wlKryT0sFIP
	 R+KWUuLWMKo8++awbQ4Zqd4yiDUSm3HqudLB3ehVf0DQUOlxB619xEypYnoodJ+zLzNtz
	 U0cyc2Ba9+gNbbeaCyA3UD3pDiP03T5xn63pdW+6yDDrZck8jbqjyPiJhIhxBr5SXSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216711;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version:References:X-Mailer;
	bh=qbPgX4DbMeHb7Ol1LR9v+4FJ0Bu7YEOFLFD7dDizh9Y=;
	b=1L0Z3BwTtWJJBBKwHJeSrw3lLNkfU7KMVCaUKv9XXKcaFwa1tBdkPzsE/QHnyllFU7Em
	 OVVNdO+YDEpyDkSm+UgbAQvx6zb538mCsmbLqQvDTWZzNfRiuy33x/5qGhbL/0uETAZ/l
	 aGSeuWNVtd0x+xI38SH4pbsfEugwrYYebCRgcUQ0viI19TjjbEiTBJI6+45125itRVO9J
	 VH5P6Ye9OWzDcpiO/i41EqcaeVBk+UXgBLaUUACM0iwE/e/DnmLGFgrp9gH49pzxDrSs5
	 KtQUpOhOTPFDl7NkeLrDXIKYPLrHDXNN/7TEzp0IvItAnvpNxZpz1skhii8PG9xLqyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=bKy3WwT4;
	arc=none smtp.remote-ip=74.6.130.122
Received: from sonic316-12.consmr.mail.bf2.yahoo.com (sonic316-12.consmr.mail.bf2.yahoo.com [74.6.130.122])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30EE0606A31D
	for <linux-i2c@vger.kernel.org>; Mon, 14 Dec 2026 02:51:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30EE0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=bKy3WwT4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797216710; bh=qbPgX4DbMeHb7Ol1LR9v+4FJ0Bu7YEOFLFD7dDizh9Y=;
 h=Subject:From:To:Cc:Date:In-Reply-To:Content-Type:References:From:Subject:Reply-To:Content-Type;
 b=bKy3WwT4T5zN7e3lQFnLGN6+VdrdCgCuN+fRcBkhKYZ7DLbDoMY9XJN+kXjry1eLxkNxSzzY41K
 Qo9l5xvSnuiHSM5MQDZNWqSXlgALUXWV5Cvg2otIzYoRnqCjDWh5xt0Kx6GCAju2yBt/jJJnczYxK
 Z+TPrv8TwdcGZInD7hdMj6tRhI/1ciraJ+ACQAWOqvvkHcA3Hf6JEQt2G4NDz+SgxssLOWNTT5vcs
 bTsFPwwklmvcR7X9NP7vqKUY79zWTSWFxmwEQId3/ocjszJXGpyag5HjHEA6xN5iO2ptod1ESMQFN
 mL/+me5tiL2V2Cyd4po46o9/5p++bFrZ5p/A==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797216710; bh=gfxNC9zlzM5HRLWyxTEL7k8d6x4RMqcAcyw9+sP0T+2=;
 h=X-Sonic-MF:Subject:From:To:Date:From:Subject; b=ky6RcF4A/GtoJqExdKKL/5Bc38K
 5eO4hg2dSr25Z279fEe3TLBujyDLWxK+rRYcN27JQJC0R+wciDyrlL3J1IMHuca11D+hPptt1jHyT
 gIKwyK5/YlnRDCujG4XBxyFs7t/Ymy+szcB+qVa+NcSA/IKZqgbIckir+c/6agSV3cAyn8oorrl3m
 ZECvBOzdDjB33M2u0GgeGETWn+I5tuVHi46o6IJUWhNDrPfds00rLJI1XmYD0m2suXDGU3U+ZY2h9
 uvWy5pvLWo38exJWta6tukFyC86zX3ZBwmVhDG/MWiC1AKBSy8eEY+HvQ8S7EV1iFjFqHLlCRqIkF
 3wNbPvg==
X-YMail-OSG: 2my6e2IVM1ktP2QJsqoIWTHYION9zZvvQLXjmR1f17gql8690zz51gsPULFXIZj
 9s6QdzrH85c.Py1CpstyYV.gW8szBrrGCns2Kkqg7PONN593NGog2gpAqodbhQvpXkJId77J7Hbr
 4kYVhqVJkdfwSdUBaThXJlZJLWWYlglyStxyTmczpxfN0UVtKcSpat3TA5mNNQwjr87JFU_cuMXk
 xDm3Fvfq0gQ20eI7UXx6KspH213EXjinkuX2UOs3bVaP515YvWAVbhntgtAAVGi4hj7WzGwz7npW
 Vkz6AoP9xmBPZ._nmwZBNqHzSxJJsVF6a4yiNKb1qeh4k33azpWA43Ma2bmIOGgiCSB2twe2CRz7
 onZnBisZxnN6S4Pr8pfQq.elCOGG1sHA8uFdms1cdmyyGKzNClKzPsTfGYfxWaY7Red0WAYvIfld
 T.GPjVVpTLaUrvohOQfTGJNCkMfiH7pMrny9tsKtQ3O7YOgSNGpA8xwO_bF4Xtn0BJFtYfK7B9iu
 mOj.l9nfPnnaAgMC8IEX_N48HGE3dCpjsLhnLfYMDhwkw4Xd7J3T_EyVbCVsM7eX_uNm1dgeOht.
 b4kgeyJj98rTywVpGdvvtdAkzY5Ck86PBqm7PKpCikqzZQ9_wbpqDWJReyGS3H0SLvxvLdkSVIKg
 bEBTnOQgT1_F8X_kYC7jO9zdmf1cUdbyWLNQobTAJ7mrShZJ3rIl87FhuUcStDEz6jibmVwEr1CM
 p4vqwT.3DI2lx3i3gofQrC5XNHSJmldXUz0k9tyKGX7oOnd_JkRUaQYnXb.YrxU5gDHg_H6VGKo5
 K13PXlmjCAumRLR5rYK0OdgYyXq77IUeaw.8ahYpWMVnObPOkBCcwsQiFD3OCysWFwjTNeeIJs9H
 e6L2WqtZygMzmoAPUsUBYWV4msA3nm54XL.VoCj68.OdYOYlYOfaFIQnQl8Wc2XBPNAhmT18QSPp
 bEhfhTKTAES4K1QNFusAb00607s4amHbxo.HC7P95AGGR.TuU858TxSojvAvelsOOVna2OX6rwkw
 hhVt7HhVhktXlx4MMnRYYrY_uZBDmDm2EOu6bP7DWgVyV9oBb.JKuX.q0Coptt73.CsapYHrRgw1
 K4IpRzSHZnpFVeayNjYHTt9yrWv0ItKSZdKF3d_OJbaBAqawr3uHN_QrE7Czfqdnvb9agT_hNfxF
 F1jGg2B8g5dTxRlmMl1t.JOZlGYUaMRVnzNO42UdIVKB.FR9HS8F7qBrQrjvzpBaRGZeE88JWt8n
 QobTEEKPI9Bipcuj09ZsPIfwcU.sZtEzdIvay7UCjkt39IEEmr3T7pPeyvqIeHwFD09t87rPf5Vj
 sKpcfQs6tMCUt4g1hEQ0oKygnD1UKnhz0qDOaghUq9Pw8fq2VkmsaWhTu0WH0zs2UcBzqdN0fE9w
 7ukIwDra_XJt7Qc9rB73CuLnPMjvzzlAyxP4Hld_um8GTG3hcV9xPahpEJb_HIjiCs_p8tVDr3w0
 b9i2pDcsxlM6XAyChAyd8M2CVVfHHp_UwOfkomYxQih2vet0y_cHN6d07cWrn6Swnw.scVUszmXE
 FSGwdcfpYdDqptj_sWvPcNmR7XxCihL0oDHJPZE2KlDqSbYxjrB1dscED9TIh1Flvteihopxy9nP
 H6zjFjxKnO4PAfq.Tbg3JNYWvGGE6qZheMZ983dIi2O4hMogubrdeoDKSjP7hbkvCW528hXQmJt0
 4EZCnVrW2mv598OZD6HLuq_6XkncX6kySZ7YWtrpJb.CP_CIKghZiuQYo77.078L60b46_3xiMKH
 g4ncm9wgDU6tMUBOT.FIbzbq3BriahLiDiPNx_UzmY20Xx7Iu0PuIxlE_rPc7ddqtTXiLH.P_Enz
 KLGcubc0hU7yfXoen9MRc0mVhUJaRzWEJxrQBgYfXyJSpP5kHbfwDhBlRbvij5bs_mIKluHO6IYW
 oE45C15OczQusd0DWwVvSnTQAJMNQJpJk5RKYDQD2eNeJ3H2LmIGuJnmYcKjuOLyyYpi6875TwqM
 0_HnF18eTddmOqEW2mBOhb0_coNLyihrEYRpjytpEi9ogvMi4itBK2iAVIZGnrPWBSZDuUkxObq0
 VoLOEKGfYBRUy14yld24MGzXpNjsfAU6L4QO8CJ1kwYuMgKHX6lt.YA7b7WbjlaiHdbaFuUE034V
 JqJLEkA6nWA3QnOwHXvjT1VhvUFBw6xJJDjx.ZrEhPB78ClKFiei0EPcl9wqtuCJdM4nrLCkJl8M
 abIKJSLXwH7IBkq.JO3n0nOx21wW.6StOI05lH1yd_GpZ
X-Sonic-MF: <sallysocial-int@yahoo.com>
X-Sonic-ID: 51e25906-8061-4496-946c-07c84162e6ae
Received: from sonic.gate.mail.ne1.yahoo.com by sonic316.consmr.mail.bf2.yahoo.com with HTTP; Mon, 14 Dec 2026 02:51:50 +0000
Received: by hermes--production-bf1-8768df57c-7twgm (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID ccfe7b8257e41d8e967b6bed5e0202ac;
          Mon, 14 Dec 2026 02:51:48 +0000 (UTC)
Message-ID: <70b488749d319d52a6c7d32bb8179503918189d9.camel@yahoo.com>
Subject: Re: [PATCH] i2c: rk3x: Do not sleep in atomic polling transfers
From: Sally Haj <sallysocial-int@yahoo.com>
To: sebastian.reichel@collabora.com
Cc: andi.shyti@kernel.org, heiko@sntech.de, jensenhuang@friendlyarm.com, 
	kernel@collabora.com, linux-arm-kernel@lists.infradead.org, 
	linux-i2c@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	stable@vger.kernel.org, wsa@kernel.org
Date: Sun, 13 Dec 2026 21:51:47 -0500
In-Reply-To: <20261127-rk3x-atomic-transfer-fix-v1-1-076c94c07241@collabora.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1-4 
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <70b488749d319d52a6c7d32bb8179503918189d9.camel.ref@yahoo.com>
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

Hi Sebastian,

I tested this patch on Linux 7.3.6 on a Pine64 Pinebook Pro (RK3399 +
RK808) alongside Heiko's rk8xx poweroff priority patch
(SYS_OFF_PRIO_FIRMWARE + 2), using Debian's kernel config (without
CONFIG_LOCKDEP / CONFIG_DEBUG_ATOMIC_SLEEP). System power-off completes
cleanly and silently with no regressions.

Tested-by: Sally Haj <sallysocial-int@yahoo.com>
