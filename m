Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150835;
	b=fa1BNCZDJ/DG0ZTyiEBN5c4gu/pnZ8pyFwF+BxbLOeLm3adCOX0g4q8jDHY+9bUs5L4L
	 /ikpq9HP7HeZTf8Y7Q3z9c/qpsg1EIiwBJjkT0Lr2Mqpc+5MyH4R+Omaz97beIK1HVXMr
	 /9sVmZFtzm+CLqzEY6aS0JhVwdS9I6wMv8Q8myogn5GGWGIQKUbdv8zukbshlTy30MSpr
	 YdUD4fygmiHgqfoVTGPFt7gpy0EBO4sQkBnwxkiYJUhXfIGtGS7s23/q+tR54SPS8/hV+
	 MlyP5esLV4s2CeYzavxosAmYKcPrgRnJFI80QayrVVUF/CCiiQs1QQazsoSr0+ns/6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150835;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=rv2fpAIBTgYoDwh1t+MoulXYU70WDIDTuOk773p0xrI=;
	b=Q8KQWJh1y5ml0QaRGn8w4DsGGwnVxffMuuRkvc4MFFswcLVFXSm7rRyqzPZ4rjpkdroC
	 0vk11L9Sz4WZOecagF2Bp7j7rpGcik/h4W+9MT+n7agoCRH+HXDd0QZIghMTI5ouyIZyv
	 oL26VrW6gn4V15CjU1k2Yur/oQX10tiyAnf4Dfc23kxxSLJPJ1Flk2iNozYY1k/txyyoH
	 MgdwFCKr/5Cn0+XEfkVBjNbQaL1FWkgozFyb4GGIervBxy4vHeZZs8qhDz4cI3H76F2Mn
	 X2wUvXuPqHiI0yXMZ7cfSIib6ZyD7HvQMzwqXm+DfXMTQ4e2wq9o0Snao6Ga+L/rjig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hEfZVz7Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 918216070BCF;
	Sun, 13 Dec 2026 08:33:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hEfZVz7Y
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150835;
	b=Fffrb6AIpM6Ujwu8HpMPNoFKs92kqhv7zRzRmSjT3VbS6I2uN8yq3uJUfO+j6ov2FApw
	 gQBuxCfLaB+frUE3Uu0Zfv+eBwvjAtwrgX0rwNBKryWJ3ign0893ckh9HeAjV+mqu3J55
	 kHyFNfsSiDWp9vUwmUjqfrgwY+YsEEXIZK2Uwx7VhIegw9TyxXKWSFyLDlf6prq0O+UKt
	 SKKoqYn7s0n2jDa0QuS1kZynwUuf3iG+OnPsMx4CEGFIXqqxXz3rWSmYj8efIB4eCMew8
	 2C019cs5bNYrse9sImd1nN7wCCfbuAf5s52sQtkwz/1aQTF/R2jQy610xR+ZWb05zTA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150835;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=rv2fpAIBTgYoDwh1t+MoulXYU70WDIDTuOk773p0xrI=;
	b=XnbSgLyT/UJWMd90n+yIL+k4QX8ZkkML1NDBHkibQPeOBclAGVQUorsmetxoKRvGv+k2
	 N2MbEBDGuue0wq+oPfRE4IfNIARKUAr/pVrBr5+iNamnfuAXy+j8kprY3FdC/q2cJC9JD
	 4vUVIC+CykTh1SgTaA5zBrvmSO6cV02Hqlmk/aHuFjk0GxX2ssr97ZonZjMzXcmgR7dgk
	 QD+zZ5v52uCOMWAI8+8Q8z5uZ3vbQF4vNFZROAI7sAc1+7WY2xdAAbWQrgDOmMQnPNuIx
	 PnqxRLGvnru2z9rZHiAmwRMz+sGlcA78DpSzw3eL8nVzwESA47egGdqLjbhItPvYxzA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EE1851F00936;
	Sun, 13 Dec 2026 08:33:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150835;
	bh=rv2fpAIBTgYoDwh1t+MoulXYU70WDIDTuOk773p0xrI=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=hEfZVz7Y8fRDp90wCNOezCDEI22fefsyrBz36z6RNQ7pQ2fo/N0D6vrbiLQ7Qy1FD
	 0ei3M+SE9m7QR4wEmSW0K1Mlt4dil6Ej4HQd0GijQexO3pCBp6EQXqvCXydh1IRZwl
	 Jdclapr1g8E0+dRn/Vi2qoeafVXHZxFlXmiDdgbFQddBlVgZWF9sNYeF+GwSk8KlAT
	 ezDbNgy71lFemMR6SkBTG7T/klGtp5E9+F/UBoT/cG0/e5i7HDxptz2F0Lsr9UKJeN
	 HNucwJauv8o6SZ8GjnqiOyVelgEqS6naFs83Ze74R96ceI4d5otqolfNaqadq/3vqb
	 UFnG0mq8FoCEQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7C280532DA;
	Sun, 13 Dec 2026 08:33:54 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Subject: [PATCH 0/2] i2c: mt65xx: Add MT6983
Date: Sun, 13 Dec 2026 14:03:53 +0530
Message-Id: <20261213-aries-i2c-v1-0-2fb1592c46cc@yahoo.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqAIBBA0avErBN0JImuEi3MxpoWFloRRHfPa
 vng8y9IFJkSNMUFkQ5OvIQMVRbgJhtGEjxkA0o0CpUW9s0FoxMetTVVLaXXPeR+jeT5/F5t9zv
 t/Uxuewdw3w/FyY4fbQAAAA==
X-Change-ID: 20261213-aries-i2c-f23a65800f3b
To: Qii Wang <qii.wang@mediatek.com>, Andi Shyti <andi.shyti@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-i2c@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150833; l=1048;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=CZKnuEwHPOnuATKh8T26LJFFkeyu3HeNrxH1IF6o0rs=;
 b=qoxOqb/xbh/JlrKBA1YeWms/w0ox6bngzwQKTP6cp+sveCIsk59LGHms03iCVhkE3IDiQuQSx
 3XxmRA/tHuFAgkXoItbJUKgMPMFlHHsjliE7lyNrCJ1IAhpR1Az9il0
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com

Add the I2C controllers of the MediaTek MT6983 (Dimensity 9000), and the
controllers of its SCP subsystem, which the AP shares with the SCP: they
have no DMA engine, and the AP has to route their interrupt to itself
and resume the arbitration with the SCP after errors. The MT6338 audio
codec of the OnePlus Pad is on one of them.

I used an LLM-based coding assistant to help write and split these
patches. I reviewed every change and tested them on the OnePlus Pad.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
Venkat Yadlapati (2):
      dt-bindings: i2c: i2c-mt65xx: Add MT6983
      i2c: mt65xx: Add MT6983 SCP I2C controller support

 .../devicetree/bindings/i2c/i2c-mt65xx.yaml        |  15 +++
 drivers/i2c/busses/i2c-mt65xx.c                    | 142 +++++++++++++++++++--
 2 files changed, 145 insertions(+), 12 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-aries-i2c-f23a65800f3b

Best regards,
--  
Venkat Yadlapati <venkat.yadlapati@yahoo.com>


