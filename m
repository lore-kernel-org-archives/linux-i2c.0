Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796739057;
	b=XTbVkER+a+qJoJxL+nHOKDf0tdkMaB9tafnPg9C4vyJojuQZdk+L9sfAZkrjJon8Gp1l
	 yEs7Zfhis43+D8/XjqyGwMNTvufZlT+AkX/3Ai8zuGvpObqo1+vx75yIG9PTUcTHQG0QM
	 pqO4negZij74KpvJpc2HK5vQTn79Sq8i+f3WwVK0blpUTli4A+8N12tyMleYyMNGIUmpp
	 s152BWa9DcKycMIUWXO/0s0VazG42WuMMu5xP8Qrdn0hKPdpDfCejEynOvAMI9fwiag7Z
	 lWvARQYzzSC9Jp2pT4S/IBrNDSUHDp2n0ClN3mPegJVQZEgadlp1QjeUzrvIWgvNCQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=oF51os5FX5WJtZWr4+t7/gnuf1EcI1DMLIC5kkKcKSc=;
	b=X2rGmNcuZADLpv+PF5tqkaIqf57yGTzgwUU09KM6R3y6RmFX5jVeS/2qIUYhhUBVriBC
	 lb2VcECFHyMqtOeV57Ftz8sRP+9OfzyPJHAleKbKnJS+/a1KuJqDqO7LHkRDstHkH8kYG
	 lxPSc6b2TtE/JznTWspz21qN/vk3Ly4HjmfFa0f+m5SeulQs+MBy43OSQmI/0Ma1GHIto
	 qKhRALNzs9sV8toskyLDIGmXWa4XNJ/xLYXwb5J9zkfxwWF3AOZzaSx/VNRjXzPtyyn7f
	 DMBilwC2Fk/E7F+qPMT5IBVzo7AC891QgnrlxmLTpwJn1nczqrwAH3dhxAwqQwgP8bQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mW2BWxCK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 613A9606A685
	for <linux-i2c@vger.kernel.org>; Tue,  8 Dec 2026 14:10:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 613A9606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mW2BWxCK
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c0a520df2eso3307016e87.0
        for <linux-i2c@vger.kernel.org>; Tue, 08 Dec 2026 06:10:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796739053; cv=none;
        d=google.com; s=arc-20260327;
        b=ooEKOs8clV/Xqm+B7UIeH9uwBM8zCQsa6QqnNF6iYTr3LAyWqp95vSMNnJZEVHOMnM
         HwC/9CYf94GJhA4aCoclmFs0fYnX8ky2vzzhzDFU1kG3rbQqhNTaE6Mdc8Iphq/5gQGz
         rUIS7xwnBlKznswtGTSl+EzR89KqpZK8Ceq8emyqxaVJrG868FBQp9NF+S+cJJcUYaoM
         8IuD68ZVSBkerZPDqD+X4iDtOFp0/8j/OzisIYrLGaBQ6JkKHGwWaJKDiAgCeOHx1Ry8
         Efh5h6tbw51FAz52WEekEuGD3saXv7QNjuq3Z3jP2TRFlcbpWpKH445hmDzk61TgYxPr
         FPiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=oF51os5FX5WJtZWr4+t7/gnuf1EcI1DMLIC5kkKcKSc=;
        fh=M9eJRYoNQWc7cB5w0TsMIPbwrHnIn0rzJD0Q7oJVp5k=;
        b=CYdMFeXRA7ppdgBxbbmgJ4CBYYa/cP3QIqTHzPLHbB0Yd4/kArP960qKFgMGYEXV6U
         VM4q/S1rNyXk4dohnBSOAXJE4igDit0HeD3Irowr5Cv76WXWeCG4fpWgHCVe0PrMla8B
         bTKczUGt+FWwO96x1fh1akoJaeEWVKV3DNGsMeBeZn67hlHIL3T+KSjNv0Qa8nDlakh7
         mFzUKx7odrU9SMqUU12hgzR7QKRUorm8DohpSYurJwdBzd7tDZ0YnSJloZtYEonnrH00
         WisYLSPJ3CBnjVgCO5VhQe+jVRMhayypb4hlt7NVUksHUB6KsP5PWnKoOPDEGCX5BbSg
         TmHQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796739053; x=1797343853; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oF51os5FX5WJtZWr4+t7/gnuf1EcI1DMLIC5kkKcKSc=;
        b=mW2BWxCKpHBsBnOvLA3et4ZTVPM8YWGk70bWNosYe0MaH6e1YxbWpAChV2CMPnsCZP
         SyAIEUOQ7IpdbQ50xBw2CZ9H+jiqc4PB0H7jCAoYHfE5MeYMSy4pYgm7WvGbCdRGU1fs
         EuH4Z9Jk93lEpf8y9lgOApy8wuWtcQMta0vaonVozKzyTg/JgJjLFa96AvrxVFW7FTCT
         cF0iGGQErZ0GkJWTLEmXeh2NKzn9CeVdWUD/ZMdsN+IGtIT5wKTkh9z7e/MVc5S7HwVy
         HgRmGEAJqihLYmI5vU7tAA3uDSNvJ+03IrHEUtoIcvn8m7D5j2Dq5bFNGsFH30u3gKUX
         VShg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796739053; x=1797343853;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oF51os5FX5WJtZWr4+t7/gnuf1EcI1DMLIC5kkKcKSc=;
        b=TN1b1vE02nrw2HELrrxNbbuWzp992tZ6auUw+X+roIlY5sOwfO/8T8ON3awrI6s7xD
         Y1lmDPKZWL0mM7FDKese+X1jfA2nyi8mGki7g2vl5UWvm3XNx3ESqZsztUWGfwW+r2aB
         PmfzLFgNRgrWZgKr2393UrNJAyNrr2RtIA3N/LpmiqSkpYh63gLV137ilvg4TxLNSJEY
         8gjl8WnZrDPAdZhVAvNjqzIZOtLC3OV4RVQ76XCOP+Jm2ZJyeRZMXIWB1C2mwiYWWau4
         +xuLNHKc55YtmX4q8QvXJkLAvt5r9zm9uPn+Zb3fVaNcnorOvjDmFpGvDL7MlRHebIO6
         o3eg==
