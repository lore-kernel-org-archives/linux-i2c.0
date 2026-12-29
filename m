Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546225;
	b=F0wE6PxQPXL1K5N0pF/EB4wvQ67SqbZL7DsmBropQPkZfcqwOn9Biy/qgrvB+zeonTb7
	 WwZcl6azh3yP/WNOTNzEeywHicMIauZqE9HwCX5l6Q0DMq3CSAS00KtFLtDo9eNYcelIN
	 L1/7Et6mpQGbyUmsjYMgYtOboEXblWKNdcTmwUVRlPj4EX7M86IBKUEJlGlndc0SYZaj4
	 T9kHD/23R1lCx57MMV/bIvzkjo8XpHb85FEvsRs5uFW7WuinHZLOVxv8PbXYV7zGVMpdE
	 o2WSbBlsgzhfo+VqmusEwCWoqoUyycZmq+qeaJ5mqubplVPP+RNVlvQQjnUgtRrJglA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546225;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=LHEDYHGuigW6h6M4rii6fyv0MCwAZHhubadThMrMrXE=;
	b=cJRqd0d4jMbeaa+qPhpCoSHIuhGqRBKQ0N0yzQyMid5v0EvBt2d54YQRIq9dqpEHbpUj
	 zpLK8K653ofTuJQXBIJLbI1siJVgpzQl+kKh1g/688fMhKXFDwYzwXty60xBIx+5DamaW
	 HO4SZ0zuw10cibFmAAL7VvpXhVfAC4W2maXGWYeaVunnp0WpnIRKeQUeZbcNQxpSu/CUO
	 WP9fqUNYk+WV6fo6TZvFw1+uI/17AnxX2bpZCdt5s+mw+Qi+In9pW5fbecSPjQTVl0/4m
	 b4Bo2v3Nwqkd8oFgfY5sueFQHjcBA9QHbHJiSsfhDlmNIcwL5Fl0NdxcItXRj3fq8Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=H0cyCpZJ;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08B0C606A31F
	for <linux-i2c@vger.kernel.org>; Tue, 29 Dec 2026 12:10:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08B0C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=H0cyCpZJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798546226; x=1830082226;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=LHEDYHGuigW6h6M4rii6fyv0MCwAZHhubadThMrMrXE=;
  b=H0cyCpZJnnSYfhFkd5kOeK1ccOd6lGJ53g3aljl2tHB5KeLFagPJQt4K
   Kk4z880n2Rwlxq3W6hCILSzTr5ngQBowqkCU6wu6umsgEps3CHM+bEDdh
   up0ieNx9MBeDRNqD/Fh+Cm885TeQP4aFJRHKQSvNjlz/yrqhsg5iFtLLK
   rqZjeWY7T2/bDJZ4iOoIuhkFboUUKDuRYEmMTewN4IFZvqV+eTlr1RgBF
   U4Knut4ElppWLEq2it+PYJ/9L2zqLdSQ++KCZDTzMNgc8hY0VKZpNpe5s
   z0kRoCRH17+NOLYc35FVShmDJvQg3qQ4c1cIL1AFaaWKOVm5+LNOcDpL6
   A==;
X-CSE-ConnectionGUID: 9rh2cicxTcuKfKtFl3cuxA==
X-CSE-MsgGUID: PDisJTJ9SbCqBDXCLQxERw==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7484092"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7484092"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 04:10:25 -0800
X-CSE-ConnectionGUID: 0Sd8ULmeSvyUX4W4cJWNww==
X-CSE-MsgGUID: x8iMuzpXQIS68b/qu/VvjA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="20735514"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.230])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 04:10:23 -0800
Date: Tue, 29 Dec 2026 14:10:20 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Hans de Goede <johannes.goede@oss.qualcomm.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Andi Shyti <andi.shyti@kernel.org>, linux-i2c@vger.kernel.org
Subject: Re: [PATCH] i2c: designware: Use 100KHz as fallback speed for ACPI
 I2C busses
Message-ID: <azOjLMGTCGFqm2Zi@ashevche-desk.local>
References: <20261227112007.22465-1-johannes.goede@oss.qualcomm.com>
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
In-Reply-To: <20261227112007.22465-1-johannes.goede@oss.qualcomm.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 27, 2026 at 12:20:07PM +0100, Hans de Goede wrote:
> If i2c_acpi_find_bus_speed() returns 0, then there are no I2C clients
> described in the ACPI tables. But the I2C bus might still be directly
> accessed from ACPI AML code through I2C Opregion calls, this typically is
> done for EC, charger-chip and fuel-gauge accesses and these chips are not
> guaranteed to be able to handle 400 KHz bus speeds. So 400 KHz is not
> a good default for ACPI busses.
> 
> Specifically on an Acer Iconia W4-820 defaulting to 400 KHz is causing
> dmesg to flood with these errors:
> 
> [ 4277.235405] i2c_designware 80860F41:00: timeout waiting for bus ready
> [ 4277.256231] i2c_designware 80860F41:00: timeout waiting for bus ready
> [ 4278.396249] i2c_designware 80860F41:00: timeout in disabling adapter
> [ 4282.313900] i2c_designware 80860F41:00: timeout in disabling adapter
> [ 4282.335598] i2c_designware 80860F41:00: timeout waiting for bus ready
> [ 4282.357220] i2c_designware 80860F41:00: timeout waiting for bus ready
> etc.
> 
> And battery monitoring and charger detection to not work.
> 
> Default dw I2C controllers with an ACPI companion to 100 KHz to avoid
> these issues.
> 
> ACPI_COMPANION() is provided as a stub which always returns NULL when
> ACPI is not enabled in the kernel configuration.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

(Or maybe even set 100kHz as main default for all?)

-- 
With Best Regards,
Andy Shevchenko


