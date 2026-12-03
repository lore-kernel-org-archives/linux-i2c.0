Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796272540;
	b=aSnrqEM3rMQHGMUuJ+vnejXanM2eZ+Y2QGbeUP1otNLlJyLBqyhOeQMxQIWjm1JY9AIR
	 pf2rtmpIIh3G0ligni5+q5dJRaGa1vCW2SfsS16Qa1ZSbM0zfj7OpzHfMXOfu8NpwOZ6P
	 xxH+PNvVUjZh68rZcqI6gOuZWaROdpTAMab7T+GbKbHpprXQW9HfRgF+zPP+xKVMStr/c
	 FpIMPz4HrzLhZ96YAHK1Ja2RnZA57Wx0vMknMahfD2siNwuQNPzqcBJnnxai81ThfmrDU
	 oQx2WcBWSNi1YOXiHhYCY6L+WtRStqNKy3SPmGwqFfdgerI5FhVYkAMpvZglO5wuDsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796272540;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yOGMvjptEP8JuaWQB2cz+Jy1W+jF8Cs0NT/GMvCjO30=;
	b=ZeWrQYVwDW+30LMwhWYthSA/TtpORwdZLIujNw/nbi5di76S45qxWSeeJZXrcvax0bXH
	 rpryHQup53N5f7cUHnFUG1mrK5v9PTnkY90XXnyQsaY6ZE5Y1PYuXwh0PiL3PJReEKxLF
	 Z/oPaiu5AYdJ2X29BT8KYkuEAI2XKIb5q0adjkZvLPhoqA0G6BjA3XQbyhTxISBMy+SVu
	 Kv+RFCiSy+npHSAiWSHOtISXuwOTB8mblb2G2gRgSPYHk6kVTiejIirDFJ2XJ66ZDl0hi
	 ihG3U+V4IKCzFO1InbPRf4V7PMwHxiV/YqGpbhK/BXGPoyw5CYSPpZa1lOsLFUd7xqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BlxGJjn5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75F68606A32D;
	Thu,  3 Dec 2026 04:35:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BlxGJjn5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796272540;
	b=wVn+Z2Gm27qPWwFJ4sPhBFhbbI5lVS4PSxNQttlRk+OWiHnh7LpSlXRqy91wrcuAqE7p
	 bIH0EnSQ6nAuquB4BOLFEkaU9UaA3J5zAryAFXyiAB9d46V+S4BF49CXF7b3zE+kaeH8A
	 6E6ej1vX8TJ3i8vEGTNGv3eQ1/ilbkHndk7arwYRRHN0HOJGcZWnMRxcAtx+wCOAK2j/k
	 URZWsSNjUYU5ZArkqrHDO8kTiqIUZUNzvqZRVOrAYTEw09ng8T+Si7GgEUa3e9tIZTjkW
	 LbsyzQuQeqVNuCswXZMTwjI9/kk3bjY5aL8prq/yApf46JTjjkS0bXgeFgfUjht/oXw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796272540;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yOGMvjptEP8JuaWQB2cz+Jy1W+jF8Cs0NT/GMvCjO30=;
	b=QI/qdb5eszz9P6Im3yONpLHh2nmStujAMcm/XPY8TQiFTd8eb5QSEbOZoejoDducFD5n
	 7RLbMaZU5Yz64obZG18Yy49rH8fwVvY70ieJmKZSBAwfm1wklbGKx8jtI5bpm5+/VWIA9
	 YMEu/HPV1VayKecynxkl2ufTKTndPb1fI2daFEUyp/XB4K1FHHafB7t67iRoMkNFIduW8
	 iD3JU4H6DwVLGVMz7Hz97xZd9oIuEpwUdP9rnKtwVbKkpU874jtqOtw0nGr6xCrQcQ+lN
	 6Cv7Bc3NVckb6WtslagFgDnTikci2laM8AREBfIuMNBbCTP0ZQNqwfC9rQmzPIdhRxg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9E43C1F00896;
	Thu,  3 Dec 2026 04:35:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796272540;
	bh=yOGMvjptEP8JuaWQB2cz+Jy1W+jF8Cs0NT/GMvCjO30=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BlxGJjn5pdoZnCZnbirdohIVmPTLDj9kljENwxV46eW/HvgyrFmYL6LDak6KoYvrV
	 Dt4aLsK+rC1QNI92uDTEGmfiFAMZceHmcizBBoIJm+CEP+yIc2/nScDEJevCUcWhqb
	 x4KBK6R+xnCxZ6OmEd5YFcswW7PcyL4OJoZsim+/MKom1BeIiJKLerd6UD4JYwCFAY
	 EAhvP0qvvS26QR3hlwx0zR/6wkwDxrQ9An9S1fbsjUfrWYv3PpvkLmUPQ2GotD3oqS
	 rSwVOmDEfhNd6hbwsDhPWOgo2sItFo/bCIPZnJVTLQpy8sWxC55JTyKinhJvmTxG5/
	 Q9qznzTXbPeMQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2B3C94F7CD;
	Thu,  3 Dec 2026 04:35:39 +0000 (UTC)
From: Long Zhao via B4 Relay <devnull+longzhao.ambarella.com@kernel.org>
Date: Thu, 03 Dec 2026 12:35:17 +0800
Subject: [PATCH v2 3/3] MAINTAINERS: add Ambarella I2C controller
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
Message-Id: <20261203-cv75-i2c-v2-3-8ed4bb03c85d@ambarella.com>
References: <20261203-cv75-i2c-v2-0-8ed4bb03c85d@ambarella.com>
In-Reply-To: <20261203-cv75-i2c-v2-0-8ed4bb03c85d@ambarella.com>
To: Andi Shyti <andi.shyti@kernel.org>, linux-i2c@vger.kernel.org
Cc: Long Zhao <zl020895@163.com>, linux-kernel@vger.kernel.org, 
 Long Zhao <longzhao@ambarella.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796272537; l=848;
 i=longzhao@ambarella.com; s=20260730; h=from:subject:message-id;
 bh=QgjR0vWSkr/tSgR/0gJrgFU67FAg61111HS6yjv9Flw=;
 b=HPArCgEePpHifjAqGLfLLAGZWK3Ny16M+LGmlIWXqJXOSwRdCYSFB5kLrirbGKbCONPNSjQVp
 erFU/5yOBGWAN14cUMCJ6lA8YoMtuE8lgbMGi9xT+DSAziH2UCUlzRM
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


