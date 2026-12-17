Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531004;
	b=W2tpAUeYGfny2/M7yOf3rrHfzIGsq6VXkVyZVF+sVFESEHS9FkpeCb4lX27ArOm8xLpk
	 i+qNHw073GdWfzfWIOqHoJ5LHmK/k/1+OSw6yOlM+WITs35lIghfDs402WgpJz3g2lBy7
	 dHTty8BuJHmsuXKOr3DLeCo5wX/+dscd+VdblN/NBAejNmz+QL945O/TLTDE35lOuJv3A
	 r4wObrW179ZrY0sI1n5k7Vo4JvzXDKF+r/MxNsOvPaftokhyj0xC+ZaXUBLNJ6rP3f3vf
	 zfQbUoR7N+R9vrTEtqrn6xRFE+wWJNmL4BnTKIXys1ydkx0rUw22wtyHAhLt+7rXWrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531004;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZQkQKyOy1iIt7dEQRirrWzdAv4uanS9fPzJwgB9LZxg=;
	b=DxHhA47BjyRAD4rex/buCRS/JFTL5sjt/WMjkBw/obY9r4uHCLD9EcM/csNQYN16hWt0
	 B08GTDWzxRTCqa0bWwGkoCEPcqOXguIG9sGHlw7SdD6Brv14s4mkHXf0vq3938E+U6THG
	 OA+Fk/FfHmYVBUPYAfFXgNp7cOutVYurmqmKPqr9/H4fq8/fQeYN5TRR7VYJhai07ennd
	 9W/wII+ogZNAXQros4qDriyUEMYE3ZiwyibPEOztohJFoR2wyn0PYDes7RnRVmKL5fABE
	 5EV/UmvGORFV7gQVjwju4hvjQs24FP7gyML4XbWGRug6X7XYRpRJepGbRs/aNqJZpFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KCUG6FyY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EEF8606A323;
	Thu, 17 Dec 2026 18:10:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KCUG6FyY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91B4D1F000DA;
	Thu, 17 Dec 2026 18:10:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531003;
	bh=ZQkQKyOy1iIt7dEQRirrWzdAv4uanS9fPzJwgB9LZxg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KCUG6FyYuY9t9j+CCJbGKuATM+waqVmXoN1tkxqBuruxG+BLqdtiHB9Ar/UHb0g/q
	 mRIpQY1+UqOk37zIN/dFTQrFeyoim0IAzm5ssnwJSfzMdM01ArhbYviNhxo4qOMk+x
	 LUx7EDiXO9CR8YzMgGjLr7PMhbQNqD6vvzj7Rn+88lEOIWPuBcGqB5AkzRfsUkhHtP
	 ApNOtSbmXfFMwPBCL668zp35dHX6YiB1MYScRKXT4rU48SCjJ/WfEu1wHTC37uRnhm
	 hDllIFMbv8ORtHby9QxrsO0QLCzIPQUD7N5mKemTAg5Y0CYDvALH4vCYPIU6GXEm0a
	 NMK6UE68S29uQ==
Date: Thu, 17 Dec 2026 12:10:01 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Aaro Koskinen <aaro.koskinen@iki.fi>, devicetree@vger.kernel.org,
	linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org,
	Andi Shyti <andi.shyti@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH v3] dt-bindings: i2c: i2c-cbus-gpio: Convert to DT schema
Message-ID: <179753100103.629657.13853189163421791210.robh@kernel.org>
References: <20261210110104.552414-1-ankitkhushwaha.linux@gmail.com>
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
In-Reply-To: <20261210110104.552414-1-ankitkhushwaha.linux@gmail.com>


On Thu, 10 Dec 2026 16:31:04 +0530, Ankit Khushwaha wrote:
> Convert the Nokia CBUS GPIO controller bindings from legacy text
> format to modern dt-schema (YAML).
> 
> Signed-off-by: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
> ---
> Changes in v3:
> - drop linux reference from description.
> - use GPIO_ACTIVE_HIGH instead of raw 0 in example
> - Link to v2: https://lore.kernel.org/linux-devicetree/20261210103020.539494-1-ankitkhushwaha.linux@gmail.com
> 
> Changes in v2:
> - fix GPIO specifier descriptions.
> - correct DTS example formatting.
> - Link to v1: https://lore.kernel.org/linux-devicetree/20261210080256.479846-1-ankitkhushwaha.linux@gmail.com/
> ---
>  .../devicetree/bindings/i2c/i2c-cbus-gpio.txt | 27 ----------
>  .../bindings/i2c/i2c-cbus-gpio.yaml           | 54 +++++++++++++++++++
>  2 files changed, 54 insertions(+), 27 deletions(-)
>  delete mode 100644 Documentation/devicetree/bindings/i2c/i2c-cbus-gpio.txt
>  create mode 100644 Documentation/devicetree/bindings/i2c/i2c-cbus-gpio.yaml
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

