Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796988694;
	b=wPr/93n6vZAFPGNXQCudJ2MSeARj9dbbc+wl7qa+0GyvYgi/0GMvAe6FphXOosG5hF9K
	 uSVaPBfCqrOLMvrNdEAiW3wQWgFKsmqDXTnLQM0TXz4xUdvsh/YiG9a3mvi6D0BO0r+8P
	 ivJHdp7v8F0Qz8SbSiL95VRCVsop4YGzvOt/qWtcg5JaMH1RuapUzHQAAnYPxPlx9Gv9s
	 04bFHRrihHIdKfkYdPEdrCN9g1zR6Ru7Qb8MRyTXvsoXZ1gI9UlNiCWIzcI6y/4pGbfAY
	 ImBvRE3TcpUorLCko9dP7lVN11g3ePkVTwZ7HsimXGDlESkYMEZ6xMHXsvHLweFKSyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988694;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=P+vFFvoP0FhOAy+fERCwokK2ikTC1ex0WE2hZH2x1l8=;
	b=BvbOmNSYagYbxK1kw51L532MPaIVjlrOvCCV78f5TlxtWTfBEqlBAH4fAzzuTaznNxna
	 NUaMRuUcGutXLkCqWG8TO/EKEfh9lKMyXpaZL2P0K6vLFLB+pZIZO5Kd+wMaedBPawH+A
	 1Z3Lo0hisTUOlcmOOtr4j0T9bDS8hRaUDkuJHR/LrDkRpdXRKVRDKONDeOSf08BrWJuvQ
	 OcNtarEUkmqKTLfZPnBewe6/na75V/YYo+S5kyaLw4oZxZ/q6D2hyxK2QluSeH1GhzQzZ
	 isvd33qloMeLecMA2UrXfuO9NAqyyWI+VuRs90a/UdEFwNP6/ck3bJZnaThaEeaY06w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Am3KfY+k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E7FC606A31A;
	Fri, 11 Dec 2026 11:31:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Am3KfY+k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED6421F0092B;
	Fri, 11 Dec 2026 11:31:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796988693;
	bh=P+vFFvoP0FhOAy+fERCwokK2ikTC1ex0WE2hZH2x1l8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Am3KfY+kOJzBQhd5EoXKl9YKMFkODyfAN4icqZk4ULCVWJhxX2ujHpKlUNzP7kVfe
	 nTeE65GB8CQavaMutbipbLGZaPeViM6jR2HgFqluRvnStBQfC91OVp7uWHWHQ1Ts1d
	 Iwq7fZaEoQvtX5/6ZI8Ul8QY9B/Nh0AbZLT/9yiKEx/+lExWg3LtcQyQumYXWO8sMT
	 oX2OXgsSPrD9cxPS6svnCfCQ/f02Y+XjnnnGrv5vCBsrMyLpdioiHHmhgAnAh/r23E
	 KWK0yKTTWqXOQEAgK8tZXMGX3jg+WnXBy+6vLsZT9w6S7KF7OhiqKt81gZr+NxKABA
	 0F7eXhwnEmQMA==
Date: Fri, 11 Dec 2026 12:31:30 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Praveen Talari <praveen.talari@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org, 
	devicetree@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>
Subject: Re: [PATCH v3] dt-bindings: i2c: qcom,sa8255p-geni-i2c: Add
 compatible for Seca SA8787P
Message-ID: <axvfAeTi8Whq5VsF@zenone.zhora.eu>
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

Hi Yadu,

On Thu, Dec 10, 2026 at 12:36:32AM +0530, Yadu M G wrote:
> Document the QUP GENI I2C controller on the Qualcomm Seca SA8787P SoC,
> where it is managed by firmware over SCMI and is compatible with the
> SA8255P controller.
> 
> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>

pushed to i2c/i2c.

Thanks,
Andi
