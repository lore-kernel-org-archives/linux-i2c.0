Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798593108;
	b=4fBSfvTjYUXo49tjEIMgn2Cy480nV2z0ZlyWecdyVVnvWvY4YKi4LhdwKo3Xis2y4ayV
	 dvrxR6iNnDEUXj0p5sqlIyGyFmEsJyV7ugNfpDAX2qx3oEZb1BwT3dSKDaSHv5N0njLaK
	 qx77cPwx0wpx0gcgDHP7hclPG0NxHNmCiPmD+PaQuEN+bI35w8BnvUo9EyEkXhzTnwGhf
	 k1gfHe1sA1kp/UvlGcUy6qVb5arqYRgQ1HPcCE6fqdCLBHu2AKdAuV8+oH1PPQNmv4fs2
	 7u3MFQCxAwhBsJ5Rx+0qfnirFgW92nB966DKNyXrDqlEpEX+LJ75egSz4D/SpbMmQ8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798593108;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=5U5g7qb2ZBCeTqMmSoMQSRLfqxGkhI5ZES/Gkrr8Xjc=;
	b=AUffcOTGVv4Lt/+rbeyNLXg5E7FHjC00DB7Kto8uvorYZcJH1eAUOgs+d1Y2yTRz2WpN
	 KMSpwEe0ymsesoTD25Gy/TvRXX3BSmM+6pDZiW/FxnIIdDkVf/KkAGLuVWpFduU9rV4R/
	 Q5PGz5fbQ3OcdyuP31QG4Xpx3ctinQbEYY59OTAIRnJt0m7U1YaN6T7+pfRt8GPlGOs2Z
	 KK+pLVgGBky8QPbP52fNJebzNWa/9FhF9lY65pyrLbTXtxQZPaluJhRpdEgqX2oKGO8SK
	 oDKdqe2zG1Y69Xn7UAO+PTiBJRjzb5MHXN+DhbMPIRjyVcHpA5yQitiwDSqE75DEuRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="mya3/Por";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E977C606A31F
	for <linux-i2c@vger.kernel.org>; Wed, 30 Dec 2026 01:11:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E977C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mya3/Por
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so60425495e9.3
        for <linux-i2c@vger.kernel.org>; Tue, 29 Dec 2026 17:11:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798593105; x=1799197905; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5U5g7qb2ZBCeTqMmSoMQSRLfqxGkhI5ZES/Gkrr8Xjc=;
        b=mya3/Porzk8w1JPjlvVXS2Bytqk/xTZu5arzCPBExMgcYpMy3dNUCkjZJFTJFX+FcX
         Ji4K15PbfYaTEfITrf7hA2P1sZVzA+0QSOrYkPDmtaccZTfIYMN9imzI+R/fYCmx+Dsm
         /w9Xp5jc7o83gBKlhv1NqNpu3WpWiFKpuyVlQaML6TwK0rF8q3ceGbxmfpf8/VQzRrFP
         sb6k4OlN8RFY0hsoh3T6rvRTwkTDGgAvzHUsGdOe545CixU9QhT4I3YiUSmlv1w4EFrc
         Gv7dafGoPXprAUwi3B7tTMOvcGI9XGX76ihmzcfnR/LqZa8u/U1GhmibvVQuvdeeAfA6
         KAlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798593105; x=1799197905;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5U5g7qb2ZBCeTqMmSoMQSRLfqxGkhI5ZES/Gkrr8Xjc=;
        b=zP37enhJq7GBeLGge/ObGEb0RuN9xOHginEdYlLwZZlVrTmEDOQvM3joEGAWFB+seq
         FxtOcvKoQP0spWHj/OUXQDet/JwzYGz1bu8aVcIrY5hJhREreLosGv1tDPDHLQj9F5Ye
         fZlqtlgkZyiFB0dche1WuEIT7m3KHVeXiFjVrnqQcuvazREzn5AIiJcG9vnrZoxyiaxf
         xqx5HuUrGH8AaVTSmtcStfaohH/6C3AnXIuJ1s/lMa/7Mb89sgYKPzB9GfIHviKDv6nS
         RGmfj1uzKEscrcmLC/9UCZVBEF3l4q0GfRc2xpRb6CZWTMRwMF1OA2WEEpJlUUVZBJ3i
         L2kA==
X-Forwarded-Encrypted: i=1; AL+hErFXxP9WXY6kJaHwFwQhs4471gMZB4yEe5IkQHLJfqulG91JrU1gHBDvpliGS7+V01x5EBprhYKlI8Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHK7i5yHxDiZcsp3liLUTvs23ITRYel94KIkbzDTfTbUUwlMaEt
	IkI8JYvp3fql74c1SgQK5VUpPvHWESizEOfLwoLNfDaoYUiqNOIZfnzvWRZ77xCFtEc=
