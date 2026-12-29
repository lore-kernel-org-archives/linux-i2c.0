Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798539437;
	b=ucvVSC8AMQtcmiJTZvuL/U7JZXd4YD3jwOH2Yhq2Ih+AZ/57DOrLwfHdFrfsL1vz7wv9
	 EUwPef+A2KZM3Zi0FlKCj4ZWfpEtdUFwqkeswcSaKMPCKZl55V9ErB20j+jn6EiOpNUgi
	 XfECaoc7b8i+6B1xTf8ACsOUtsZF2+dVQcdZ0Qvf2pY1CB1K60lBkzPiHjs355kbud2O8
	 ANYVSxXhrBJwzk7ewdt+Bl1WH7OjB3zkoNDY17TI9vOC1EIkujVUlzJs0o6oOi150vh2Q
	 /tGqE4Lcj/PxJT6wzC3lzApoSUddN1LRITvjyWCtnvoJAEwEtBsH6Fi9wZn6ImcOZ6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798539437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=M+j2qNE84OlMV0MgyDAAKuedB67A+fBCp122gnxX4co=;
	b=jCTZGSnVe06Ftza5i+L4xaSOMWSCECoI5QDZyvTrk86qB1P+pt4UfnDIbS5GLvduDDqv
	 SGhanzJ4xtnDGphIYwUh4ASCmZ3sMtEuVm3fth0SUA3BhnPhE1S23AoQMTZGgumwE2+pM
	 6GVj1AqoLjw4P+CYRG8tY6uztoVeoJ5bCXv4Pb5cH0SYrtt/he/opWBWPo649hNHvfTRt
	 2f40fe3dAN8Cqo6GiHa5sSOGnRdcODD4dyLrCWpMySkT4eEzMFpFgOSZONLG2r3pdpOEh
	 MbEA3KLWM53rmr0eWIVaOxMLcODhio2GLZPDZ91PRQN2ULGagAsIP4aax7X9PyBp0hA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w59TdENj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2411F606A683
	for <linux-i2c@vger.kernel.org>; Tue, 29 Dec 2026 10:17:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2411F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w59TdENj
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38ab58f2d41so14484911eec.0
        for <linux-i2c@vger.kernel.org>; Tue, 29 Dec 2026 02:17:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798539436; cv=none;
        d=google.com; s=arc-20260327;
        b=QybVGN7/YzMDyPvzgYN0e0xFsCvarrCBMpONazo8+EO+HYY0+IR3Ui6BHs14Jvyova
         bjcAWUzRZvfjluTXsJwFTw07gStJRDJX7VqIreNs7Mp2BrKM3vRbLQzzXcC8yMjj9j5y
         xyaZJkEqh2EQX5OFudLZTVm2L6nBz/gm4l9ZcYiZ+HLIzJ7SecftnjqB8HfTfLg7EOWU
         5db8DKPscOoDEkgWgfGHRV/FPj59YlJeyp4ydA1GiDXk3Ue4t7gofLUtc3UxhOy20jiZ
         BvX3pHInWPEt58606ohChb+GFForZpOAKD2+xLxSIWLrFt0u72t3LHX5OLzi5afZo9md
         +Eag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=M+j2qNE84OlMV0MgyDAAKuedB67A+fBCp122gnxX4co=;
        fh=vameyzGvUpkj1SfFLqpfJCaaLKtLU++8K1BOcXtIBOQ=;
        b=ppXDIBBec4I2jfw5cXXAM68kLsPMAqWyCkSlZPquiYv+AiR52wLHuoFqcDMb8Fb6dM
         sDaClGFIchBnH9iecaGNv7peCm4q9BqKhEksB3OB9PbTSlqbcSx/AmGIymMJgmAKIgzL
         QlvJfBker8eEcYh105HdtEH9WFcUmJcdapTI8xPJ4djFRduc0p85C7r3NBvS9vxxmeB6
         wCUnIGglDRCigJsNQk4T0mekT9/JcnHL/f8+p4IHcW+7w7tw0I9pXaE4n2ZYM8w6P5On
         Vj02CFJvj+S3RJ6t2rXDPlrktMrqt7T/nW9AhPwyZ1LSm/ns07c9kvgya3f4OeuvM+Je
         aCKA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798539436; x=1799144236; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M+j2qNE84OlMV0MgyDAAKuedB67A+fBCp122gnxX4co=;
        b=w59TdENjAZN5jy4f+CTvTKTkaN7qaVw36xHhkcX4rQr6BGz+YpU7VSz8uPMvED7xF3
         SrbQnTiJpv7p+9DXdm38Y2YGkQxBORs0NO7FlmRozTCIRNIOwecAcZYvW69uclPJUvuf
         +lTJ+KUHqmp7k8Le/0NjpMQUpxvGFo6OfWl9KGz5wkbW0vE/KUMD2UkQ1LBi9VGeX5Tp
         93w9pkVXf+CUEFPAd/2WEJ6Iy4/vobeCfaJMRv94JJi3z1z9mPIt+X3eRoXfNOzvmnNB
         pW8qy+Z6ANRG16SqFEbFOP+D+1zNdS8q95JSGNxwDXQQrmeJi7csFD3qZfkgBN47bG2u
         VgAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798539436; x=1799144236;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=M+j2qNE84OlMV0MgyDAAKuedB67A+fBCp122gnxX4co=;
        b=zZfZASUvKjH7H3DtRKYOPGsE6eabcMc0xygFFy5dCquv+k4MjyBHkoxcoTcpLO8lEg
         Yvvv25DBuGN7YfuGVUsQG78HPTCrYNr0M4C/XGwLni3DBiv8ohB0w68xR1UzB+DNZhBo
         A3E+MP7G55lo37jzCjDR0Yb8WC9LKWSaeLbhsYAgcyUPeHgQs6fDETaKAfqv4k8M21uu
         neTefCbruKww03DXxOdfclxpCr49Ldo+fy2TOvJA5j3HSY99dX1imYIIjskBZLvX03/Z
         DYWXTUXNDGn44ZMvgdItAd7HRPxF1wgl/2kdVthZBTGDC/x5WXDn7nBdBt1AkA07k3Mt
         puDw==
