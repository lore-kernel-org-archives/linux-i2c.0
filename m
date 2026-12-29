Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548778;
	b=cdOra1vyqbM0p05zV9UCV93I2uWY4OOz0PXYN5xVbrgotHSW7iq5M+lFl9+8DyUKYESZ
	 YOD0UrE6Cpn9/0SjeAOGsvMX0fIUj8iUq00qq5bMxLAR3SirMktCqJ5Rcj+BIcocfsw9R
	 5vB3VJGAIYNCaQYqx7geG6cvVR/RSyB/a6Dq4RzTazHWT2wGmSVnImwq+u7MAyZFkH21e
	 6J20/AfpuZcGKYKg0m8Fw8F8w2Zp1cI97fL9j4anAHGdDjxnAbe1VbQeAus7i3ChL96Nc
	 X1ebv4wh2kq7r7p0/faV+HDO37zYT0V0L11R1+/+ab0qZTErMBTMOCKSKhdJ5evAP1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548778;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=IkgZ5puqUa5G8z1iyXsTUdJWEWHBIDGYaW2q4AhJXYQ=;
	b=YBkIWdn13f54/59z0cM+t3Bkt4i6erKOT835JQEZ8F04anLdkfyEHoq8GNvpW1mOSvPB
	 QXVfdYCH6XfLy664ZQ/OVoR1Z6fkgPCqaa5ZZe7pT1lQQgOo3TfSs+pOif3tMGrIjYfTQ
	 XozrBNyqlprd9/ezjukUFLaFvUk7nBMYCm+IuVw4fTDqSfdJrzYc9c4oSTSZcrWdoxQw2
	 trestiRk+KzPvoYa/hT8erFN6/eN9bsxmVhee+wTf/YfgdulEE2SnXpP2FYqEmf+kZQmm
	 g81hcpdF/GsIaIsfjwmh53K19riHp+LkQQfn+15xJeBOpNfi7M/Pom9OBY/7lq1l08g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MULc6xMT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1859E606A684;
	Tue, 29 Dec 2026 12:52:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MULc6xMT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B9B91F000D9;
	Tue, 29 Dec 2026 12:52:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798548777;
	bh=IkgZ5puqUa5G8z1iyXsTUdJWEWHBIDGYaW2q4AhJXYQ=;
	h=Date:Subject:To:References:From:In-Reply-To;
	b=MULc6xMT8IgCtyTIsl78TjD7qjEOUzYlE2TP05S5vJVI0yQ27+BgBr1OzHT2TAVKn
	 A0CQLFW0haF0v8TL3QB7cKR+MgshJHCzzEoZzv7e5t4gI3aXB3hLAgAymwL0aC4Yos
	 1MAilauw5H4Yhs49/IrP4PzjTS44tsuAO4ymSDxHUhbnnrxLsIBvDoRwkojpsIm0GT
	 LDSbvG6sb0U+TRgWkELJI/SWN0Kb/GI5iLpXIUiH17VLj8DEIWgyAVsWgM9+YSDgcr
	 XNEWHKbLSi9zh/7M/EHjcpsd5dJMQhK0EYEUS/8yPaENpvvxHisu8d85OOJOUreohV
	 O8nl7ooH2msKg==
Message-ID: <df5e0955-050a-4c48-80b9-d95d53d442da@kernel.org>
Date: Tue, 29 Dec 2026 13:52:51 +0100
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] i2c: hi3516cv610: Add HiSilicon Hi3516CV610 I2C
 controller driver
To: yf l <lyf98405@gmail.com>, Andi Shyti <andi.shyti@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-i2c@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261228-b4-hi3516cv610-i2c-v1-0-73099003ab35@gmail.com>
 <20261228-b4-hi3516cv610-i2c-v1-2-73099003ab35@gmail.com>
 <20261229-uncovered-hedgehog-of-might-8b6b0a@quoll>
 <CAGB8mR-eOQ0P-djnwWQFiqk_YTpRtQOht2U0Ta66Uk=UnUNb2w@mail.gmail.com>
From: Krzysztof Kozlowski <krzk@kernel.org>
Content-Language: en-US
Autocrypt: addr=krzk@kernel.org; keydata=
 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
In-Reply-To: <CAGB8mR-eOQ0P-djnwWQFiqk_YTpRtQOht2U0Ta66Uk=UnUNb2w@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 29/12/2026 11:17, yf l wrote:
> On Tue, Dec 29, 2026 at 09:48:08AM +0100, Krzysztof Kozlowski wrote:
>> On Mon, Dec 28, 2026 at 05:01:04PM +0800, Liu Yufei wrote:
>>> +config I2C_HI3516CV610
>>> +	tristate "HiSilicon Hi3516CV610 I2C controller"
>>> +	depends on ARCH_HISI || COMPILE_TEST
>>
>> Where is the HI3516CV610 SoC patchset? Why would we want a driver for
>> hardware which is currently completely unusable?
> 
> I am currently working on the bring-up for this SoC.
> The clock driver series [1] is currently waiting for review on the
> driver part. The clock dt-bindings only have a minor change requested
> left, and I am waiting for feedback on the driver before sending v3.
> 
> The minimal SoC DTS is waiting on the clock bindings so it does not
> lack a clock source (and to avoid cross-tree header dependencies).

That's not a stopping dependency. Your SoC DTSI and other core elements
should be already posted. The clock DT bindings headers should be taken
for example with SoC and then cross-tree shared via tag to the clock
tree. Just like for every other upstreaming of a SoC.

Best regards,
Krzysztof
