Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796406535;
	b=xhEg23GxTGW//WSWUzDzjzRuUc62KGHxtNvaEGSCBs9Mt30bqIUTPprb5GZNOGZ10dwh
	 xdo+mrO4bxcjNTISe83je/3381wViap5NNvqtKQe4m2FBTLUPGP61+6zetrxrGrdwLyJe
	 tiHyAxWR9ldrh4+HJAZ1j195QRz+3DLbpLsOMwtXUAMHDSs0gDh7H7u5KumttZqlJbzsP
	 pivYrfxoRTuYwwodnEu5osttHEE+jxW3Jh4omJPRm3GQYGNV6U4RiDwtqXj3KTjERGlWV
	 i1yXQVfO0JYyhZs04+WZ6xf3xDQbHSWJWGCkilA23s9ePd28WsJkj9wG4yGtuYa2rDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406535;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=WI/X7haTD34g4cUCvXPsRqtODP60rcy5Ek0CfBRuPF0=;
	b=m6uprqQDmJp8Bm0zswFQ+L3jcPe96qvKmfAtLDwCDNftacVnrhkLDP7lXsgrYfXY5/n9
	 vQOhD7UjO0i9IKakzK4DggLaOHX8pzdmEcCKdf/26YhK8dfFS+t+nBpnTXE397kOwp42H
	 c7Gjj+AYFQL1PiY0PgHi1txBuj7QTNxUV/J243b1ahG5oQYDYLlB9V3vvbhK59Di4Y4LO
	 3srJFjAX3eaQQSw5NNZndN8o4Gy7K1X/T6uGa8BKoYtfQhtqU1c3dNq3tvtQOAawWlj7V
	 m/ShCImp/hizK+q5I/wutY5kFmVBbiPiNcKMsLd3xbFLPjcCRFwzpma+gKsacKheOeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="hFQv/cKy";
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C5E9606A322;
	Fri,  4 Dec 2026 17:48:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C5E9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hFQv/cKy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796406536; x=1827942536;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=WI/X7haTD34g4cUCvXPsRqtODP60rcy5Ek0CfBRuPF0=;
  b=hFQv/cKyBD6HDmnPBo1Ayj9tmbYal4WTGskxWpt70It4KN6qGWr4Ngby
   UtkW7C7ALrlkrxPigL3Y0WR8My2EQS5mqH1xG6TpVHrYItkQJ5p8wpDW/
   yAoVxx0GOYycpAkOeLMMZzm1YHOek8h+sZVCED5XzWMR1XhBmpgYcsqqm
   /wNJeE1DV54Sb/dihS8D/LVguySsjNF5TPhRB+EcsF6HxjNiYqUB75aB4
   8mgeCp7hsdZR+uXdbKp0ZVHJWJ9H43I62EBDQZ+MSaGsXFo9eVnstVoxj
   i4p0cESScgfJbCJ0Abtqym61SiKZAvjeQt68qlRIvdSnKCZ6hFDwyvZDa
   w==;
X-CSE-ConnectionGUID: 0VBYOw4/SRK1ewa5NJWqNQ==
X-CSE-MsgGUID: PT9ZgtoFT7iwx9almHZqFA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5370183"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5370183"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 09:48:55 -0800
X-CSE-ConnectionGUID: +dJZUZUlTluiT6yYlb5I2A==
X-CSE-MsgGUID: 6xxj0gV1SS+tzMKNzsUAZw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="13930225"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 09:48:52 -0800
Date: Fri, 4 Dec 2026 19:48:49 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>
Cc: chris.brandt@renesas.com, andi.shyti@kernel.org,
	wsa+renesas@sang-engineering.com, claudiu.beznea.uj@bp.renesas.com,
	prabhakar.mahadev-lad.rj@bp.renesas.com, andy@kernel.org,
	geert+renesas@glider.be, fabrizio.castro.jz@renesas.com,
	linux-renesas-soc@vger.kernel.org, linux-i2c@vger.kernel.org
Subject: Re: [PATCH 2/2] i2c: riic: Wait for bus free after bus recovery
Message-ID: <axL9ASkPGAL0OmV0@ashevche-desk.local>
References: <20261204141129.65937-1-ramesh.shanmugasundaram.vt@renesas.com>
 <20261204141129.65937-3-ramesh.shanmugasundaram.vt@renesas.com>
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
In-Reply-To: <20261204141129.65937-3-ramesh.shanmugasundaram.vt@renesas.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 04, 2026 at 02:11:29PM +0000, Ramesh Shanmugasundaram wrote:
> riic_bus_barrier() returns as soon as i2c_recover_bus() succeeds, and
> riic_xfer() then sets ICCR2.ST right away. The recovery ends with a
> STOP condition, but the controller clears ICCR2.BBSY only after the bus
> free time has passed since that STOP. The hardware manual says ST must
> be set only when BBSY is 0, otherwise arbitration may be lost.
> 
> This is what happens after a recovery from a slave holding SDA low. ST
> is set while BBSY is still 1, the controller loses arbitration
> (ICSR2.AL set), drops the start request and BBSY stays set even though
> the bus is idle. As the arbitration lost interrupt is not enabled, the
> transfer just times out with -ETIMEDOUT. Every following transfer sees
> BBSY set, runs the recovery again and hits the same problem, so the bus
> stays unusable until the controller is reset.
> 
> Move the BBSY poll into a helper, riic_wait_bus_free(), and use it both
> before the transfer and after a successful recovery. Return -EBUSY if
> the bus does not become free.

...

> -static int riic_bus_barrier(struct riic_dev *riic)
> +static int riic_wait_bus_free(struct riic_dev *riic)
>  {
> -	int ret;
>  	u8 val;
>  
> +	if (readb_poll_timeout(riic->base + riic->info->regs[RIIC_ICCR2], val,
> +			       !(val & ICCR2_BBSY), 10,
> +			       jiffies_to_usecs(riic->adapter.timeout)))
> +		return -EBUSY;

Why the original error code is shadowed?
Same comment as per patch 1 applies here as well.

> +	return 0;
> +}

-- 
With Best Regards,
Andy Shevchenko


