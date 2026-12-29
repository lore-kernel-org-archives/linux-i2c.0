Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.82.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798539435;
	b=K9XjoMntJwnB2gUMLbLCAk3xG6TS9kT3RK9g//zLWPG+ry1IZbl3/okNgoHlVwTrXuvk
	 DindKmIy5VQKEG4L7BkCNdLBfO+/cxzql+xWnA7OUsfZ5Wq/KoiCCvkaB2MqbW3nYAuMN
	 p1xQ3xdnWkplmLaCx85eOKNrZaTp4WJkkj+THbl7WjrALzvMdpJpvmEmV6TNmeh7nA2RP
	 tQiTX/+VfoXRxCl8xn/tlFVaR3sv5vj5UNxQ9nvY/Swvwf1XMqH4tzPiFRfAtshPy9PRl
	 1nts9t/nTkS9OAubcnnrsgH6oxyKpjsXzaMyDFsWkE65F983nDESUGbSc+ISRDf528g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798539435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type:Content-Transfer-Encoding;
	bh=eRfAOSTXKMVBekO4kgz7pyHJCjXXGhOKD1S6LI7/7QQ=;
	b=5EzGtvJXMHLUXOPhGvwSJXD1UeiKrxDaBrSSm+8s97/tTXVoV/v1cV0vBjxJVE2/OiLT
	 yE2jTokrZD+JFG/5Ppy0RcmySrzrWwYsYJHiKGtcKrcXVQeaaAijpfcUmkmiDTpTIQcCC
	 hz+gao39ThjZRhUosXFaeu+b9fPYfkmaedzN5Exq6mDS9Sc0WNAVuqzTewMKWrq/Y8vM/
	 33WvOeFNHryc0LCSpdMvPy6D3lFLS+sNy7izsjxAwVTb46B1eXbwVurUFnRkLBRwKiTgH
	 yOK4uO/DoNE9J9GpFybFsehT9+W5T0Tt85EMz12J1iM1Uj6rY/KLUm4gSaaJE3H0ADA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hf1HVvIT;
	arc=fail smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BC14606A31F
	for <linux-i2c@vger.kernel.org>; Tue, 29 Dec 2026 10:17:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BC14606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hf1HVvIT
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38adbe81e8dso7429548eec.1
        for <linux-i2c@vger.kernel.org>; Tue, 29 Dec 2026 02:17:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798539434; cv=none;
        d=google.com; s=arc-20260327;
        b=MvEoUqr/kihVVWRxilYYTqM052+xAFkkVXmMcTXJ5WKSV0r1iBI8bpnljwPYIjhqrD
         dgQWTojpiEgHjb+QI7WfNac7XGbGAi+GyYtogkqe3MQA35VURwIGsWYcYbHJ33PYjJWo
         YH9xgFq3tqsyqGmV6tqF+QBPFobatoZkH6mGQCChTsjlpmzXoLfWfS8jlxFHM1yoDWD9
         rzLIX1k0+1UYuV+HjYCf/vd949a6KCuzqKbomfMaatC+k+vuscUoTvfZ/AhEZ17Cgd1j
         0/6teL4Wzb9f2e6U/K2Ou8otyc4ooRgOHfTw10ynDD1Zj4xAPKYDHr3qOYZwoL8x2VqE
         gMyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :mime-version:references:in-reply-to:dkim-signature;
        bh=eRfAOSTXKMVBekO4kgz7pyHJCjXXGhOKD1S6LI7/7QQ=;
        fh=KNoVu8NfRHDPHCVBVLr05LrZsGicy/hPgfQkHPLKlX4=;
        b=K9+HIkQYmpPynbbP+iu2YabVK4K3CVcmIeTFqkqR9wKJrZpcqRuy7GQVFDWomJWBEv
         eCfPr5i1I/pdpULvmiMVbb1R3YaqSHI6MIhESmuB2Nf8i9cc8NLTFFk4yxfRihvu9jrQ
         6FGZ2CfBfK44GoU3URsMKW+UyVREMUBWuRkOJF3C9xZ5PO2zWvLBN0XdL078VcbbUrzE
         Cr1zNKvrlxgTCIUm7a52Qx/42qLkzZvLznT5uATsdwMu+z+sIHKA9Rlhg2XkZJCKJIgC
         /WcOLHk7tcSyO3eN12s6yna5omKwRIsXgkMMXSqwLnKvbAcLfcRdQRACLqXYA4UvcCAP
         XWKQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798539434; x=1799144234; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:references:in-reply-to:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eRfAOSTXKMVBekO4kgz7pyHJCjXXGhOKD1S6LI7/7QQ=;
        b=Hf1HVvIToSyE0Sg2VwwmxQ2AOlWQ161kWKV5eowh9Ohz1MRw/XLnBHl1kkm6r3+vi+
         WWfHTt0s45OqOqpruBNwYQ1nOcvcnMgeIMbg/k5FZG9fKWbkl8LRU/XCRPqMWNFuDb/F
         NfV43z5/bQxNLmHfXXnYx6GQSBDQDwM6a9aTqAugv8pKEdSNwH7/REDOkDkGN1jzkAjI
         5XbCA60MZVrwMzwhNbzo8AseshTAQbw/qis7vatqLid0j3gOOKEO0u6qw8eGIu1B07yW
         uSV5PRfxjTTZa0GRjr81qWZMX+06nIqimxOHydhewmSpkj0tvObf+2yeuFAczs64Jxx5
         DJZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798539434; x=1799144234;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:references:in-reply-to:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eRfAOSTXKMVBekO4kgz7pyHJCjXXGhOKD1S6LI7/7QQ=;
        b=wFCVMNYLSzdpJ9sBsgufx6bULiTY4GMvjuUCtI6xvVSR6/UzaDzbpEdAjnJnF/YwTV
         NwyglI6ooOX+EOvrP7Xgwfq7wYQm+QFZ0y/ClGbbqLgdvM1DKM9pHgUXjUyCs2yXygVP
         C/E0KMqRjoluj6unwsQ78Na+QFgTNg7C4Wn5pY4J2feESdlQeF3K13RAv7bRgsRIFRlk
         iBpYflBZbMycoDRelnhW6/ysOVhqFaH97Fm1XtlOwjE4qfZo0Kw6DkHkdIsr9LXcCoXb
         a+qs0Us74XRvcUWX7jTXp9knS9fQp7eNGwTdGsPhFksOB0rgTslInovz9QFddK2YZo6s
         vhOQ==
