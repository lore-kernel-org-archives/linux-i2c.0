Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796122016;
	b=C0m4dVuYj1wZF99HaI3QL+mL4KgJQ8U/tASZ7gsaRrnHBgQxrg1kRkN4uEcoDfcXMuc/
	 MVr2+Igaz59oP42rmKw/NsX2swGpHwEgEE9UTioahKbzPzOhoxYyIOf4gzNVbppjQ+WPp
	 8q6F0xiBnfxibdrpW28QXoeOcjzE33HAYUZWJlEgwbz6oS8e20J/a4T0Kq6izqwqQJjLU
	 zd4PlQvMyWXaAnHfPKIghWDAfRoq6Ix+DYHlIQTf8ttbSRNiopz4oKgO/1oCJNl32o4sI
	 /rl/yfWXSWcPGIM2pbsxtz0F01THdNgWYw3nAk73N0MS0E9KOiBVFY8dVowp6/NIwfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122016;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yOGMvjptEP8JuaWQB2cz+Jy1W+jF8Cs0NT/GMvCjO30=;
	b=VTMd5ziZ3KixQ6YC41jFgnNhF6tngEVeCnIRgpCF/9OYdrV4bTH1J269yuRXTq0iYHWd
	 ZoBZ/IhCKN8pWr2TQQU2m+94CmN7OFTVM6uAGOUL6Jm5harncKGoZ0r6Y5kcAh2v5Xyll
	 qRbNa7VaNxSIsRIT1ubTc7lDsQvtIPY1rbVfJStoJ+CyLS4kahUVOoVYfzXiISvqENEkp
	 YYkIJ4XjGYibOQGO3xGxF/FzmQiXUQ/g4vL/raJnv5tE6yEYHrDeDudw6gietV1xWs71F
	 arY/jjeN67LkT2NJJrahgcuYvfRl0/IcRhO+TXfUwJ4avfYK5c1hpGeDXsTzlE1OEPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C+H87b9u;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D28C606A332;
	Tue,  1 Dec 2026 10:46:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C+H87b9u
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796122015;
	b=wDxaqzw4m/DEPKXQF3iFqv10Vh18Zuxgev256y2bj2CmYz8BvdOEbjDfSSKQcF71PIa7
	 BukeEgmUqjlHsc4Sg4htK/D4qhPiQF9N1A7BsF1nKgR5Rui5lSe+g2jE23/82phagUrNh
	 S6ZP8YSHSwHyV3Ssu5T4Ki/afUJHP8zWMjpcDjgvduj675frkrpnPLqWtwYHbZdoy/Kmm
	 UJ0Akz6hTtPbFobduXM8wvJzQnJbtvgL0cfRjkR2WKp7inmllS7peaRIPpyjiPdHYhuCH
	 0l5+jE9mtDEAUjM5o/NQYc1NJtNZVM2wNWkQdG17mYkaG7ib7qSZ++X8D791JlbYh9A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796122015;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yOGMvjptEP8JuaWQB2cz+Jy1W+jF8Cs0NT/GMvCjO30=;
	b=rjED2CKPujL7BJ8QhfYO4VXvPKdFaDTJH5v7IoovK4y9ixUI3ci2jtChlx5TIK6CGUvv
	 V4bfJ0vaMt8wBU0r8xj9iw2Y44RYsvk92zY54UZBsovwxnuIeMGmrMBP8aZ6LQ/THeRIa
	 oxhs0b4zDlv1lk+tOTkIAg6THzESfgFUG1P1j022m8yobKnh5D7wdt6F3lP0kA9ePiVEz
	 e133Tvk+rGI4qS84uKsOalHthG/0wFXPOvK8VTG0k7kYkErVXHDMt8bJWB60OePIa35e9
	 Ilf+a4un+JRrlEaKKQvvvJnAJ4JHgzLuE0s2YBH4w6xKERAMgYrKQ0cTRx5Vzrmw4VQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 017431F0089A;
	Tue,  1 Dec 2026 10:46:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796122015;
	bh=yOGMvjptEP8JuaWQB2cz+Jy1W+jF8Cs0NT/GMvCjO30=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=C+H87b9uud786NpMVEmZgMvZmwKZASKTQny0Jhlxuk01SCNOP0em3ky1lidauq1pE
	 lo8iZyl74LsDLYCv6GaJq+HD8gYFvsQq4Sjwv/JOGAiJA7Ftc4+1No8CA/e2o+Pjtg
	 uHlCiB4qmcGI//+jI3OqKU7mRsO4VEmZPrl3sCbGJPMksv8+gqJEfYm5JPm3IzGcPl
	 xfCFMjt03D1DDZou0+rW+ZcLI4za5zVtAGQ/HpuEI/MdEcaeSuw0i88gwXCCmC9y76
	 wKIJmX3fdiNe9tR16cAOYlwB+AggiAyvsAppu5wXIxpkzXvBHNXUIFZE6t2DTE14oA
	 vPNo4uBazwKLQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 800ED4ED33;
	Tue,  1 Dec 2026 10:46:54 +0000 (UTC)
