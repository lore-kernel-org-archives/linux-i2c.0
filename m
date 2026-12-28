Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798438433;
	b=Xww/Irg7YCaUALdy4DGDTQqNLGYTtW/ccfAHVzIjB/DADm6QBdWnrgJ8xiCTSLR4YTf7
	 70bbV/RiBzKgT/6gr4fuM123cE4TdijVXO2vcddh/9jCTbOl228pjfraQEcMLFsD37HI3
	 ubh5wrFnMKeGdjk0fRCJdCdGSf1NyUU48ij8mcvMmy5EWo456oNYKmFcEiQASGC97g0W/
	 uEy2965JbMkLVUKzYu75hpLepPiHNvGpRG1NdMkuXHbb3TaMaFrWhnXmzJg8ZT2xjHWEr
	 Y4UgDxXKaSZIwsLxCCMpUibOxS44XEMCGx8Cc4ZCp/4JLEP7B7eOvCU7aLqBFaeQ6Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798438433;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xv57V044ZiTwwFPCjj9YoPdwsNjGrVQScF8FEy/Mm0g=;
	b=Auurgh68dOsLIi2bJ1Y74BWTG7i9XTT+9Tb+zRpM5v2eSymGw1a6B/4RgsyttZfQcH54
	 2m7Y8YvhiOWeL6n5o5vWl3M6ruiOO6+TPyDeVPgFbxAbW6v9qVyivNK7VnGS6sCXDHsJN
	 LI2IZ/3f3+41Vgukq5HrVpFWxAuhOlKILkiw2kTHRwVtO2BvKM/cKQblh5lWSN94cS/c4
	 CSugoi6WKyR1ELwISaoQlFva275sU/Wh+HwDi5LNbVBlgkDsuYMz9GJXHpc/KbXiuIcis
	 BQp41G89WfTq2295pw59X/qezEusd8Ezgjqh5K/rfpCMCTVqY3GyAx8FTYvWjuk/jJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ef1DTJ/h";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 459E7606A31F;
	Mon, 28 Dec 2026 06:13:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ef1DTJ/h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E91BA1F000D9;
	Mon, 28 Dec 2026 06:13:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798438433;
	bh=xv57V044ZiTwwFPCjj9YoPdwsNjGrVQScF8FEy/Mm0g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ef1DTJ/hec8Qf6mlZPKK7vtsSVbAmxjy7f+axHszrwofFlOcktCb9Xqi18P3+mTEP
	 0Yjd4Cs5xF7+iZWyjDu7m6M8TByJaHoKz0cj/HpSbLJRH27Nn8bnZ2teaD7KEYyCTl
	 BVI3WC37PJVQmMi/dkA0aDNr249V6hrqbTN+w4Bxk+CmrachEBz739KZayaRgupooa
	 pq+pHZZH3Hl7P09ECkR3qHGZva6QN9UrsA8RkpUHj9UbKHf095DfO/KzYayvAf2+lC
	 svVwV0vv6G/fskUAG9hcs7q2KC/WMqcytA3T3m7H1nIRdQ7k8WLYF/Z94SljfP0HKA
	 omYytAkn53gHQ==
Date: Mon, 28 Dec 2026 07:13:48 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Shiv Prakash Gupta <shivprakash.gupta@nxp.com>
Cc: andi.shyti@kernel.org, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, peda@lysator.liu.se, linux-i2c@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, vikash.bansal@nxp.com, 
	priyanka.jain@nxp.com
Subject: Re: [PATCH v5 1/2] dt-bindings: i2c: Add NXP PCA9641 I2C bus master
 arbiter
Message-ID: <20261228-clever-fragrant-serpent-e2024f@quoll>
References: <20261226221038.4069835-1-shivprakash.gupta@nxp.com>
 <20261226221038.4069835-2-shivprakash.gupta@nxp.com>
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
In-Reply-To: <20261226221038.4069835-2-shivprakash.gupta@nxp.com>

On Sun, Dec 27, 2026 at 03:40:37AM +0530, Shiv Prakash Gupta wrote:
> +  i2c-arb:
> +    type: object
> +    $ref: /schemas/i2c/i2c-controller.yaml
> +    unevaluatedProperties: false
> +    description:
> +      I2C bus node representing the downstream slave bus controlled by the
> +      PCA9641. Downstream slave devices are declared as child nodes here.
> +
> +required:
> +  - compatible
> +  - reg
> +  - i2c-arb
> +
> +dependencies:
> +  interrupt-controller: ["#interrupt-cells", interrupts]
> +  "#interrupt-cells": [interrupt-controller]

You should only need dependency on interrupts, rest is from dtschema.

> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    /* No interrupt output connected */
> +    i2c {
> +        #address-cells = <1>;
> +        #size-cells = <0>;
> +
> +        i2c-arbiter@74 {
> +            compatible = "nxp,pca9641";
> +            reg = <0x74>;
> +
> +            i2c-arb {
> +                #address-cells = <1>;
> +                #size-cells = <0>;
> +
> +                eeprom@50 {
> +                    compatible = "atmel,24c32";
> +                    reg = <0x50>;
> +                };
> +            };
> +        };
> +    };
> +
> +  - |
> +    /* INT0 wired to SoC GPIO */

Make the example complete - missing interrupt-controller.

> +    #include <dt-bindings/interrupt-controller/irq.h>
> +
> +    i2c {
> +        #address-cells = <1>;
> +        #size-cells = <0>;
> +
> +        i2c-arbiter@70 {
> +            compatible = "nxp,pca9641";
> +            reg = <0x70>;
> +            interrupt-parent = <&gpio1>;
> +            interrupts = <5 IRQ_TYPE_LEVEL_LOW>;
> +
> +            i2c-arb {
> +                #address-cells = <1>;
> +                #size-cells = <0>;
> +
> +                temperature-sensor@48 {
> +                    compatible = "national,lm75";
> +                    reg = <0x48>;
> +                };
> +            };
> +        };
> +    };
> -- 
> 2.34.1
> 
