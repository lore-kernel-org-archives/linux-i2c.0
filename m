Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244534;
	b=vWVp/dWStSdO78SVBWVOCrafjhk6ntqmlxhO8tSIe8ogaMzFdVlt1ZtsgFZTe94sDF1X
	 haRTvjpGklQ1Mwo6AU3ReqMn1M6+1FRJUIMva8YXLpd1pvJQCClhZOPI5te6vDuWhTWvi
	 1OuK6vZDBtXbXiZ2iCQVDa8oofLNV32MYy6Ilci5aCWmQqFtta+v/2+SBh2K4wDwF4Z0i
	 Bu3X9z0IVeo1iNleAx1KqJ2QR3SP6QNDxSxqcQe0fNPqjrtuBMgzpzCdy8s4BX09cJAzQ
	 rcCrSv/Yy40ZjCLoIUQnh5sQWAxo1/0drEWv7/chgy6quecoTE1R/RWh8gyFsCNMM0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244534;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=6m5Zk8EOvA+qPh0X/UPlBga31QLiUHNXuYyRGZYGj7I=;
	b=GgT1vfXlsxYF8XUVU45kue5zoT3FA078fHZimokbqu+fBn+7rasXmTKd9mNMiXWy9Zzo
	 AT5foWIS+nW8xi1JGObB/ARXfAy6Bcxb+0D0BvXwnwLmaCi7803P9WMSfepMxY7vkf/Tk
	 KsTlY7Em4LvBjS4nWzYm3Qo7jWvqglwChSsy/q5XRJyfz31tRyw6SpvVbQqDX+ZoUSG0S
	 Haj7icGkilHXx5oN65m09LeiPE0H+Bhz3Vfr267ZrkJhEfE7IfGXDNionxfB16dQ0LJhY
	 HQDF1aMzlbFVqHcfhnP/NXnrLbJbcMXDqCmDbGo9IOHFt/zXYGPOF0fTH21mG8QBHGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jonasjelonek.de;
	spf=pass smtp.mailfrom=jonasjelonek.de;
	dkim=pass header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=W+aiiotP;
	arc=none smtp.remote-ip=212.227.126.130
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3115606A329
	for <linux-i2c@vger.kernel.org>; Mon, 14 Dec 2026 10:35:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3115606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=W+aiiotP
DKIM2-Signature:  i=1; m=1; t=1797244531;
 mf=PGpvbmFzQGpvbmFzamVsb25lay5kZT4=;
 rt=PGxpbnV4LWkyY0B2Z2VyLmtlcm5lbC5vcmc+;
 d=jonasjelonek.de;
 s=s1-ionos:rsa-sha256:vL59XiDr1aHCppG853CUufEtQPy5
   kfO5fl4tOMuKH4ZY6ctKNnKkQyTeqbtrSYQtw7xUwosYD3UXIxnWL1C4oNOjzMV7lB32JE0Xjo1
   /fXiPyq4TZe067NNeObkgDSjU52FPuYpLGorIFyzMxDmKfA1GLoWthMUAM2Be59+St4kyniVqn5
   d48L5/oj+oy1uWMA2nlaOraT6AmpTG4uJVbIHu9Mpp9QrlK38CapCdTV4tsXby2XvnZPA0sdRbU
   y+b+tTYerXq+9l4rX3e6N9W1K54bXnpyl26kD79hoxYQnnnaKjjE464kVr/zfv8ZZLbDKvWYKkL
   763YIrhNmYiBvg==;
Message-Instance:  m=1;
 h=sha256:
   nfftffORv5P8FXJBPx5yaY58ECBGvglawSYY5YvEOpo=:
   otrvrL2cFl6kqnKA35A8Q70SZ0WOAwz79Rmu2WVspXg=,
  sha512:
   o7sLT1htNcv2CHeI2/jmIFff7zzqWqLuVFg+JEVlcNweXdWhu3qgMHsliYMa1wWFI/KqiAkgMwYg/w67ouqruQ==:
   2q+1bNCZOqqXkgM37b6/WGHPTkrkmtJV2FOTG/nMjn7G3TFF/zKJrcCBOUB45Va23y5SaWQYE8fs5ED1dvvsbA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jonasjelonek.de;
	s=s1-ionos; t=1797244498; x=1797849298; i=jonas@jonasjelonek.de;
	bh=6m5Zk8EOvA+qPh0X/UPlBga31QLiUHNXuYyRGZYGj7I=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=W+aiiotPSGMFazeCUdwkuZmr29WeNojxuIn8yVkNi7EHj3JcfITuo7T2Ow+hk4dR
	 GxX1iuY3HwhKUroHXQLRZ6A62AWNb7qbXhxpVtAYG1bTa8xjEHsS99Gq6v8MiJ26I
	 b4cgL+W1hEiAjDeq7EsoTm/Kjz1vAMjsdFNdUgsv65SKEBAQN0bVKrVUXhaG82wyJ
	 KCN0zpUlDV/uqpkG6fT3ASVulWZw61DHtzYdgzQZi6YSbNedCs6p+7o0dgNpCHDE+
	 /euOrEOoRJ9VTD8w3wf2QB4rm8JY5lDqyG3aIY81gr3qk4odJbwSNaKhU68dj0Mll
	 9jX/+9McILnpuXquqA==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue010
 [213.165.67.97]) with ESMTPSA (Nemesis) id 1MXXhv-1xuuhK39xf-00Z2ti; Mon, 14
 Dec 2026 11:34:57 +0100
