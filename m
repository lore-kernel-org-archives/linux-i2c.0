Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797120150;
	b=u4YowWnm/FVtXmSsDkta/SVNbqHQSn/31DOTEKCpjl1BFt8SA0/e6OTHH5ZbZNrqhlJJ
	 mwTobL1ODuhPnhMYc0ZP0Uvul1GZ9Zn008GMu28U0yrxRCbSMqz/dmmXjJrTuIKHP4Msr
	 jJZTfeGYwZqlWXSoPBl560DcxIa+4/90Qj1aaJPTkr8d2ZSwI/ONasAsczHHLdGv2qD0Z
	 KdIp45M5sGO2Z24De2RiquuN7gJ2wAz2WrPUnIhaz5yufH9EeTuDLxcrrPzLabtv7Fv/c
	 R7U9nAOJmeQuwlLeQ/jUGs2Loo1LmCK8IXLRmnNqVri/Etam1BcnD9qK8JpkTOnQa7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797120150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type:
	 Content-Transfer-Encoding;
	bh=C+7prq3EmKgrWdC4NZaWs6PL/UqWPtqjl4f4lEX4S+o=;
	b=cCFUtYrkDhbCtk3GLXJUXL8Ux7SIO4IdrKhiKqbiA/X/UFWv0/B46vI+jKyv4ebP+vnU
	 6nYPE5N7hbixASVNY3ADN+zMJ953LQOStFyurQsYimvPCO7kDEFUDJSXAIQV4fU4bvE/t
	 MhgxFwkZ0cjrNPCjQapGRULZgaEaWHkPFnLtMayfod7/jputUHl6bQJV8W461uPkX5z+9
	 mUVeJLX+19DHfLkHqetGivvWtK2BbDTZ3crYgAht/4irrhKa1TNsNmkTr6zB29bFSYCSL
	 2aHBH2oU5e7KoCGcAfuBpy29ehVeqKl8DKdpUgexLpBX12LX3kX+4MXnMw6LzCzP/WQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ouUiJAq9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.172
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com [209.85.221.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE4CE606A31A
	for <linux-i2c@vger.kernel.org>; Sun, 13 Dec 2026 00:02:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE4CE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ouUiJAq9
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5ecd9a400cbso1492657e0c.0
        for <linux-i2c@vger.kernel.org>; Sat, 12 Dec 2026 16:02:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797120149; cv=none;
        d=google.com; s=arc-20260327;
        b=D0UMSKuFhAl4R3B03/nURxRDvETWdv1piR6pu3hGyL897VLVEI9Y2/dx8+sao5zioU
         R/ZpK2fP85ugn8UdN/gj/P1zFUmAIRlyJOn+2mi5jxEmeTaVmsO13/HEHiNc5R/UUhpV
         1f0lzGuJSNW69+6T+MejGXeYcxFSd+4d1/NWC1MZ87KW2g6uQGwTihrCZbsOZEHjit4r
         n5Q3t0pP9NSv70DQGrdBNEQCGhyxcTdxAAzVhw9X3EuEGEgJLPGl0Kaj+KaDY48FX6qL
         MMHbpn6jqUyry7qFbelmfeGiOcV3Fu1kB2mS9enf9mWuubU2Vrxk2vkreadOZeh3T4qi
         UJeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=C+7prq3EmKgrWdC4NZaWs6PL/UqWPtqjl4f4lEX4S+o=;
        fh=7RCDoAo3uZAe8F3MBmbC/d1cw2xPu06bOMnvHKb+UOc=;
        b=mA+W1A6ZzJvcRlms1zn2gzlcrsrYxJqi/yzCzNTDDmMrbSY8twJXcBcbqbpRtWp+3O
         2poAOz6XsWEixsGKCttt+kPcrZNVia6gBczSJzGFKj87ZjxjCkykub54nKO14c3EKVek
         yUchBwW/WpU9y/cP+DPz5lknrS20xWPGsiPALosps6CHf8ZJxdX8xhQbK2GZbmUza0z2
         jQ/ErAWHC3ph1EWeUiixegVYc1BJIe5go2+qgdAoD1gEC73qbNuNLCM6aSLDEYxBWU+K
         cMfxsg489SF4RD3pXC7nvLbgwxrA4YpF/8r6k0RzyhuqOkYItMh4f0bpgr6nKiuJm0En
         qayg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797120149; x=1797724949; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C+7prq3EmKgrWdC4NZaWs6PL/UqWPtqjl4f4lEX4S+o=;
        b=ouUiJAq9dEpncsgskzFMk94cKDB2JEqZElDru19ERNuNIS0tyuiVnfsKExCUGRxZPx
         PjBsaQadgduSgD37XUKvamts3665KcGj8PoTcwSEsrslMRnZsg8dRZ3cIVBab4H9UWaj
         tu5sQZK/V1RgorbJsqjrKzmulqdY/aq1iW3ByzwOfRUYqu6q5W6sSsNsk+Hw7nIa+ybu
         q10AN24/PKlTodbn8OzgWULd9OVdH65Jnsr7d9qeGFNhL/zpN5kvpXkLd/lgDK7DUbI8
         6n/KVeQ8+5viepHSBL5+V9YTLYyFUYOVQyk73urkW54Gq7JZr+asF/j0mkn8wtXrb7Bq
         fEWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797120149; x=1797724949;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C+7prq3EmKgrWdC4NZaWs6PL/UqWPtqjl4f4lEX4S+o=;
        b=kT7sW+RHdLAEshTKnsU9Ny6SLYO7d57Ww8OJfhyKlsDcnpdDuksoMz9gXOjYmdNChf
         KtzTqGESr2zFLMizcdY/dbdCjdSkt8ZhDC9oABzav4YxgDQ5hfu6T6sBOJqxi0rpXSqp
         Nb4srfPUX0lRDFzhJ6QHBDpGqsCpuaUMhFEf0RDv2nAH5Iru2N5+JjqpnkYs2na9E29C
         8V5GueWlsaRFFW0NaUzzrijC7fcSQ5dT4u2DPq5kd3xduBNAcPrab6ZWdvjY8bEIlC1E
         0CX/uaF6Sb438cugT+GfO/8oEpUMIcItBUGanCemZi1wgVu4H24vKXnmQbzuWZLyEacw
         fbCw==
X-Gm-Message-State: AB4q+uE4sfPB3//Xqk39JoFo8CujTG/IGvCbe1sFbAwKgdoECjKRWa2k
	Mm6op5X9LQLFi/Ve/xVLWxQKdPCxCF6n5eWQebkKdiOyhnOZVl/vEfJpKfSSLyS/uySBqXl8uEM
	OGVpE3j15Zd7sXKUCJMnCria+Dbo9/WBHGk7PPlw=
X-Gm-Gg: AZFdTZdJ3/gj85ZrFTD4RHnuSvTpn6RjX1HTBfaglpKy6JITv4VeLQKnQ3/y6MwcRRy
	t001U/LgGo1vWY8s7mOIvm34OyBEJrRg6MS2XMhUoZ+gEtSlY9cNT3VEhDM75iNVnp2W0/LK8SP
	AtsD/U8mlNfOJGO4WIDrarr6zlTnoVYLHZZ8G5Nlg/rrGbRyP0FKqLGYSQo4tfvaZHl473eE9oE
	y5zrln1tywYMUYPg88wskPtu6/M8ddrA8GIeH59tNb6moj1OkoDJweF3tT5hcpB1fWjxCRc73Uw
	afPjLALbsXpyyWVxXqs8KTLkPEIIexalCR1PUBujyS9SOp9v+quEv7xG8MqqgYRFIrHFTzB7aNw
	+dWGXAWrgLNfJX+O4R6HSdzi4ps5fI3Hk
X-Received: by 2002:a05:6122:e445:b0:5f0:433b:6ee4 with SMTP id
 71dfb90a1353d-5f18021e03fmr1569630e0c.12.1797120148664; Sat, 12 Dec 2026
 16:02:28 -0800 (PST)
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Maik Pfumfel <pfumfelmaik2@gmail.com>
Date: Sun, 13 Dec 2026 01:01:53 +0100
X-Gm-Features: Aa3M54oRha_nniKIWF7i_HbFGYQeea_ZZqeRyVOvv1E_Gw1ZZdk82Ql-sRwsvK4
Message-ID: <CABX6o=wjV1f9Ww85_OHDqbwviq=SBKb1+t+GEO5dOqnxtG0i2g@mail.gmail.com>
Subject: [RFC] AMD FCH SMBus ACPI resource conflict on Gigabyte B650 GAMING X
 AX V2
To: linux-i2c@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

I am investigating an ACPI resource conflict preventing the i2c-piix4
driver from binding on the following system:

- Motherboard: Gigabyte B650 GAMING X AX V2
- BIOS: F42
- CPU: AMD Ryzen 7 7700X
- SMBus PCI ID: 1022:790b, revision 71
- PCI subsystem: 1458:5001
- Distribution: CachyOS
- Kernel: 7.3.8-1-cachyos

The firmware declares two SMBus OperationRegions:

- \GSA1.SMBI: 0x0B00=E2=80=930x0B0F
- \GSA1.SMG0: 0x0B20=E2=80=930x0B3F

The corresponding AML mutexes are SME0 and SME3.

With normal ACPI resource enforcement, the driver cannot bind. A
temporary boot with acpi_enforce_resources=3Dlax demonstrated functional
SMBus access and successful RGB control of four Kingston DDR5 modules.

However, permanently relaxing ACPI resource enforcement is not an
acceptable solution.

I have investigated a board-specific driver implementation using
ACPICA mutex synchronization while preserving the original native
transaction handling.

The remaining questions are:

1. Is there a supported mechanism for safely sharing these
ACPI-reserved SMBus resources?
2. Can ACPICA mutex synchronization be sufficient for this platform,
or is additional firmware/SMM arbitration required?
3. Would a board-specific synchronization mechanism be acceptable upstream?
4. Is a firmware correction required before safe native driver binding
can be supported?

The original kernel drivers remain unchanged. Experimental driver
candidates have been compiled and tested offline but have not been
activated.

A firmware support request has also been submitted to Gigabyte.

I can provide relevant ACPI tables, source patches, resource
inventories and diagnostic results.

Thank you for your assistance.
