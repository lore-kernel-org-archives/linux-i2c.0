Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647159;
	b=xCzXutlfqwHvedeDpZHLpK2/LCg5uCQt1sO3mfj1OUTpSR6vp5RGP6KQeqct4nhNUCZg
	 SSjajPu+t6nLBx7u4hyLH8fZgHHN7oU2RIkYzkgqpbpfcRF7GgNw2OmwC6IcR7sGaqimA
	 7bSdbM9bkqebvAbCDbu4+MlDWFf9yRMafa0LOKqxq3JwMrXLPIPsz8Wmn9XLsQ4nLT2NR
	 a/QDZFG85eqxu8BD7Imtg9e1ffMVFhVGJoPku7/on/mt3EdbSQV9hbI4wa/mqw868/LAr
	 N0sFvC2iXN/IgeUBZUAdAECEwF1tKCpKZria0pf8+NbGY1BbCpaz5Hw0Xq1xFzHfNVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647159;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=9DCmqca0bf6Y9VqTHwmJXNW+VQO57jnTJ7FPIbi8O28=;
	b=pKsXhLBSZz40Wwzwt2m4BQlxUWWOl6FHv+Jp+iGbD83E6xc93mbNhiMBhtSA0bD5Phma
	 An//jTH/3qAaznPN9FTdiJa6CkPpmOUUpyjfOGd1LJ5hkRARFDpHy0FkxtuqyYxcNDBmF
	 2Fiv+YZBFlXa8QPSPLaaD8lAKxFa12W6UHh0t2HyQziG9JmGagOZvUOt/QJLCAMepbJfK
	 hnDFWKCXCO5WiJpOAHANiv3GXhTfvvK04GhCW89yC85g09ZW+hAsZr3RUIXwCoWzJWPvM
	 oz5whQTEKYH84HFIsK3g4cyv3SpVI6/GLOG0UXh3sDcvQYSyjlZsT4H36Aauz10zqeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KzJjC2eS;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A431606A31D;
	Mon,  7 Dec 2026 12:39:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A431606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KzJjC2eS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796647158; x=1828183158;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=/ENG5EMS7ScU37u+JgjuxahGyYy0bIT78pfVgfgeBvw=;
  b=KzJjC2eS1ygLtfPmFwql++i/pZ6zi5OrDZ2auYO6TqePwQ2vZT6fthdW
   OI8pceR1jSY3iws4utQGMRASjr6V8Ba7pijpg3RCNRYckuwS3BX8GjLLu
   LmK5VVqhR2QpmiL6i2/i7mjKtz4D++5bcuTKXERiGd5DJsLU0ScFBW04E
   jwPxs0Fab4a7TDJafJYPRuR4vwiY+ajNJlNbsQFlOq+9BUJSxUDD2kb6x
   d7LTaS7G6SNdjNfrKeok8b6jABKtSOsXK3Yhk46i4sz4VfF1OLQCjb1MO
   BOwNx7DjoohttG1qOv94ztGCfkP/LffPEW4rwQN9srEkHVy1Upd6wfyZg
   A==;
X-CSE-ConnectionGUID: LkXXpbMTQEq6Y837fE6/pg==
X-CSE-MsgGUID: Zs3K20T/SHafnuJ5aQEJ1Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="179323"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="179323"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:39:17 -0800
X-CSE-ConnectionGUID: 2hFcY1GnQ3aj9n7W3rZUvw==
X-CSE-MsgGUID: nsIYHkmHQMy06rCa1LZg8Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="15217712"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:39:15 -0800
Date: Mon, 7 Dec 2026 14:39:12 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>
Cc: chris.brandt@renesas.com, andi.shyti@kernel.org,
	wsa+renesas@sang-engineering.com, claudiu.beznea.uj@bp.renesas.com,
	prabhakar.mahadev-lad.rj@bp.renesas.com, andy@kernel.org,
	geert+renesas@glider.be, fabrizio.castro.jz@renesas.com,
	linux-renesas-soc@vger.kernel.org, linux-i2c@vger.kernel.org
Subject: Re: [PATCH v2 2/2] i2c: riic: Wait for bus free after bus recovery
Message-ID: <axao8LGgawn81VcM@ashevche-desk.local>
References: <20261207122016.153186-1-ramesh.shanmugasundaram.vt@renesas.com>
 <20261207122016.153186-3-ramesh.shanmugasundaram.vt@renesas.com>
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
In-Reply-To: <20261207122016.153186-3-ramesh.shanmugasundaram.vt@renesas.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 07, 2026 at 12:20:16PM +0000, Ramesh Shanmugasundaram wrote:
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
> the bus does not become free, as described in
> Documentation/i2c/fault-codes.rst.

...

> +		/*
> +		 * BBSY is still set, so the bus is in use. Report -EBUSY
> +		 * rather than -ETIMEDOUT, see i2c/fault-codes.rst.

Thanks, but please refer from / of the source tree

		 * rather than -ETIMEDOUT, see Documentation/i2c/fault-codes.rst.

> +		 */

No need to resend just for this, Andi/Wolfram might tweak this whilst applying.

-- 
With Best Regards,
Andy Shevchenko


