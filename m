Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796607706;
	b=WW9+TxffEOMZQv9WAIHpg1jdMHQcx/T7rghiDEPmrPYq3qypYJ0ZgiRNFO5OdsFzJMJs
	 j3xPCkgR8iDgZhqCixDzbSS8tztTpq2g4a5TOHxsysfwpGGMPRii4GnwXFxf7Cb1BQDNp
	 ggtTcWTP/RRlkASvOhOwZS23Yo9YVOuO6I2JytAMMeWtiCX3TuRgWH7QKrxlzvuYnxkHD
	 +qINlvJERtC8Yj18qHdlrmXoUsRXXgdDnd4MnpE1FN7rC99AH141konMofluqxcSSoOXV
	 ADbo5DZ1x3jrM6ye1SCHxRz42DJ3+NHVy8GZn5LllHYj5x/Ti0PFpLYc/Kxp/u4CRCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796607706;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=w4WPPBWae3AVHf0xbcFAQ6x1uvHRW+lkEC9CX2N8WLY=;
	b=BwVuqHZt16mfumVtdoF8ZCeAh9Rq6lNxz6nFPTaTh7+21OeH+iv74+8pICeZijmbUuOI
	 sZhWYOO9Xn6N+JtdJNOSH4+I56J+E7WQR6OjAyi18IL6jKgUSYOipG53xSFGUHHU+bw9i
	 tSTFsG/GIzCTJWwP0YpXXJfJinmuIZ/dvkYg/pkp2yVv5jLBqZUqfZlNhU6qe6osBlC/p
	 WY9+TTOWxZmobqgAxmEQMYojSHVtDRMw6amLyAeYWOE3VtTlrxcajJPsuXM4zaCN+/QHM
	 c/ixQdqeBYnroj7brnc43MlSQuRqjncxgNZzZ39EKkB3NP7JxmB7Q+ySbxw6JVd+CIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pm.me;
	spf=pass smtp.mailfrom=pm.me;
	dkim=pass header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=kmR2Eri7;
	arc=none smtp.remote-ip=109.224.244.18
Received: from mail-24418.protonmail.ch (mail-24418.protonmail.ch [109.224.244.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AFCA606A326
	for <linux-i2c@vger.kernel.org>; Mon,  7 Dec 2026 01:41:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AFCA606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pm.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pm.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=kmR2Eri7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pm.me;
	s=protonmail3; t=1796607703; x=1796866903;
	bh=w4WPPBWae3AVHf0xbcFAQ6x1uvHRW+lkEC9CX2N8WLY=;
	h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=kmR2Eri704E/FT4+sJiJ+NE5t8GUU18lfXPD+hZdn8/lEMxfmtTTYkVPKBekKfqVk
	 pWG4l7U+FbU65sJ5h0is3wYyS2+d1pGapQowBLOs7LIxpwfB4r6JRducPhd3GIPl/C
	 5pvCGbmZtAPtjnk3hLHHPD7wFpHlcRxqNtwwPSMbyUYIGWEnw98C3ZfdRi3RmDILNT
	 B9n0bzqdIA/fD2xaLbJpfe9LQAcPRzvm0ixxkpBRsPVT17UmaWoFgbVcDbTLiYtN0K
	 KM5vh94ShVsyFP/+ewxG7Oh+1aCcbSWSSV80uDSCSdYqIf3qSDUKpxFXwgNmPP+flS
	 73zFglFPyKRvQ==
Date: Mon, 07 Dec 2026 01:41:39 +0000
To: linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org, arch-general@lists.archlinux.org, jdelvare@suse.com
From: 1 <blackbox123456@pm.me>
Subject: Gigabyte B850M C: RAM lights stay on and i2c_piix4 can't use the SMBus
Message-ID: <de823f15-0b70-46c9-9231-a583f17c028c@pm.me>
Feedback-ID: 156360704:user:proton
X-Pm-Message-ID: a07ca285a316dde2ae9b5db9f15796a7ddf2d72f
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi,

I'm trying to turn off the lights on my two XPG Lancer Blade DDR5=20
sticks. I turned lighting off in the BIOS on my Gigabyte B850M C, but=20
both sticks stay lit. OpenRGB sees the motherboard and neither stick.=20
All 32 GB of memory works.


I'm running Linux 7.3.6 on x86_64 with BIOS F5 from February 5, 2026.=20
The RAM part number is AX5U6000C4816G-BLABRBK. At boot, i2c_piix4 loads,=20
but lspci shows no driver in use for the AMD SMBus controller at 00:14.0=20
(1022:790b rev 71, subsystem 1458:5001). The boot log says ports=20
0x0b00-0x0b08 overlap the BIOS region \GSA1.SMBI at 0x0b00-0x0b0f.

Is there a supported way to turn the lights off on this board with the=20
default kernel protections in place, or is this something I should ask=20
Gigabyte to change in the BIOS?

Thanks!

