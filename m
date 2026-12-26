Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.78.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798293905;
	b=UrkwB3tpfs4B6VLg5uasf+D1b17K6limOZSdX21PDS3jf/b7d9iqpo3B7XsxTg9KH5Ul
	 kJ2BM/o2xKrtv0xVwy89OfFVnnWhoWk6ko7pNKGx/3k2nJ2RPxoikie6dMfAwSTy/Xmot
	 l9Tay5uY+YFQ5Cax4iOH2EPjG2dK3FXcFlLGSWBezpsoWCMiv+iKuwKeNjZ1yHnksifAo
	 U8zrpBFE59YMYtiR5ZqEyuTmYY+AWhptmJdMbtfpXkAV25L4W0DoTJSZXAMBd4K3KiTYy
	 K9Y3FVXJyA+NpxE1z/zgbhi+z4D5usKdR1e90oxvJH92rVfacYZHfCa4xPtGUOBVT3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798293905;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Info-Out:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-JNJ;
	bh=44UseZuDF1jbEZxdoUONsSf5CjDSjdIrZpqwjGjR0EE=;
	b=0rdnf2JaYBisfyTCQuf5o7FFz8SeVEysx3y0YRyky5l6d4qtgkKuWBTrH8bMvt0dRcJk
	 xzkCglz2SLsoLk/eKI4RKSVZrsEvFxIk/94tPS9iWQ1yF1KVHHhCG0R0vugsW3R2Iytwv
	 vEGSMLCUg1qKsqHU8UNdl2ITGoYaeV/oZO004yATiB2WAFRQKjwTFHs6mESvCmwTPKnA1
	 yTRjvzdtvvpAQBlAVbdQzJLDt6KQDJUCRl8s2a7FI5p1bMbmFjs7CSrwI8ZDJgDN7T2cO
	 qSspweR+oMHxss2tsls4aRZE/UF8x1LQI1Q/1qyr47Z6ttUaMtK8zHbMUXUgZd8S+mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dxdmail.cc;
	spf=pass smtp.mailfrom=dxdmail.cc;
	dkim=pass header.d=dxdmail.cc header.i=@dxdmail.cc header.a=rsa-sha256 header.s=sig1 header.b=fWm04G1M;
	arc=none smtp.remote-ip=57.103.78.115
Received: from outbound.st.icloud.com (st-2002d-snip4-2.eps.apple.com [57.103.78.115])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 834D1606A320
	for <linux-i2c@vger.kernel.org>; Sat, 26 Dec 2026 14:05:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 834D1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=dxdmail.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dxdmail.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dxdmail.cc header.i=@dxdmail.cc header.a=rsa-sha256 header.s=sig1 header.b=fWm04G1M
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-60-percent-8 (Postfix) with ESMTPS id 786161801498;
	Sat, 26 Dec 2026 14:04:59 +0000 (UTC)
