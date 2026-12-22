Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958043;
	b=YBhVtipTow+imkqE4DJ2/kZL+JBTWVuZdD0fjjgOggvOtH8qr1TmYAfBZ55rpnYSuwGx
	 A9uYZsfqN0btoCEvsH2Nk+qvwUjDs/22MyaOeELZebnS0WgnOvOLtcMg0tDQ7/BoOQdWa
	 qomat78ZQbw431rgNFHcl7nP0E3PdB6aeI4RvRvipo3wab+Ca1Nj49et141Ehq0YG4+xI
	 b8CcjA33vVUzleObrO45wRBUBfo85pG5XtejOxoaBuEbQWRmMsfFkbWw9Ii5gTbMXq7zf
	 ZNGBbBRXArecK2gxCAdDTh9KFI5P9+/N7DM3hxHTzHlyBe9ydJMmqbs168yuXuz1kcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958043;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:Message-ID:Date:MIME-Version:User-Agent:From:Subject:
	 To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=XzmzwLcvAuMFFOj2oPKuJIDeg3ZvVpr8dXRC1hbPm2M=;
	b=eJsqKPzvv0w/rRz3mG33QFhMygo9eTncKUC87CkKVpCZMDJXiHk22/pLoXY2lyvhjrhJ
	 HKl1thM29tTbfhj6ccfMBU6oaqDzyNge1XswoJ/JKXeCDi2yaQYkre7zWZEwk1IcrYKy3
	 DTIFZWPE1wgcMsQfcWmIT/Ctvs7v/yU0Y/uoUahjLq6x/xNnG4rXDzRAyreQzBNP/S4P6
	 7TY3VSJmmD0ctz0VMUIukNE6ak5tXhisDBSoxmwA4fTYcEEQ67/BS93MVTkU34wYzjGTU
	 SHtpPpvkF+VGQtUh8wK0xIDhoATkG95/tAxFepQNdOE/foM58RIkWliW9/TyF0SsUyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=Eprx0bx0;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=bXB+8yZw;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3D73606A336;
	Tue, 22 Dec 2026 16:47:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3D73606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=Eprx0bx0;
	dkim=pass (2048-bit key, unprotected) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=bXB+8yZw
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Subject:From:Date:Message-ID; t=1797958018; bh=XzmzwLcvAuMFFOj2oPKuJID
	eg3ZvVpr8dXRC1hbPm2M=; b=Eprx0bx0ZtGBpOYJ199PIS8tRp2JNf0zryMJuBw4MIol4DnFr4
	SP1fIHhtOloE8sA1wyXiU5o8helimssdUyAQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Subject:From:Date:Message-ID; t=1797958018; bh=XzmzwLcvAuMFFOj2oPKuJID
	eg3ZvVpr8dXRC1hbPm2M=; b=bXB+8yZwJjka+rWrdzdGNbZUrpUNIEuKODHI/y3jxyS1qTAezr
	/ec4aX6QOrI4aRrtjkr6qYStnKr7QCwsMtAZp01+clYG1vi77582ErjM7Lv8EYOLQUO3hGuvvyT
	zUQdRiIzpvaiEe6/mcKz0o8GxalhsczZVjCJdv5Zz66fd35UPwvsY0Ae13xi4wPm3AQflavMIjN
	MhOj93PzZhSCxt6BhLjyaT8k5t6oYasKAvlpBDKMagOzKMhORtohBexfn8c2YuhvPyQKAHdCC3V
	hszvCczkVb6209an64U5x5zmDdItNik0WEsGABNn+0YVcUM5QqE6xCQj+dCfrK/NYTA==;
Message-Instance: m=1; h=sha256:z5Td7ZufY2qJQxGn/QOKYOwlbcIHzimQtQRN0qZj
	JrQ=:j/CV/XYX5XijjUkkCUn9hvO2RxhwBl8qBt3wKYj4/sg=;
