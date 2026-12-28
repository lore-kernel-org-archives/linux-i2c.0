Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798448465;
	b=x9228dIA44LM/tOK4JtgO4rMs7imZIQ38mMpPnfRc867CWBlpKPyjpjMdU+IjUieVMsz
	 DStXVjgoaj96Br/62kiRzfsFpeVlxCUrNaPmtGaHecdsBSfhBDbpnIHBPcxYVDVJTdtBy
	 ONM+dVeJOfZiMHVeLcEyery5wsS2p04t2CX5NVX+WfAgfjz+Se6SAjaNJXNF1ON+GPNcp
	 c8ZlYoL2k10FuMsmugC4mbFYQf6AZGzNpK7WuqF0+Dyw/RcLMzXkrjyDdqCzx6GSRL9kc
	 lxLHaV6w2XPCqoGurIs4DQTGvBIz//CiybYCo0LdFsBApOxcAcMmjLMBLFSK+077pJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798448465;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=cwtaet9/FXk+k3I/kvHZIh28sV6OEP/N/bboL6fi/IY=;
	b=e5po/o72bAyHituQdo50XrUPuOYxz7NcxUVJqdSISkepglQ/0mLxtU+EQR3gX2EJx8YL
	 TOjTOnN5fBQpoJHSnkH474+YoxhoshtcQXwh43589jGz67S7SeBleeg32LA4IDZL3K+M0
	 NhGICjEfo1ohIomKWOIrOEnUeK6le27ZwlIhyEwLWLzsqfwWmGaDIHxoS7b8JgzPrvdEu
	 Ds0CJHpaABvzVNp66mMZwWe5I+XC+iTb94fc2A1GjJoq6J/a+l9Szvrlh4BMlJcyKuAZk
	 CCR9X9nUaoYOeghAyUZHhYAsKvyrrd1i/Yj8ZnuCZQgNASibvHweUOpyz4CEFAHP/NA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BsjlQ/wc";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3214606A682;
	Mon, 28 Dec 2026 09:01:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BsjlQ/wc
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798448465;
	b=UOyuT9OsKMbCFrIZhL3hBG4xXzQ4tRUrAIp/T64KbbwSW8edkiOgx76bi0ViTvuF4PlZ
	 behaXmiH7gHEAqtGT93gjzO+jBm5e4K8ZiDzFkTDpQW3gsrY94XoT+vuJyJOEwCkW1sNM
	 jSSARhg88fKYzcsvBJVFeUrQ7iSbA8S0xNL67qZ53ku+MbS9xsMPo2+lxfiB1Bm8fKhKs
	 Bda3AveghWKMl0yeeiTCtjLG48Etlb0sNdR5SooivsS3E+efbrF2+B31bifwkuUSYtPuF
	 ndiWZLUyv5SJn54dXJfFv0Q6kFfhQ/bCwX3x2HYuTe8JR9DOr3oeOfIMMqlt4qiOB6A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798448465;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=cwtaet9/FXk+k3I/kvHZIh28sV6OEP/N/bboL6fi/IY=;
	b=tnDCmEYHdrhLw6LillxsicqbgFqezgpkvJ1ODm+VXXOLnO02D/afCFrwu/8GMA8fgv+V
	 AF4KqY/x4by53ScrsfrV1/PuEeoMDyEDcuTcYsWHy2AqUFB8Iy+oahlYmxoWJC7aiFimm
	 AXEfF8DMKiV3G9RLZJcfxJaYqq8mONlStG2CuQ2uNiZ+rr0Hmjea0T2FacZVtL1jyDESw
	 mVRJtrucB7DkUKxucC0SWZvplNJLxyFXQU1lE8eHg9fQA0qX3ZMj71JV+FXA0rVesj0eB
	 m06xST0DpPMMvrQp/Frz3MdgA3eocrkTEHeblpYBQv9j4uUtV0bO1XNPUA6/qr04Mfw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CE2601F000D9;
	Mon, 28 Dec 2026 09:01:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798448465;
	bh=cwtaet9/FXk+k3I/kvHZIh28sV6OEP/N/bboL6fi/IY=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=BsjlQ/wcnjTHUTxo4/CCOdo3JRlYGE1y5guHLi3I5UGgwu0nEPp0ROZpKHfkTS280
	 ZT6iX9PO1ztLJg+rswfAGFi/yFVlPRB5CKaSZVflW1qYefUsufCQFvOScf6Vq9zRqU
	 VbuiQ9V2Xi+d9ePN9W249EDyOrU9x+v9eyLUqJiR6tJH4tC5WnO5TD6MH6i23ZkSg1
	 sEqhztMNWz9tGXZWsadXng85ZpWitk0jbq5SuYXT3ABFyjMH22SugdWDAILCnb4eZ7
	 QjsXvdo2MC8P5MJ9umO0Q7/BNO+yjgfg0YBTUKo+TtJ4F1x64OhVkQsAqiHAmrvfbR
	 Vt0tkU5r/1GaA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 31830582ED;
	Mon, 28 Dec 2026 09:01:04 +0000 (UTC)
