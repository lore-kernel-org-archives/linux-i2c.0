Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798231475;
	b=4f17QlDp/peQ46mLn8G95i7jc6BiTqIALwv6rA4IirtpJgIPi/1gHCFnQuKKvy80AyRk
	 HVBjVnGaN7gpCzac0Z1aqL51GEHghFbZIjTgNgJpP6zxBWdf3UZ3+H8LygOVFWV+Y6MHq
	 7hDzy44zmq8XgKDumD0gIVpB2hS7uljlPXmXb0F4cOlZEVGK3rygDgwIPpfkR7hfSvdnd
	 gaDcaLaEldlLsJozvlM6WTq9PoR/ZciQFxa7SnXow47RgUosHKtj2avM8tR5LiswtIgcz
	 qHfTwvvhcanyeMFri71p6nawfQAAB0SDGBpgQR8fcnpTlF2SKrlo4tHtfpTsDlvXlcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798231475;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lWn8G8PSTuSwJdq8Nga8042Kxt99MHbFqg+0erKDvro=;
	b=dE6PJVeBTx4K8dmJ9v/OPQQOz0gUCEJVmHt3nQsS0WCqObnE3QIye9u9g2aq+zbd7Wiw
	 8bs+Ui+a80IriRYCb+BTL4dpKdVoOm0OgY8eUVnof+mve2EvCMdWAdom2BaNFSToBfY3n
	 d06WSKZsWLNiebJ0jFBIcHQjYMXHJrnuuNA+2ZYg6TFHb2Hp+4xfU6+M7QLAH2Wg+YD2R
	 7IAlzJXYy6AMLMmJRQ+VIt9gdga2UxoDSVzFv7/gM+YA4idxQ3y4x2xNOcEeBjSkRLXU2
	 gV3l1BEvJZPNPSalyqP2QDDcF2WQcHlbifWwJHHFeKqfk+LCrWa+JyvaF7CvPgPSoew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W8FiMgVn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22394606A31A;
	Fri, 25 Dec 2026 20:44:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W8FiMgVn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9693B1F000D9;
	Fri, 25 Dec 2026 20:44:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798231473;
	bh=lWn8G8PSTuSwJdq8Nga8042Kxt99MHbFqg+0erKDvro=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=W8FiMgVnysR0KLjIzNSAzvLhMyucWXpmiHWfVyOM9w52GKZd5sW4kwsYiaKGMJdjk
	 W5crnxPwmzQn8oPCYBD/ME3aJmL36AUwhIRXqrD1cQafje+Fp2wzrkqBhVWOO2yw9R
	 5/OR2G73XW3gN/OLR1+4/nicoc4cck2E07qR1NgYAHj54TRVbAwxeQJs6YjDdsF0dR
	 BjrZiPso7qFn3LQuN5f1jQUnFWxVa0WG3eSLFgmY6PNoH/WjYkLCMmjG6/L8YUWTt6
	 mJuvqXHGn7fY/aEkZsQQ8VT/Umtg3ygCOeWwma0asoz3UhrWOdBVZt4y/D2JipVxyp
	 I2BCVjUHeYhQw==
Date: Fri, 25 Dec 2026 21:44:29 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Rahul Bedarkar <rahulbedarkar89@gmail.com>, linux-i2c@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v2] dt-bindings: i2c: img,scb-i2c: Convert to DT schema
Message-ID: <ay7VlNZgHwKsrcqB@zenone.zhora.eu>
References: <20261224044634.40757-1-ankitkhushwaha.linux@gmail.com>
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
In-Reply-To: <20261224044634.40757-1-ankitkhushwaha.linux@gmail.com>

Hi Ankit,

On Thu, Dec 24, 2026 at 10:16:34AM +0530, Ankit Khushwaha wrote:
> Convert the IMG Serial Control Bus (SCB) I2C controller bindings
> from legacy text format to dt-schema (YAML).
> 
> The clock-frequency property was listed as required in the text
> binding, but the driver(i2c-img-scb.c) treats it as optional and
> sets to default bitrate when it is absent, so it is not
> marked as required in the schema.
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>

pushed to i2c/i2c-2.

Thanks,
Andi
