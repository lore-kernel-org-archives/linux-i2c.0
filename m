Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796629840;
	b=MLQ34V1qrMWK7TG65OqRN0WeizP+Z2ism4y46ZgfhUyn30a0UIhJQntH9kIsgDwhCish
	 96Til57Q4GHbUcHJOxGKv8LvDUifwmkTLlTfI3/WY82/YTrQvb1MujRpKQdCH5OZUzhDh
	 LZnJqhpWzsTfSVL/mcERD7nYc82RLV8104WQ4QhXNnzDZJo6S6cRTceKu35JToFZYX4qk
	 cJGUesVkOnepJfNHGiznfy9I7qWj/+Ojx0QXWgWB7xpjRgRxM7L2IUGmFvGITNzAvQfPO
	 rIugMEatzuIvXVXI93XCAccYmPS4JaD/7Qn5R/+6GU81P8GKJncho6zJbcQ6FO8Ez5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629840;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IZnLplhI/36FwZfVa+lWsOiGROu2FGCHNlkE78gg5so=;
	b=V49R45E9Ba8g+XpPA3nTsaGNpOwaL5iyYvVpY9pWRyLHO9gIX6wWlE8Fmz7zEIr9NZUc
	 QZHr7Sv+GBVhe+cv09I7wRJlLXNU1pfRZ8cR0Fm5rEEiZbbc2r0C1AGV69STX8MMlrKvn
	 JXa+koPwZZCTBChd3ZxIM+Sw+CqEWe7xguKcX5N/b2W9Q3IcSKUFI2frehCrnZLsCJZWv
	 FkHe290OsbT0qhMJwhVcm3t9BYmxlsyiSyF+VBPlzAnGz1xD3BQffVzsQ4BiPnMoA9KJJ
	 QqnyxAa93XYXBEZKNXEqtFOY0aFycLlUSY78/KeKoN4wXmUFjCFSM4x7nv7+af9L0zA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aKfbc1ng;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A03A606A326;
	Mon,  7 Dec 2026 07:50:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aKfbc1ng
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796629840;
	b=MTTW42v0kRkuWHM9RHMsEzoHPzxZcREQwhi01rwOa83q/hwSxmF53XyatU/w8EKElu98
	 kqympTAOfSoxqnNAntVO9Alu7S8aaJ4IERe23pF4pLkm/1PmI5HOgvzdFJYjcNC1nr/qR
	 faU/BswMcDUDsA76zFdHu3xrmpRsR6rbkV1ILQRnpnP+r9hb5GPCILl5qi1Sob27xL8hS
	 IsqMKje/qEkIIjYsq0O7TRwXwMTQMFGZ/+mH8SG5D6c1Uhww89+thpp0O/4vg25ow6Pis
	 GrIV70okgfVxjrL/kZpHGoj5NCoYCoK8oa95iTAWJUQGH2kK1EIZ8A4jYIb14TJHmHg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796629840;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IZnLplhI/36FwZfVa+lWsOiGROu2FGCHNlkE78gg5so=;
	b=mGa5uG0z0GBE2e+VJ8AEky7yZ7TlfKE2cA4V9uxhVYsAaTAWHzGZr3UXdja7cZ0BkD4q
	 6pHtjrzk559C3BHFj/KVLCWzFNoAp18dYC3fb+VrBjYiSKSb8fF9hfDdzXLvFSzW7gs+P
	 XQAhgP64udd6aaQrcf7VhwiD6GzOxvfXQfBKYK0j5mBma5WV0KjzBxqmkXzlnxktiD5fe
	 wiSQlPyDbYXDRglNA7lvLOXOf3YcTALS6xzRO5ulzDmX6Aoz9OKn45XLQbSErJw5KSnm7
	 uqQDTAKTKa41kfP4acZ5a4SqLqvgumbixzSZ6RNhqtAMvxdt4pA56jPgOxGoO60Bz0A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7DA321F0093B;
	Mon,  7 Dec 2026 07:50:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796629840;
	bh=IZnLplhI/36FwZfVa+lWsOiGROu2FGCHNlkE78gg5so=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=aKfbc1ngYncRUPCJBGd7ac1r/gvyt+20BmFpdKCyQXhp4xIC8PX3u6Sp4caGv9WlG
	 EB6YznHnLb+ijQTOcOQwyMeKmBSDQf0sS1H9w5JZVTFQB809cwF/kmZIDD9DjEAB4F
	 CeBOIRqrWJcLPwDAXBQWWt2rFNTIRUMBIla6XHjGGHrpKVv3V7pgeW+xHWW/36ZtwB
	 noeB2C/yXKk/8vj8fjXvsm0ov6fq6JiUUtUBF9PY1eFuFXFNJ2OArOg1jmxKDEdX1U
	 woMdPck3z48Vr68y6oBCE5kFkz8/LTQ2Z0b1Mmm7TYRbie/wp6OgTmVjo0UHwTtzkE
	 DZFQD0hgBtzog==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0AC8650B83;
	Mon,  7 Dec 2026 07:50:39 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 08:50:37 +0100
