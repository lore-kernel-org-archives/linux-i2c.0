Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277658;
	b=ScmWu7ugkhUzHIayAoN/qa9YLTHFG4ZS420hFpS5eQvAKr+4ymqVLxGl+E4pv2JNGP8G
	 7KxOdO7YoYxKxhTa2bdr7xugbTyEPSIFFcU9Er1KiFqrZtZ5yGF3ZajMIhzUsRHp+XyD1
	 F/AGrgbt/HOiHJXSXlNGtilE3VeKnLhubGfSeEkzkByovtOFvd6qzfcSJHIb4hHO1/hGC
	 xidAjL0eGrEDOXaDPuaN6wTB1DVPetfycTb1tbvBIlp/8dsr430L2DvA8LVUBXnoOHDgQ
	 qtpymb5wEvRiHbcivgQawqcir+B/tqR+qGhADn6ho+cMR/DX/OcKjOjR9rSUB4FEeNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277658;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:From:To:Cc:Subject:X-Mailer:References:
	 In-Reply-To;
	bh=h/3p8s0WVcn8LiHqgWfQVhGJgveDA8N8Fhy795tKIXo=;
	b=YmlxWuN6zXpm6JQbKESvvoY3du2q0b4riJ27Jm2CyBUDL233+CePUJ4M9IGGZSihwfYu
	 QllOi3/IuWfRoWlF1MgFnAbBO6oLMPZ2F/ya8TOqIQU6XOvAcpeZAbfpxc1DcMM3CIJhy
	 oo/I0jm4ULGVNDFqdX7EwODs2xJHrSCs7dvJ6UsTm6g2rUKP84+z1ZEEe5HIq7UoYpGIs
	 lLThRwc3UonZhqyNcpBSsWpuHXWtlANdEWcoLA+VFXpyVdfNiE6fVvFRZfIL/YOw6zVuy
	 fPfnlhsxvAXVF1p2OTfj4VF22lQnOZG8kB5gWoNQIJcStqwBkUnFE3D01xYinwrbtCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cknow-tech.com;
	spf=pass smtp.mailfrom=cknow-tech.com;
	dkim=pass header.d=cknow-tech.com header.i=@cknow-tech.com header.a=rsa-sha256 header.s=key1 header.b=UmLp6f4V;
	arc=none smtp.remote-ip=95.215.58.11
Received: from mta1.migadu.com (out-11.mta1.migadu.com [95.215.58.11])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B1CE606A31D
	for <linux-i2c@vger.kernel.org>; Mon, 14 Dec 2026 19:47:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B1CE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cknow-tech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cknow-tech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cknow-tech.com header.i=@cknow-tech.com header.a=rsa-sha256 header.s=key1 header.b=UmLp6f4V
X-Envelope-To: linux-i2c@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=yUPZX59CrCirXHP8f46KuEYAn9TevtslRFMBBAnoHtE=;
 c=simple/simple; d=cknow-tech.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797277655; v=1; x=1797882455;
 b=UmLp6f4VKOwahcJJT8W3JwBvDLGpWKivyVPcQwUA/trfPx7jKM9DjB05/NwsQmqSPogLPkj1
 U23sLAsgNF1ITlvBtIgfoDL4NYHiCW/HJ4Dn8zbLwgKRzjbdX5vuqzk5ehpK6KcwKxyT/CvBXhk
 uuAi9ovSZstGKDGhC0O7b97VVMchAkatPY/tI2pF4cVEOob5kEjO8KgwRjxxPe/o4cfVKGrAipn
 bGL3sAQk7CuSy8XQKcQOkXMn6dDbG2j5+h8dvcSKo2q1+M959hHxhIkP6Hi9HeFvk8L7EHCLl6C
 mnxdIgXGx9i9BV7k4drwLm0EGny6nbnWz5jPCsWNnX6xw==
X-Envelope-To: linux-i2c@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c3e898e8d6c7fdf0;
	Mon, 14 Dec 2026 19:47:35 +0000
X-Mizu-Trace-ID: c3e898e8d6c7fdf0
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 14 Dec 2026 20:47:34 +0100
Message-Id: <DNKPR895VXSY.OZ56X063RRXG@cknow-tech.com>
From: "Diederik de Haas" <diederik@cknow-tech.com>
To: "Diederik de Haas" <diederik@cknow-tech.com>, "Sebastian Reichel"
 <sebastian.reichel@collabora.com>, "Heiko Stuebner" <heiko@sntech.de>,
 "Andi Shyti" <andi.shyti@kernel.org>, "Wolfram Sang" <wsa@kernel.org>,
 "Jensen Huang" <jensenhuang@friendlyarm.com>
Cc: <linux-arm-kernel@lists.infradead.org>,
 <linux-rockchip@lists.infradead.org>, <linux-i2c@vger.kernel.org>,
 <kernel@collabora.com>, <stable@vger.kernel.org>
Subject: Re: [PATCH] i2c: rk3x: Do not sleep in atomic polling transfers
X-Mailer: aerc 0.22.1-1-g4d019fac5ade
References: <20261127-rk3x-atomic-transfer-fix-v1-1-076c94c07241@collabora.com> <DNIXRTR4BDSR.344V9OALZJE4H@cknow-tech.com> <DNJ0G775RIOA.PP5RT6YN33XB@cknow-tech.com> <DNKPJIU2W7IB.188WHHJWDJE88@cknow-tech.com>
In-Reply-To: <DNKPJIU2W7IB.188WHHJWDJE88@cknow-tech.com>

On Mon Dec 14, 2026 at 8:37 PM CET, Diederik de Haas wrote:
> In the REGRESSION thread, I explicitly mentioned that I did NOT have UEFI
> enabled on my NanoPi-R5S. On IRC I posted the following:
>
>   On my NanoPi-R5S I see in dmesg ``efi: UEFI not found.`` and ``EFI serv=
ices
>   will not be available.``. But on my NanoPC-T6 Plus dmesg has these: ``e=
fi:
>   EFI v2.11 by Das U-Boot``, ``efi: RTPROP=3D0xecb99040 SMBIOS 3.0=3D0xed=
f69000
>   INITRD=3D0xecb6c040 RNG=3D0xecb6b040 MEMRESERVE=3D0xecb6a040``, ``Remap=
ping and
>   enabling EFI services.`` and ``efivars: Registered efivars operations``
>
> But when I just tested that 7.4-rc7 kernel on my NanoPi-R5S, poweroff did
> NOT work ... and now I do have EFI services enabled ?!?
> I did NOT change my bootloader, so it's a mystery to me how this can happ=
en.
>
> In any case, this makes my testing unreliable and this patch alone is NOT
> sufficient to fix the poweroff problem since commit 128115b520c6.=20
>
> Sorry for the noise.

I just did ``journalctl -k --grep "EFI" -b N`` where N was 0 till -9:
NanoPC-T6 Plus: 6x EFI, 4x no EFI
NanoPi-R5S: 4x EFI (last 4 boots with 7.4-rc7), 6x no EFI

So yeah, unreliable.