From: Long Zhao via B4 Relay <devnull+longzhao.ambarella.com@kernel.org>
Date: Tue, 01 Dec 2026 18:46:40 +0800
Subject: [PATCH 3/3] MAINTAINERS: add Ambarella I2C controller
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-cv75-i2c-v1-3-729176f61836@ambarella.com>
References: <20261201-cv75-i2c-v1-0-729176f61836@ambarella.com>
In-Reply-To: <20261201-cv75-i2c-v1-0-729176f61836@ambarella.com>
To: Andi Shyti <andi.shyti@kernel.org>, linux-i2c@vger.kernel.org
Cc: Long Zhao <zl020895@163.com>, linux-kernel@vger.kernel.org, 
 Long Zhao <longzhao@ambarella.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796122012; l=848;
 i=longzhao@ambarella.com; s=20260730; h=from:subject:message-id;
 bh=QgjR0vWSkr/tSgR/0gJrgFU67FAg61111HS6yjv9Flw=;
 b=g64YlRn/4xm7c0ceRZvlwNCW8lFDi69E4mq/Iu9rSzZXC8vrB7xLYwiyBqSIiFpPtu5cgfQ/B
 aMZO9DJ8cKwCjUBd9Jmauni95zz7yklXm4qiL5iBzmNv2iMYAuA21+o
X-Developer-Key: i=longzhao@ambarella.com; a=ed25519;
 pk=/xGhPTOX0/eYsyTWzyjjgAIW1Z/YD+IlnOnvcdRozow=
X-Endpoint-Received: by B4 Relay for longzhao@ambarella.com/20260730 with
 auth_id=903
X-Original-From: Long Zhao <longzhao@ambarella.com>
Reply-To: longzhao@ambarella.com
Content-Transfer-Encoding: 7bit

From: Long Zhao <longzhao@ambarella.com>

Add a Maintained entry for the Ambarella I2C binding and driver.

Signed-off-by: Long Zhao <longzhao@ambarella.com>
---
 MAINTAINERS | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 803b60ad628f..3263bc179ae4 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1017,6 +1017,13 @@ Q:	https://patchwork.kernel.org/project/linux-rdma/list/
 F:	drivers/infiniband/hw/efa/
 F:	include/uapi/rdma/efa-abi.h
 
+AMBARELLA I2C CONTROLLER DRIVER
+M:	Long Zhao <longzhao@ambarella.com>
+L:	linux-i2c@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/i2c/ambarella,cv75-i2c.yaml
+F:	drivers/i2c/busses/i2c-ambarella.c
+
 AMD 3D V-CACHE PERFORMANCE OPTIMIZER DRIVER
 M:	Basavaraj Natikar <Basavaraj.Natikar@amd.com>
 R:	Mario Limonciello <mario.limonciello@amd.com>

-- 
2.34.1


