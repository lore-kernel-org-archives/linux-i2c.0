Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796446339;
	b=3/urRYf3fgpQ/q9xbRlr/YgWBYUUc6SYvdqvihW3XFICfKU4OZMbw9ZAf1ut/SUgQVnV
	 4kEd5+p5ZfkGLWe43TUoIXaHT/vXlj+X8DvY6iFQEvt6ZaLEFcaP+X7WIHvP0Vkbxd+yv
	 C7iSemDvmHh9AVpZA2vRgin5bjL+f6qpyFaKFWdng69jWCmKmkbX1BmmG8DN9ucp6yMrw
	 hZgqiIIHqbcpeW9s/Ck3auVOY+/XGrZI59VVkliu9bVzbXxhTDithvBRW5aaPFIsI6U7h
	 InvVzpuRyw0XgUgN1cY51nrGi/aQ75QO1MV8vaNAdYv55KvRF/BVtvpHwfSzbYrfobg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796446339;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TbtPD6E+M4Vp2joPDh9lOvF05RQ1twVW8eN6wCXAebw=;
	b=WlSiwsKZ9Uo2usSiIZgFpF/v5LW+cLBjWkHLhUxm42Qjsu42EIOjz6MvgrtYEZriQf5r
	 wZe/JR5d7AH6rkNScF4vo6mT092Kz0Lu1eanx90w1G092exU1Hh4V4DenWZsEP+tMTr5+
	 L8SUAYCucT7nk5/LR4qea1L/wlX9K4IZa1/lR968rbdbqkii1xVd9hh/e8JwQ2gA/tj5c
	 eJ1Ecxk4AFYXQBJZpNe5F7GwCKa7tQRz9Drpgp9N5cmFMz4QgFJleWwAohIQ1BA7yKKfV
	 NNQ0q5I9jqYVWqUpSswl8qHfnxfm8JLZB0FS3knOHKjH3DEPPZg7zBXelUKUcjKoAmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=xFQQIcUr;
	arc=none smtp.remote-ip=115.124.30.112
Received: from out30-112.freemail.mail.aliyun.com (out30-112.freemail.mail.aliyun.com [115.124.30.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6AA8606A32F;
	Sat,  5 Dec 2026 04:52:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6AA8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=xFQQIcUr
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796446329; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=TbtPD6E+M4Vp2joPDh9lOvF05RQ1twVW8eN6wCXAebw=;
	b=xFQQIcUrm/uDMfPQGskRfUMHFFIf3cxZGuRPaU7aM+SnRrhYjY8ij/8dW0ZRNYtamfCVDePPQ8YcvUs+MnFsm2wRN4Q16GFCJNQs9AFEbzDa6BRUVFASuvVufGmbpCEt3qrMNdkHVZMAdLgUE2xXTKdO1oSnKCHsVZZ4a0qo0v8=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R201e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=10;SR=0;TI=SMTPD_---0XGImKzb_1796446318;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XGImKzb_1796446318 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sat, 05 Dec 2026 12:52:08 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: andi.shyti@kernel.org,
	ldewangan@nvidia.com
Cc: digetx@gmail.com,
	thierry.reding@kernel.org,
	jonathanh@nvidia.com,
	akhilrajeev@nvidia.com,
	kkartik@nvidia.com,
	linux-i2c@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	jiangtianfeng@linux.alibaba.com
Subject: Re: [PATCH v2] i2c: tegra: Fix HS mode clock calculations
Date: Sat,  5 Dec 2026 12:51:55 +0800
Message-ID: <20261205045155.1615215-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261127014842.412581-1-jiangtianfeng@linux.alibaba.com>
References: <20261126051207.3099199-1-jiangtianfeng@linux.alibaba.com> <20261127014842.412581-1-jiangtianfeng@linux.alibaba.com>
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

Hi Andi, Laxman, all,

My v2 posting is missing the change and validation notes that I intended
to place after the `---` separator and before the diffstat. I am adding
them here so the thread records the exact scope and test boundaries. This
follow-up does not change the patch.

Changes in v2:
- Drop the v1 non-HS divisor cap and keep non_hs_mode unchanged.
- Calculate the non-HS multiplier before programming the HS timing.
- Program the HS timing and use clk_divisor_hs_mode only for an actual
  HS request.
- Keep Standard, Fast and Fast+ on their calibrated non-HS timing and
  divisor path.
- Adopt Akhil's smaller approach and include his Tegra256/Tegra264 clock
  configuration data. Those values are not measurements from this
  submission.

Clarification:
The v2 text says "202.5MHz/3 = 50.625MHz". The clock-divisor field value
3 corresponds to divide-by-4, so the arithmetic is 202.5MHz/4 =
50.625MHz. This follow-up only corrects the wording; the patch is
unchanged.

Validation:
- Signed commit: 2c503d7d0c6bc62193018545f8a93bc1bef7b77a
- Tree: 4f8bda247961e91b9b3f2385be9c5419ee7fcebe
- One file changed, 7 insertions and 3 deletions.
- The final signed patch passes checkpatch with 0 errors and 0 warnings.
- Reverse-apply and stable patch-id checks pass against the signed
  commit.
- A complete ARM64 Image build passes; Image SHA-256:
  868b7a992e9d4a5a273c1d2aeaa6664a2eb8df0c0703cd34d6c29e667920fb26
- An independent static review of the code found no remaining issue.
- The 400kHz and approximately 383.5kHz master-code figures were checked
  arithmetically against Akhil's 208MHz and 50.625MHz configuration
  values.

NOT_RUN:
- No Tegra194/Tegra256/Tegra264/Tegra410 hardware measurement of
  div-clk or SCL.
- No oscilloscope timing, HS protocol, PIO/DMA, peripheral access, error
  recovery or long-run testing.
- The build, static review and arithmetic checks do not establish
  hardware behavior.

Qoder, an AI coding assistant, helped verify the archived v2 artifacts and
draft this follow-up. I reviewed the final text.

Best regards,
Jiangtian