From: Liu Yufei via B4 Relay <devnull+lyf98405.gmail.com@kernel.org>
Subject: [PATCH 0/2] i2c: Add HiSilicon Hi3516CV610 I2C controller support
Date: Mon, 28 Dec 2026 17:01:02 +0800
Message-Id: <20261228-b4-hi3516cv610-i2c-v1-0-73099003ab35@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAE4lMmsC/yWMQQ7CIBBFr9LM2kkAW2K8inHBwCDjAg3TNiZN7
 27R5fv5722g3IQVrsMGjVdRedUD7GmAWEJ9MEo6GJxx3jp3QRqxyHmyPq7eGhQX0WSaKJEPYw5
 wiO/GWT6/6O3+Z13oyXHupf6goIzUQo2lT2lW2PcvwOK564wAAAA=
X-Change-ID: 20261228-b4-hi3516cv610-i2c-0fb5bdb6a4fa
To: Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-i2c@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Liu Yufei <lyf98405@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798448463; l=1589;
 i=lyf98405@gmail.com; s=20261028; h=from:subject:message-id;
 bh=LEVl2B2nulrnbUOSp6CpqBMzfhcpFXg3/IgEeoiq/oc=;
 b=w2l/dnhMKaOLDMqniHoAKWn4ktRZB1SB7jTevdRukhHULCuAOBIAFxJrkeoB3z9nuZJL9hRFL
 BAKJCSVyUZQAGKTEqB91DtevqkseZF+xuAx4U83JEXJn9PeU2bKhs/7
X-Developer-Key: i=lyf98405@gmail.com; a=ed25519;
 pk=lc+pS6pGKgsSIrWd9Plh5gs4dnZRQT6qkyv+hvAy7hs=
X-Endpoint-Received: by B4 Relay for lyf98405@gmail.com/20261028 with
 auth_id=1873
X-Original-From: Liu Yufei <lyf98405@gmail.com>
Reply-To: lyf98405@gmail.com

This series adds Devicetree bindings and a driver for the HiSilicon
Hi3516CV610 I2C controller.

The controller implements a hardware timing command sequence engine with
64-byte TX/RX FIFOs, supporting standard (100 kHz) and fast (400 kHz)
modes, single read/write transfers, and combined write-then-read transfers
via repeated START.

Tested on a HiSilicon Hi3516CV610 DEMB board against an on-panel Hynitron
CST3530 touch controller (address 0x58 on I2C1), covering single-byte
read/write, combined write-then-read (50 bytes and 72 bytes across FIFO
watermarks and full FIFO depth), and NACK/arbitration-lost error handling.

Public TRM: https://gitcode.com/HiSpark/Hi3516CV610

To: Andi Shyti <andi.shyti@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
Cc: linux-i2c@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Liu Yufei (2):
      dt-bindings: i2c: Add HiSilicon Hi3516CV610 I2C controller
      i2c: hi3516cv610: Add HiSilicon Hi3516CV610 I2C controller driver

 .../bindings/i2c/hisilicon,hi3516cv610-i2c.yaml    |  58 +++
 drivers/i2c/busses/Kconfig                         |  10 +
 drivers/i2c/busses/Makefile                        |   1 +
 drivers/i2c/busses/i2c-hi3516cv610.c               | 529 +++++++++++++++++++++
 4 files changed, 598 insertions(+)
---
base-commit: c03c1a14507dfaf8b856c2608f9ac216021fc222
change-id: 20261228-b4-hi3516cv610-i2c-0fb5bdb6a4fa

Best regards,
--  
Liu Yufei <lyf98405@gmail.com>