From: Jonas Jelonek <jonas@jonasjelonek.de>
To: Chris Packham <chris.packham@alliedtelesis.co.nz>,
	Andi Shyti <andi.shyti@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jonas Jelonek <jonas@jonasjelonek.de>
Subject: [PATCH 3/5] i2c: rtl9300: remove unnecessary casts from OF match data
Date: Mon, 14 Dec 2026 10:34:37 +0000
Message-ID: <20261214103439.870334-4-jonas@jonasjelonek.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214103439.870334-1-jonas@jonasjelonek.de>
References: <20261214103439.870334-1-jonas@jonasjelonek.de>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:KIgxsCnpZFMvICODrd6DF7BQmrVK80jcI7v/3t19Im5htgVKqUI
 gKa38yLXHDey8JpDnwHNjONmKA/sJW+NMDkbaQ+uSeK4suoz5kfF7TkcK8gTy1iYqMjWrs0
 /2Yai8qDPOL2N+0z4kgb21Mz+kvSS6Xn6OYwd5p1JZ8wRt8ULuBhveTA6T28SpG5mRmZlv8
 w9WjYCA/vToZNBk1Y6leg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:JKoeFbYpMFM=;tZjINRe5G6G7pHbh03MEyAesqEp
 JXYCTbmischNDwhQL6Mz3lMc0hfTNsfU71R/Xhr5Y82sq1zSBMMblE8mgk2WCZG4YoFKtGTjO
 nEqp2L4/5lAtFb7OGP2IG+0BeS9v+HcwRUstnJwkdC9HSZIJQA6+X4kYB8YzmWAONKaIiI+/F
 tibWTwTl8dVdn28oLIuGH0fgBIXzRa8W2gTb2c/aoHnv/7Hdlu/rxwfAoMpmZT4QLEKbXOZT0
 PuUr9CVcc8wWkB8F/sgCJ5a5boxfY0n4ukbHW3TvMdkhN6LAwId7XhcD+Oayc34hVJX002VbU
 D53pc5I4rMgfM8SWPYN1h8dJ7oAYPs2B0NZnmiheveFRlFEMgg8F2BIt/QEa/e8RDnoaoeu1G
 r7rm3iyBi45sikqxNGoAfb47v85fIA+vNb0+OihfIZrEdcoA5reF4xjyajDIM6mYkGlOdNJxb
 FPGmGauqKzK0b01EryXV365dJTihaUI3vN2MYSH1Wo9fv+8us61CSoMvPrXGYGM+ZLzEbup32
 U5Z5Dp6BDW90HeHZ+9lhhWciCNsZpZZCOrp2a4fFYA4GAYtHTUjODyKrE6lzdcP416ugsPGY3
 VhErrQ5E9e9zYXVP/CM+BHhB6cXOWhpWGxCU1FvMeCs7sOQkvRjzh4oSKhs34XLm+7wunfmPH
 wrn6GGu4TivP6M+7gQTrK90uBK9Yp8uNH3QbzSXkpm3xw8BGlFnQq3UizzYbdHWuFyQJGaE/3
 np2trDvziBi5VDAXPqn69w4E8Y/YRG+aq9JBXTexFIoSZ0Ut0IDTZu25JruFLy+bWgXYrEyag
 +cmQ6Kb3w8fZSNZgjdQoFMLD6X2+8S38mDTSCXed1ADX8kyIS0F+urG1xs6FJ7Tysm0ENDrGT
 ASKAaxYXelG6dZsSlPgKUSBxb87gnmPyvRzVcxjJg7UX7gkBqcVTC5dapzPZsILR6Ju+XG7gY
 +VbAgUkQa7qSlk9SXCpiGblfj5Z/taje9EcVKjVxq04lvQetuMr3TDwE2f95D3p54CkNxlh1s
 9/suFcixJu7ueEWsTIgLveBX+d2XC/b5z4esEnYy1cP1PnZMVpmWjUNFZWJDEbUuMnynIsTZW
 Ny7iG9Lt1NnZBd3YKXP4xjZg1qRFJaQl4ke5wVMyBis4Kp+8Rklp9NVy4lRpN98GENEBlRQax
 EeXw+SDAxsy+P9Z/NNBUDvgT/+NPkVCfAoZkGDGiChmIrYjbK3VMfhq6lGXS0dZIbhyHKm2Yj
 rQ1g52W4eG8TSt2j1luzGYuqLvD097JpMUken+p6LAJV83IdNwVDVTV76fbZbM5qSBWk+a1+N
 HaZpZnNdmvR2+w8IPS6x+qF2bnzosObHxp5pwaf1VaV0jc0GnpIDoky8M6SMRzOYtMyQE0sfi
 u9wwNFRNNrJp9MmK5BForNymHkgle7VgbX1G4JBdx/slXQIZeEOumykSBO6o9SVPa5cY9TrpU
 BN+sctiOddf1D3mc1ABL2OS25aKwBxdId94OnVSEK4rDZDn+sH7ZGY0iXURXanv+C9TLgYAYZ
 sOjfbWLXwlk8sHkh8hHHkJGDij7AqjRtnyYL/sP1/EHWtm7+OKBP7ArwmTO8mI7l9TD90tF6J
 qIFqePF4n28z2CqGTdHOymXmyfcwRl8VGQSBVpOU8JzSs26MTCeLndM8/1ykinqwedgA4b1iO
 ZRLWixm4e/nWbr035ssVIVdREoZ2WAxaIpJzKsZHRxYW4ufhrLE75xzs8EZdQ7xtiFSbgodBt
 gOFZNP41EK+CgvxLPjSc53JUBPJlaZsGn1nCH85Ix6kAYFYN32OMJm7STufXDWmzF33aOZHYo
 Vk7J0n7nAlFLghyAE1wXSppEnZkr/Yu5qFx8iyx6OJUzNpNl74R94paowGAkhAqNIUIIgWG7d
 wqJQPJl9uSMXEAAh+w3lGSEmxLfFBEIrHwLWcmQQCTHApykRZWKxaX9Trt4+r4I1/J7VfZB0y
 Ag8aTRhZE2zzUnHCWmdMWCQgj4t8d+rXkT3Uikr/vrAhvOnPUesJE0dztWM8mTgMHN8yvLkya
 CAqBCY6UAPC687oT1BiiE6iBWPaJ2fkidXRnztcx8fpBz1kYG4SlE1gxI1FfB4RKOaJHDYEXu
 oG9aOiIaQuiSarszl9wPgjjfZ97OmLMsN9g6rfrgvZFDZG4bxkjhlPeHvCh8vGnmzYT+flUCw
 RWjk/qjENNuJiPpF85iyR8IcHq9qNJcwcU7zM4Ue4cwB35veerA5KCwqJU+xHfuxY52QS6Uv8
 g0MkoOupLC9vg2f+MfwqTIqgvXkuH963jTm7+LRRLokQkxjYHxdrDZ/rheiMw3Uq8MAwHDdPx
 G0fJr42lpyvGEeoMJU5XfiUiuVuo5cBUIt9kSN+RtUtfVcMZOg5xmri2qp44DyTVgYVAFoFJH
 /C8xMy/CvklUgiwY2dJU3Ouwt7rMA4CvYCCvT2NfxqvwN+hxIv00QBxncSuah+WdxMvsszTSu
 7Kcigpb3QmmHlq9Di5fh2YOTpTwlVsaW7gakIQ7TQeSVWpjWGFXotbWHtCaKz9vnum2VLVm/F
 KA+xmAVfjLDsg+ADSwfBhoe078VmHrMmCm9EmnSIcfynpPF29QR0ySGf29HxQvc9KJldGbi0w
 sENCD0MMbtMFjkrWmHZzyKtx4yijkYHTS6dxPYloDRRGTuyknbWGwNkDYumBMzEfe4ocr9HE8
 HB9v3W2thCHgLU2jPBRaj0kHnc0DvlkZrUr6HA6ATibr8usfHdN93ASiDG9T3gTID3xYpjni6
 anu1Xa7w8EsImnTapRFqDQpXdv0ZvXwmDec/TlBUepQ8yJX0WtZ/iBZHWld9JgxnhUtuWRhqu
 J/StjwGT2LrETrcR3h84pPwNfrF3+bsaMA7+J4FaaqmK5eLBJ6zIuwdqj+9Vxxjv7wnu8dVHE
 /pfh40J0ga9bIbMRoaKKrG2CKTbxg6LKdevje8whKCba/8Y/L7Y5Sd7LRP64TX0LmjfKteMyA
 qUeF5UdlRFByQnD3H6IpcJxMDtrX7Jr5Q5henog0jn5L1Ps7a3Q7+2v44k9iMXMX/m0f/zUP4
 wXFtfd7WoyzVM3zncvtac42cBa5midKD18M0YtoQKOUl0jvOGs54CMYFBxM2FnotA+TDqyKT7
 KpEXNbQtOZh2RzrwbTwr9iHVhR7QmGZvdb7ELGTsJdMgNEUtOerldh2UtOJS17wlXUCf8GLLL
 QiGQ=

