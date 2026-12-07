Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796649512;
	b=I6VWMwCgYTicVPbxfO49dW4d6T/4GMBvfxI5NLlarYrOwDtfnxGwSv6lcnlCaJ2sD3Dm
	 CizKTONhuVKXQr16Ssa927m62G3bvd0wnaGKQ8s78hcFVz65pUppxktTeclyBaM6e/Hc5
	 4cbLZkxxlEHgLr5/DdNqtkJCOe78jTxBjXmy9wa02YCoQf/2LiMbGMfn/JGH/X0Nz7bTV
	 eYVxhH//KO92EiVcSu0hujWqqEoxMt91+vLBiy0hTAnYXrp0P/s6Kb/cq06HtS6+MgoDH
	 ZDD4utI+n0zOpJUoP0WUTZb24gEaYhxDA+tY+Wt1Z0cOX/mXARMj0r9bMeSocY1Ahow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649512;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mi+M5MuDsSj3mpOTSUJlHRYjr7De0tTih+ee22obJqE=;
	b=KRMlUEo3Szi1fv5WNdOjxFldDVVz0xq4GhdiYR9Jdxb7YtLx3xD0A5S/vwk4NT3z7a1t
	 g/4dUfer/tK1eYjLoxyw/yqZR9o2FtaqXTqnKGoxx9yV9EjSLBCW5/+ILsXlSeCsBczhD
	 xb3TGjgww6Yebff4aeoGi28wUHq6h2EEn8Xa+ooF+I5QL5gkTPuH/SpGi207hGZYfY2hX
	 PNiyQuyLeZRYooWP5sD/UZxHur8SQYneWarmg6eeGXK1fwEx1Ajn1wjRS7VzzmKiB8cag
	 VFkcZQK8LYIjOBTiB5o8DkMB6ce/dQvwNaGJz55UyCmLnu2P1XP9psIIF79ndmHN1Vw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SyvD21GW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFDD3606A31F;
	Mon,  7 Dec 2026 13:18:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SyvD21GW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796649512;
	b=EbW3nh7YZMN539eOV1HFC5tXSB0xxIOOFivAoag+4NDKcb8ZAijObvH4TrZEHA7neOHN
	 6xMAprT4IALixj3XmhagAsOTY/eyBJPFtzygLFSv1Ir7RT4HiCFghKXN6s6sifLQEORr9
	 kS2K7cZGOJ9Q+kLdaG75AJRm4QDbnkNXQsvnZF0+KaZYbZzTmb+VbWSsi+vrTSJmbaG3g
	 PNebAhaPLV8Hn2AtQg8ARYtuHagyE7Rq6ODCDRepA1eeoYc2OtVkYJ2qtkJe5SwIkjKr5
	 iiPR1rqqDaAaq/1C2zVPAfjwLF8FSZRk8DxAqEqerQr1JRJcp7BcI9tFE3N3zr1TOZA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796649512;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mi+M5MuDsSj3mpOTSUJlHRYjr7De0tTih+ee22obJqE=;
	b=kvbCwY3IB6LpezyMJzKjSlcMOzPtcdjyj4Tqyn062AJuT1m1KETRP0UWFrJxMBr+fHLy
	 6vv79nxz0etE35AoIJdybJ/khdJuuRlA9zoV362pPdOUZtsAvxQIG880yH3RBLEW+7PmI
	 futHr+O4v10JfdGxnYiKRbfXIRTuKL/QiJ7HxdK27bGWHAHfSOQMW0SHpz0M/veGMT3u3
	 XGiSyLDUWgv5dV4sBd1DXtlEL12NUdF9yawyiBK+4sCQPz4Lh5T5lp4nn6BgRSn1wsjWv
	 S5HBQ49SzzSYUDcvPp9AAHxJTwfu+2dIS6N4QpL7mDl0ZoiaZjUd/6eGjyrF7e2n4TQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0B7251F0093B;
	Mon,  7 Dec 2026 13:18:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796649512;
	bh=mi+M5MuDsSj3mpOTSUJlHRYjr7De0tTih+ee22obJqE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SyvD21GWGWiY8yDCzxC5ORymfLctzXmlWFSL3faMl3kKNovkvhB3Zfak38qQOKFgE
	 ULeIpybEz07Ca/cwueNyMVLf/tKVV8ksCN7pwip/2Sh1L9BW2wAKOmPp9s9AAMPq4F
	 j7KYRWNvnwsWReGb5spKpe3hwxdKU7/97Hn2KlWLXW1EzXVfqgsk0jnqQzAvAFK0sT
	 mEc94Eyq9qC5+IrS6k/h65HwbfMp0ONn38NUBk8jklLXi0324e04NWoE1AODkOtb0x
	 1UIl4ZyiMNJfh3+PypRJ84rgxY2Hg1uatXlb5G87SEIGI6VKX6poCjMFvGQsHFh3qV
	 U3O2XDkbo6aQQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8E10A50D30;
	Mon,  7 Dec 2026 13:18:31 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 14:18:30 +0100
Subject: [PATCH v2 1/2] dt-bindings: i2c: qcom-cci: document
 qcom,sc8180x-cci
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
Message-Id: <20261207-sc8180x-cci-v2-1-8f9cb9e33cba@gmail.com>
References: <20261207-sc8180x-cci-v2-0-8f9cb9e33cba@gmail.com>
In-Reply-To: <20261207-sc8180x-cci-v2-0-8f9cb9e33cba@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796649510; l=1386;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=l3Hlfzzreha7d0Mcvg9ajShI4aSX6Nj80Qkq48iAAuk=;
 b=5x/utVVneuMf2s9JQqtFI+IcUNcOf7H6HlFwzwHqRNprrMB8/g6FB5p91VI3K9/pQRIP0BR+W
 qec6RA1JJyGAmSV8kJF25yj9zjHeQffptyU9lQt2MltnwcCnSQ/TqII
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

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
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


