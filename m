Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850178;
	b=eOfSOL4VXoyYH32ke8p3nzzWzEoUjjUmcUE/zRLh4E3PIKJebz9FvasE3O3NAjLywru8
	 pjH6lmaPSsneJhkwvH+p+DMy+qqMB9EbYHWuBb+NQD8aX7At74V2n2M0Tl9GjjNWr1awd
	 lwtNUKapDv+2bNIMB2fmONsnJ6xmzBVpw4aG/DuNfmAtfafIqtIruMDMxHajEwsO7Ekbv
	 P9+H+owBu59ANA/HzZU1yR5F+X9UktZi8EPCGPDBo+XS9NZH7lE7yElL8J4aluQ4nY6pT
	 AEUASIvYEqQxTAl5SEiJ7YbUtSi9ZE2VY2AsEYGqO3p9+ZPEP5suKkQhm2ljw3tAw7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850178;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=WVAS4vjjtnTrCzWGmIQBdlbruHlW2iiaGaenAFGR41U=;
	b=CulBrjY2v76N/I22JZQuTjz8IWRNHXyRXu1O9L37cSLodvAWYok1/LhMgYeQGjqkh1nd
	 Ky/uwhAvrb+2GWWpZIExpSG9nTi+NWYqyHJ6/RSnMBydCIYRVHNnlfExrzenSop225rQA
	 MRkDbS32/MjI5hNGXipRTXCYpeC+yZX13b93GhKkDajx1EqyaOUL3idQhzDAYb6XBQrq0
	 ZToT5LITCf7EGNc44TZgy6LxIA/n5Ej2gx62P5F4GU9DfdHeGEHAlH5TtaXcn7rMMJCwi
	 zbJbmNvxF2+GRtQMtEIlJTJSbd+y/gQ79mbKAW0HddOI2z68bsE0L+ndjzmit+clbug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nK0xecmw;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B68EE606A332;
	Mon, 21 Dec 2026 10:49:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B68EE606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nK0xecmw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797850178; x=1829386178;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=WVAS4vjjtnTrCzWGmIQBdlbruHlW2iiaGaenAFGR41U=;
  b=nK0xecmwLchh2m/hDpWIaLHJheW5qba9HF85RrXpcAQAjD3to2N2yIyp
   xAX71DQnP1+gclDMq4j1r0eDhoHVVfphP3vWR4u3P5DYk+HJNQUvl1V++
   yMDpPIMSsuotdz33iKTTdgEQIeo2NSbjOgD4Fj3R9cavJm5MkWLg2htQj
   DwP+fZ9NGf04RpGMvOzYWMVJwzvQT0ua9F7foDUqENxRWseGP/wW19iT8
   Fn+8gDtNRdac9fk1F3ue03uWmwTjZfvmdzU/KJeWhWRrQjruD8/Z9wmkw
   KT2VSP1o2mIgxFrtWehPBlpWn+6eOgPy7QTaubgyCjX46lZm/VwXDyvJE
   w==;
X-CSE-ConnectionGUID: +Caq0un9R3K2uFX59hgtaA==
X-CSE-MsgGUID: LP8HWwaWQ5K+77OQBkKOSA==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6793828"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6793828"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 02:49:36 -0800
X-CSE-ConnectionGUID: EiEcePlYRzasNRHb4VO0QQ==
X-CSE-MsgGUID: AtN2FyE6Rsip//Lb6pNJrg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18996226"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.149])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 02:49:33 -0800
Date: Mon, 21 Dec 2026 12:49:30 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Mark Brown <broonie@kernel.org>
Cc: Aniket Limaye <a-limaye@ti.com>, Andi Shyti <andi.shyti@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>, linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	gehariprasath@ti.com, u-kumar1@ti.com, s-jain1@ti.com,
	lianfeng.ouyang@starfivetech.com
Subject: Re: [PATCH v6 4/5] i2c: dwc-adv: Read ACPI bus speed limits
Message-ID: <aykEOjp55fi7Nwj4@ashevche-desk.local>
References: <20261218-tda54-upstream-i2c-v6-0-3d9453e0ba9c@ti.com>
 <20261218-tda54-upstream-i2c-v6-4-3d9453e0ba9c@ti.com>
 <ayWspHTtAqlc4a9n@ashevche-desk.local>
 <324daf88-9941-4349-9344-472a45fe2082@sirena.org.uk>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <324daf88-9941-4349-9344-472a45fe2082@sirena.org.uk>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 20, 2026 at 12:57:51PM +0000, Mark Brown wrote:
> On Fri, Dec 18, 2026 at 11:59:00PM +0200, Andy Shevchenko wrote:
> > On Fri, Dec 18, 2026 at 06:22:47PM +0530, Aniket Limaye wrote:

...

> > > +	if (acpi_speed && t->bus_freq_hz)
> > > +		t->bus_freq_hz = min(t->bus_freq_hz, acpi_speed);
> > > +	else if (acpi_speed || t->bus_freq_hz)
> > > +		t->bus_freq_hz = max(t->bus_freq_hz, acpi_speed);
> > > +	else
> > > +		t->bus_freq_hz = I2C_MAX_FAST_MODE_FREQ;
> 
> > This reminds me 1:1 copy from the other driver. I don't think it actually
> > depends on the I²C host controller IP and can be factored out into
> > i2c-core-acpi.c.
> 
> I thought about that when I was writing the code, it probably should be
> factored out but I looked at all the existing implementations and there
> was rather more variation between how they handle things that I'd have
> hoped.  It seemed like something that was worth going back for a second
> pass just doing the consolodation, I'd be nervous about breaking some
> systems due to differences being workarounds.

Okay, maybe put a TODO comment on top of this to explain that this most likely
needs to be deduplicated in the future?

-- 
With Best Regards,
Andy Shevchenko


