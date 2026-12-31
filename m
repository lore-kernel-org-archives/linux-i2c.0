Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798737432;
	b=bLKEV64eHkPax4yk09r3Xu0vvlw2Z0rJNhEy4u/Lfs066fLQ8JM3DeSlNK/E5TdlG9Sj
	 +jmADzjTX3UY4UZvSFQcAE2wtYykWVLhFF4X4MEi+0EQ57r9WCPuUfykO+4Cj/4V8DkWT
	 KV6NrV4AbQo2aRmQIfbZf7VHt7S1fZpMtX6Vmg5SOOUJl2lsyFzITzcox70AVD11Cjlqo
	 QfspceYXjt2JuG2KgN8jZl/hj6lRhsusXsYEmfN9dW6HAHKPa0hAor1K9h9Ai67TW09l3
	 2xOS0kbUu8S1fle+fVxzTur+GPK4F3j/+meEeV4KQPTB13uqU3tLQLolq2UXS9Pi/BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798737432;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ls6ApmOnn3fAWoxT0lV53txGoeo0giWwzRytIKojJWY=;
	b=niep+Xxa7LlG35ev/ltK6uheOCAAWmy+YlnXAHLXODI/PlLLvYBVb5VSLAJi6f5R8rvi
	 BqeF/InK+34ELCDVo39PTTv1H47Lr0g7l+GIcnBj+O9gs1mE1m1JMDw5rw+pUi1Z4F6Pk
	 +ocWdT78Ew4/0g2Fny8K0vz1uA800oAIR3St5xDr9XzzDCwiZUxvyKsPH09Xnlqit/2i5
	 WovjtEl4ebggPRMx6F1NUPuCcMoZaeuRp7Qur0crvwJJohincLc4hxP6EIBNIqk+k5S8n
	 sM2gnF/gFAGkTzTYsL7Q7990G2AJEqytn5vrz1g3l5Ad5Vv0SXQuDtq6NEvC6BnpReQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=FroMULQP;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=oKzWqKfD;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29519606A31F;
	Thu, 31 Dec 2026 17:17:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29519606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=FroMULQP;
	dkim=pass (2048-bit key, unprotected) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=oKzWqKfD
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=From:To:Subject:Date:Message-ID; t=1798737406; bh=Ls6ApmOnn3fAWoxT0lV53tx
	Goeo0giWwzRytIKojJWY=; b=FroMULQPQO/E4Vj6KgTkhAFnvujyNYnfNGxCH6o2qe4LywCFE7
	5imwkr9yKi5pqKcn0uWl/4/QW1qAV38icpAg==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=From:To:Subject:Date:Message-ID; t=1798737406; bh=Ls6ApmOnn3fAWoxT0lV53tx
	Goeo0giWwzRytIKojJWY=; b=oKzWqKfD2+npFpO1Lv+mA6oy3YNKLAXqQKUqCQ3reG4bt/j8W6
	KHeQMzJrciWERykWmJsi6DBaxuaZ0eO3ydpElHYQ1EAVU44APJjrm2m2YsnU97DCDysffyiM8J2
	uW9+xWYbVB9hXeWse/+kthfHDD6fSyE7lApRFKGaHP6XIVjRQLkYwIb8EsRQVC0AZKfZWgDGcax
	eV5TzMZGWCXfLCWh0Yyhlsia0qkfziyXoLQ8wyUfT4dZTiIh2nw6rQDtHxSzOCVfsF/E5fUhvk4
	L+5kERqsJ5ue27csQxcf1M1MX9TdHsMTG/XIqYUJbSOWKuBX5MrAC88l6uRtI1dz2BA==;
Message-Instance: m=1; h=sha256:5vrn3KLLOIqZEGyU9zAQHYhSRfJle/SaREnv8+Lk
	Nas=:1w9JPtyu28NkLO/ClLAhCpKr7mmad5Ym4qDyJnNyD6o=;
