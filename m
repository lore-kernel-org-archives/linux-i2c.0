Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796416242;
	b=kyDa+fipW4zmx9wRC9w+5fmn7j3JB9S5DOM4AARnpypkAodBiafPXcn4n5bvwYtPHjEY
	 REpsRBWycL6N6SMlk8jEF+WbAGHrn6XIb02Sx7b2J0Qh1OHF7lVf8fm5J2GolCo5bNtO7
	 Q1aK2QEjrlYZPmhsQmg7GaOkhG4tZFRsNlN2eaxs6T3nZDaXpOstsvwbaWAQlgLEoGxe7
	 lVKMaQZ0mWbzNKpzGYNApXUSoKqSreakZvr5qOi4KrzGlRIbp6YWlBS0kuTt+qTaZTQl8
	 h0MwBHkNAM82NpwDZ24WAQ1rLO59WuPy2me285EyVP0O71jpWpsENUGa8JZWj7B1LpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796416242;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=wfLTl75xWPDbMEIPknr7/vrmVuQutwEpTIuIpG3ryGc=;
	b=kkLb4OIgF+U/0nOUBl8C2vebnJFcj0JsRzfWApzR+rkXExmHmxjaA8zL5EY5R2lZmPVz
	 TT9DluTA1PCQpmegxRcQmrOsfgK2Kh6laiinOfGLONup/PHulHkDFRSK+HwqlOzfhX+rh
	 T/x/QjKPNztdykxRa7kDnNExiCo0CQ0bb7yzz29hxz/BGQoj5e1yUZ1qfolWdBZlb4Nqk
	 HADqjUBIqk+cYfm9mZY936tuvrNvr7YKicBALHn06rg9d2AwtgiQL2S37/4cqIc69Ag3i
	 DqQUffGS/SkVGrMdkyklgYhl2dDFvSVWN5MVTKCkWv237r7ki1w3Y48ZUEEeo0vsECw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ff8yDgLX;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26B57606A322;
	Fri,  4 Dec 2026 20:30:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26B57606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ff8yDgLX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796416241; x=1827952241;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=wfLTl75xWPDbMEIPknr7/vrmVuQutwEpTIuIpG3ryGc=;
  b=ff8yDgLXmEpWs1yKRzbVseA5/TGRPfDZr0l3jFIhBb+y5UFN/hlZNAyY
   eqwy4C6pbYBwSbqasM3SzwjMHttyyHtTkjEzvcFiO4kO6ksCCRPsW4FuW
   EuDVNKJSDx9EhihQs2Lz4Dfg4k75/gnrk7UUddMhJpfLCoC60KWFGKyuq
   dwS7z8LkP0bjZAHsALks7/QNlprMYZNEztDWQ3sV3mI+5jZDl2dlIw+mo
   7O/qdjb9mV1MPK72J3wOPRvrprEunJS6IxVwAU4vUp2JtmfA5pBObSZsS
   ZWJ1FCDgEGU4WpOD96zwdfpBk01nK/8QgXDu2lDrJYMBNMfMbYJFk9p2/
   g==;
X-CSE-ConnectionGUID: bjqWJQBWRUy+FOaydl6j9w==
X-CSE-MsgGUID: 3Re8oNQ+RyymN4jlji07FQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5418787"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5418787"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 12:30:40 -0800
X-CSE-ConnectionGUID: fgDWs893Q66a+rNoDy34ig==
X-CSE-MsgGUID: mBZUzRfwTLKTgV5hAxkmTQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="14423471"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 12:30:38 -0800
Date: Fri, 4 Dec 2026 22:30:35 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>
Cc: chris.brandt@renesas.com, andi.shyti@kernel.org,
	wsa+renesas@sang-engineering.com, claudiu.beznea.uj@bp.renesas.com,
	prabhakar.mahadev-lad.rj@bp.renesas.com, andy@kernel.org,
	geert+renesas@glider.be, fabrizio.castro.jz@renesas.com,
	linux-renesas-soc@vger.kernel.org, linux-i2c@vger.kernel.org
Subject: Re: [PATCH 2/2] i2c: riic: Wait for bus free after bus recovery
Message-ID: <axMi6zrCPhrWEh4s@ashevche-desk.local>
References: <20261204141129.65937-1-ramesh.shanmugasundaram.vt@renesas.com>
 <20261204141129.65937-3-ramesh.shanmugasundaram.vt@renesas.com>
 <axL9ASkPGAL0OmV0@ashevche-desk.local>
 <20261204183529.113092-1-ramesh.shanmugasundaram.vt@renesas.com>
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
In-Reply-To: <20261204183529.113092-1-ramesh.shanmugasundaram.vt@renesas.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 04, 2026 at 06:35:29PM +0000, Ramesh Shanmugasundaram wrote:
> On Fri, Dec 04, 2026 at 07:48:49PM +0200, Andy Shevchenko wrote:
> > On Fri, Dec 04, 2026 at 02:11:29PM +0000, Ramesh Shanmugasundaram wrote:

...

> > > +	if (readb_poll_timeout(riic->base + riic->info->regs[RIIC_ICCR2], val,
> > > +			       !(val & ICCR2_BBSY), 10,
> > > +			       jiffies_to_usecs(riic->adapter.timeout)))
> > > +		return -EBUSY;
> >
> > Why the original error code is shadowed?
> 
> Thanks for taking a look. I used -EBUSY because if the post-recovery
> poll expires, the controller still reports the bus busy and the
> transfer hasn't started. That seemed to fit the bus-busy case in
> Documentation/i2c/fault-codes.rst. I'm happy to pass through
> -ETIMEDOUT in v2 if you think that's clearer.

It's fine to shadow the error code when it's justified. Since it's documented
behaviour I would write in the following form

	ret = readb_poll_timeout(...);
	if (ret)
		/* ...a comment summarizing the error code shadowing is here... */
		return -EBUSY;

-- 
With Best Regards,
Andy Shevchenko


