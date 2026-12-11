Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796988392;
	b=wG6IMCJLWODrDkVkU9yeAvGZ6pOyarIdWL3WyX+hhKs7WDUCSoeVR2RrkvQgsAlKE7Le
	 KQE9DuVQv6wpn+FngY8nza+4vNw3p90ObkxtVfogimxHxTl/l1arPxLlT+PnyYAJEZBJ4
	 Q47rKzKNsEZbjcJMEE2E/qkS0waw5n4FPDMp1btZIiJsyb8Ee5J+c8a8nL1vdsaLFmRAU
	 ZYnr3lgntB1poBU5r+SjKvkC+1Gj6xinpHMvijLOe1O0MLlrVfQcKDOOvHAbUb0Rs1iZj
	 VLmv7p7ftJ+esR5OENzIkc3uI7EJyyrvfYVCYLbwgkFN49oBEVJNYscEuoJd0XoocwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988392;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=eChnzh9AggaZWMbeFaKcDAfGUMuX7JL0FKsKyXm/y90=;
	b=LfHZ++J+I0ATJbRlmN1G1NqhIN93iPxQyq2MmweGHZMf+U8aNI5oGNQtZ5iiJepO2OvO
	 MbGnIjLHNQexctOBlOEC9WzEzbz83D+Q1QzIbnihFrgCAtqpNynK+w2x8w0TBH/ghcAsG
	 YrwG4nvgXq7uMA6/CkhXVKEGZfVHbcFVh1diQPAEnrDIRZZGW1VpVhaJhjGnKScc2fugP
	 qPs5EEJ2HSnpvzxWpiueL1IIDqWLHZONlqrWPjSfDZ+xV9qVX5fR3LRv9s+TWqPYNgspI
	 0NgzduV8KmbShVNHDn/PDCw3RgM0PBtEsB+ei84JmtqZzVvatBl0f62ztCuNcpnD0gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kT6kDzUY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBAC8606A31D;
	Fri, 11 Dec 2026 11:26:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kT6kDzUY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7B251F0092B;
	Fri, 11 Dec 2026 11:26:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796988392;
	bh=eChnzh9AggaZWMbeFaKcDAfGUMuX7JL0FKsKyXm/y90=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kT6kDzUYqicKx+PozIA8d4AE6jTxUmlhzIUwsaGpFQqtN8dJBMptK1SXNEsLBv0VO
	 fzuno+5OFqIs36V08bpIjIACWC+SjLtEVTy6aT1IswpM9y53TglQZgD19T4GiKScxl
	 VrntXFpBd38KCzD4oQfTfXCIARnPQieR02zx8CnzOKS/mJNedWEnhOQiTdmNWjHsNY
	 QpqbquiGQu6zubSusYFfTFRVUNdAbu0hqTG5p17YqYXohxoCTR/nyWyyb/ofT3lqUG
	 au2QgVlYSNLhQ+GnJeLmeJTO4uavtuocykZphSsD8gBItTFPA2Zn2SyCFGuQwD0Mfk
	 6pxqqnRmBHKDA==
Date: Fri, 11 Dec 2026 12:26:29 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Robert Ijtsma <robertijtsma@gmail.com>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>, 
	Robert Foss <rfoss@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] arm64: dts: qcom: sc8180x: add Camera Control
 Interface (CCI) support
Message-ID: <axvd0a409rqyfY8i@zenone.zhora.eu>
References: <20261207-sc8180x-cci-v2-0-8f9cb9e33cba@gmail.com>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207-sc8180x-cci-v2-0-8f9cb9e33cba@gmail.com>

Hi Robert,

On Mon, Dec 07, 2026 at 02:18:29PM +0100, Robert Ijtsma wrote:
> Document the qcom,sc8180x-cci compatible under the CCI v2 Devicetree
> schema and add the two disabled CCI I2C controllers (cci0 at 0x0ac4a000
> and cci1 at 0x0ac4b000) along with their TLMM pin states to
> sc8180x.dtsi.
> 
> camcc-sc8180x is already present in mainline sc8180x.dtsi and wires the
> internal RCG parent clocks in the clock controller driver, so the CCI
> nodes consume the three leaf branch clocks (camnoc_axi, cpas_ahb, and
> cci).
> 
> Verified on a Microsoft Surface Pro X SQ2 (SC8180X), where CCI0 bus 0
> and bus 1 connect the rear OV13858, front IR OV7251, and front RGB
> OV5693 camera sensors.
> 
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>

pushed to i2c/i2c.

Andi
