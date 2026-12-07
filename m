Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796629840;
	b=IMCcvNr0t+1pKPrnawikSwIAkL/HaZcd80riY2GNMbsFosGgFnInv9L+DCaglctXyeiP
	 hkje9xv+fODaxOO6ZGqaelFmhi6O1RVc+EswU7tFHYE3bpOMmABnXZ6tlQ5LjtfXp5qkz
	 YiTXNShts7I1Axr6blpo7pJ/RJcN+abI+8NFbKIwQtJJjPRZiiHUBiJHJNB+X2pl8rp/t
	 YrnWsjhxdIWMY7BAYe8dP89/IZxBXjJkSGdpNKuU5nSJ/SyC3650qDieQMDj0NU3rj1+5
	 hta1kXemfqE3IhbpIzbUNu96k359kzwv7vOiaJNBNdns9OjO8oyxthSGyMbhFAHl+4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629840;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=54VMuYcAKNS4ToF4TdDsnu7RcXLJa+45Q2i87DZl2iM=;
	b=4v6FeJmrSUtyn55QBrhRoRGMc2knR2n+3hOteNAzo+pD0q4yhSbKoPMV9JPU4q8vQs27
	 W5GnNRz+rU9lyzizgFe089jku/IvRp+oqwFTYhzj0xIUEzNE3THwVtudYCtUHGUWzcbDr
	 hb78PuFVtVZL4b5nqWsyqV4lIdKWojTkyajDS31JZM+b4e008FrTAbw9QPaVBdSznoWw1
	 WzfGocX1olOrQVZ9pU2pt6HSwT2q3lDXboEQxeuCImyxmSKhupxbq2ortKXHsWZL1q98k
	 OEaUUpvy09LRown8jFbYiFxN7IR7zCIy3ElS3OUk8MWodA5WzyQlL2RLC7nyGHFqo9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l2+lLKAE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED97C606A31D;
	Mon,  7 Dec 2026 07:50:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l2+lLKAE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796629839;
	b=eYcHk/ri2bkEOL+8/g+IqFHelAyRjhCIITyXSvK0vHPkRGrTgl6jR67389uY7CSKo9aR
	 qrB/guazcaPBa6S34XjIjITp5YaZwN18wbrJ/DGMvE5xlntdEceHu6fwhYu+QQSR0X1/d
	 6XG8P+P7K0BWh1H5SwRxK7+2x5EiV0w/QZEeiz6KynPSlVpsS2EzBKgJcON/TMTgZ6Qg+
	 LwWuuDmkR73lGLPAAxxFAehLjdmrnzIa5sHg648X8VT6vJVUXMk7G0xSs3Sj+OCG+eI0U
	 JlxAobSFJT69m+l4nFD7iZb+ArUmBzF70EclLMVbR2S7UGvqOHxXqWLfhyEaQjJXEZw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796629839;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=54VMuYcAKNS4ToF4TdDsnu7RcXLJa+45Q2i87DZl2iM=;
	b=uDs2WfHyXp8VOidCyF3FgO5Uk3oc29w34mSBGPY8+eGLWPGJH0c5LBWh1Qq3oMNRZxmf
	 pYwp/YYeAh/HvXeQ4A5JHNd8UTyTzXEIzGbpPcpbaYn8k/clI5GQUkNm3Txk/F5TSZmZ0
	 zFgK4gtFxHx5kOTPCUEX9VAONxrFX+Hfov+a68YRx5+2DynFIR/JS71jZC8bpeWl8QncE
	 3c8qXEX+miuSCeSeHYuSqeuYH3aKGEutsZsgi07I3b872KFzQ1P8xcmmeSiiWB3rBaQvN
	 +KV6yZjQAhbBLPv5PiEqxBi/+MA1M9lVUMsTHKXWUnxwuvaV1AV6JLcF6pA4eIyD3UA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4C2B71F00936;
	Mon,  7 Dec 2026 07:50:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796629839;
	bh=54VMuYcAKNS4ToF4TdDsnu7RcXLJa+45Q2i87DZl2iM=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=l2+lLKAEhyYr5CRM0rnKkib3aoKPgTY93OZww+VSxCBtumR2ESsAtelvkixqo5XoY
	 EaDD0vjfos4OO5eJfvTtnVUq+R2k6Av80PpOFYMRfTFxiI6YQp+5u5nCcc7wf7chpF
	 xnMlyxClDUfd3kddf0c0pXFBDZ0mJ0hHvJoeHVRVL+DzX+trSgfPe+RyQqQ50+VHQO
	 g2JLzTyxByJ8gG0gMFbRvIMzAF/7whmP78RKRbKG6VqNMWxSAs5aOwrfmyvA6uxHZp
	 9pq5UJTsbs6SzEfNmwGiBgrMDJdUZjNxaZi6Sik8ZWRNofq4xf7cV/dosogIK4aDhi
	 SySrQg+KfKcVA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D0FBE50B82;
	Mon,  7 Dec 2026 07:50:38 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Subject: [PATCH 0/2] arm64: dts: qcom: sc8180x: add Camera Control
 Interface (CCI) support
Date: Mon, 07 Dec 2026 08:50:36 +0100
Message-Id: <20261207-sc8180x-cci-v1-0-ecab520a9597@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNz3eJkC0MLgwrd5ORMXTPL5MRUEwMz40QTCyWgjoKi1LTMCrBp0bE
 QfnFpUlZqcgnICKXaWgDDxVhRbwAAAA==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796629838; l=1149;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=/nWXuVQZO079lLVY+9fFvK2Xucq0Xdgh0fxmhsRi2f8=;
 b=Ugnf+1RZ+9F8RL2N1A4GVa+UWYIMI9qquZEUXNHMathElE2UWrg29GZrKWjYCu3W6XdIc2AHf
 semfr/d0zHGDcKvIHZDdIVi3NzyzOZKRdrSwGNoe6YoRdi3hKq8RXvM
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


