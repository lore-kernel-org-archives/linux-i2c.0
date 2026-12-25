Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.110
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798179677;
	b=bX6sakFxkqnPjzUrrDMejRlg1kRrkfA6+2O6Zq/ABSS0Qws3qicnw9a5DmTusAEK/2FB
	 3A1aw1iFqbvzXue6PFXodJXAA8J5Lz0qJlfpjcHnMT//6e5OBJRWm6vE7U9VSuumihc5+
	 Q1YcNcIPiU73z3knlTwvIifJULHzHzqlVrYeytqWw4XSty57hEHclSMh9N97vktQKhstF
	 t1ApI/1RGMhbDtLLzuAPiiV3PjKAryrObWLNLJAe7z+Dc7IAU0MBP2kL0Qs3KXl+OMOEY
	 YazgUo0qOdgbNHFHted6MSyWkxwdgHfwzVmnJSQRJBIuAhQ+7dDTsEvj1VeZA/4Ka8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798179677;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fhNLbyQPpMYK4PqsMmFK2FL2FEfkAMx468NtBjrBAc0=;
	b=EzPJ8NZrjvukB7duM0N3XeBboE6nk9JeFFjJwWXcXoZcj7BsUasc5Yy/g0sEryKgH1gO
	 VZ5J8C1E5XRzr0rWNKIxC97PIBnyyOBo+tTt8p7wfkDq6kzerqS4sgrYylvF01srAhMf/
	 Us3LGURlOEu2uRxxW5d4zQPvirMQufYowXiZdHCSM6YIR8/eWiHpZj17vpfl3Sfe0L4F+
	 CEKq0snayDpQyxtQ39N/sqZahplzcbvHIM+0+qJ8HDq0lNFpSBH5Qpj1v6VamUFPKlcUK
	 0dpNOBRd0kunPhOAz3k8+m5/MWYTDK2dAemA+XBMOSZKywfXJtog2JrlVOsDZucS+nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Bvj0EBa+;
	arc=none smtp.remote-ip=115.124.30.110
Received: from out30-110.freemail.mail.aliyun.com (out30-110.freemail.mail.aliyun.com [115.124.30.110])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D62D606A31A;
	Fri, 25 Dec 2026 06:21:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D62D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Bvj0EBa+
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798179666; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=fhNLbyQPpMYK4PqsMmFK2FL2FEfkAMx468NtBjrBAc0=;
	b=Bvj0EBa+bYs3WIKziqg/M5KqzQZq+E4jvmqMMDZmby2ROFdXv/55StM/YDZS2UdY4M3oKwvX181WlVVyyl6Ry2Ek97i6YL68yWD+/q4BWWkko97Un7EVc8+vg1hPwLQKNoudHikcLlCpwP/N8Jz2CCUNyB2k0nglJlM6I0VFsLU=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R541e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065140142;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=11;SR=0;TI=SMTPD_---0XIagi3Z_1798179655;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XIagi3Z_1798179655 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 25 Dec 2026 14:21:05 +0800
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
Subject: [PATCH v3] i2c: tegra: Fix HS mode clock calculations
Date: Fri, 25 Dec 2026 14:20:52 +0800
Message-ID: <20261225062052.112463-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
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

The HS mode support overwrites the selected non-HS tlow/thigh values with
HS timing before calculating clk_multiplier. This makes Standard, Fast and
Fast+ modes use HS timing with a non-HS divisor, while HS mode still uses
the non-HS divisor. The resulting div-clk is incorrect and can produce an
out-of-spec SCL frequency or make clk_set_rate() fail.

Calculate the non-HS multiplier before writing the HS registers. For an
actual HS request, use the HS timing and clk_divisor_hs_mode; other modes
retain their calibrated timing and divisors.

Keep the non_hs_mode divisor unchanged, as it is calibrated to ensure
that the master code is transmitted within the Fast-mode frequency limit.

Qoder, an AI coding assistant, helped analyze the issue and develop the
fix; the author reviewed the final change.