X-ICL-RepId: 01a2b2ab-485e-7853-8f91-cea7b16fc3c1
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dxdmail.cc; s=sig1; t=1798293903; x=1829829903; bh=44UseZuDF1jbEZxdoUONsSf5CjDSjdIrZpqwjGjR0EE=; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type:x-icloud-hme; b=fWm04G1MFBtpRsO2X8ggeCv5gZ/0fe2bJC6/H+K7kzOLwashYZ2QafFe3BZN5yV9JrOmejwDnosr34TnaSihI5IPcuFLdduGEbAMTiLkecip99mDRBLrYLaZaWgMC9gD6O/HS/HK12YVYymeoGtClY7mkiC7EunP8f38FTcJwlRhFlywUiyPJga2cSpLOYUFzd/3UTX1a6nnA/oIVCYcPBHlpenmQTpXcg24H39ODjFZhvW6mdw04B/GxrtvUYso5kSaRGKdbUcvMEI2mozsRVtx/I2Yxv2mxxBGqiOmkJaMXSYRT6YupATZBSf1JZBXURpzdCHBGImwP20Dae78Ag==
mail-alias-created-date: 1790174225171
Received: from [192.168.178.181] (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-60-percent-8 (Postfix) with ESMTPSA id E45F518000AC;
	Sat, 26 Dec 2026 14:04:56 +0000 (UTC)
Message-ID: <20e29fd3-63fd-4b52-85a8-b0832713c868@dxdmail.cc>
Date: Sat, 26 Dec 2026 15:04:55 +0100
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
Subject: Re: [PATCH v2 2/2] i2c: qcom-cci: Retry a timed-out first message
 after resetting
To: Birk Skyum <birk.skyum@pm.me>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>, Robert Foss
 <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
 Saikiran <bjsaikiran@gmail.com>, linux-i2c@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-media@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261201-i2c-qcom-cci-recovery-v2-0-48042f71b624@pm.me>
 <20261201-i2c-qcom-cci-recovery-v2-2-48042f71b624@pm.me>
Content-Language: en-US
From: Nizat Mikayilli <nacht@dxdmail.cc>
In-Reply-To: <20261201-i2c-qcom-cci-recovery-v2-2-48042f71b624@pm.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDA1NiBTYWx0ZWRfX+pwLLPReI+oP
 fBQg9od6AdpJcGGejR6v1daKQTBs6NWdwgOXfpHEVUbZXfGLfcUz1q792RAW9bbDuV0qQTaX3QF
 o26ac/A9oD9ZuQX73cv5qohGpoBop1Q=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDA1NiBTYWx0ZWRfXxol+eNVGEhqO
 dF2/6I1EazXO40QZI9ZsmH+fUYN6l+JhIN0clhJJOTr/S4bthy6T6M9s6tIpz3v6cisGHrf1n4B
 GBdhNzZgTJeXVzOnZx358wHxCJhICdKvcCD7CYKm6uZscGC5isNOntUEXoip/Tg+VqHrLSuEjxg
 Zcm1p2X1Uhar6j0JegNvIE5JkOw40owRDhb+o2OFi+wrsctTv+mH2mlXosUWjAtsU7bsrA+M0Qw
 nh2yHLKDTxEgdOuzgL0D9Naekux+yGyezq/+A17MPm9ViB2LgVVYkg5AJg2uqKsfYbckXkS/CWh
 d4TJ1yZkMGfsl4NCIWjvia89W2l60C1jqvwFTqO0nZbI50o2/Rx51ZgSwf6Gt4=
X-Authority-Info-Out: v=2.4 cv=T6MZ3PKQ c=1 sm=1 tr=0 ts=6b2fc98d
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=IkcTkHD0fZMA:10 a=MKtGQD3n3ToA:10
 a=1oJP67jkp3AA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=fajnDIswKVxD1YtQT70F:22 a=yaxh6YJ_awPas7vOTcGR:22 a=aVVlu-H7oAIrN5CSBaAA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: j_AGupjGHrOIvhaYjU4M_IMlW6Izk_PF
X-Proofpoint-ORIG-GUID: j_AGupjGHrOIvhaYjU4M_IMlW6Izk_PF
X-JNJ: AAAAAAABa1oQlOMnSvi/xu0AIi6/MzHq6M40FhMVlOdPkHywcQakA2TJkNmjORwzsdqQDg
 5dwCGVWMh65ue/eyqW5xaUI0DaXH0H6a7PAboUcCSGZN3flQIUHDF85lfZ301tZMFo2qs6
 Ctkt64sEUx2pdmHL4Yqoo12zrkv+6hWSEdPvrQw95W2j8djhLHQM9qEB2Y2vcm/HeGl2Y+
 /NIn/eA1Y+keL0NWW541qICzJgbt+Shim+QXtbJmbUtVC8Rz8wv3HLUeUC4pT4QAHRGRgm
 OguIFpiHnMf0Id09KYEdTKmzR7IEgyzzOMAibqGvdqwaRhWzAPECIRIF2F//Z9mRUZVf6u
 s8pCIKLuUx2lhfnPZEbaLnvQIvHQA2k1YESkkvPgkEePlz4CH+szUVcZuT3Ku1S2AjSkUl
 6YHrhX1EPTqWXOWPTQnopsxD1r/ozVBbiwVZ9jTnvup/VMEdwB17SKXXp/h/pvysdCARF5
 kZNuR3G779ki+08T6Es2TFkKpnmXueV9eNyX4a56USdQg43zGQq/t3UsE3/SlWq/l5fQNa
 k2/JJ+45DStYKk4om2eZtuPv0+kAEkgN2uiKJmVQgxMxJfF8hn6PMxv6o9gDyUKL3/U4yD
 LktTmZnIi5hKMWuva/46poYLdMETzvYzI7DoPPK9gMBEdyY2khkdNujxV67h1/CZIL3YJG
 MPg/Jmz+L5cG+G66sBNcI+O6p5s3n+A+58R6vsg2DZKDZOfZ0Ymr1c6SwyW90e4TB4L4Rn
 1P4ZloZc3QZXL5x7bQkCaNcTvepT9dN++wOvaeSo6xQv5WV3CV/fz5Q+STQhOJKSXf44Sk
 wyFQ5nqMeIprPaQ25ExiYpna5DrgF+DzO2pOky0wq8Fp3YWko6YEtmAtLO5CGRgaKhy9+t
 aRPzrxnry2EdSwH5fdXqxESOC69iu5aNDfpohMgovJjhWsw9dSQQlngViDjFp2zG1M471T
 tKIGOVfXKW0ufig3yGgyWnfbOhdTsVCgRPeFK2J11YaTmsSizXOmrvxIBjtxNrY8H/r0ZC
 olFQHUfh9i1dc09pYDv9b7SPrP/fqfsJpP5Uu3hB/64oKZqQyXfOC6KyJA1PqpwlEYBvvS
 CeCR0vUCm1MozaQFMm5kAAZvqOOsZtsNtqS44sRnwZOgS54r36AvS1Wew113By3vhaQZNX
 IkVgDaym0oKfqgO8X9nFvDPzr9COjnGRXECooa2xnKKCTckqwaz8UNntZzjHrMVa0RJKVg
 zEtekj2uupXGdBHWwHVPk6SP75+1bG1Q+Z4Q1LQWpOrJoRF1Kf+vvmz+zGiNmoH9Nohgyf
 c7MlaskbxDcOQ4FAy9IltUjX58Q/uA7w/YqTyhIB9X80Uw0gWurG74TfYmqg13f29bwEHF
 KnoUM1SXfQxipeWpg1OU36QC4ncPJjuiEVEO

Tested with both patches on a Samsung Galaxy Tab S9 (SM8550). Its two
cameras are on CCI0 and CCI1 and share their I/O supply. When both sensor
drivers were loaded together, the first message to the front camera timed
out. The retry went through and both cameras worked.

The message was the register address of the chip ID read, so sending it
twice did no harm here.

Tested-by: Nizat Mikayilli <nacht@dxdmail.cc>