Subject: [PATCH 1/2] dt-bindings: i2c: qcom-cci: document qcom,sc8180x-cci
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
Message-Id: <20261207-sc8180x-cci-v1-1-ecab520a9597@gmail.com>
References: <20261207-sc8180x-cci-v1-0-ecab520a9597@gmail.com>
In-Reply-To: <20261207-sc8180x-cci-v1-0-ecab520a9597@gmail.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, 
 Wolfram Sang <wsa+renesas@sang-engineering.com>, 
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
 linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Robert Ijtsma <robertijtsma@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796629838; l=1321;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=OY8gHTb3udj6Gc3ob8um/r+z8cIzbxiX2NkE9p26rrw=;
 b=DGLxozbCdq33BZP4ymoTGCLkENiy43O7ZlUUUhzBcrSV+IjHJjrznrVjAmvjVPP9eximoatWb
 kLeAQ2W2EYTA/zBNy4eT+wOQeo6Bs1Kdbc1ktBjS7KaU9YZ0xLU6vPf
X-Developer-Key: i=robertijtsma@gmail.com; a=ed25519;
 pk=qiDyKVqFicxFIR5sB5m+p9SWPKL2/+mMoiQnUx0C9P0=
X-Endpoint-Received: by B4 Relay for robertijtsma@gmail.com/20261122 with
 auth_id=1604
X-Original-From: Robert Ijtsma <robertijtsma@gmail.com>
Reply-To: robertijtsma@gmail.com
Content-Transfer-Encoding: 7bit

From: Robert Ijtsma <robertijtsma@gmail.com>

Document the Qualcomm SC8180X Camera Control Interface (CCI) v2
compatible with qcom,msm8996-cci as fallback.

Like SM6150 and SM8550, camcc-sc8180x wires the internal RCG parents of
the CPAS AHB and CCI branch clocks in the clock controller driver, so
the node consumes the three leaf clocks (camnoc_axi, cpas_ahb, and cci).

Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
---
 Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml b/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml
index 1e8def25ec0e..f43623895dfa 100644
--- a/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml
+++ b/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml
@@ -33,6 +33,7 @@ properties:
               - qcom,qcs8300-cci
               - qcom,sa8775p-cci
               - qcom,sc7280-cci
+              - qcom,sc8180x-cci
               - qcom,sc8280xp-cci
               - qcom,sdm670-cci
               - qcom,sdm845-cci
@@ -257,6 +258,7 @@ allOf:
           contains:
             enum:
               - qcom,sa8775p-cci
+              - qcom,sc8180x-cci
               - qcom,sm6150-cci
               - qcom,sm8550-cci
               - qcom,sm8650-cci

-- 
2.56.1


