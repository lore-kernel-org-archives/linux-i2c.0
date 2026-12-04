Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796351570;
	b=zolR6zvjsReJ6ZFvogDExyzC7zarXeifU7g4JQl/LmxaOU39vAXu6O1g92LkC1zhhZtX
	 IOEfWzwiqJPpoOslOxx+AgQDsy6qo2FD+UZkgJOjvUJrRf94ZXtKUau5SMv/JDly1ZGa+
	 u+L668Kmmd2HTGfjv7iPzUeeAaSGsQbmKMSZa4uUsuvqi341ni4b6KMINYXTnhZ1zGrA4
	 UtP06RIuwHB5iGh4Cv4a0kTvW4M0rJqeoe3DeeEA5e6pDoEbgCrGp7az6vJFwj7SRB+7F
	 sJLMC/6nhLC0RMlIprE2zvIiC9Cn3PfFdu9eSG3vAu4xpW30pnsmiHCey4hhlolKeCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351570;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=l5vZ4+p/Wr593gyedbDt/99R9BVZPwbam1YfqOTM+n4=;
	b=JFjKhlzvVnbuZRoTF58fQootYfZc3gq0POfDfHwUjVClPnR/B1V4MfMMpuxMPJ+3oqjk
	 +XKDWCz2Cqu3bzU4u0h8S0v7qimHjvB2MKWwzgah1P2x8inq7OJclGT+U30JgA1oV87cC
	 AF3QhO9mk8BAxA8S/nhLXu+ErBp+okMFEmduXd803ozB1Bbryb5oqur9p2zonbtWtynKl
	 BxnMBcBJ/M86yABX+OmpOMka3vc8+culrn6t+Azoa+LAlqhccifc6a5/rYzSGwPH5uCKE
	 OIoWctVFz71OtdPumSLJCQZihDpdiy1rHDkfQIuY+ofYXbASTUawq/0Ua1sFaaH5MiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fwgcuQXs;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0273E606A32C
	for <linux-i2c@vger.kernel.org>; Fri,  4 Dec 2026 02:32:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0273E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fwgcuQXs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=l5
	vZ4+p/Wr593gyedbDt/99R9BVZPwbam1YfqOTM+n4=; b=fwgcuQXsQ4ow8AdTAJ
	dO2FpS8B4lAHg5pS8FJB4KSWrhB44RQJ2+mcyeIIQkx90cZQy0s6a/9ibHc1SH0Z
	ivQHpfh9yTxe7syPGiExJ+4c8VN1nhXhQHLR3orA/LMIYTaU4iSYDI3u/tEfeTz2
	wGM1eN2OG/G5Gace2R1kNUhlI=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wAnLZYYJhJrQ7PfLQ--.39270S2;
	Fri, 04 Dec 2026 10:31:53 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org,
	Pengpeng Hou <hppiscas@163.com>,
	Jochen Friedrich <jochen@scram.de>,
	Andi Shyti <andi.shyti@kernel.org>,
	linux-i2c@vger.kernel.org
Subject: [PATCH] powerpc/82xx: km82xx: use IS_ENABLED(CONFIG_I2C_CPM)
Date: Fri,  4 Dec 2026 10:31:50 +0800
Message-ID: <179635151046.74470.3710088250720310471@163.com>
X-Mailer: git-send-email 2.50.1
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
X-CM-TRANSID:_____wAnLZYYJhJrQ7PfLQ--.39270S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uryfKr18KFW7Cr1xKw1kGrg_yoW8WryDpF
	Z3Gr4kGr1kGr4xJay7tFWUWrWUJws5XryUKa1j93s2v3ZxXFyIvFs5KF4DAr48AryIqw4v
	qrZFkrnY9FZxCwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRPEf5UUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7hnut2sSJhnjNgAA39

The KM82xx board pin table omits the CPM I2C pin setup for a modular
I2C_CPM driver. The later controller driver still needs the board's
open-drain pin configuration.

Include those pin entries for both enabled settings. Do not change the
pin configuration of other boards.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 9239c89bc9c5 ("powerpc/82xx: mgcoge - updates for 2.6.32")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
The original patch was prepared with Gemini. Codex assisted with this
review and revision (Assisted-by: gpt 5).
Built km82xx.o for the MGCOGE PowerPC configuration with Clang 18 and
W=1 and I2C_CPM=m. The preprocessed km82xx_pins initializer gained both
port D entries, 14 and 15. No I2C transfer was performed.

 arch/powerpc/platforms/82xx/km82xx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/powerpc/platforms/82xx/km82xx.c b/arch/powerpc/platforms/82xx/km82xx.c
index 4ad223525e893c0de15540db2b2c4d239d6d841e..2c4a80eef938bc4222ee8221b5a348af6783e8e3 100644
--- a/arch/powerpc/platforms/82xx/km82xx.c
+++ b/arch/powerpc/platforms/82xx/km82xx.c
@@ -106,7 +106,7 @@ static __initdata struct cpm_pin km82xx_pins[] = {
 	/* MDC */
 	{0, 13, CPM_PIN_OUTPUT | CPM_PIN_GPIO},
 
-#if defined(CONFIG_I2C_CPM)
+#if IS_ENABLED(CONFIG_I2C_CPM)
 	/* I2C */
 	{3, 14, CPM_PIN_INPUT | CPM_PIN_SECONDARY | CPM_PIN_OPENDRAIN},
 	{3, 15, CPM_PIN_INPUT | CPM_PIN_SECONDARY | CPM_PIN_OPENDRAIN},

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106

