Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798179681;
	b=Du4gp8beZbKZtvRbAdehWQbIOaGfOVE9zBzs4FbSp2X5UEaFsOCVpKTQZ4ZwlyTE+7hA
	 mPcviTtywrXRC8GmgKYIFUoXYJUZLczmsVl1GpDcpgiuWxk8cEfV3JzagYob41r38BN6Q
	 8CaJJfAGg7UVt1XR9Y2gIGD9AdP0TilhgmwzumJrqR/6po76E/OVM0fKNKQrI9/NsEwy0
	 VJRXs26yE8EwODiNohr7d1K5K+aW6wERn1YIxT0TyWWHHd5tjObOesHGNVQJRFrW7kBj9
	 KA6DVXtyRfCTt7UUgBb7FAyMV88dSlB1kQ0CQB0QwVp3VW2+Eii2TniSWXQHpkJgnGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798179681;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=R6xNv8RpZwMa60AP0O3dQ8xTxYMGB405XRHlT6Cg/nM=;
	b=3X+8sEPZmi3/+ZYK1F0sF2O/WZaxlis9Fo2MOLZHLR+NO5Y9bavMAg1QOg1GNUe5Fs4Z
	 q9rngmvwzZ9XGGBK03mZF9GjN9agX0RmT5dUwg+ZhUF+rdFBUvROV5j6kMZiCGul8Wp6W
	 a/rmcedC6l4F1awZNEt7E+D1euCXMo0gVKNI3aWrrTcCwCafotPDcw5MSPgnLaaqADF/3
	 Giw1+d76kdxCLZ2FxZGE54M6a9gH4seF2RFqKL8/6A9M+vm5eotYnFy1gAbXiLzI03GwM
	 xh+on0XlvuygMjw7AmPn9zr2P+bt0Kqq1BS4vC4jhU9vdpNNzSgp1bthRbKrH1WuWmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=RZ3PKDBN;
	arc=none smtp.remote-ip=115.124.30.131
Received: from out30-131.freemail.mail.aliyun.com (out30-131.freemail.mail.aliyun.com [115.124.30.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DD91606A320;
	Fri, 25 Dec 2026 06:21:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DD91606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=RZ3PKDBN
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798179670; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=R6xNv8RpZwMa60AP0O3dQ8xTxYMGB405XRHlT6Cg/nM=;
	b=RZ3PKDBNAehkvUiKdHlZBz7vCMZQVOV7cB+NecQFGBFzKniAJU3V7K+H1E3BYX4DUPWopLAaigB5Uo6+Y5fLLTimS1e4aFe74EYUqWDLRQyeTcpSpmMJOCfMoL6AAau+0D6Ey5a3cFkH+ymlnYRD0dA2w+eKTWzOt/Zh81VsA90=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R861e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033032031034;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=11;SR=0;TI=SMTPD_---0XIaw8Oe_1798179667;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XIaw8Oe_1798179667 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 25 Dec 2026 14:21:09 +0800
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
Subject: Re: [PATCH v2] i2c: tegra: Fix HS mode clock calculations
Date: Fri, 25 Dec 2026 14:21:06 +0800
Message-ID: <20261225062106.112710-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <ay0IFWs-WAvxpvJ5@zenone.zhora.eu>
References: <ay0IFWs-WAvxpvJ5@zenone.zhora.eu>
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

Hi Andi,

Thanks for the review. I have sent v3 as a new thread rather than in
reply to previous versions, with Message-ID: <20261225062052.112463-1-jiangtianfeng@linux.alibaba.com>

It addresses all your comments:
- the redundant enable_hs_mode_support check is dropped and explained in
  a comment;
- the non_hs_mode paragraph uses your suggested wording;
- Link: is removed, the AI assistance note is moved out of the tag block,
  and all tags are contiguous.

I have also cc'd Akhil on v3 and asked for his Acked-by, since v3
supersedes his November 10 patch ("i2c: tegra: Use non-HS timings for
clock divisor").

Best regards,
Jiangtian
