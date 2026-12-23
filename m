Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026347;
	b=YzsMGYkJr5E3k2dI1VTPyAXH6cLAgCeW4XpaEFy8MIlqrpXXxWofzh9rGVPwXdziFmIc
	 zNji4YBw28MrnLent4P2CuH7Cc9QkO1k9HYLRHYicyJl0rVAFnvRA66EGb7dxkXqm69YP
	 3sa2aDveeFWzeOWI/KtEuoQBIljcbrkj615Op3T4znR4It1kHkg1W4e1B/seZ+U0Eq4XW
	 qp7DPgBul9DGhPr9Z9A0GlzNNM4qBBYIlT+tMtrFdYNrWp54QAfGSE+lgpvqhW9meUu4K
	 SFVhPW2u+6c5x+LqdvFRwnzAjIV+riEkoeqCkblSMXcp2sgVItbnzcu+anjqDsWLHoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026347;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Wz5ywqeU9lwAw5u+6KKmL7rJHUEW/WHJTXdZuijnYJk=;
	b=Yj8szw92ZfLVpIEvS4JZZpuV+Zqzd3qy7W6pPsX9Q9Zb7eqbFvyTTr3qGFDxJAm6wq0e
	 cpaRQd23rQhPLvamluezzEuZQQcv1KHVT51qpUHaaQrKvK+duuUzS3Z2GGp5JL3Ft2S2R
	 EN8xx6NTqw+lqBncwsm2leTQrMNBQzPh/suXnIJ/hpTA6r6MUR7fm5u9qANu8dqS2DsEp
	 /9Oba4HGAKMLpcfGxGBtY5qN4fJuJPgvcpfDOBH4jDY752C/hg/26zIc+SqgSrtlUtzDb
	 MlXXEbyFqqOW1apZm6Xw6r/GqGG2ZYr8UGYp13/kZkBDkilg2njGfX0MTXlQVrsesKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N1thklWs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4392E606A31F;
	Wed, 23 Dec 2026 11:45:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N1thklWs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AE9E1F000D9;
	Wed, 23 Dec 2026 11:45:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798026347;
	bh=Wz5ywqeU9lwAw5u+6KKmL7rJHUEW/WHJTXdZuijnYJk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=N1thklWsg99X2IXwV9OJt4AFQw5gZ9um1mK4w/IV+D/BaD1u+4MQ3RBiTgYHEG5E3
	 9BlOhFgUiBy/U65GDkTvSPDo16o+0rVcIKpjXpVWejVzYYCr/78zwKDMEWENcVuIH2
	 vtZP+xTllLBTf1OR1tdTilP3dYLk7I0474i2ZHLS8vYv/kuAT0QMk66jnj1lcw6iwp
	 HYhPvbv9UZ6/Y6p/PAyufEqwjzXcxPqp9t/dIymvbi2f6a/9t1ql0nOnz0pbs1owPR
	 qVkWnJrlCYkec+heK6fFI0hjQKGwJ32OKKkaCs8OYrIx5KR8Z8nf+B+hM+HIt/BLPZ
	 leAK8/r2qf+jw==
Date: Wed, 23 Dec 2026 12:45:44 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Muzaffer Kadir <muzafferkadir@mainlining.org>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>, 
	Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Bryan O'Donoghue <bod@kernel.org>, linux-arm-msm@vger.kernel.org, 
	linux-i2c@vger.kernel.org, phone-devel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 03/10] dt-bindings: media: camss: Add MSM8952 CAMSS
Message-ID: <20261223-righteous-skinny-ant-9ee987@quoll>
References: <20261223-msm8952-camss-support-v2-0-840b98d8183a@mainlining.org>
 <20261223-msm8952-camss-support-v2-3-840b98d8183a@mainlining.org>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261223-msm8952-camss-support-v2-3-840b98d8183a@mainlining.org>

On Wed, Dec 23, 2026 at 12:07:58AM +0300, Muzaffer Kadir wrote:
> Add bindings for qcom,msm8952-camss in order to support the camera
> subsystem for MSM8952.
> 
> Signed-off-by: Muzaffer Kadir <muzafferkadir@mainlining.org>
> ---
>  .../bindings/media/qcom,msm8952-camss.yaml         | 274 +++++++++++++++++++++
>  1 file changed, 274 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/media/qcom,msm8952-camss.yaml b/Documentation/devicetree/bindings/media/qcom,msm8952-camss.yaml
> new file mode 100644
> index 000000000000..aff5e9c3a597
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/media/qcom,msm8952-camss.yaml
> @@ -0,0 +1,274 @@
> +# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/media/qcom,msm8952-camss.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Qualcomm MSM8952 Camera Subsystem (CAMSS)
> +
> +maintainers:
> +  - Muzaffer Kadir <muzafferkadir@mainlining.org>
> +
> +description:
> +  The CAMSS IP is a CSI decoder and ISP present on Qualcomm platforms
> +
> +properties:
> +  compatible:
> +    const: qcom,msm8952-camss
> +
> +  reg:
> +    minItems: 13

Drop

> +    maxItems: 13
> +
> +  reg-names:
> +    items:
> +      - const: csiphy0
> +      - const: csiphy0_clk_mux
> +      - const: csiphy1
> +      - const: csiphy1_clk_mux
> +      - const: csid0
> +      - const: csid1
> +      - const: csid2
> +      - const: ispif
> +      - const: csi_clk_mux
> +      - const: vfe0
> +      - const: vfe0_vbif
> +      - const: vfe1
> +      - const: vfe1_vbif
> +
> +  clocks:
> +    minItems: 28

Drop

> +    maxItems: 28
> +
> +  clock-names:
> +    items:
> +      - const: top_ahb
> +      - const: ispif_ahb
> +      - const: csiphy0_timer
> +      - const: csiphy1_timer
> +      - const: csi0_ahb
> +      - const: csi0
> +      - const: csi0_phy
> +      - const: csi0_pix
> +      - const: csi0_rdi
> +      - const: csi1_ahb
> +      - const: csi1
> +      - const: csi1_phy
> +      - const: csi1_pix
> +      - const: csi1_rdi
> +      - const: csi2_ahb
> +      - const: csi2
> +      - const: csi2_phy
> +      - const: csi2_pix
> +      - const: csi2_rdi
> +      - const: ahb
> +      - const: vfe0
> +      - const: csi_vfe0
> +      - const: vfe0_ahb
> +      - const: vfe0_axi
> +      - const: vfe1
> +      - const: csi_vfe1
> +      - const: vfe1_ahb
> +      - const: vfe1_axi
> +
> +  interrupts:
> +    minItems: 8

Drop

> +    maxItems: 8
> +

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

