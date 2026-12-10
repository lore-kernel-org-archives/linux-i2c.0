Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896119;
	b=5fEflGtKpNqd+19a/EIRgS3612jzUDo6tK5QR7YAIusphjSxS181WMJcBoin8g/Y4xcp
	 Cq0uUOxFkn41ZHnc8RHF7BD1cppH0JXsSPHtLvy8GTXLvAcL2eDyLaT4HP+0YuIq26X0E
	 Qjb5Dle6wHFL0Sr8XCQq5Ygp81NTAXXw+3mNkwzqkbAkHRJ2JNvSP6vvvxjcspBx4Wfa0
	 QMI9yf4sHjAxiZe/nAd1345UUGSQdVh/t5B4gr0X+t+LHZDGNguyxSk2xtaOKVXGWsI+j
	 umubLekgj/rEMWaTes7JyCceSPbSyW5/nodFqSjN6NYCzt8EE/yzSYmp7NDsqHOeZgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896119;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=owZ2mOuQYTCVcqAmUEY8zl2ax/5zz/WCYok2z9Kxln0=;
	b=mAfqHUl11MMZBakkt4Fpa8Tr4u5sFQQPVtN7xjnQwHPVTrzsRs1xCBfWVV+EW7bZrpqP
	 /2io/96ff5x+JPI+P2TT5epdZ6srYTTAMPv60x5HsrLyVg7Fq9vZwF7WyEx1gH2PNuv0T
	 HCOBZbs4iV5msT7aroHPr1HH9202wTvfJN9B89YQQX3p9NiebIrLbZGPaCyDp4KnqY+ej
	 LY08GVVJSM0vHDGeEySzm+A+VUja3cVFd2m7TwKApr1p+Y3OolKrpAmf8w+kXmRmAwdWq
	 lHrD7+/v2VMYGl6gefDgqDjp+25+TqCzInkxIexq5LAzWjFS2gqEhmCnQvvSKlPS9ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PClzIcL1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id D651E606A31A;
	Thu, 10 Dec 2026 09:48:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PClzIcL1
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id BA2131F00936;
	Thu, 10 Dec 2026 09:48:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796896119;
	bh=owZ2mOuQYTCVcqAmUEY8zl2ax/5zz/WCYok2z9Kxln0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PClzIcL1v7Ndu4JALOg4i2nPXR6QzHdKXp6GcE3DU/qukQB+/mByonWICeNfs+2+f
	 oJXpDwHvb0JQo+mWeZI132kDPbHWE0yST2aX/1W7iuoHGQbyGTQpUEzsGpC0y0VGUj
	 7fRZD4Mfda53snBZ6+Ehj5JgZvYYLn0CRp2rv3oukdirjBThjjmqlDDumruKBj/G9T
	 OHEQhRIdosf9F6BuHzX4NoEy4jg5shZvfkKAZjXSDhh37fB+MbqrM/aHWTOXLOebvC
	 lZTRQpvGPUdJQonhM5SiaBU0vCHTdrQ9xhkaIRUBhg93YhGNXBvyHnO/mHjex6u+9O
	 qx1ADkavcUK/Q==
Date: Thu, 10 Dec 2026 10:48:36 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Praveen Talari <praveen.talari@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org, 
	devicetree@vger.kernel.org
Subject: Re: [PATCH v3] dt-bindings: i2c: qcom,sa8255p-geni-i2c: Add
 compatible for Seca SA8787P
Message-ID: <pmcwqvrsrbdkdldu54qyfrbeecbobmza6sradbrfij2s3u46tg@gdpipfx26wc2>
References: <4d9ff3459f7a72730278bf299177dba558014a9d.1796843191.git.yadu.mg@oss.qualcomm.com>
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
In-Reply-To: <4d9ff3459f7a72730278bf299177dba558014a9d.1796843191.git.yadu.mg@oss.qualcomm.com>

On Thu, Dec 10, 2026 at 12:36:32AM +0530, Yadu M G wrote:
> Document the QUP GENI I2C controller on the Qualcomm Seca SA8787P SoC,
> where it is managed by firmware over SCMI and is compatible with the
> SA8255P controller.
> 
> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
> ---

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
