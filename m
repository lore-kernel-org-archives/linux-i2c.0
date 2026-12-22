Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797927408;
	b=xV5DtCvN2CmE9RTvytdSN13+mJPcpQFhv+D32yFE3HCqbi9Grb/vqVR49eDqjuSi07DP
	 6XRa7isAX8fl4eViyQbOYAlU73i3IKI0eM64sZ9mPOjZbdnBqWTF/D5EMUtnyVi/kCLzj
	 Piw2Hhm/siuY244l8pT4Y4KOdQlSd3dFIuQjpwEpx+LQiec1cQrdZf1q1vZbCsKyYCxGg
	 RJ6lzpHRYPTLdEta78WZhoAtccQBjpd935nEWJ4mf47QvXyOgbS0uj3hzKYLZL17geDWt
	 kQNvOtb7EZ17Cf/mpKcZUVW6yp9OG0WDu1yqyRwsMNgh9LNWG7gt5U5owCBP+DSFJVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927408;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SWHPBeamLsqHJGQC7cDzHXXpbuFiS1UNdj6Ft/LZf+E=;
	b=qrpJgSdd+eNp3JQ0MtFx+mOZ0qB2+ee2pLaWVRQllx0wHM27Bs6Yud3Lx0ydkbnC7cEx
	 vJSZ6m0TfX2B+g09cA9Je15WsQawdVjamym8N/YmdIMeJPK6/zMfeT+NYVDbm00A7R6xo
	 8mMK/3UG7xnQiUqCxjJ0ZTzW6cW/QoKAMEIYpriiXyjYnbFn9DYw26HI6ZhwfeIquZZkY
	 eKNooxM1da6N4UVjmcYaCg7ieW2SPem+Ec1pVUwDsGRYNjSKqXHImUX+ogI4wUo8nQmf6
	 X7QqCeSgj04JkC5mdEBOXSOTWn/BJ0sp+FUwR3aP2GvA7GWuox/fAKGpFmxKxwvbw1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TOb2WP2q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65B0F606A68E;
	Tue, 22 Dec 2026 08:16:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TOb2WP2q
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797927408;
	b=gq78ZPrJWekB9Nv8SLgMSiwCv20UmlYWbiSlLWSwfzQkAYGfSTftZY0vB5TDEE55D+RW
	 QnNSxNwrMhD6MjDEXqFKUfLaJlwsqFrSW7G6XCvYR8+2H+o2QnjYvGpb/IPtIKSOzAorA
	 BSf7rkqu9Ezm5JL5+QAtBIM4Qr7xNdgAtzjKY/678qz68Uvo+VlgGnEfX7152/Ma9PTer
	 PAqsQUXuOKqqPKBlE/pesPODffmgEQ6Hgj5grpUNs93vA+MlZTLTUF+47488FLc83uzJP
	 G+B8hiAnVWSvB8WHyVmX5GfZ8aus48oX7Zrr1Z7+/9uJlvuAj9PTWKPOENf/SrgwJFw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797927408;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SWHPBeamLsqHJGQC7cDzHXXpbuFiS1UNdj6Ft/LZf+E=;
	b=amTui/Q/dTdO2fE5lj8GBc5HFFF0KMRTMU3kEcEdityWoKPXVtIjveiNC5ka8yR3UnOz
	 Vj5UWjDL5hUT1C57VGw0tbC/4VGZwqNd+5AJofZJ65pb6XFNww4ZQsbsfc/FB+cB+UEkI
	 eBPKhFIskUVzdFwEiK04Q7elBe9+XjGUfhICe3Iwivw5PZiAemwrMRWpY1kdva1O7GYU3
	 U7SIQwnr2Hi71+jIGGt0BlZerkomROlIoyeiB8WkF8gkDHJP6gQTUIzb/M/yDeGWUSop+
	 ma/69L97N1g7ojUSP2uRG4FcLS6QOgDhj2bpI9UfS/V+YyE7w1snUCYrthdqgeWBqwA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 83C361F000DD;
	Tue, 22 Dec 2026 08:16:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797927408;
	bh=SWHPBeamLsqHJGQC7cDzHXXpbuFiS1UNdj6Ft/LZf+E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TOb2WP2qPtdOshCxpqQrdb/014dTeU9VqDkl97cgPG8Slpqd2NItsKGutdK6VchRD
	 AAppSjoUqKNeaO8/gqYAX5GCaelu16M+QytICvCLE1r2YK7baNNIMaLjirrJakSMyA
	 P6V3tCFoUwFPsjd29HUd97Zo1rfERA5qx2xS9Mje+5tk56Vsxs0xZvyDXwBiRYUiRO
	 cGndJgPAMqKLhwil50tuvDZheHeGJzKo/++tadZx5CD6YaRIe5tuF90ui3DMnIVB4F
	 inqUj34Ol+EYgETl+hqdQGHDmQBVO98XhylmYoaeQTmc9OB4H0GE5p+hp1gEWMrZVV
	 UxzMlXnAcusxg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0B471566A3;
	Tue, 22 Dec 2026 08:16:47 +0000 (UTC)
