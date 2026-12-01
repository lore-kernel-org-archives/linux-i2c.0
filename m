Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796153267;
	b=G9tEdkd2lj6Pn4BIGsVQK25uSW3FzuWcAtaRYYD76ywYapB8G2xEJrA6axjpHtQ6J07Q
	 aM9SDfonGIeTSZRWvaFtXQbq1H8XBY37HslyUN2EUP/lOv67aG1fW00WeFGGhuSOaicUG
	 Gh/rYbacSl3GfAiW6ytL4uh7POAjKpD0JqPaz5IWlw38O4YgZbydikb3qsoNXOSSiaH6i
	 4tBk4CHu2Ead+R6DzoEJtMI9PLTGEfI6iCptiUTtXpC0yiIgWVyfMrc7ALJwpuY4kBAsE
	 J6WAzR82MkQyyA9mUPRWe7u+pEhQIIX/xBiHXOUjrVvW6hMjq4FL24VPzIBIUEBF6Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153267;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=kxVhJylIjoCevvYFP63Ev8mhQmlNKEtmx8nKVnIXrA8=;
	b=GsygeIZQJvfjxtS4tN/Swx9txWGa0/asWzQ27LpAUCs9qJnMLqLTs3kwvR7qe7C6h3Xc
	 N3VH2EiTrjwrW/qe/3XIm1E6Ho/8lnP9ULw1ABsm5kHHFs7je5bWhaB85EW24i0X7Gu1G
	 gR186Ozto+B+pJJeNMRRQehqp4qcRln89P9uBhUCFjoFu6naO6jQxkq1683x6lrY3QcOE
	 j3rkzQmBAnHA4gp1teF5dlXLk4hMK1wY1Zf+E8NcHpJlrizjA4w5mf231WeCxuLN4kno9
	 JOX3/2knBUqOFCAFAOifApWPIg7oIKzekNT6QdCZukCZh3fQpVnAV1ziNEe7G4BcumQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jHi+jgYi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FA03606A31A;
	Tue,  1 Dec 2026 19:27:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jHi+jgYi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71D191F000C1;
	Tue,  1 Dec 2026 19:27:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796153266;
	bh=kxVhJylIjoCevvYFP63Ev8mhQmlNKEtmx8nKVnIXrA8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jHi+jgYihJ1hsuCUVOd8HChg6glDf0jCfVDP4Usj2VfmrqmTQjj7SeEW0/YouPqS1
	 jH2A0rTfzpArhUWPxd+ELxvrka9J8aTmRSa3sSgoHDeTBJLTjl3BqPFbc1unznV0bh
	 6M8cNJRx+aebokpBLZWRRVtsgWJ1Vx6ssfH/C0KjbGfsK+2w55/XXNxJFfN/e2m03R
	 zvOjl/ri7rOy6l9SmPkbsOnJq1s+MJ2auL/a8U6+nzF6gKztR+gcMRSyUfuTSu9xk9
	 aVSAYIY9WfcNVQcxtO/dvdtuzds5eFngUdxWg5ZlPwkaM+ZYsCjUi2Yn5rafN8hIGT
	 dm1rssmNx90zw==
Date: Tue, 1 Dec 2026 13:27:44 -0600
From: Rob Herring <robh@kernel.org>
To: Svyatoslav Ryhel <clamor95@gmail.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Hans de Goede <hansg@kernel.org>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	=?utf-8?B?TWljaGHFgiBNaXJvc8WCYXc=?= <mirq-linux@rere.qmqm.pl>,
	linux-i2c@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v1 1/2] dt-bindings: i2c: Document ASUS Transformer's Dock
Message-ID: <20261201192744.GA2983411-robh@kernel.org>
References: <20261118134555.195479-1-clamor95@gmail.com>
 <20261118134555.195479-2-clamor95@gmail.com>
 <av24x_dcu2hggP5y@shikoro>
 <CAPVz0n2jSrZ+ya=7JgARDRTFZ8-cu=209GGiOK8KYAwph1hGDg@mail.gmail.com>
 <CAPVz0n2UGgizgQpWgO7KnT-onHMDhcepxCLWRw9eT9R4fNgyJg@mail.gmail.com>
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
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAPVz0n2UGgizgQpWgO7KnT-onHMDhcepxCLWRw9eT9R4fNgyJg@mail.gmail.com>

On Sun, Nov 29, 2026 at 06:40:32PM +0200, Svyatoslav Ryhel wrote:
> ср, 18 лист. 2026 р. о 16:42 Svyatoslav Ryhel <clamor95@gmail.com> пише:
> >
> > ср, 18 лист. 2026 р. о 16:40 Wolfram Sang
> > <wsa+renesas@sang-engineering.com> пише:
> > >
> > >
> > > >  .../bindings/i2c/asus,transformer-dock.yaml   | 56 +++++++++++++++++++
> > > >  1 file changed, 56 insertions(+)
> > > >  create mode 100644 Documentation/devicetree/bindings/i2c/asus,transformer-dock.yaml
> > > >
> > > > diff --git a/Documentation/devicetree/bindings/i2c/asus,transformer-dock.yaml b/Documentation/devicetree/bindings/i2c/asus,transformer-dock.yaml
> > > > new file mode 100644
> > > > index 0000000000000..5f4a40539c2b4
> > > > --- /dev/null
> > > > +++ b/Documentation/devicetree/bindings/i2c/asus,transformer-dock.yaml
> > >
> > > This is not an I2C controller, so "i2c" is not the proper directory, I'd
> > > say. "connector" maybe? DT maintainers may have another suggestion.
> > >
> >
> > I have placed it here arbitrary. I am perfectly fine with any place
> > schema maintainers point to.
> >
> 
> Hello schema maintainers! Would you be so kind to point to place where
> this schema can be placed? Thank you.

Check DT patchwork if you want to know where your patch stands. 
Congrats, you are now 1st in 313 patches.

Rob