X-Forwarded-Encrypted: i=1; AL+hErEdTaJQVrNh3suljgbPbxbt82MMb0X5gxQ4gWOuWrMIPwwGA41MzifRWrP/ghH59zrRbsJFEBHpmeU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOpNcLScFHqSp+kF8dfE2fLkT6oX8O65clekZoKsHTIWlUKKwT
	LUjhSxGBs9P9t+2YjJFnhFgrlOftJk5gDF9VmdYPhZBHusxLzdPHupK3JRbw8Ls25pWICofVmOe
	e1RWgnISZHdr2p1WQeCsndnXmx4vbwcg=
X-Gm-Gg: AZFdTZcFv6ata2pmj19znSf41ay5tYGGNyQ6fSjivMKDoB7SbFYmqo3MveC6J52a27Z
	nXW6ZJvg6XCP1npLWN8tDjHBZ4X3M78Xm8LuPlgNnKJQwAL7yToV5XfYajq5AayoBzlExiAJE61
	u3lmCiaYzzwu3IMzvhNuFfmii5eixQepfjykz+xJhMnaj/kMjFYXCrc1PrTPIuFDpDGY04ZgEMd
	qcxUAx+yD6zK9GCg6Hvao//tAfyPxZ2ib+GZ9wZx0J70MOGqUiEtfPJDYxomkBO61DypBjr5fzP
	0GTb6zHz5WDk8gGyVOBBM/IRJDhLabct9IBG0St/ztrbwDCX0wEOBEKjb9ie6V96Y175WftPI8Q
	lFhzrawb4s6GAky4fMrwRX6AXUl2tLx/DyCv65ItSjtN+rHHjbiQBYlhcIf6LzHZ7tsocFiJrBs
	Waz0XCYa2uo0OxLOhe
X-Received: by 2002:a05:6512:3e0f:b0:5c3:97ea:4dc9 with SMTP id
 2adb3069b0e04-5c397ea4e57mr2040174e87.2.1796739053275; Tue, 08 Dec 2026
 06:10:53 -0800 (PST)
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-sc8180x-cci-v1-0-ecab520a9597@gmail.com>
 <20261207-sc8180x-cci-v1-2-ecab520a9597@gmail.com> <a22cb762-3898-46a4-ad70-d7545a74ea6f@packett.cool>
In-Reply-To: <a22cb762-3898-46a4-ad70-d7545a74ea6f@packett.cool>
From: Robert IJtsma <robertijtsma@gmail.com>
Date: Tue, 8 Dec 2026 15:10:41 +0100
X-Gm-Features: Aa3M54pGqBgB6Ep-2CeM2aj-Bqq7IiBdFLQWCbcQ5wh6sL15wBxA_zaIfd47zC4
Message-ID: <CAPcTEm-mYjc1C+R00x5_a7KOSADxVKo1o=ARbaO8vQSmZRRinQ@mail.gmail.com>
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sc8180x: add CCI nodes
To: Val Packett <val@packett.cool>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>, Robert Foss <rfoss@kernel.org>, 
	Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, linux-i2c@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 12/7/26 6:18 AM, Val Packett wrote:
> In general, this is correct, but what's the rush?

Hi Val,

Fair question, and sorry for sending v2 without answering you first.
There's no rush on my side. I didn't know you were planning a single
sc8180x camera series, and I don't want to cut across it the way I
did with SLPI.

I'll hold these two patches and resend them once the SM8150 camcc
patches have landed, unless you'd rather carry them in your series as
they are (v2 has the bias-disable change and Reviewed-by tags from
Vladimir and Loic). Whatever suits you best.

All three cameras work on my Surface Pro X SQ2 LTE with a downstream
tree, so I'd be glad to test your camera series on it when it's ready.

Thanks,
Robert
