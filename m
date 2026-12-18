Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797631251;
	b=cFzlYVFCNMdBNRn4BLcj8nyWKC/tBpzc+cSeLBGdLq5uXaDnYoHM+YTRPmgRBCC2+/Nt
	 mNQz/r8l1ejN1576YVSAjkbIWkFYeR9BWM0pvZJas0xIKXWge++JnLvooDeXiGjgHvXNp
	 J66cVPt0Yh1zKSjvRGn/ebjSeIrTSf+yFZBFHaVDbVsAk9QmTAwmfjvuISvMODJrx5bLP
	 pHPe1eAddpt/wvn4rs6zCxihJHKufIkYqvMlmCgrgSe6Vc3Yrd0URWYMX0FLVcw2Tsdnv
	 Hl+WZLG9dObxsh0Cgc9jZ3lPZwVm+M5gjKaU6TxNz/V7/CIrDnWBEPGIqmRj2d58b0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797631251;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=HjlE28VG39U4rBBGosK5sa+UPfg6tK1HoNbNeuq/OsA=;
	b=LuBVluOfv2am2TX1xSxdrL/E7waqOY3j6/1gOjLyhfh7c5lXJJJCv1gzSNZV0zo+t5H6
	 rlKXkCJ+qNQNzvvmBmXtF8ybXwCLc9fx51s+tH95xwxTlgYnLT6M6GBKxGAoUl5NuufAk
	 ZK4LS9G/HPwu6Jqwr1FFn+xv7BKCwF+F5DVr64+L1T6YcDgBXmduAGoo4FD/12NfqkfvY
	 V2zALVnXtrxeV+7Pwk7jb50GKfLFV7I4LS5C2v8xjZ9Dp1vXZqSWuU1+rC2o0co6KfpjQ
	 HJ6cWAE8/MyXb/QdVzj01sZk2FslPALxEKkHb7Pg0kkLCKEnaEHZ1WoA206rI7/XZBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PfZjaWLX;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADDAE606A32D;
	Fri, 18 Dec 2026 22:00:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADDAE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PfZjaWLX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797631251; x=1829167251;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=HjlE28VG39U4rBBGosK5sa+UPfg6tK1HoNbNeuq/OsA=;
  b=PfZjaWLXlaEscRKjDPqrdnOsKs48YMMzB1VxO71eCM0P7FvnLrx3wwsS
   tVNOxTO9EfWa8O80Iw5/QF/zz2H7ZH1hsWoH06FxQ+g0iP7j9oquK7sYc
   ZOdO3lDjyx0rmCVP/otYeIRcj0k3uHJcWDHcH9595VzMndNEdlgJDcDaP
   uv5xjLqa3btzqIUqYJefF8kYFqIcmI6GzFPAK6jMbavBXkZ12KBcyWwOj
   p3QUaVfR2nXD3OaG4XenZgVRl8BRHSCqe1Fvo7lbaYnd4MotNVSfoMHYv
   wSUTCsNGjy0oNpxhc2fHyM3jV5hwDZT2l1TEHTpYkCSRWp97fp95adaTy
   A==;
X-CSE-ConnectionGUID: opbWCtThSwSDgrShUQVtbQ==
X-CSE-MsgGUID: AoB5z71rT9qb9Uh8XFir7Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6671338"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6671338"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 14:00:50 -0800
X-CSE-ConnectionGUID: DxMgGOTzQyabJ1wSaFxYGA==
X-CSE-MsgGUID: 8tFQDB++RgivhhP4G7WHDA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="17843724"
Received: from amilburn-desk.amilburn-desk (HELO localhost) ([10.245.244.193])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 14:00:46 -0800
Date: Sat, 19 Dec 2026 00:00:44 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Aniket Limaye <a-limaye@ti.com>
Cc: Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>, linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	gehariprasath@ti.com, u-kumar1@ti.com, broonie@kernel.org,
	s-jain1@ti.com, lianfeng.ouyang@starfivetech.com
Subject: Re: [PATCH v6 5/5] i2c: dwc-adv: Support the controller on Arm AGI
 CPUs
Message-ID: <ayWtDAXddKT5lJRx@ashevche-desk.local>
References: <20261218-tda54-upstream-i2c-v6-0-3d9453e0ba9c@ti.com>
 <20261218-tda54-upstream-i2c-v6-5-3d9453e0ba9c@ti.com>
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
In-Reply-To: <20261218-tda54-upstream-i2c-v6-5-3d9453e0ba9c@ti.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 18, 2026 at 06:22:48PM +0530, Aniket Limaye wrote:
> 
> Arm AGI CPUs include this I2C controller, enumerated via ACPI. Add an ACPI
> match table and driver data to allow the device to be instantiated on these
> systems.

...

> +static const struct dwc_adv_i2c_match_data arm_agi_i2c_match_data = {
> +	.tx_fifo_depth = 256,
> +	.rx_fifo_depth = 256,
> +	.clk_khz       = 250000,

HZ_PER_KHZ ?

> +};

...

> +static const struct acpi_device_id dwc_adv_i2c_acpi_match[] = {
> +	{ "ARMH6990", .driver_data = (kernel_ulong_t)&arm_agi_i2c_match_data },

Uwe established a common standard style for ID tables

- it should use C99 initialisers

> +	{ },

- it should have no trailing comma in the terminator

> +};

-- 
With Best Regards,
Andy Shevchenko


