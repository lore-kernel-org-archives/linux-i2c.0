Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267810;
	b=p1eXDB+E7mbf5DKAKh1XY8M3oiX/9Q2ukZKV2flG0dqihtwEF2kp52LmIDrWtKJbYbOA
	 GtVB/gULTUdV14LTze31mAfADCApd9s7r3nVkC8toVUyq/CemPYookKjJKrNqDO+WxDBk
	 SfmCIX/gGim5egc8r9886jM+EbY0L+5HcC+kbqVWmfb+i+PAWu5V2Vkv5bgFFHbPdtphY
	 UAiLSd5/Us4L0z3ti8HNTANDS72Y+V9jR9G/ORA3jpxU0074LhRgJaPRUmyJWTaQleklq
	 CaRKVlN7EIibTb+S0q4NifRU8tZIk33KxpIIX+wENZR8cKtEnU8bl9ej8wgGTWbaXKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267810;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=NcoPcX4Ln+mVtOMavd4BYcci+1kJMiNyJnjoEOG9MX4=;
	b=3ozLU5UqgZV5aB9tc3h4wvaP8MoAWtGDg71W2Cymo3H7u1GsJd1nh+UOAPYVgvNlNzye
	 Koc7iePbU8/3L++XqZFfmcmB1hGwN42hLW7/lsAPxWxDpsxac3hbPd+yKunzhUH3vr97k
	 gIItjHuSKVdlxasfEm6OSDiiDmcPEn9I//zLesdxorD5Bl15mdiruetss49+bDahI8jHz
	 yWpVitX+Kvnyyxlsqk7P0aSFlDiPp+8MD57ijpFK83fU4dIVVWddzci82JfSg7yGwI7pQ
	 483VEdkEtBiqzySnBF/27vRjrX89fMOLHth2XuYx1+DEuE8hrTQmSQq+zgAQ5NS5WXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A83DD606A33F;
	Thu,  3 Dec 2026 03:16:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A83DD606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from localhost.localdomain (unknown [111.196.243.141])
	by APP-03 (Coremail) with SMTP id rQCowAC3wZIc3xBrZF9FAg--.1456S2;
	Thu, 03 Dec 2026 11:16:44 +0800 (CST)
From: Pengpeng Hou <pengpeng@iscas.ac.cn>
To: Fabrizio Castro <fabrizio.castro.jz@renesas.com>
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Andi Shyti <andi.shyti@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	"linux-i2c@vger.kernel.org" <linux-i2c@vger.kernel.org>,
	"linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] i2c: rzv2m: fail probe on reset and runtime-PM errors
Date: Thu,  3 Dec 2026 11:16:42 +0800
Message-ID: <20261203031642.49618-1-pengpeng@iscas.ac.cn>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <TYCPR01MB12093CE7BCF79C0226A971ECAC2A82@TYCPR01MB12093.jpnprd01.prod.outlook.com>
References: <20260830140709.28745-1-pengpeng@iscas.ac.cn> <TYCPR01MB12093CE7BCF79C0226A971ECAC2A82@TYCPR01MB12093.jpnprd01.prod.outlook.com>
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:rQCowAC3wZIc3xBrZF9FAg--.1456S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYs7AC8VAFwI0_Gr0_Xr1l1xkIjI8I6I8E
	6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM28Cjx
	kF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI8I
	cVCY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z2
	80aVCY1x0267AKxVWxJr0_GcWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IE
	w4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JF0_Jw1lYx0Ex4A2jsIE14v26r1j6r4UMc
	vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACjI8F5VA0II8E6IAqYI8I648v
	4I1l42xK82IYc2Ij64vIr41l4c8EcI0Ec7CjxVAaw2AFwI0_JF0_Jw1l4I8I3I0E4IkC6x
	0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2
	zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_JFI_Gr
	1lIxAIcVC0I7IYx2IY6xkF7I0E14v26F4j6r4UJwCI42IY6xAIw20EY4v20xvaj40_Jr0_
	JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcS
	sGvfC2KfnxnUUI43ZEXa7VUbKsjUUUUUU==
X-CM-SenderInfo: pshqw1xhqjqxpvfd2hldfou0/

Hi Fabrizio,

> Did you use an AI tool to generate this patch?

This came from static analysis; the patch preparation was
AI-assisted. I don't have a result from a RZ/V2M running the matching
firmware. In particular, the shared reset isn't under Linux's
exclusive control, so checking the API return alone doesn't tell us
whether aborting probe is correct on a working board.

I'll hold the patch pending that evidence rather than change probe
behavior on the strength of the static finding.

Thanks,
Pengpeng

