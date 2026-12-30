Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798597023;
	b=rYLuKqWyiOtXIWUXHPvftLLwHYAtxn9KpxNjvRSDB1Gh4FNVAuEw6cbeTjlrNOJqUUuY
	 xK/F9x/jGCOEPfJwOyzCYqsg9KW+sht8IJa+y7q1nb3L2xtYnAnB3RP8zLUYKnCw3JFjX
	 IbdiGumJ+HCQgfIWwxPOqmYTcF9qyn7e6s7xAHIzEGMnHjc2dF4PvniijNo758gvQb40n
	 TOlIHmtkhUbZKvAjcIWnKb0P0SGQUZ3GDnS0fL+RrZFuE5k0k0ktIQJ2yiwbv2gKUksk8
	 dJCxtPDyPh6q0eR69v/1dmnUJdtFq4nzMiF9QodwgRpRHSF7u8tZP56xD4+lNyzX/Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798597023;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4i02GsqTreUCc/v7UvZJQoLs1kcU6TyaG//iVdZnLC8=;
	b=oyIB2zs3lHs+3/BLlvWIMov1BVFuQj06QsFZaCUkfZ5LlSdFl53AQvRpBr/zc99J+sgO
	 hvy1B06yzs+qZzV6UfOboALXSwUfxupBHhoxNkQmSiXwiqvMdx/ytVk4Ng/O53k6fmJtH
	 liZfMBmC2ZK0h73iChGYVhADBik5z71MRuFs9oHM/0Vov37h+ZQaIFR4ki2QL94g3nJjx
	 Wcp4JWAedog6DhEDzhcDTySOoxpto+Aru27UIdfVNfJbYHHecO67/YeMsUs15yQxfJfSy
	 oA5og2/f5GG6c8VfVomC3bZInkuHuXFKz9so1OrNBUFEYnlXJ1DX3+KcGf/RPNCRvlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=ydW2khkp;
	arc=none smtp.remote-ip=115.124.30.119
Received: from out30-119.freemail.mail.aliyun.com (out30-119.freemail.mail.aliyun.com [115.124.30.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 363EE606A31F;
	Wed, 30 Dec 2026 02:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 363EE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=ydW2khkp
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798597019; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=4i02GsqTreUCc/v7UvZJQoLs1kcU6TyaG//iVdZnLC8=;
	b=ydW2khkp04whuv2bHpdHXFKgmw2M6NnInJOrsp1P6eolDjfexI/eMkxs9jlQt7LZijMCpKZ/orqNAmAAnxd5HDPmKq93+hvUYRxs7TtS6kPh/+r5Ss06I9qOrHep2+Y3Bqt4TprjTnHmkCjl/sd+wvy+zTDFtCRr2v17EYeZ1gg=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R791e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038246;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=11;SR=0;TI=SMTPD_---0XJ3rkfY_1798597008;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XJ3rkfY_1798597008 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 30 Dec 2026 10:16:59 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Laxman Dewangan <ldewangan@nvidia.com>
Cc: Dmitry Osipenko <digetx@gmail.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Akhil R <akhilrajeev@nvidia.com>,
	Kartik Rajput <kkartik@nvidia.com>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	linux-i2c@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: Re: [PATCH v3] i2c: tegra: Fix HS mode clock calculations
Date: Wed, 30 Dec 2026 10:16:46 +0800
Message-ID: <20261230021646.95692-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-287952@kernel.org>
References: <sashiko-outbox-287952@kernel.org>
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

Hi Andi, Akhil,

Regarding the Medium raised in this thread about HS master-code SCL:
the 457.7 kHz and 412.1 kHz figures are nominal values computed from the
requested clk_rate, not the actual post-rounding div_clk. clk_set_rate()
does not guarantee an exact rate, or rounding down, so those numbers alone
do not show that the master code exceeds 400 kHz on real hardware.

For Tegra256, Akhil confirmed that the controller uses a fixed 208 MHz
clock. The HS request for 238 MHz therefore cannot raise div_clk above
208 MHz, and with the Fast-mode factor of 520 the master code is 400 kHz,
not 457.7 kHz.

For Tegra264, Akhil's actual configuration is PLLP_OUT0 = 202.5 MHz with
clock-divisor field 3, i.e. divide-by-4, giving 50.625 MHz. Both the Fast
request (52.8 MHz) and the HS request (54.4 MHz) round to that same
50.625 MHz controller clock, which gives about 383.5 kHz with the default
Fast divisor, again within the Fast-mode limit.

Capping non_hs_mode would change the calibrated non-HS divisor and still
could not guarantee the limit if the actual clock rounds up. The relevant
quantity is the post-rounding controller clock, which is what Akhil's
configurations describe; that is why non_hs_mode is intentionally left
unchanged.

Akhil, could you confirm these clock configurations and, if you agree
with v3, give your Acked-by as Andi requested?

Reference (Akhil's configurations):
https://lore.kernel.org/linux-i2c/20261126121713.57082-1-akhilrajeev@nvidia.com/

Best regards,
Jiangtian
