Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798035172;
	b=h5AFO6WAdZHldRTf7mcIG1xEZxHBo1Y15T8haTuJFCkIXnnMby5grO7JdheCkPqmEw8t
	 Aa2p8RN3ZOw2d735rkpXJb/XAQq6ik6xw2I7gPqOzIAqbDwrEiTubpw3LureoH7QKiwNb
	 VOTLzxz5rLfxjG84VCfREoJ9crhCXVzsYDl5yrbWsFeGN7VycH5q5FPnnQed4MI0HHb2z
	 JlTeJKimInRkwenmO8ICQA2ouxphcQJGyImgSDG03fJHE6Sp6a6Plv+fzWgIKDORp5/n3
	 tSnN27e6Iba7B+0wgjqaBm220N/EsPhHj6JfKkWf6OGSqIr2lsqKrDxjxVlupHgVtsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798035172;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=XFcSb0AhXNHOhra+YQMpk4pOZOy4bc0pA8y3BJmyx+s=;
	b=RbI3KXSVs1CDyIoLejpEuIUvyRgWjdB+SY/hlNlxsR3Uq1PS6gq0LdPkLW84aTK+IOIL
	 RRchakKnwdn4SIv4e+OQO4pA5E4lsTezhw2TOSiFsLJ7hF6kCBHK2hSzWVGnauNEpm2jD
	 6IzmrjuimHLrNzA7TD7uVjFKW1riloTKlXLG021CnToefQR8GBVLDrJu/ftxnDmJCeV5v
	 9sM+cfBs3W11KIyuFYCUVrDuPlImypGsn2RtWHyG1KwlmhgxW0pXOdG8cvh+nLvq3/FiA
	 vdCzvDbc4aSwqHplqtpOBy7quAvsQKSDhfVaxRz4IlhvMsg8jyufSQR0Ix7FbGmxJ5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=x2CmyUzH;
	arc=none smtp.remote-ip=44.202.169.39