DKIM2-Signature: i=1; m=1; t=1798737406; d=mainlining.org; mf=PG11emFmZmVy
	a2FkaXJAbWFpbmxpbmluZy5vcmc+; rt=PGFiZWx2ZXNhQGtlcm5lbC5vcmc+,PGFuZGVyc3Nv
	bkBrZXJuZWwub3JnPg==,PGFuZGkuc2h5dGlAa2VybmVsLm9yZz4=,PGJvZEBrZXJuZWwub3Jn
	Pg==,PGNvbm9yK2R0QGtlcm5lbC5vcmc+,PGtvbnJhZHliY2lvQGtlcm5lbC5vcmc+,PGtyemsr
	ZHRAa2VybmVsLm9yZz4=,PG1jaGVoYWJAa2VybmVsLm9yZz4=,PHJmb3NzQGtlcm5lbC5vcmc+,
	PHJvYmhAa2VybmVsLm9yZz4=,PGJyeWFuLm9kb25vZ2h1ZUBsaW5hcm8ub3JnPg==,PHZsYWRp
	bWlyLnphcG9sc2tpeUBsaW5hcm8ub3JnPg==,PGxvaWMucG91bGFpbkBvc3MucXVhbGNvbW0u
	Y29tPg==,PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnPg==,PGxpbnV4LWFybS1tc21Admdl
	ci5rZXJuZWwub3JnPg==,PGxpbnV4LWkyY0B2Z2VyLmtlcm5lbC5vcmc+,PGxpbnV4LWtlcm5l
	bEB2Z2VyLmtlcm5lbC5vcmc+,PGxpbnV4LW1lZGlhQHZnZXIua2VybmVsLm9yZz4=,PHBob25l
	LWRldmVsQHZnZXIua2VybmVsLm9yZz4=; s=v2-ed25519-20261206:ed25519-sha256:141q
	tkm29phO9pIPYcpCYEWMQamnEZJRop5YhzGdYAp3z4WCHTVVnMsPMpjSG+eXc/lwzYW4eqGZ
	ZkesNcIdBw==|v2-mldsa44-20261206:mldsa44:X3YFEGT6pyrPi3HkDGYCRHGvvXmlkyxY
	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
	jJLT2evt8QAAAAAAAAAAABcrOEc=|v2-rsa-20261206:rsa-sha256:ayIWVyCdQCY6z0xt
	KqFW/BXJQhNhDWD4RCslB5XYlrfHioJ8fCXCDFZsCj1usi6BfO7f11miWTwEXH3p95Sd1jq1
	Uuq9cIVxoTpCAoorHvJE6AjSsNWRFqm1tqeOkTm5DRPDKNKcJ7tB4LWjOgKrs/eacmq5jaGY
	mNxKI9lrWUd65VokqcArxaOzjtuoHV84jJSvhCPuq6EVZN/V4L+wCYQY1dlpMGPO4yYjzsKu
	qxBVsBjxFuZcQ7giHJzCcPD6XSXEb4KFkpluS5e9jKZziphcYIIvfM+lnwFWK63IWUbW8SLu
	pjjU0qPM2UUlU/z3ZjDBD0TRLMy4bXtFmS1Jdw==;
Message-ID: <54cc536c-10c9-4299-a818-6c87f7380367@mainlining.org>
Date: Thu, 31 Dec 2026 20:16:44 +0300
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
Subject: Re: [PATCH 4/9] media: qcom: camss: Fix data-lane check
To: Bryan O'Donoghue <bod@kernel.org>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org,
 phone-devel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261222-msm8952-camss-support-v1-0-a709c141d393@mainlining.org>
 <L6LGf1EKpr26k1OVl59WtbQEfUr7CHnj5WgY967laQN3kRjHhbTDh67MdX-Qb2MLITDyz66PcSQ1UTH_VBalAg==@protonmail.internalid>
 <20261222-msm8952-camss-support-v1-4-a709c141d393@mainlining.org>
 <a752cfc2-4247-4b25-8c1a-514940d36e81@kernel.org>
From: Muzaffer Kadir <muzafferkadir@mainlining.org>
Content-Language: en-US
In-Reply-To: <a752cfc2-4247-4b25-8c1a-514940d36e81@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On Thu, 31 Dec 2026 11:36:26 +0000, Bryan O'Donoghue wrote:
> On 22/12/2026 08:16, Muzaffer Kadir via B4 Relay wrote:
>> From: Muzaffer Kadir <muzafferkadir@mainlining.org>
>>
>> Some devices can use lane 4 in data-lanes.
> This commit log needs more detail.


Thanks for the review. This is on v1; I sent v2 on 23 December with
improved commit messages and fixes for some issues 
raised by the Sashiko review:

v2 of this patch:
https://lore.kernel.org/all/20261223-msm8952-camss-support-v2-5-840b98d8183a@mainlining.org/

> 
> ---
> bod

Best Regards,
Muzaffer Kadir
