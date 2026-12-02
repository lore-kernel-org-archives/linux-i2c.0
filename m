Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796212237;
	b=cYf1qDhGb4TeePNxwqQXYZ8C4ORwQl+RYdXLa1g9oZWynnqZYdi95C86lzYvw3TPJ47/
	 Qaj0s3OEE/6uENKPeAUgHAIbSkFyOqMfDZzLOi8JWuHKhBK3mNHbpfsqaFNFVyzwWGpRT
	 ABmox8BrT9/SILGA0IANi/oAN9t3Uau2CjRauFYhLCDdPi4v7PZ695H6rydCSIv9ObhEn
	 mvrMTfb70cii5WrSdEAPYmzn0ot00IHao6/zaee6+ts5M6S8zbSk/x3gJmoMcc0GaTYLm
	 qfClqaVBrmQVU+/pk9/Gf6Um3/SQ1flXzySBFqDjCJLjX7KQqNMSDZzQsSa1UHQLDxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796212237;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:X-Priority:
	 X-Mailer:In-Reply-To:References:X-NTES-SC:Content-Transfer-Encoding:
	 Content-Type:MIME-Version:Message-ID:X-Coremail-Locale:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=IGb3DQhSyS2OABjjWNzV7OPnpemOBbu3lioWllvPNBc=;
	b=kgem6RY6VMiByDTTmubYO+arvoQduvZqGEedPyMp9tBvcovZ+gfG5S15MW5XAKFrFsem
	 5QjAlNsBc3wkqjtyRjC4JIIL3A6UBHnOPb4YvC5lONHqTSgpnrIAgkNiporQpb7bAKgKo
	 3dplyIT2BDSDFF7D7yDqFaxz7JBE4v/4src9CDO7dAtzmqcemOatyt/IZAn8I8urmdUyU
	 SgRLJAM9T8ItWpTE4UqjTWI9nObmsNdAwzf5TZiZ2aRcehOi5/Mbbfe4l8GXlMbqld8kr
	 t1zB2Afo/XARLpByRN7+qKv0F9+a6WdMSmoBzNVDim/I7DpfLcEfRE/VVadZjRBC6zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Txuzb5ts;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97C5D606A31A;
	Wed,  2 Dec 2026 11:50:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97C5D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Txuzb5ts
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Date:From:To:Subject:Content-Type:MIME-Version:
	Message-ID; bh=IGb3DQhSyS2OABjjWNzV7OPnpemOBbu3lioWllvPNBc=; b=T
	xuzb5tsmKQY3csGGflMnXiAa+JodUvCDMFGEfbo+mlGPsvqzRS2berYd7bpzPhNg
	RsG9Ua3lrcef0ZN5loxnwp04qzAr889gg+WAUUWzglFnLE+GrqOg68E1oPzp3cd/
	JNQeR4sJ9bRFRHg2MaMT75M7N9dvD7sIasftlB/4bA=
Date: Wed, 2 Dec 2026 19:50:10 +0800 (CST)
From: zl020895  <zl020895@163.com>
To: "Krzysztof Kozlowski" <krzk@kernel.org>
Cc: "Long Zhao" <longzhao@ambarella.com>,
	"Andi Shyti" <andi.shyti@kernel.org>, linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org, "Rob Herring" <robh@kernel.org>,
	"Krzysztof Kozlowski" <krzk+dt@kernel.org>,
	"Conor Dooley" <conor+dt@kernel.org>, devicetree@vger.kernel.org
Subject: Re:Re: [PATCH 1/3] dt-bindings: i2c: add Ambarella IDC controller
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2023.4-cmXT build
 20260511(2e539873) Copyright (c) 2002-2026 www.mailtech.cn 163com
In-Reply-To: <20261202-supportive-cougar-of-tempest-ba699c@quoll>
References: <20261201-cv75-i2c-v1-0-729176f61836@ambarella.com>
 <20261201-cv75-i2c-v1-1-729176f61836@ambarella.com>
 <20261202-supportive-cougar-of-tempest-ba699c@quoll>
X-NTES-SC: AL_Qu2SBP6avUoq5iiaZ+kdnUoTj+Y/XMK0uvwk1YdVc+4GtwTt9CABWlZvJ0XGwPiIEiWWqT65WRNkwet7RY5yizaeCiNU/LsGMMElSNyrOg==
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset=GBK
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <75f91f1a.993d.1a236973c8d.Coremail.zl020895@163.com>
X-Coremail-Locale: zh_CN
X-CM-TRANSID:jygvCgD3P9nyBRBrCawvAA--.11159W
X-CM-SenderInfo: d2oqjiqyzvqiywtou0bp/xtbC7hJczWsQBfLP0QAA3-
X-Coremail-Antispam: 1U5529EdanIXcx71UUUUU7vcSsGvfC2KfnxnUU==

QXQgMjAyNi0xMi0wMiAxOToyODo0OSwgIktyenlzenRvZiBLb3psb3dza2kiIDxrcnprQGtlcm5l
bC5vcmc+IHdyb3RlOgo+RG9lcyB0aGlzIGJ1aWxkPyBMb29rIHNsaWtlIHlvdSBuZWVkIHRvIGRl
Y291cGxlIGRlcGVuZGVuY2llcy4KCkhpIEtyenlzenRvZiwKClRoYW5rcyBmb3IgdGhlIHJldmll
dy4KCkkgaGFkIGFzc3VtZWQgcG9pbnRpbmcgYXQgdGhlIGFybS1zb2MgaW1tdXRhYmxlIGJyYW5j
aCBpbiB0aGUgY292ZXIKd2FzIGVub3VnaCBmb3IgdGhlIGV4YW1wbGUgaW5jbHVkZS4gSSB3aWxs
IGRyb3AgdGhlIHJjdC5oIGRlcGVuZGVuY3kKaW4gdjIgYW5kIHVzZSBjbG9ja3MgPSA8JnJjdCAz
PjsgaW5zdGVhZC4KCkJlc3QgcmVnYXJkcywKTG9uZyBaaGFvCg==