X-Forwarded-Encrypted: i=1; AL+hErFDhXemabV2wFoXuUHs7aV3xHW4jJE6pDefVQ5J1YNXYxsnbux5xV7BhNwU4IAqI/hK1X/Xkq95hAw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFUxgwCDvo42CxYAYRDB21PemH5O0IqhK0zFTQkpinnxayNtHo
	3N5viYKEVa49JSgGS1uc1TeFyb/1Xv0nSezI+u617jtfKnv3KDMWmYyvqOFVO1zrPlVHW0ecThW
	hspg5dYBTo67xg/iZ5fYKRff8tN24eus=
X-Gm-Gg: AZFdTZefNEVT4CAsSUQOAUEe1Y1uYyAQv9Jzc5lEQ/NkdZ+MdPnD47k0p5sqWCOGuZp
	hsL0lcCn9jxrT7SE2/XM50p7qTrKZSWgQ0hIUKfrN0lalxMbj65YdiL3T2Zs9qmQsP8m9VbxodL
	ZkwnE3pvcaaa0z+G4BQBqAV61ixgtHd2KMEorWgOoPs85DkFozEeYo1jZ3h04uGBMMJvzPn2Dla
	MNfzmO8373I5WiqOHGqTUfVIdWYZsMkVbS9rdhKH37coQOis0meeVPubWvDxn9N1DoBEczchSBL
	PTtlJedQUwxkgHn9xO/LB0OuAZQubSEilD5UEfED3JxQVdzBH+aJnUvmqoiSEVCzsQ4m4RDv+dE
	NH3/7SlZQ8zaxVy7lTHp2vtp3E5wzU0TyvVIIjiSk1PexClLq+Rac4selVcqiB9y/cZHnTdTl2W
	riavpuXjslyZGO6IAH4Q==
X-Received: by 2002:a05:7300:6da2:b0:38d:d54:5ce2 with SMTP id
 5a478bee46e88-38d0d545f4bmr27370761eec.21.1798539435852; Tue, 29 Dec 2026
 02:17:15 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 29 Dec 2026 02:17:15 -0800
In-Reply-To: <20261229-uncovered-hedgehog-of-might-8b6b0a@quoll>
References: <20261228-b4-hi3516cv610-i2c-v1-0-73099003ab35@gmail.com>
 <20261228-b4-hi3516cv610-i2c-v1-2-73099003ab35@gmail.com> <20261229-uncovered-hedgehog-of-might-8b6b0a@quoll>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: yf l <lyf98405@gmail.com>
Date: Tue, 29 Dec 2026 02:17:15 -0800
X-Gm-Features: Aa3M54qZVaHsICMmOPsfHldIh9UU5e2cws3S_NnLwEBcIcIAKTZKTM-cotmhmSk
Message-ID: <CAGB8mR-eOQ0P-djnwWQFiqk_YTpRtQOht2U0Ta66Uk=UnUNb2w@mail.gmail.com>
Subject: Re: [PATCH 2/2] i2c: hi3516cv610: Add HiSilicon Hi3516CV610 I2C
 controller driver
To: Krzysztof Kozlowski <krzk@kernel.org>, Liu Yufei <lyf98405@gmail.com>, 
	Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-i2c@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 29, 2026 at 09:48:08AM +0100, Krzysztof Kozlowski wrote:
> On Mon, Dec 28, 2026 at 05:01:04PM +0800, Liu Yufei wrote:
> > +config I2C_HI3516CV610
> > +	tristate "HiSilicon Hi3516CV610 I2C controller"
> > +	depends on ARCH_HISI || COMPILE_TEST
>
> Where is the HI3516CV610 SoC patchset? Why would we want a driver for
> hardware which is currently completely unusable?

I am currently working on the bring-up for this SoC.
The clock driver series [1] is currently waiting for review on the
driver part. The clock dt-bindings only have a minor change requested
left, and I am waiting for feedback on the driver before sending v3.

The minimal SoC DTS is waiting on the clock bindings so it does not
lack a clock source (and to avoid cross-tree header dependencies).

[1] https://lore.kernel.org/all/20261217-b4-hi3516cv610-clk-v2-0-f51053c3d8b1@gmail.com/