The OF match table stores const driver data in a const void pointer.
Casting each address to void * unnecessarily discards const qualification
before the assignment restores it.

Use the implicit pointer conversion instead, preserving const qualificatio=
n
and avoiding redundant casts in future match entries. No behavior changes.

Signed-off-by: Jonas Jelonek <jonas@jonasjelonek.de>
=2D--
 drivers/i2c/busses/i2c-rtl9300.c | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/drivers/i2c/busses/i2c-rtl9300.c b/drivers/i2c/busses/i2c-rtl=
9300.c
index 39186d127ede..5c2e22cf696a 100644
=2D-- a/drivers/i2c/busses/i2c-rtl9300.c
+++ b/drivers/i2c/busses/i2c-rtl9300.c
@@ -658,15 +658,15 @@ static const struct rtl9300_i2c_drv_data rtl9607_i2c=
_drv_data =3D {
 };
=20
 static const struct of_device_id i2c_rtl9300_dt_ids[] =3D {
-	{ .compatible =3D "realtek,rtl9301-i2c", .data =3D (void *) &rtl9300_i2c=
_drv_data },
-	{ .compatible =3D "realtek,rtl9302b-i2c", .data =3D (void *) &rtl9300_i2=
c_drv_data },
-	{ .compatible =3D "realtek,rtl9302c-i2c", .data =3D (void *) &rtl9300_i2=
c_drv_data },
-	{ .compatible =3D "realtek,rtl9303-i2c", .data =3D (void *) &rtl9300_i2c=
_drv_data },
-	{ .compatible =3D "realtek,rtl9310-i2c", .data =3D (void *) &rtl9310_i2c=
_drv_data },
-	{ .compatible =3D "realtek,rtl9311-i2c", .data =3D (void *) &rtl9310_i2c=
_drv_data },
-	{ .compatible =3D "realtek,rtl9312-i2c", .data =3D (void *) &rtl9310_i2c=
_drv_data },
-	{ .compatible =3D "realtek,rtl9313-i2c", .data =3D (void *) &rtl9310_i2c=
_drv_data },
-	{ .compatible =3D "realtek,rtl9607-i2c", .data =3D (void *) &rtl9607_i2c=
_drv_data },
+	{ .compatible =3D "realtek,rtl9301-i2c", .data =3D &rtl9300_i2c_drv_data=
 },
+	{ .compatible =3D "realtek,rtl9302b-i2c", .data =3D &rtl9300_i2c_drv_dat=
a },
+	{ .compatible =3D "realtek,rtl9302c-i2c", .data =3D &rtl9300_i2c_drv_dat=
a },
+	{ .compatible =3D "realtek,rtl9303-i2c", .data =3D &rtl9300_i2c_drv_data=
 },
+	{ .compatible =3D "realtek,rtl9310-i2c", .data =3D &rtl9310_i2c_drv_data=
 },
+	{ .compatible =3D "realtek,rtl9311-i2c", .data =3D &rtl9310_i2c_drv_data=
 },
+	{ .compatible =3D "realtek,rtl9312-i2c", .data =3D &rtl9310_i2c_drv_data=
 },
+	{ .compatible =3D "realtek,rtl9313-i2c", .data =3D &rtl9310_i2c_drv_data=
 },
+	{ .compatible =3D "realtek,rtl9607-i2c", .data =3D &rtl9607_i2c_drv_data=
 },
 	{}
 };
 MODULE_DEVICE_TABLE(of, i2c_rtl9300_dt_ids);
=2D-=20
2.53.0