X-Forwarded-Encrypted: i=1; AL+hErGcBQPYLk4AN+bIjcOCK4tf108YYT200iPRHy/Ov5AA5IV5aeVzmGeSzqUtQpPcL7bPNLHl9ROCQVc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnfM/nxGl1kcK1I8Rwm4AZDfi6H2Ting/fagAgt4apKTY+Letd
	nC8G7CK9ki9OLxMAoaKdzcZeo4z/8kGcpfd07NndrxtldSftCD3YDHDDOVKTMuoPsAjZ1hztAc1
	zgSuPWuet+RU+a1I3w5nFHAHJV1mQ6Gg=
X-Gm-Gg: AZFdTZfCBlFoPCFg9gPmy0J6M0xOzIg0rvEQs8eWndIcb9s5oKvz5JSRkIyB/vhkMxP
	ePGfwEPFd/sjKTu+pXzjw02eEzlkvV2KUCh58NhEuL76AKoYvpZJ6nxBRzPrP+CXg8l0y7oG+EI
	2/okGix2lZumfjfdtnLwk125O/CiavuPCXl7oX5ntPT071W84JTKt5BH2o7m6sMLA4szBOO5Mls
	X8IuYdACoyqxGr0QKOz8yJrl96WuazTCmNBvLNlUpWFR/Rm2lCi7R8iCad1KMFkxANYp9KV5htW
	rcLvQKCyE6ZhPvBVOuSj3MQ/YRf55Vy7TOzVZwqnrxIMwvQV2290usFt6RWnHSSQB+LAWw/3GXx
	/At809nVEZbpc8tlywq2pA2baUR9AOBlzIf7CQpg2JpdRY2e5qEdMCKlbJlKChXcK2Tyi98tCwt
	9bQFMQQQFeszTE7IFOWg==
X-Received: by 2002:a05:7300:5415:b0:38a:c0ac:7432 with SMTP id
 5a478bee46e88-38b278338b7mr31866983eec.19.1798539434342; Tue, 29 Dec 2026
 02:17:14 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 29 Dec 2026 02:17:13 -0800
In-Reply-To: <20261229-glorious-groundhog-of-triumph-21a248@quoll>
References: <20261228-b4-hi3516cv610-i2c-v1-0-73099003ab35@gmail.com> <20261229-glorious-groundhog-of-triumph-21a248@quoll>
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
Date: Tue, 29 Dec 2026 02:17:13 -0800
X-Gm-Features: Aa3M54qpqScJxg6jupGDTxnkOP3J9gmKxJ1u_xFFQFeoKibOmm7YKcB-xbpPxOM
Message-ID: <CAGB8mR_+gGNV=iiecHkUVTOJgoSK9p6rgeB3pp4xNSLgrEooJw@mail.gmail.com>
Subject: Re: [PATCH 0/2] i2c: Add HiSilicon Hi3516CV610 I2C controller support
To: Krzysztof Kozlowski <krzk@kernel.org>, Liu Yufei <lyf98405@gmail.com>, 
	Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-i2c@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 09:45:43AM +0100, Krzysztof Kozlowski wrote:
> On Mon, Dec 28, 2026 at 05:01:02PM +0800, Liu Yufei wrote:
> > Public TRM: https://gitcode.com/HiSpark/Hi3516CV610
>
> Where exactly? I went to above URL but see no TRM.

The TRM (SoC User Guide) is in that repository under:
https://gitcode.com/HiSpark/Hi3516CV610/tree/main/docs/zh-CN/overall-archit=
ecture

Specifically, the I2C controller is documented in "01-12 =E5=A4=96=E5=9B=B4=
=E8=AE=BE=E5=A4=87.md"
under "Hi3516CV610 =E8=B6=85=E9=AB=98=E6=B8=85=E6=99=BA=E6=85=A7=E8=A7=86=
=E8=A7=89 SoC =E7=94=A8=E6=88=B7=E6=8C=87=E5=8D=97/".

Note that it is only available in Chinese at the moment. I will update
the link in v2.
