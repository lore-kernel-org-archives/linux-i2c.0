Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850139;
	b=fhO+rWgPvqmlxsVBFh2zkyxBAlqmVE67NnHBMBNpkWpATVHE55uAK1IpRRvLEA5izErI
	 FR6csrn1CIorNN7awUYPfWmFmx1Qu4iVgjWgLyn6zSwRU4vBOM3RgTXjbRIC+2jRH0zJU
	 VJHgbSAMOqNt2x46O4ND7vkbRq8drCVq/PnMv6f/gtmJPzNgcMmWDtnFE6Tc/iFENwtDV
	 xeE/WHdZJMfVziNCkNiDljYTIXepglxdpd1yDdAnjVuQgehjyXRr0qsfo1CecO+Zrp24c
	 LnBj0YaeSeX9DPt3p93JWeZDP4VWBRxjf8ynJ4OyQgkL7ypuOFsMS3pShraYm7THt1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850139;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=8ymzTYYQpMCR8+xpVGv1IWOsyPrhszgnd+gXso1i4xY=;
	b=XqJ6rITvUYhrbnOt1XeWtjJOTYI1mfUUbb2QtrJ2TtNYtHxlrOHXZEXtDPGVHe4TbHqu
	 MJ+uRQ5YVAAhkzwJN9YivZ1j6eBE21pDm6ATebTs/kw2FDLazrSQ3xwnJfFLyj3SEt2UV
	 AAVDaRWSqDoJyKj8SOea19nfewzrfM8iRuNt+XQgY9RHiiiS2wP6ruFeERAkPery7yWKA
	 jBXOY32aed0d/zko0wyc0XZ2s4W7CKEaFYC/i0W3GlMvCfi86rxFg4Mq+b3CouHfynUft
	 YsZV4s8unrGobhK4lnEV5jMWpKPcVWT5FsQyG6wTqGmtXNWx70wvAMFim6HHWQfZadg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Kz+rgFVJ;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48A80606A31A;
	Mon, 21 Dec 2026 10:48:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48A80606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Kz+rgFVJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797850138; x=1829386138;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=8ymzTYYQpMCR8+xpVGv1IWOsyPrhszgnd+gXso1i4xY=;
  b=Kz+rgFVJt9OMyn8uH0jG1oWPpLu9E1GjEd4NOsGYNiqQ/SOLhFlxhs/K
   8iftBIjnXlJtrTdmPd63fhqE/1yiY3WJdNforKriKU+ibuirGgVmReuN/
   HWwq5I15JDGtA4sv2iVH9NbWqyKe5yaNIVX9XCxFttq8lhhfL1NN1imVf
   VbjjqBsg6H7DU19liRvX9IOq3F3Z2X7CMRE9Ea3cgQ5dcsO+SAVd2pWTT
   8+I7S2OrCQ3Oo1KFC5ThqRAo9iK2fNMQCxceYuGMuMSAZSQqdQLKPjDfF
   qf2l+66zadlG9zBmEoyxfXtWi9I/rSb2vyRZRsaxqawKW33f3vLiLmkLm
   g==;
X-CSE-ConnectionGUID: 5ybEg2Y/T1mgox4xQG1Z4w==
X-CSE-MsgGUID: X+4Bj4psS2aUwXeYNfVLWg==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6848308"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6848308"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 02:48:45 -0800
X-CSE-ConnectionGUID: 8HfzrPhcQ3q4Sy0N4YDEfA==
X-CSE-MsgGUID: yvPjZpwHQVG0vFc/IkjofQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="20347741"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.149])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 02:48:42 -0800
Date: Mon, 21 Dec 2026 12:48:39 +0200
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
Subject: Re: [PATCH v6 5/5] i2c: dwc-adv: Support the controller on Arm AGI
 CPUs
Message-ID: <aykEB11_4Hrc1rxX@ashevche-desk.local>
References: <20261218-tda54-upstream-i2c-v6-0-3d9453e0ba9c@ti.com>
 <20261218-tda54-upstream-i2c-v6-5-3d9453e0ba9c@ti.com>
 <ayWtDAXddKT5lJRx@ashevche-desk.local>
 <945c5d7b-9295-40d0-8405-f3953a6dc2c1@sirena.org.uk>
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
In-Reply-To: <945c5d7b-9295-40d0-8405-f3953a6dc2c1@sirena.org.uk>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 20, 2026 at 01:07:40PM +0000, Mark Brown wrote:
> On Sat, Dec 19, 2026 at 12:00:44AM +0200, Andy Shevchenko wrote:
> > On Fri, Dec 18, 2026 at 06:22:48PM +0530, Aniket Limaye wrote:
> 
> > > +static const struct dwc_adv_i2c_match_data arm_agi_i2c_match_data = {
> > > +	.tx_fifo_depth = 256,
> > > +	.rx_fifo_depth = 256,
> > > +	.clk_khz       = 250000,
> 
> > HZ_PER_KHZ ?
> 
> I fail to see how that is going to do anything to help legibility.  Note
> that the clock here is 250MHz, specified in units of kHz since that's
> what's tracked internally by the driver.  The define would be the wrong
> units.

So, then KHZ_PER_MHZ, and having this multiplier will help to understand the
number. Also, whenever there are more than 3 zeroes in a sequence it's prone
to loose one or add one more. That's why it's a benefit in having multipliers.


-- 
With Best Regards,
Andy Shevchenko


