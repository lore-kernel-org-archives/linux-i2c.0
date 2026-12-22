Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797927408;
	b=ukaKWi0+CoYOL6qsBPj3G2n6BXwKoGp3oSrTFapVZOgR+bPk3bkCaskDF8sM++hHgdWY
	 wmgc7wNbxVvfuIC7ETTAiCdRMyRl4mOXX/lRBklu3yDEY268IP1i9J0ObWEzLTyKdQ4G1
	 B+CSEf4bx7wEGktXE7tVW+BeLrBS5yC4lhvC73aeR11EUaWvIoqWSSzKtITPkAEdKosqQ
	 +b7PVR/HGgna/TTUZu4zXgvIDuXXcfe6HzJyumjAqPM/7zKzKnnMC1YE14liSZ9ZFzVKB
	 7oroyRdoVbhT2KnEsdl0Q8KyZ5mzx+jejkS+Yr0h8gh3mZ9b7uWczeY/cexbSmovnTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927408;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vQDb0eI7EL9Yi+uAJprnTx7lS8GF2N5cnrDv5y/2+3E=;
	b=bHnM/m3vUe/jSGGKrz340Y/rJV6/BpbSYg3nauJnoZr3T8xNMbafnoxkLK/aYAq7Cnoq
	 WxKcyRXIlyC+hAYBsOQF2mOTxvTxDNGitmV09wOwHcs3EqPkKRAfgTbZ08sVRIyifdnBM
	 +aFgsv8Eg5Jk1x4oP2AOKCXFXRk7VplmOQBjNv196GjnZqI4J+0p1u81yW8rF50fQslUf
	 boaiZ6kB+omTU+xy//4bo9Q67YRsv4efEQHlTlEAJjNFQeV9VmVIs/7+Ksxb9TejGkt0F
	 bEu5klnbP704Nic2Dj9RJgrmrQEzm5XdsPrzC+BqhaylAwEje5Sn7oKB6HaLK0Tynqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gs5b73dU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1849E606A689;
	Tue, 22 Dec 2026 08:16:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gs5b73dU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797927407;
	b=0bo+xCo40Pc4RJLiMuhY9p38RljRglkO+Z2JTcd7vvOTy/RBS4HoFlEStsKP9a55yMSU
	 uLUAFZnIDB05fOMvmEppU9VQTp7JXX3HbkxX/rxZgPVjgXCwU3cRP1vbMvcj9utYCJ7bc
	 bYiRY1Gr/E4nUU2Ka8IuYC1Ru6SSel31FlAotLd60qCwUBvfWiUVSL7xff06FGGYHQmIk
	 /BbHzwgMLXTT3g3Unv74Km9Zc4F+LvdazErPD8ZO+llF90sWoH5KmFP3Bp6IYRCZhsWlb
	 kCee5vS+qskQR5T2cZ7Bx6nfeWi4zFFtFfJ7wH07rNA5U7kLdOntwFRgrpAnpdnS1GQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797927407;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vQDb0eI7EL9Yi+uAJprnTx7lS8GF2N5cnrDv5y/2+3E=;
	b=AeKw/WNMxWyO9Ajt7VotyL2u8hcZUhuuGB/N8eqaE4y+8HV7yDk/hn1RPFTsjDwj9UeE
	 vV4EjqAV6dts3zRswiegTzQEJ0pyZPpTtNGSqFHJMG4KoZSUDPgZaDQYmVLvotOX031Gl
	 2eq4FoRGLmvQ+GZ9AUUTv+SPGPBuWyIIx9EB3nyTJjxGLWnBYk3GGHGpakLmMwXCgPdJv
	 i9TWADRdYZ8NHgF3KrL5/5+5jTeWnr2qyFdJ+ek9HkQTwC3QhYDWFCPIJLQYykdsShlYe
	 GYQBuz/1Xp49s4SABpf2FvmwKKqr/HGK8GrRI+8QDhZWUMxhWf1siljUJKR2CW/QNow==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 15D381F000DB;
	Tue, 22 Dec 2026 08:16:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797927407;
	bh=vQDb0eI7EL9Yi+uAJprnTx7lS8GF2N5cnrDv5y/2+3E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Gs5b73dUF2ZmJwKdf0NQC4KWLrTQfSnOYlX4oSvltAJ6Jhkt24Pgg7cwksSklOv13
	 flLx3jPj4TEVJNTfS34srPfkXP/VlxVMZSF+Tyk/RnC+jl9xG/jq1JsNyQBzDxann5
	 BxQAQ9xy91Ealvl2RPqDO02tc0vEg2hoBIr1QtX90HcZekW72MvrxbRqeOve5LXPVK
	 A3VgrgUkhyvhUPgO88krO75JJIiGD5TcNigOQc9h2CbtkCW6VJhlwDf641a8Ufzson
	 kuupqcLVeoNRh4BCTAD9/hXlNDx1RJxNtvollKe3rrF0gACmb3BbhAUrMMw512XcyH
	 OFYBLoPccXO4Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9316E5669A;
	Tue, 22 Dec 2026 08:16:46 +0000 (UTC)
From: Muzaffer Kadir via B4 Relay <devnull+muzafferkadir.mainlining.org@kernel.org>
Date: Tue, 22 Dec 2026 11:16:14 +0300
Subject: [PATCH 1/9] dt-bindings: i2c: qcom-cci: Document opp table
 properties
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
Message-Id: <20261222-msm8952-camss-support-v1-1-a709c141d393@mainlining.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797927403; l=860;
 i=muzafferkadir@mainlining.org; s=20260816; h=from:subject:message-id;
 bh=hxx5dWb4l6q03GjOSEzuROq4dW1TNXqh3ru5OL80tIM=;
 b=zdSjiv5X5A/aMews4n9Z5+nWQpPCpEXup4XfucARqcO8Ml2QcwDNc6Xe4LpyltmPsFdRt2GVB
 0Z0dvTu+pJEDt5JuQF6H/G8yuF87YhGAnvkWHcT2ifK0TEyoVX7ZBN1
X-Developer-Key: i=muzafferkadir@mainlining.org; a=ed25519;
 pk=4zkv4suQ3cYcO4Z7CrV8JSSjEGLBGepUtvQCFjgnYIU=
X-Endpoint-Received: by B4 Relay for muzafferkadir@mainlining.org/20260816
 with auth_id=954
X-Original-From: Muzaffer Kadir <muzafferkadir@mainlining.org>
Reply-To: muzafferkadir@mainlining.org
Content-Transfer-Encoding: 7bit

From: Muzaffer Kadir <muzafferkadir@mainlining.org>

CCI support for opp tables were added in this commit:
commit fa1eb3af12fa ("i2c: qcom-cci: Enforce the required CCI clock rate")

But wasn't documented. Document it so we can use operating-points
on cci.

Signed-off-by: Muzaffer Kadir <muzafferkadir@mainlining.org>
---
 Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml b/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml
index 6cab4c81339f..fb076c82d93d 100644
--- a/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml
+++ b/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml
@@ -71,6 +71,10 @@ properties:
   power-domains:
     maxItems: 1
 
+  operating-points-v2: true
+  opp-table:
+    type: object
+
   reg:
     maxItems: 1
 

-- 
2.56.1