X-Gm-Gg: AZFdTZezOsF3ERIHPH8ZqyGgEf55I3YtI0lOV6VpVv5Kz2ECLHBWGtnjR6ELZlST/w8
	OhpUghoya9UE1PeMK6Uoc/R/j87TeZcyc6ZWCsonzYX3st8xcvj8rTlMjb5XsMPndeWsl8227Ag
	4R3i6OvJLejQfCOLtm81XHPcesTEbWuYjjma+7s445jYW7SHkhTjZcLkQIV7vlTLU7BnmWR8Ocd
	a+pxBDcJKIgFkgDATyAjqjNOQBet7/ZOZ2qOSCVDenvnYcOsGvp4qeZNUQba5uE3Ih0VCsYv2ze
	clK5F6RVDhb9UQ+hcTBuQbAwZs695vuQzgHeAtPgg09GDso9NWBjymC5I9vBbjDqXu4bM0DKcGi
	Vsxb8gHpjc1ogRTAcqJDD/RyGhnSRgqgheUyUWArlJyqCSqFHxGQpdzMBePJgpmdF11FrElLsLq
	cU8X0fnNCJs8OK5dRJJXM1Dy/KlCn1U1DAP42AE7wFTd24QHNU11ZJHLNfgTU7NUhidgZKWY08L
	J9DdbUui+fyJ0SX9hYaUBylvZM0eaZMfqRnMzdIwBEyQu/T28hf6IBBpl05PRxTnjzas7Nf+EJA
	CGD5W5oAqKIWzz3eq/+M/hiSXZQwqude/3m2aMGcx91IxuKUdg5+wZ1O
X-Received: by 2002:a05:6000:2285:b0:4ef:debc:4031 with SMTP id ffacd0b85a97d-4f005f070c8mr38964165f8f.22.1798593105390;
        Tue, 29 Dec 2026 17:11:45 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d3asm71479013f8f.40.2026.12.29.17.11.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 17:11:44 -0800 (PST)
Date: Wed, 30 Dec 2026 02:11:41 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: lyf98405@gmail.com
Cc: Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-i2c@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] i2c: hi3516cv610: Add HiSilicon Hi3516CV610 I2C
 controller driver
Message-ID: <azRZTL52E8QFuq7y@monoceros>
References: <20261228-b4-hi3516cv610-i2c-v1-0-73099003ab35@gmail.com>
 <20261228-b4-hi3516cv610-i2c-v1-2-73099003ab35@gmail.com>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="3yv47jgbezb6g65m"
Content-Disposition: inline
In-Reply-To: <20261228-b4-hi3516cv610-i2c-v1-2-73099003ab35@gmail.com>


--3yv47jgbezb6g65m
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 2/2] i2c: hi3516cv610: Add HiSilicon Hi3516CV610 I2C
 controller driver
MIME-Version: 1.0

Hello

On Mon, Dec 28, 2026 at 05:01:04PM +0800, Liu Yufei via B4 Relay wrote:
> +#include <linux/bitfield.h>
> +#include <linux/bits.h>
> +#include <linux/clk.h>
> +#include <linux/completion.h>
> +#include <linux/i2c.h>
> +#include <linux/interrupt.h>
> +#include <linux/io.h>
> +#include <linux/math.h>
> +#include <linux/mod_devicetable.h>
> +#include <linux/module.h>
> +#include <linux/platform_device.h>
> +#include <linux/property.h>
> +#include <linux/reset.h>

<linux/platform_device.h> already provides of_device_id with less build
dependencies added than <linux/mod_devicetable.h> does. So please drop
the latter.

> [...]
> +static const struct of_device_id hi3516cv610_i2c_id_table[] = {
> +	{ .compatible = "hisilicon,hi3516cv610-i2c", },

Please drop the trailing , before }

> +	{ }
> +};
> +MODULE_DEVICE_TABLE(of, hi3516cv610_i2c_id_table);
> +
> +static struct platform_driver hi3516cv610_i2c_driver = {
> +	.probe		= hi3516cv610_i2c_probe,
> +	.driver		= {
> +		.name	= "hi3516cv610-i2c",
> +		.of_match_table = hi3516cv610_i2c_id_table,
> +	},
> +};

aligning the indention in only 3 of four cases looks strange. IMHO the
sanest option is to use a single space before each =.

Best regards
Uwe

--3yv47jgbezb6g65m
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAms0WkQACgkQj4D7WH0S
/k6FZgf/VZPi2/it+jhkh4x/s6oqjmtN+y0bpgkPW2WteF5FrH60U6gCzZt7+jJk
xjuaDFMDR/kt5kBTcYEcU4KFJV4yP8dsg1WzJ9QKQNPi+x0sx7NoTJcN4CYjgUY3
eTlCqXjXJaqqtn0wYvNAG7uHGQR8MtEVuSlOFNBjBeud2F16nbHamfCd+eMSKEYd
LzJbZOizUk4cMuqnyhrh1RBZvUQB4j9Uv+abErdKfn0J+gqiDVRRd1N3VqdpDAa1
oxiM7foLphN8Z9et993fvxBrcBA+DD6UJ6ozAzLXTSkyoq0TdBVExK06eqmibmdi
SULpR21FXmpQgwcbpQr7zDZksJTjUg==
=fw4t
-----END PGP SIGNATURE-----

--3yv47jgbezb6g65m--
