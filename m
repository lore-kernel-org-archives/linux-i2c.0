Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257608;
	b=LBkxTXm9M4kwrM2aJZLr4wTKmSWPhsdf/aFj8tcTFTMoG0mn1Zq8PiMbhlpwcPOgLaOI
	 0JGLp7wB3v5kT+7qvdVDogOstz/E2CU14NDUMiRLXRd0mRs0KTKLEneTX9z1DCL4waGFl
	 T8JJnTdvd1YGVuDKo2GlA/nm0TBcaaGtwp4HbiewsQXkyk/NmiOhH9Uj/C4ruhfknRdkG
	 Rf0zO2FW3LUgDl832gqaoLun3/bGK0S4HiQL420zDsWdQK2r0rx1hf3wECM7LeICDRP6i
	 8KeAgRSFyyLz44eg7VZ9Suef6PWr/JxdhFnw1sGYkyVPJYNadnujJ8ZcOSe3ePsVoMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257608;
	h=Received:DKIM-Signature:Date:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:From:Cc:To:In-Reply-To:References:Message-Id:Subject;
	bh=qKEWX8KjWaRK4YDdeOsjNYlubJ93s43L5kj+xpKHHa0=;
	b=aM0yHkpbqy7ZoU3TRnpEy8mNQXe4LvfHZOzKT9Y4tgE25upmf7RR5VuRGi9dTyHZEdnF
	 pcz6TLyv0xEGf3h3gmSRWLw5v2NN6Iv18KG1zdk8WECRcHrQatg41sOov+C0nZUUMfEpo
	 9ZF+DNvcgZkTRg9oOud9oEEQB/1jTQDEqjbPjlK3vLCTpApc2o4Q/cYeCQKSsUU9RDIOq
	 bnGtAcVQh2yQqnp+uuMpdCx02D9quwXiNEW5trKbtukWBMXiKFs897oKlcB6VCKocXFkR
	 X3q4cAiYAQp4n5qbqI9lKnOBuhevEsxvolhdjJ+JX3h6GZfoLw+eABLR+IiadKR/QDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TR0m5NhB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E016606A6AF;
	Mon, 14 Dec 2026 14:13:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TR0m5NhB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B25BC1F0156C;
	Mon, 14 Dec 2026 14:13:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797257608;
	bh=qKEWX8KjWaRK4YDdeOsjNYlubJ93s43L5kj+xpKHHa0=;
	h=Date:From:Cc:To:In-Reply-To:References:Subject;
	b=TR0m5NhBqpnH/BsxBMSDxv8lhUmUJwXIx7DioS36/uxLvSpc/tSPnsyOoLlIeS2wL
	 c82TPALAwseyG3MonZL82WJeEJfnZHDUQDUeeb8IGG077n9nEB2Csi7P3wtZ96JpgN
	 tysnYggpjTA4vH3IRDYk0JhAISyg7B/RZl1ZgvDt2SnZG8iFksUXSf4zbFrNaeWstR
	 WZBspRKO6EI2gXEq1bmPrSFfL/ce6EwP7lX5fkQ5jQQUVVKO8pQ/xAS2snyu7nKKZl
	 r2SP1TynvWDzKgAICjmmd80btRpwNHBEEJG/M31M9uPN3YsJsJbF4a28BA7o3NbKL1
	 1XbW3NmA/clVA==
Date: Mon, 14 Dec 2026 08:13:26 -0600
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: "Rob Herring (Arm)" <robh@kernel.org>
Cc: Chris Packham <chris.packham@alliedtelesis.co.nz>, 
 linux-i2c@vger.kernel.org, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
To: Jonas Jelonek <jonas@jonasjelonek.de>
In-Reply-To: <20261214103439.870334-5-jonas@jonasjelonek.de>
References: <20261214103439.870334-1-jonas@jonasjelonek.de>
 <20261214103439.870334-5-jonas@jonasjelonek.de>
Message-Id: <179725751320.3772933.6258254357444477379.robh@kernel.org>
Subject: Re: [PATCH 4/5] dt-bindings: i2c: realtek,rtl9301-i2c: add support
 for RTL9330 family


On Mon, 14 Dec 2026 10:34:38 +0000, Jonas Jelonek wrote:
> RTL9330 SoCs have four independent I2C masters with dedicated SCL/SDA
> pairs, so its clients sit directly below each master node rather than below
> intermediate SDA channel nodes.
> 
> Extend the binding for this layout and the switch-core-relative MST_CTRL_0
> offsets, retaining the SDA-channel layout for existing variants. Restrict
> RTL9330 clock frequencies to 50, 100 and 400 kHz and disallow SCL
> selection.
> 
> Add RTL9332 and RTL9335 compatibles with an RTL9330 fallback, following the
> existing RTL9310-family pattern.
> 
> Signed-off-by: Jonas Jelonek <jonas@jonasjelonek.de>
> ---
>  .../bindings/i2c/realtek,rtl9301-i2c.yaml     | 75 ++++++++++++++++---
>  1 file changed, 63 insertions(+), 12 deletions(-)
> 

My bot found errors running 'make dt_binding_check' on your patch:

yamllint warnings/errors:

dtschema/dtc warnings/errors:
Documentation/devicetree/bindings/i2c/realtek,rtl9301-i2c.example.dtb: syscon@2000000 (syscon): compatible: ["syscon","simple-mfd"] has less than 3 items
	from schema $id: http://devicetree.org/schemas/mfd/syscon-common.yaml

doc reference errors (make refcheckdocs):

See https://patchwork.kernel.org/project/devicetree/patch/20261214103439.870334-5-jonas@jonasjelonek.de

The base for the series is generally the latest rc1. A different dependency
should be noted in *this* patch.

If you already ran 'make dt_binding_check' and didn't see the above
error(s), then make sure 'yamllint' is installed and dt-schema is up to
date:

pip3 install dtschema --upgrade

Please check and re-submit after running the above command yourself. Note
that DT_SCHEMA_FILES can be set to your schema file to speed up checking
your schema. However, it must be unset to test all examples with your schema.

