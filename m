Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236561;
	b=qubDRJ++mL9PvZ33NjvKehAQ8UKt8jzl/mEUQtnMyA8Kw9N08vm2++/fpg10fxH/9SWt
	 7IfRm/jtmHaBnl5cCWnUFDNaE3XWoojpZVxQmS92Vj1iHrGPTnF+xwyepc4vZXoPBj7zO
	 pSID1iDk+OcuNItPWE2ewfFxmG8T4cxsmrQIM6Hrn1H75aSuMS5znelLtpKQph3Mny8Uo
	 9Vc//dA42LaM+9bodEQg0BdkI4YxZzBfV3u+N4iFree7jedVlyozMWjISjyz1FfmqpDKi
	 PEfzYm/Ut/2s5cVZFXFnpABoLFBMHV37wNes36JX0R0pX4Y0v7DyWaVuM8DnBObbxpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236561;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xWLYH+UnQkOjTop9DCAl7vJ4gCC4UJHLOeljGX1958U=;
	b=0Kl3qVIIq75/Gwg7uK63xToKXrROnmNlHzyVLSThhT24/aqfz5Ki+Iq1u9T4skjp7c7V
	 RulC6NeFhOs1vcEh+gr5j3Lt29PBlI6dt+8yj01uKXdZis/2XNENgNQ3/8hFKvcbf/QGd
	 WEn2wLByIAeYV2Ec4Da36SKumiNBxeBWNZRn995yqWvdbvZK2X+bY8Dqi7oFIVp92/h7b
	 /HxFidK+nRBweDYezjLQ7XZQxt+yDdDgc2jsw89y6eMumrkPX0hzMrV4gUetGAuVrIOrv
	 IKh4uf3yVF2YmLV4cIbTrf6EoSdbZhu8x7bnJO4kaU9deXKi0kjGD2w6cON5RI4h0AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=e0CiRYYw;
	arc=none smtp.remote-ip=115.124.28.148
Received: from out28-148.mail.aliyun.com (out28-148.mail.aliyun.com [115.124.28.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF1AE606A69F;
	Mon, 14 Dec 2026 08:22:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF1AE606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=e0CiRYYw
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797236551; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=xWLYH+UnQkOjTop9DCAl7vJ4gCC4UJHLOeljGX1958U=;
	b=e0CiRYYweSOhOGIaiAEUjBLBelLS5zCCkBpEZQAqiN2h0NRiC5X/yUWo5sxzuRTaZ94mcQSVBwdU1RmfDq4kzZ0AsE9ERraldd2e73C30Dru2KtsJmFLKkvB4U39RDicMN0vqroyCZN2608TSWz28ZwlkJfgZLjwXo0umzu6JDU=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1962228|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0349191-0.000897419-0.964184;FP=16646188359112320326|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037032112;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kNOjZH8_1797236550;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kNOjZH8_1797236550 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 14 Dec 2026 16:22:31 +0800
From: Guanglei Zhu <zhugl3@xiaopeng.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-i2c@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Liu Chao <liuc63@xiaopeng.com>
Subject: Re: [PATCH] i2c: exynos5: reject a zero clock frequency
Date: Mon, 14 Dec 2026 16:22:30 +0800
Message-ID: <20261214082230.52678-1-zhugl3@xiaopeng.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211101651.1859804-1-zhugl3@xiaopeng.com>
References: <20261211101651.1859804-1-zhugl3@xiaopeng.com>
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

A correction to the note below the diffstat of this patch.  It says that
the change was verified by compiling an x86-64 allmodconfig kernel.
That build does not compile this driver, so the statement was wrong.

The change has now been compiled in an arm64 allmodconfig build (zero
warnings).  The path it changes has still not been exercised at runtime,
as the note says: it requires the Exynos platform clock setup.
