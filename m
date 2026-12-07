Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796649512;
	b=F8hSFsA9h9Nry3Q/xRvj1uVcnIXuqkv1k5F46PeJY82PS1R7dEN1Eusdd/uurwiWM55x
	 YSNekoYPm7/4H1TlQuncFobINjWWe6c6RGKTi4dYX25eUrfaT0NeRPiwCAPdfzw1LO37s
	 Z+NGLE3NbqLHDBZlAdK0hVKfom/xzEnbwEhvfg3TIJMcCoWkVzroNQoSW1cwFaBvW4Rc/
	 iP74w7on0+nI1z4bdDxyf+gS0ePNqsnfeV7ggkanMuVVkEbmivhVnhiDQWVv1T+zLZufg
	 bIuez8k78VuCc6OvhSniFxyziP71hGapiclNk0p603/ODF1b4DTTflqUvIUzM6XItmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649512;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=9OziKzl67HGDX1Jv4vWoEQAhDmzg+/Ami4KDqmVtkTQ=;
	b=wj63dc3GTe1OCnGBHoZkCN/Ny9o7ZqaQP+cxLnbTc1K7GjBivEkCi3DMoHHDK9VolrKe
	 o5pbAF20fLt54OIgVCwZsMa2iX2M9SEiqLkl1Y8jJnNgim2Tm3vJhluKzEnctyFuTH0zL
	 MkXZSh8HCFjXfzv1a4V5HsE7xtzFcddpitPVn3MvmeD6J/6i2oaERWbZrbcF0LwhEm9LS
	 jqx5adOJYAagqGWBOP+IvPIkU05gi9qx4MkFvBdyGupoE7SRHcF061SjNOsiKRJRwWl8A
	 qrrWvOQk1WutfrsX5ryDH3bR/ItFlmKVN1BO/ckfGnrW0k4xZUDWnL5xFc1w0kQgpnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m+usJ2tG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7E2F606A322;
	Mon,  7 Dec 2026 13:18:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m+usJ2tG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796649512;
	b=RgwzGdT82TOONXBiMPZOWUh3axICsDPSaFn2QqTAe74U6xm1qOJYplE2+kD3a0x820Vi
	 pXqdNyg8eckjE8nxsfamabI7056tx6dBYF5nj+1dpphPaqriNybSfDnwZjFLDmxmmXDoY
	 9Ni43r0kbyttYvrCJSLwL8GJnaSKtmtlRFOeYgk3EH0ojOo+QX8k5MedYIAnI9kMo2xp1
	 IjfaojpoXvBu9hGuxzXniK3SAFzsukaZ2pQLIOFCdj1CHGXrkTCXyWUO4xfFqCURvnQ0F
	 66MO8xYqnZchGefuYi+nK/N+RNKVc7KnHWW7PNGlIdYg1+jf2H/Th5QvOvtQSNq5+ag==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796649512;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=9OziKzl67HGDX1Jv4vWoEQAhDmzg+/Ami4KDqmVtkTQ=;
	b=2Zbv7oYh2aN0F9WufQVBFjlKfBdmNCiOwLK2Ku9gHvwIbeM59BkeRMSHq9WV61Bpi0fB
	 RAaZ/5JjQ8Ap+P43XAOBSjvFYtQkRb+7cXhJFYd+tx7bLp68Nj/IHywdsCP05diZZ5k1G
	 v3W+RplH7vPEAXN0oqADbD0HaKZ7eVnGWeaD+QOUwmPSE8ybFTJZgefaq3Ba5BrvqyxcK
	 JDbGuexU73Rct0FOBNlHRKwWacpWbcHLZ2HJR6Xel1QCv1MzJRk+ZezmVZtK9HqCA5O3C
	 eG0++PNZiXLM+HR7P3HyesLkfwZ+1vh1zoKwMc09lU3ZX0C5DiAdOIUfj86W29UVqYg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D28A01F00936;
	Mon,  7 Dec 2026 13:18:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796649512;
	bh=9OziKzl67HGDX1Jv4vWoEQAhDmzg+/Ami4KDqmVtkTQ=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=m+usJ2tGioLhFthHDHDUqScoiH3TA7lwbxuxlyh920eMF0NOfPodNWgfd7cO9eleL
	 bgfR1aik1vsIUNocYUg1vZWQ9wqsFCzhxa85IA1oz5UVyh+oV/4IFFAZTBZJX5dDOU
	 busWNVtDDP/268Y7J/HjOW+6MFVhjIqNq5aUUpikhAZliF/JK0kFQ1bdCoIG0/e6Jc
	 iomF/Mf9kMb+3III+jd8Tcly38CpgxXAw93UtowZRq70ntZ4f+rex4TTn7xepXZRui
	 gFLlpfLPJslpQZo5c5YfQkVo7RSuEHCs3bpvAMczZJhDMq34/22Qeyp1AY2ZWLlI1Z
	 /U588HQlYtbMg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 61EBE50D1F;
	Mon,  7 Dec 2026 13:18:31 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Subject: [PATCH v2 0/2] arm64: dts: qcom: sc8180x: add Camera Control
 Interface (CCI) support
