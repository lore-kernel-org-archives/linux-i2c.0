Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797284111;
	b=uD4v6Pdhy/MEEkSVFwhaAcHLBKtjqSM8YZ7wcIHbjQy+DOhLCeOCaLjGnKgnxsbIdEmN
	 Nu0r1UYiUiLayC82/LBt3JbhGAyt7ZA1r4qHSzC0loYp4rQgwGxb+HdOsB7Kve38oeR7p
	 9GRQLalgJvj7MWpgU8k298BZZ1ZgU7RsDTmGyF7IO3DXRgAHsjSCRONCJ5jiyUiJFO43w
	 vR2Hf/f/tC+gcV9PLQrAQHVklIJD5HTbvKNglKwyP7VBPWwaDafFkOZ7EVRPwccGCM/SD
	 RxnXkMqIHkeFL4KWjk19KOkXUwEpVeZRtUbQeP1FK5p2YWV5v7mIuD6o7vTEA7paagQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=5YcsQtNP7ha87L9BA1brLc2r8w701GN9DFXJzDMtw7Q=;
	b=3hWCAWjfrkIuSoq0nu5wyNz45GMa4hzyc+mPgGj3PivObopkCOlXAOSGWsln2sHKNxnV
	 CCa1cWDlov6cYV2bSiadUHt2mjyBWaj95cHEpcRH5zc2fCZhWDHnRnhW0dReKcR5jfQY7
	 Ceku7eRCajONkzsRuuMuYwpLVTdKIV9E7JWhkg5xBhRgS+ltbGfRhMAsszC/GSkVFiQJr
	 sG5nZYO07SkA7yyEvK9RCVpDsmk0+nxUXS08JNboea0IqmyJk6aR7L29m9DjO1thrHgJn
	 HMVvezd2EMXbBEfsiPfKjhWVzP9hqAoWw5oIQGtVaWXpOvMiptExT7kkRFoUb75pw3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JvPJDFQW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD637606A6AA
	for <linux-i2c@vger.kernel.org>; Mon, 14 Dec 2026 21:35:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD637606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JvPJDFQW
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3ae5ab4fcdcso947461fa.3
        for <linux-i2c@vger.kernel.org>; Mon, 14 Dec 2026 13:35:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797284109; cv=none;
        d=google.com; s=arc-20260327;
        b=eDtMvF1/6wNOg8TAs5omvfYHn0nzzF+A/Iaq2Jo21jKaK/4gQK6cY4ODCzydEStuUh
         BWV/EWtu/SAEa+e6SBp3VnTm2iHrvTJ2pf/OKndjJSTCYom9L04ZpMhagicA5d/yyxPk
         bLOSmtEkmmb/0oxQeCKNl0Sx+CMhcDW5kirE7fA5nujhksFtYQ1hsssRVR2WpAHwvsJ9
         rmdXJ1RsgI0R4Q7fnhcy6pSkex1SQ0+3FBC31Qii55VJpWgEBGH1RhASpXq8tK4/k9Ne
         1VIRl/1VvTzmtP8EXmMcnJ42HwPxifAFihZefTPXIgkRM2S9R8XeL23+BnglV2aGvT0r
         K14w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=5YcsQtNP7ha87L9BA1brLc2r8w701GN9DFXJzDMtw7Q=;
        fh=M1iquIgNW40p+fCz2+omUCp7UGl1adT2U6YkwsZExVs=;
        b=Zq6DHE1MqTPOoW+9wkU352lKW+1gOYEPRN5yjiKtF7Kh51R0arPvwVV8GJ+yr/kr8p
         DDIunQwPW/j7/mBsrH4FMscStAqghFKrWcU09PZ1PJAPlPvrPAfZ0ZfMl8Nsy4t0AFUs
         eLT2HNeiOesqjCnNByYt0MQ6c6OV2LgSjrS5pYu0sIzQGHJUCWLkKxTvsXtIJlN0pLF+
         ipRMHSo9aqo2ACyNNEfvaBLDToA9cpCN84SXoRzswIdeX+vFSnYnC7+7hI/E7jfY7/3/
         eoyZy438axcFPeLll+PSlLmxcLZaDZL/Zzvd/Mje5c2Eyr2gG+QqGoPYs597/AS22lmG
         aNIA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797284109; x=1797888909; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5YcsQtNP7ha87L9BA1brLc2r8w701GN9DFXJzDMtw7Q=;
        b=JvPJDFQWF3iqRks30N0mTJdqnt2cU/Vo2nJuHkbXeyg2BpzE16Ac5jxc2M+VhdcBIN
         i1C8IPVXLJv6RCinoGLgqHJ0KBGx3n9V2+jyTSyyp6xWedpPuon8GhKhiGnfVS6erdXC
         0+HCGO+30x5zETYXCEnhXHcNt9WoLwGeVgL4KDFihWsrCjSTmZJf5lAlkNU3xBUA8ypR
         2he5dUV8e0nqSzE79uk8KXHnZ4AcaMv6mGLUI4neGiy5YtQLwzAHww7FlpWOjNjuJOzh
         3gYpnnp6pHeuVtzV901PUKo5oHjCCbJ7O4KSPl2h0466iHDEcDM/8PUYcbGBB8Gz7T0z
         st1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797284109; x=1797888909;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5YcsQtNP7ha87L9BA1brLc2r8w701GN9DFXJzDMtw7Q=;
        b=1EcJct/z7wzeg+L0+TCICweWNUKjirtWQS7f7oCmcys+FuOGPMB7mB/yGDs+RPJtFx
         LvRVNGS28PFSDORFpgJnEAIZ8q9kLdHzERRA8GSnMRXxpC/DdQ5hjqRfauB3ibcL+djl
         VE4Lof1YXl1vZBZH3dgTmtlPwrwpUxGJVmUaaNYDRFYz2HHPe0smv5Ka34tAnlHdkLkz
         L4VdG52H0z2Mblckxxwu49eks+s5Xl2xN3iDSeqRL6DKvMAHXQVX7hD3mdEGxxX/1Hc4
         LjjqJsqNR6/P35dXnPUpF9WX2PuJanjNgtrlGy5tsy/CZHeID2pLYGYJBTtG1f/XSpPn
         c7xQ==