Suggested-by: Akhil R <akhilrajeev@nvidia.com>
Fixes: 978b3ccbbac3 ("i2c: tegra: Add HS mode support")
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
Changes in v3:
- Drop the redundant enable_hs_mode_support check in the HS register
  condition and document why bus_freq_hz above I2C_MAX_FAST_MODE_PLUS_FREQ
  already implies HS mode support, as suggested by Andi.
- Use Andi's suggested wording for keeping the calibrated non_hs_mode
  divisor unchanged.
- Remove the Link: tag and move the AI assistance note out of the tag
  block so that all tags stay contiguous.

Links:
- v2: https://lore.kernel.org/linux-i2c/20261127014842.412581-1-jiangtianfeng@linux.alibaba.com/
- Akhil's earlier standalone patch:
  https://lore.kernel.org/linux-i2c/20261110162300.3834584-1-akhilrajeev@nvidia.com/

Akhil, Andi noted that this patch supersedes your earlier standalone fix
above because it also uses clk_divisor_hs_mode for the HS clock
multiplier (following your 2026-11-26 suggestion). Could you review v3
and give your Acked-by if you agree?

base-commit: cf3cc1e3da3a03aed56b09fc91d9667aad103e89

Validation:
- checkpatch.pl: 0 errors, 0 warnings (with author DCO Signed-off-by).
- ARM64 defconfig W=1 build of drivers/i2c/busses/i2c-tegra.o and complete
  Image build both passed (identical code tree).
- Exhaustive/boundary control-flow model (140268 combinations) confirmed
  the simplified branch condition matches v2 behavior in all cases.

NOT_RUN:
- No Tegra hardware measurement of div-clk or SCL, no oscilloscope
  timing, HS protocol, PIO/DMA, peripheral access, error recovery or
  long-duration testing.

 drivers/i2c/busses/i2c-tegra.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/i2c/busses/i2c-tegra.c b/drivers/i2c/busses/i2c-tegra.c
index eb58dcc2cd93..084d551cc05f 100644
--- a/drivers/i2c/busses/i2c-tegra.c
+++ b/drivers/i2c/busses/i2c-tegra.c
@@ -975,8 +975,14 @@ static int tegra_i2c_init(struct tegra_i2c_dev *i2c_dev)
 	if (i2c_dev->hw->has_interface_timing_reg && tsu_thd)
 		i2c_writel(i2c_dev, tsu_thd, i2c_dev->hw->regs->interface_timing_1);
 
-	/* Write HS mode registers. These will get used only for HS mode*/
-	if (i2c_dev->hw->enable_hs_mode_support) {
+	clk_multiplier = (tlow + thigh + 2) * (non_hs_mode + 1);
+
+	/*
+	 * Write HS mode registers. These will get used only for HS mode.
+	 * On non-HS controllers bus_freq_hz is clamped to
+	 * I2C_MAX_FAST_MODE_PLUS_FREQ above.
+	 */
+	if (t->bus_freq_hz > I2C_MAX_FAST_MODE_PLUS_FREQ) {
 		tlow = i2c_dev->hw->tlow_hs_mode;
 		thigh = i2c_dev->hw->thigh_hs_mode;
 		tsu_thd = i2c_dev->hw->setup_hold_time_hs_mode;
@@ -985,9 +991,10 @@ static int tegra_i2c_init(struct tegra_i2c_dev *i2c_dev)
 			FIELD_PREP(I2C_HS_INTERFACE_TIMING_TLOW, tlow);
 		i2c_writel(i2c_dev, val, i2c_dev->hw->regs->hs_interface_timing_0);
 		i2c_writel(i2c_dev, tsu_thd, i2c_dev->hw->regs->hs_interface_timing_1);
-	}
 
-	clk_multiplier = (tlow + thigh + 2) * (non_hs_mode + 1);
+		clk_multiplier = (tlow + thigh + 2) *
+				 (i2c_dev->hw->clk_divisor_hs_mode + 1);
+	}
 
 	err = clk_set_rate(i2c_dev->div_clk,
 			   t->bus_freq_hz * clk_multiplier);
-- 
2.47.3

