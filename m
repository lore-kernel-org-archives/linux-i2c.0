Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796406422;
	b=gYOyOacMD+erFzVgA4dhpUTmUMxd4JDejyv1wFksIb8iK4okOHgGuNrYOFuqO6aUpnHb
	 VQTIfnyJJkMahJqMzq898xEgbvkbF070FxBZQXBij5bizzfLGQIqEWGt7eaKj0sHJ4ZxO
	 isUnleNmNfSi6QlXDONts4ijU+zKItpy7t9EKNMohfm8I3pMsyvvEpNe5XUDg9ti+gXtt
	 VndKbeKVV7WvpSPXMW2VHQsV9hmNzH5pWDYKygwm0p73k8s4mm4VHG8uBdVsteAobRMJ8
	 pd0lIPvNQVevextNBhtRMrRA88LmrEW15xtkt5zVa+nZV247zlAb3srOxpMK55E+rgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406422;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=D4y3JpNR5qJricGAbdiLgxLtzvi7LlI06Tkgo7IoTBQ=;
	b=YfJj8xYbaeL4pvAcOCADRAb0MraIF6UWzicBwh74ttVuXV33gL7znDR3BHMY815MChjM
	 c2x8aQaICvW0mENGVeUeoUPZjZbgdT9n+U9SoCRhAA0tDgkF5VeWa27cMrUUWois6/LD0
	 hHPmTPhEmF/aJ90RMhujf+eehsprqqaoqFJQ7CgPZmkXJAaRpzgeRJoww0193ORCHfpqf
	 j2pDEGjXXsSqE0oS1+6CyhM/fSq5sSCFccr+n31+syOBXv76JK6Q88au1m2HB0UW17JSI
	 Pvd22sNlk3MEQ2pZHNrXABq5Ngj8xkS+InLxlZNYq6Mxw5KillAFvnxhmusol+6GD1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TYgRk7GA;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C645606A322;
	Fri,  4 Dec 2026 17:47:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C645606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TYgRk7GA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796406422; x=1827942422;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=D4y3JpNR5qJricGAbdiLgxLtzvi7LlI06Tkgo7IoTBQ=;
  b=TYgRk7GAWRn7Cb3fYkvXUTnH1M9L+rrPi7S1DwKpZQrPXcqnWd8MraLa
   H4WQBiFP9VnrH4xx9hbPE81hm0TrrvVKlUfxRYvJw7XEnvghhYJZhbWmz
   NYsbScbRGV1W7Q4i/KNVZodE4segcNaZgc9qR8Yi2dd6Axr+FYuAmLnnY
   U/oWrarUCUJtBOtj0PNvOlgr1ESnpQR3C89+hPjgDpSGzcljjvS8Jt4dm
   sPvlvWJpyLt5xPBxwHPYwa/BrFSiJ/vDtBJvZGNjC8hLwijKiJfZO2lf5
   M96vXz2Ienrc5IJEQC0QrPRx+XGk0mutxX0Dtajr7uDgqJchT1YIchO6u
   w==;
X-CSE-ConnectionGUID: FqboRxELRCuhTCvcJBD98A==
X-CSE-MsgGUID: oiFXEGyeSSui1tWZBZmnqg==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5406217"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5406217"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 09:47:02 -0800
X-CSE-ConnectionGUID: cY1iHot5RPWGOV0qGKl/mw==
X-CSE-MsgGUID: OztKKRAhSIey76+ivB+TNQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="13955425"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 09:46:59 -0800
Date: Fri, 4 Dec 2026 19:46:56 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>
Cc: chris.brandt@renesas.com, andi.shyti@kernel.org,
	wsa+renesas@sang-engineering.com, claudiu.beznea.uj@bp.renesas.com,
	prabhakar.mahadev-lad.rj@bp.renesas.com, andy@kernel.org,
	geert+renesas@glider.be, fabrizio.castro.jz@renesas.com,
	linux-renesas-soc@vger.kernel.org, linux-i2c@vger.kernel.org
Subject: Re: [PATCH 1/2] i2c: riic: Fix the bus busy poll timeout units
Message-ID: <axL8kFBNxveW8Th9@ashevche-desk.local>
References: <20261204141129.65937-1-ramesh.shanmugasundaram.vt@renesas.com>
 <20261204141129.65937-2-ramesh.shanmugasundaram.vt@renesas.com>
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
In-Reply-To: <20261204141129.65937-2-ramesh.shanmugasundaram.vt@renesas.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 04, 2026 at 02:11:28PM +0000, Ramesh Shanmugasundaram wrote:
> The I2C adapter stores its timeout in jiffies, but readb_poll_timeout()
> expects microseconds. At HZ=250, the default one-second timeout is
> interpreted as 250 microseconds. If another master is using the bus, or
> a slave is still holding SDA low and is about to release it, the driver
> gives up waiting too early and starts a bus recovery it does not need.
> 
> Convert the adapter timeout to microseconds before polling BBSY. With
> the default timeout, the poll can now wait up to one second before
> attempting recovery, including when the bus is genuinely stuck.

...

>  	ret = readb_poll_timeout(riic->base + riic->info->regs[RIIC_ICCR2], val,
> -				 !(val & ICCR2_BBSY), 10, riic->adapter.timeout);
> +				 !(val & ICCR2_BBSY), 10,
> +				 jiffies_to_usecs(riic->adapter.timeout));

While at it, rewrap on logical boundaries

	ret = readb_poll_timeout(riic->base + riic->info->regs[RIIC_ICCR2],
				 val, !(val & ICCR2_BBSY),
				 10, jiffies_to_usecs(riic->adapter.timeout));

-- 
With Best Regards,
Andy Shevchenko