DKIM2-Signature: i=1; m=1; t=1797958018; d=mainlining.org; mf=PG11emFmZmVy
	a2FkaXJAbWFpbmxpbmluZy5vcmc+; rt=PGFiZWx2ZXNhQGtlcm5lbC5vcmc+,PGFuZGVyc3Nv
	bkBrZXJuZWwub3JnPg==,PGFuZGkuc2h5dGlAa2VybmVsLm9yZz4=,PGJvZEBrZXJuZWwub3Jn
	Pg==,PGNvbm9yK2R0QGtlcm5lbC5vcmc+,PGtvbnJhZHliY2lvQGtlcm5lbC5vcmc+,PGtyemsr
	ZHRAa2VybmVsLm9yZz4=,PGtyemtAa2VybmVsLm9yZz4=,PG1jaGVoYWJAa2VybmVsLm9yZz4=,
	PHJmb3NzQGtlcm5lbC5vcmc+,PHJvYmhAa2VybmVsLm9yZz4=,PGJyeWFuLm9kb25vZ2h1ZUBs
	aW5hcm8ub3JnPg==,PHZsYWRpbWlyLnphcG9sc2tpeUBsaW5hcm8ub3JnPg==,PGxvaWMucG91
	bGFpbkBvc3MucXVhbGNvbW0uY29tPg==,PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnPg==,
	PGxpbnV4LWFybS1tc21Admdlci5rZXJuZWwub3JnPg==,PGxpbnV4LWkyY0B2Z2VyLmtlcm5l
	bC5vcmc+,PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+,PGxpbnV4LW1lZGlhQHZnZXIu
	a2VybmVsLm9yZz4=,PHBob25lLWRldmVsQHZnZXIua2VybmVsLm9yZz4=; s=
	v2-ed25519-20261206:ed25519-sha256:jXYVjhA1p652X37DM41ODHtNOEm6KuNHihCkjFLg
	EwjmkDXnJT7QuAl8YvTxsi9Vn1fTVRDRuyseZ3qcN8qNAg==|v2-mldsa44-20261206:
	mldsa44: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|
	v2-rsa-20261206:rsa-sha256:Z/Va+ZBlz3CypGwShHatTUx0woIIQbN1XZmg0feAzGmFWWT4
	hk6o/Duxjb/Fi6rAaSMg5+hsDw4bMg74GLTeSSVhcw/GIsroqQjEBCFPcGesY296QcG69kyQ
	ZALq6I80KPuYJrIx4vjm/Oe0Fe5A6ottgJ7svYx5/uq/DSDDTJz16CzG5T+BTNswbCeHEKIc
	E/O+I23K8ceM8WCaOgBWwykt3uOH535he+HTf5KCiy6fVii7GIrTv2GOFwJQJSo53mcZYtUR
	qusjNesdxBmvlij6AaFSAFEQ/xkiAVkf/WbzMWvSj5kgXRYNJhxR2v+xJw5jBE6D0WXQIpWT
	du3UeQ==;
Message-ID: <c5d37b8c-6495-4bfa-ba48-5f9178a08749@mainlining.org>
Date: Tue, 22 Dec 2026 19:46:55 +0300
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
From: Muzaffer Kadir <muzafferkadir@mainlining.org>
Subject: Re: [PATCH 1/9] dt-bindings: i2c: qcom-cci: Document opp table
 properties
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Bryan O'Donoghue <bod@kernel.org>, linux-arm-msm@vger.kernel.org,
 linux-i2c@vger.kernel.org, phone-devel@vger.kernel.org,
 devicetree@vger.kernel.org, linux-media@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261222-msm8952-camss-support-v1-0-a709c141d393@mainlining.org>
 <20261222-msm8952-camss-support-v1-1-a709c141d393@mainlining.org>
 <179795397462.221401.4069527757164235286.b4-reply@b4>
Content-Language: en-US
In-Reply-To: <179795397462.221401.4069527757164235286.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Krzysztof,

Thanks for review.

On Tue, 22 Dec 2026 16:39:34 +0100, Krzysztof Kozlowski wrote:
> On 2026-12-22 11:16 +0300, Muzaffer Kadir wrote:
>> CCI support for opp tables were added in this commit:
>> commit fa1eb3af12fa ("i2c: qcom-cci: Enforce the required CCI clock rate")
>>
> 
> Hm, so how was it even tested if DTS could not have any opp-table
> reference?

I can't speak for that commit. I tested it here with the OPP table
from patch 8, on GM 5 Plus (shamrock).

> 
>> But wasn't documented. 
> 
> It is one sentence.
> 
>> Document it so we can use operating-points
>> on cci.
> 
> Explain why do we want it briefly. We do not accept new bindings just
> because someone sneaked in via driver subsystem without review.

CCI needs 19.2 MHz or 37.5 MHz depending on the I2C bus speed, and
each rate needs its own VDDCX level. The OPP table describes which
level goes with which rate, so the driver can request it.

I will improve the commit messages in v2.

Best Regards,
Muzaffer Kadir