X-Forwarded-Encrypted: i=1; AL+hErGQJzEz9TQdKayi+iq7gcyyJaVpllhAEtVDoZgBbBH4hhnWgDOsBffmI2xlBY+rb44xgHl8Z/C9mrs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdoYdEd8J/6hU35phoROmsfMxG095AwX8I279YKQE16AnJtVpN
	U4gvsOeEVw0b3IK4ukfrFCLfLPlCyI7MuJpzQryVAVqZgmjxE4FMZwJBueEakOCw5shGqaSF+YT
	qPoPfwA6Wx+7bCTHTxN02yG9+t+fLwK0=
X-Gm-Gg: AZFdTZdJ2mcOuUE/zWFHKBzjHGPrz3g3AA8VIsFXJB5TDYKE/bAsO2Y6D0xnVLHe5hx
	nUnmhq7iWktedmTlf4JmeOg0CM1UZXTLQdv3iKB8QJRbnABdRwPQcGxiAUM1X1XdXOxZuigUL3u
	P6bQJprmbxacwbSO8iIuahd3b8/SMfbwpWmOKzP2eWsfPBbMFN/IQCKhkniGPZhbTFZ/b3g0LN4
	7tmg6An+SgQk4fnMH0W/q6nHT7387vApzqNySZ0/PkQc21XGYwC2LA303XGs2wf5K5Qs3AGU/Xe
	+GM7PxQSw6/9F3ZAHZS7eOmfhvV8aTusIE/gxWSy7dC6pB2QGc+mHFeNUccJ+MFZ9WG8WpWl3uv
	tghDoffjAe1Mc1YOS/zPjFrvCjli5gcRMoaTbTKCWoVu3y7Xrq9HoSGysjI/0HZtKlxG9AtJJVs
	gcvL7Ml4yHTcaHascVcmngFhEbUDKSJ5rnZezq06g=
X-Received: by 2002:a05:651c:a334:b0:3b0:2ea:3cf4 with SMTP id
 38308e7fff4ca-3b4c1ab98f3mr21024441fa.8.1797284108813; Mon, 14 Dec 2026
 13:35:08 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 14 Dec 2026 16:35:08 -0500
In-Reply-To: <c3909780-4c24-47fc-922f-a542e3b1d151@oss.qualcomm.com>
References: <20261207-sc8180x-cci-v2-0-8f9cb9e33cba@gmail.com>
 <20261207-sc8180x-cci-v2-2-8f9cb9e33cba@gmail.com> <c3909780-4c24-47fc-922f-a542e3b1d151@oss.qualcomm.com>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Robert IJtsma <robertijtsma@gmail.com>
Date: Mon, 14 Dec 2026 16:35:08 -0500
X-Gm-Features: Aa3M54p4-zmYIVXdAawFnigwYG4fD3oPzdKDMRUA172jyxgLo3PqSg0u2uXYOOY
Message-ID: <CAPcTEm8BeLLXMx-svT-Sb0UE0Z8C2r1oBfh5JfEv6gChnLb6mA@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: sc8180x: add CCI nodes
To: Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>, robertijtsma@gmail.com, 
	Loic Poulain <loic.poulain@oss.qualcomm.com>, Robert Foss <rfoss@kernel.org>, 
	Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, linux-i2c@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 08, 2026 at 06:50:27PM -0800, Vijay Kumar Tumati wrote:
> > +			clocks = <&camcc CAM_CC_CAMNOC_AXI_CLK>,
> Does CCI require CAMNOC AXI clock on this target for any specific reason?
> > +				 <&camcc CAM_CC_CPAS_AHB_CLK>,
> > +				 <&camcc CAM_CC_CCI_0_CLK>;

Hi Vijay,

Unlike downstream (where a separate cam-cpas driver manages
TITAN_TOP_GDSC and cam_cc_camnoc_axi_clk on behalf of CCI), upstream
i2c-qcom-cci attaches TITAN_TOP_GDSC directly and enables its own
clocks during standalone I2C transfers (such as sensor probe while
qcom-camss is unbound or runtime-suspended). I followed the existing
3-clock Titan entries in qcom,i2c-cci.yaml (sm6150, sa8775p, sm8550,
sm8650, x1e80100, and similarly sdm845/sm8250/sc8280xp), which include
camnoc_axi alongside cpas_ahb and cci while TITAN_TOP_GDSC is active.

That said, I noticed newer entries (sm8750, kaanapali, glymur) only
take cpas_ahb and cci. Since Andi has already queued v2 in i2c/i2c, if
Titan 175 does not actually need CAM_CC_CAMNOC_AXI_CLK running for
standalone CCI transactions or clean TITAN_TOP_GDSC collapse, please
let me know and I will gladly test dropping it on Surface Pro X SQ2.

Thanks,
Robert
