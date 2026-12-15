Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797295295;
	b=r4AElmS33C2ce+8w76Vrds4T9VRl559f7FPTQ1KceEYVGwbdcyWm9UHvzBhYirs4+vFJ
	 gXBKh2dhBCf8XUAAizGhalcNYqK6usNdpgwGKl1O9hiXXl3YlJ1WGv6MB9cflF8yhGKbK
	 sTZbRNaHmeoWsI/NC8auOSC6z1oKq4zk6+ZndrlJfiJFafLFLa+VprZaYFqaPuoZOaGUR
	 CRXND0UquBeyGVgA9DSPlse9R6Lw/JsnImw5eAtjaRzxqYF173mjOy9aJlnhOm/7w5gxA
	 3mqa4pE0/NvlwKeC67SDc2ZAEltxLSIv1jQ4L5pbEuscSG+Ft6wTb5rf4zS0oxIfQKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797295295;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=senXispSIlrEx3pz0jSOVYGl4tl0ILL37U7HyziA29g=;
	b=MpKFqXvQpDamqJJX5eu3h78ObasO0WTrXL3jO49scFSK6I09lBmImU8du1zVfu0atATL
	 0O3ydf6UVYQipwF/sD7hoO9sFnggQzQi6Yo5H14O6LS/lxiwhU2333BHRa5XcyxEaoiI4
	 XpuIabgiboywOiDbxmGY+6YVXEfNM0VE6XNMujKtv592fi7wZiN3jSnVgA1CysdGUuvGX
	 aNdMGVLGoKjwbZl+Uocy41I6H19QQprdum1E4UASHfGC41XsgWMUfL+RA7j9B1uzrmh8O
	 BDtVZPUkOX5oGeOZHyWiMzA9mOafDIc0E+dI5qJa+oUqJx3P9htVZxwj/+jlkW/Iq5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MrRcYU+1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68C48606A324;
	Tue, 15 Dec 2026 00:41:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MrRcYU+1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAC8B1F01567;
	Tue, 15 Dec 2026 00:41:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797295294;
	bh=senXispSIlrEx3pz0jSOVYGl4tl0ILL37U7HyziA29g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MrRcYU+1IMbL9uv1A1y2bhMujr3jTHD93EvLCDBgEA6+6XITAeKiaxPLDuNadjSAX
	 KzChmaNKKPDpcS8MevLkg1yaJ79RfOWwe1aV/pbDO0qUIy6UqQAz1SRi0SAoadNitl
	 h7UHJZ/uQZErYK8TBfcwNsILxcHqvGKr87PX2LiTJxi1hzjmhX6y44DTJ0JzWolj0U
	 2TeZnvWyTRe5xL6t6C7AGPyX+QRXxW+bdmRWhv14leuApVs+Pi23nj4BIjYkV3maZw
	 A9XpRFdn6wED+hfn2iG/+VG+EgZINLqmrO/u7FnRGbND5+tJpPj3ggHFA9k57+TOLo
	 AOywNrP3xKRZw==
Date: Mon, 14 Dec 2026 18:41:32 -0600
From: Rob Herring <robh@kernel.org>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>
Cc: Arun Iyengar <aiyengar1990@gmail.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>,
	=?iso-8859-1?Q?Bj=F6rn_Ard=F6?= <bjorn.ardo@axis.com>,
	linux-i2c@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: i2c: Add the slave EEPROM backend
Message-ID: <20261215004132.GB3351235-robh@kernel.org>
References: <20261120-i2c-slave-eeprom-of-match-v2-0-0444790a0b76@gmail.com>
 <20261120-i2c-slave-eeprom-of-match-v2-1-0444790a0b76@gmail.com>
 <20261201203808.GA3762312-robh@kernel.org>
 <axnPbupnqBZCJ5eR@shikoro>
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
In-Reply-To: <axnPbupnqBZCJ5eR@shikoro>

On Wed, Dec 09, 2026 at 11:00:19PM +0100, Wolfram Sang wrote:
> Hi Rob, Arun,
> 
> On Tue, Dec 01, 2026 at 02:38:08PM -0600, Rob Herring wrote:
> > On Fri, Nov 20, 2026 at 04:32:17AM +0000, Arun Iyengar wrote:
> > > A node with one of the i2c-slave-eeprom names as compatible and
> > > I2C_OWN_SLAVE_ADDRESS in reg already binds to the backend, because the
> > > I2C core names the client after the compatible and matches the I2C id.
> > > The driver also reads firmware-name. None of this is documented.
> > > 
> > > Document the names without a vendor prefix, as the driver and
> > > Documentation/i2c spell them (ipmb-dev and mctp-i2c-controller are
> > > unprefixed too).
> 
> Just some context: so far, we have been not sure if setting up an I2C
> target interface is 'configuration' or 'hw description'.  But while
> reviewing this patchset, I found that we have been overrun by reality
> and upstream DTS files contain a lot of target interfaces meanwhile. So,
> maybe it is time to just document it.
> 
> > > Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
> > > ---
> > >  .../devicetree/bindings/i2c/slave-eeprom.yaml      | 59 ++++++++++++++++++++++
> > >  1 file changed, 59 insertions(+)
> > > 
> > > diff --git a/Documentation/devicetree/bindings/i2c/slave-eeprom.yaml b/Documentation/devicetree/bindings/i2c/slave-eeprom.yaml
> > > new file mode 100644
> > > index 000000000000..b7a6e6653a64
> > > --- /dev/null
> > > +++ b/Documentation/devicetree/bindings/i2c/slave-eeprom.yaml
> > > @@ -0,0 +1,59 @@
> > > +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> > > +%YAML 1.2
> > > +---
> > > +$id: http://devicetree.org/schemas/i2c/slave-eeprom.yaml#
> > > +$schema: http://devicetree.org/meta-schemas/core.yaml#
> > > +
> > > +title: I2C target EEPROM backend
> > > +
> > > +maintainers:
> > > +  - Arun Iyengar <aiyengar1990@gmail.com>
> > > +
> > > +description:
> > > +  The I2C controller answers on its own address as a target and behaves
> > > +  like a 24Cxx EEPROM towards the other controllers on the bus. The
> > > +  compatible selects the EEPROM type that is simulated. The "ro" variants
> > > +  ignore writes from the bus.
> > > +
> > > +properties:
> > > +  compatible:
> > > +    enum:
> > > +      - slave-24c02
> > > +      - slave-24c02ro
> > > +      - slave-24c32
> > > +      - slave-24c32ro
> > > +      - slave-24c64
> > > +      - slave-24c64ro
> > > +      - slave-24c512
> > > +      - slave-24c512ro
> > 
> > Please avoid further uses of 'slave'.
> 
> Yes, "target" is the apropriate name.
> 
> > For the actual devices, we have 'read-only' property IIRC. Perhaps a 
> > separate property is better here.
> 
> Yes, we should use "read-only" in DT.
> 
> > > +
> > > +  reg:
> > > +    maxItems: 1
> > > +    description:
> > > +      Own address of the controller on the bus. The I2C_OWN_SLAVE_ADDRESS
> > > +      flag must be set.
> > 
> > The flag can be expressed with constraints on entry.
> 
> Yes.
> 
> > > +            reg = <(0x64 | I2C_OWN_SLAVE_ADDRESS)>;
> 
> Rob, to support inclusive language, shall I add
> 
> #define I2C_OWN_TARGET_ADDRESS I2C_OWN_SLAVE_ADDRESS
> 
> in the header and update the upstream DTs? What do you think?

Sure.

Rob