From: Muzaffer Kadir via B4 Relay <devnull+muzafferkadir.mainlining.org@kernel.org>
Date: Tue, 22 Dec 2026 11:16:16 +0300
Subject: [PATCH 3/9] dt-bindings: i2c: qcom-cci: Document MSM8952
 compatible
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
Message-Id: <20261222-msm8952-camss-support-v1-3-a709c141d393@mainlining.org>
References: <20261222-msm8952-camss-support-v1-0-a709c141d393@mainlining.org>
In-Reply-To: <20261222-msm8952-camss-support-v1-0-a709c141d393@mainlining.org>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Bryan O'Donoghue <bod@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org, 
 phone-devel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Muzaffer Kadir <muzafferkadir@mainlining.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797927403; l=1130;
 i=muzafferkadir@mainlining.org; s=20260816; h=from:subject:message-id;
 bh=/QhCvQkyWj2/iYrx75cyQnZ51U0kzTaE2o+p+TTIMQ0=;
 b=gqqOmXunSaLzJB7yc+qf2oOryvj+oJAy09rWnsMRvnlcN5t8ylb1BjttojzSVq/MjiKknImAr
 ZyVF3HqRNnSBzV9njXrUPx02DGJAl4HInD3k680QRvnJkIPZ0J2hNhd
X-Developer-Key: i=muzafferkadir@mainlining.org; a=ed25519;
 pk=4zkv4suQ3cYcO4Z7CrV8JSSjEGLBGepUtvQCFjgnYIU=
X-Endpoint-Received: by B4 Relay for muzafferkadir@mainlining.org/20260816
 with auth_id=954
X-Original-From: Muzaffer Kadir <muzafferkadir@mainlining.org>
Reply-To: muzafferkadir@mainlining.org
Content-Transfer-Encoding: 7bit

From: Muzaffer Kadir <muzafferkadir@mainlining.org>

Add Qualcomm MSM8952 SoC compatible to the CCI device tree bindings,
MSM8952 CCI is compatible with CCI v2 found on MSM8996 and MSM8953.

Signed-off-by: Muzaffer Kadir <muzafferkadir@mainlining.org>
---
 Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml b/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml
index fb076c82d93d..ed1a1089b580 100644
--- a/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml
+++ b/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml
@@ -30,6 +30,7 @@ properties:
               - qcom,hawi-cci
               - qcom,kaanapali-cci
               - qcom,milos-cci
+              - qcom,msm8952-cci
               - qcom,qcm2290-cci
               - qcom,qcs8300-cci
               - qcom,sa8775p-cci
@@ -168,6 +169,7 @@ allOf:
             - contains:
                 enum:
                   - qcom,msm8916-cci
+                  - qcom,msm8952-cci
                   - qcom,msm8953-cci
 
             - const: qcom,msm8996-cci

-- 
2.56.1