Date: Mon, 07 Dec 2026 14:18:29 +0100
Message-Id: <20261207-sc8180x-cci-v2-0-8f9cb9e33cba@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22NQQ6CMBBFr0JmbU1boYAr72FYlHGEMQKmxQZDu
 Lstbl2+5P33V/DkmDycsxUcBfY8jRH0IQPs7diR4Ftk0FIbpWUpPFaqkotAZGFqtJRLc7J5BXH
 xcnTnZa9dmx/7d/sgnFMiGT37eXKf/S6o5P0vByWkILRtoaWti7q8dIPl5xGnAZpt276s4qAru
 AAAAA==
X-Change-ID: 20261207-sc8180x-cci-69cae4063a48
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796649510; l=1512;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=b7X+zzW24CCAgg5edvX/sd0kCJx4v14hnuxayUT9pPQ=;
 b=cnt2l/nja3Orq2QmRVHQpPMXviqbKTaTEvleH8IsEHqHkK4l7nYWyXZ+qXIzCSRB+9iCxTzjt
 njMEBBWYDgTANzyUCWPtW/ExNI7VifzsZ+Z5Eza3xof+ikfP0oXwWBw
X-Developer-Key: i=robertijtsma@gmail.com; a=ed25519;
 pk=qiDyKVqFicxFIR5sB5m+p9SWPKL2/+mMoiQnUx0C9P0=
X-Endpoint-Received: by B4 Relay for robertijtsma@gmail.com/20261122 with
 auth_id=1604
X-Original-From: Robert Ijtsma <robertijtsma@gmail.com>
Reply-To: robertijtsma@gmail.com

Document the qcom,sc8180x-cci compatible under the CCI v2 Devicetree
schema and add the two disabled CCI I2C controllers (cci0 at 0x0ac4a000
and cci1 at 0x0ac4b000) along with their TLMM pin states to
sc8180x.dtsi.

camcc-sc8180x is already present in mainline sc8180x.dtsi and wires the
internal RCG parent clocks in the clock controller driver, so the CCI
nodes consume the three leaf branch clocks (camnoc_axi, cpas_ahb, and
cci).

Verified on a Microsoft Surface Pro X SQ2 (SC8180X), where CCI0 bus 0
and bus 1 connect the rear OV13858, front IR OV7251, and front RGB
OV5693 camera sensors.

Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
---
Changes in v2:
- Collect Vladimir Zapolskiy's Reviewed-by on patch 1/2.
- Use bias-disable instead of bias-pull-up on default CCI pin states
  (Loic Poulain).
- Clarify in patch 2/2 commit message that CCI2 and CCI3 are omitted
  pending hardware verification.
- Link to v1: https://patch.msgid.link/20261207-sc8180x-cci-v1-0-ecab520a9597@gmail.com

---
Robert Ijtsma (2):
      dt-bindings: i2c: qcom-cci: document qcom,sc8180x-cci
      arm64: dts: qcom: sc8180x: add CCI nodes

 .../devicetree/bindings/i2c/qcom,i2c-cci.yaml      |   2 +
 arch/arm64/boot/dts/qcom/sc8180x.dtsi              | 140 +++++++++++++++++++++
 2 files changed, 142 insertions(+)
---
base-commit: 4843f6873f7c4835e62f2c73ba0fd538e57a2f22
change-id: 20261207-sc8180x-cci-69cae4063a48

Best regards,
--  
Robert Ijtsma <robertijtsma@gmail.com>