Received: from omta040.useast.a.cloudfilter.net (omta040.useast.a.cloudfilter.net [44.202.169.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64117606A31A
	for <linux-i2c@vger.kernel.org>; Wed, 23 Dec 2026 14:12:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64117606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=x2CmyUzH
Received: from eig-obgw-6007b.ext.cloudfilter.net ([10.0.30.166])
	by cmsmtp with ESMTPS
	id gN1mxBLvUOOJngN5AxASXu; Wed, 23 Dec 2026 14:12:44 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id gN59xUQjhxnYNgN59xfRN2; Wed, 23 Dec 2026 14:12:43 +0000
X-Authority-Analysis: v=2.4 cv=UuVjN/wB c=1 sm=1 tr=0 ts=6b2bd6db
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=xNf9USuDAAAA:8
 a=VwQbUJbxAAAA:8 a=uXr2pFykAAAA:8 a=_jlGtV7tAAAA:8 a=rYcX4yNjqigS34pvtQsA:9
 a=CjuIK1q_8ugA:10 a=SWyyoErbo0gKLHo3W8FU:22 a=nlm17XC03S6CtCLSeiRr:22
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=XFcSb0AhXNHOhra+YQMpk4pOZOy4bc0pA8y3BJmyx+s=; b=x2CmyUzH7trd1wlrAOVCU8Dkox
	S7XuTYmpbpH1He+smNC0FnEUaq/s91OuMlrOXMBQy+azKey3axzbjcoSjYLwijYFLwcrFYT/bNNL7
	lt5nzOB4tjMSlyex2sjsaEBxyB1X9s00Ih9KkcGEdh3iq8uFLZnHDHEHhBOUy2g9oXiaeRDkY1XUE
	oSnpZtOnY6qfFtqpTvd2OfV7rnBGwvOFjUTCraRQabvJUiqb0LT3tXfaOf0eANfngMb0bvRtWr4nF
	8qswPlnxI4GpHk6s0iiLi5yU6Ci0JUs3Vqct72cVH5NwLZmBJUJ1L39jw/9wl60ecFWOnHOgWF2Fp
	50AWy6xQ==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:53064 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xgN59-000000047rK-0oNE;
	Wed, 23 Dec 2026 19:42:43 +0530
Date: Wed, 23 Dec 2026 06:12:42 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: james@jamessawyer.co.uk
Cc: Srinivas Kandagatla <srini@kernel.org>, Jean Delvare <jdelvare@suse.de>,
	Armin Wolf <W_Armin@gmx.de>, Heiner Kallweit <hkallweit1@gmail.com>,
	Eddie James <eajames@linux.ibm.com>, linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org, 1110749@bugs.debian.org
Subject: Re: [PATCH] nvmem: ee1004: Fail probe when page select is not
 acknowledged
Message-ID: <fdba9223-fd5a-4a1e-b2cf-25726e1b6ab9@roeck-us.net>
References: <20261223-b4-ee1004-page-select-v1-1-850ca6f35dcd@jamessawyer.co.uk>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261223-b4-ee1004-page-select-v1-1-850ca6f35dcd@jamessawyer.co.uk>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xgN59-000000047rK-0oNE
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:53064
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 3
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfGx5p0p86rjF2A7ASfoFSfvoxpTkHY//7baBtS4SfNl86ZTM/Daq+8sxe4bEQ3nGTJh5iE+JlyuWhqXVXnFk+FINrND/Cs7vlWoIipYCTf6p9xYIaj3i
 KKWsQTegdTcfBNn6/sGRr6ynj+DOwdHT+ENg6goUY/uqIBZeuoDg+7wpTS+OfIHcLCDRz6jP19KWe7cLZNN6stMV9vQPwO7XEMu5yRaQCtJJgXnM+MEVGxwl

On Wed, Dec 23, 2026 at 09:10:30AM +0000, James Sawyer via B4 Relay wrote:
> From: James Sawyer <james@jamessawyer.co.uk>
> 
> ee1004_get_current_page() reads from the page 0 select address (0x36)
> and takes a nack to mean that page 1 is selected. A nack is also what
> the driver gets when nothing on the bus answers page select commands at
> all, and the driver does not tell the two cases apart.
> 
> i2c_register_spd() instantiates ee1004 devices for whatever answers at
> 0x50-0x57 when DMI reports DDR4 memory. On an HP ProLiant ML350 Gen9
> (two-socket Haswell-EP, 12 DDR4 RDIMMs) four devices at 0x50-0x53 on the
> i801 SMBus answer a receive byte, so they pass the chip check added by
> commit d9406677428e ("eeprom: ee1004: Check chip before probing"), but
> the page 0 select address 0x36 acknowledges neither a read nor a write.
> The driver concludes that page 1 is selected and registers four 512-byte
> EEPROMs. Every page 0 access then fails:
> 
>   ee1004 0-0050: Failed to select page 0 (-6)
>   ee1004 0-0050: 512 byte EE1004-compliant SPD EEPROM, read-only
> 
> The temperature sensor probe hits this at boot, and every later read of
> the nvmem file logs the error again and returns -ENXIO.
> 
> The same failure has been reported on an ASUS WS C422 PRO/SE, where a
> device at 0x56 that is not an SPD EEPROM gets bound and 0x36/0x37 do not
> respond, and it was suggested there that ee1004 detection be made more
> reliable.
> 
> When the first device on a bus finds page 1 selected, select page 0
> once, using the existing logic that accepts a select that took effect
> without an ack. If that fails, return -ENODEV instead of registering an
> EEPROM that cannot be read. On a working EE1004 bus page 0 can always
> be selected, so only buses whose page 0 reads already failed are
> affected.
> 
> Split the page select itself out of ee1004_set_current_page() so the
> probe path can use it without logging an error for each address that
> is tried.
> 
> Tested on the ProLiant: the four dead EEPROMs are no longer registered,
> the page select dummies are released, and repeated module reloads leave
> nothing behind.
> 
> Link: https://bugs.debian.org/1110749
> Link: https://lore.kernel.org/all/20260911135604.6c2451e7@endymion/
> Signed-off-by: James Sawyer <james@jamessawyer.co.uk>

Reviewed-by: Guenter Roeck <linux@roeck-us.net>

Thanks,
Guenter
