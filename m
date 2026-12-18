Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797631147;
	b=N4vZyQpDgL3SYqb24Nv00Qdb6NxLF9QYLgXcVRoy96hCD1nT0aZj6Xfi/9XlBRb6oCb3
	 MfiMXzA33o2dhh1TJ/wX5r79Eux0Y/r+NfBmijmOkjAOaQFNSM+o75qkN34OLiw8CRvpU
	 3sglzUPwWQ8rfx4hL+o8YwRgZPaqoaYC9Xxu56DcROBOfXZxKpnIv7yJdYLgH7i+7mkNk
	 2mQobeU6nljCuWKqBzAbGbVVENWEFlFTFoKBtKpev6jJvOvWNojV+5+Z1t4XmI6sEU5bO
	 Uh75A+4kXR9TM8TDi2fOVMBmWW17E+bjicv/k4u1g6XxSrPpgGu83aauZbwjQ9gbQXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797631147;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=oho0C7aHairdSR3TFEZa//hhNSW3qdyg38VsQLvRDbg=;
	b=IA/aweeSbu/X6B9tZVeQqd5GkmMELfbjkq/AbRMxXP/mfVdPtPgWVu4qHA9JoBAuzFMH
	 lClQrPQwbl1I6MAO9jrOth125EnKFMzBNRZVieQ2sWhUo6Pf0nsFPCnvtZinVhH0sOu2i
	 Bn1zSrzKlEl7LbE+pOOpo7EbOBQTGxvoiMNZRlHgRbWkLA1W0emtnuoNgXxbBvSRPmk/u
	 eANO+YB8bStV0gaxMtn3qRvn+n/5vR7V7oFUB8OYj16cBEQgr4SjBzHEvK+P4Mu+HHmw2
	 19bPhutWjbFaekeycGwDNqvDpl4NVxj8cn7Tx92myotevR1NcUPqLm8yCW1rZqxuHEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AnhR5pjV;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1EAF606A32D;
	Fri, 18 Dec 2026 21:59:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1EAF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AnhR5pjV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797631147; x=1829167147;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=HR8bwK7+xDu8ivn6gYnQK3NLRFZN+DLwmMKCoE+ptM0=;
  b=AnhR5pjVBIrTw0dLcI6LpMr3dSZYKFzObjummZ+PiVUvcMWQ3T3uvRzp
   toWG49ffqWf5LDLVFq7cLyENxChqx7rVxIU+atA1OLMY31uDcz+8K6Aqd
   keD9XppapXSi36686xTO+HDe8fyvMf7ySOQqPFDfUi8f0pyZE1diy73YC
   9bppCrIoMj8aDQzyNKyrLji/ai3zEUGsD0izOqlYDh4whIEhrVm6ShZsT
   WfCv0+UIfUSZVqQK5U9KFpXNqbXFrZ6wXCPgWcJM1LU8tUSjrhwv4QqOM
   iROd3aj8hEOtZYgKTw4+MWZxjCcIFJV+hnZkM/sR1wjp6SYXmnU1RzmxO
   w==;
X-CSE-ConnectionGUID: HFKIo1tkTievv+gLatWulg==
X-CSE-MsgGUID: Gv8CkoesStKmYqqfOIcqOQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="877025"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="877025"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 13:59:06 -0800
X-CSE-ConnectionGUID: IoAA+jXWQgWcfkHFle/QWA==
X-CSE-MsgGUID: 6WQQuRkpQcO2bcjSBF20/w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18410134"
Received: from amilburn-desk.amilburn-desk (HELO localhost) ([10.245.244.193])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 13:59:03 -0800
Date: Fri, 18 Dec 2026 23:59:00 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Aniket Limaye <a-limaye@ti.com>
Cc: Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>, linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	gehariprasath@ti.com, u-kumar1@ti.com, broonie@kernel.org,
	s-jain1@ti.com, lianfeng.ouyang@starfivetech.com
Subject: Re: [PATCH v6 4/5] i2c: dwc-adv: Read ACPI bus speed limits
Message-ID: <ayWspHTtAqlc4a9n@ashevche-desk.local>
References: <20261218-tda54-upstream-i2c-v6-0-3d9453e0ba9c@ti.com>
 <20261218-tda54-upstream-i2c-v6-4-3d9453e0ba9c@ti.com>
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
In-Reply-To: <20261218-tda54-upstream-i2c-v6-4-3d9453e0ba9c@ti.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 18, 2026 at 06:22:47PM +0530, Aniket Limaye wrote:
> 
> ACPI systems describe their maximum bus speed in I2cSerialBus resources,
> the core provides i2c_acpi_find_bus_speed() which parses this.  Update
> the driver's clock discovery to follow a similar flow to the driver for
> older DesignWare IPs - if ACPI is present with other firmware
> description take the minimum of the two, if only one is present use that
> and otherwise default to 400kHz.

...

> +	acpi_limit = i2c_acpi_find_bus_speed(device);
> +	acpi_speed = dwc_adv_i2c_round_bus_speed(acpi_limit);
> +	if (acpi_limit && !acpi_speed)
> +		return dev_err_probe(device, -EINVAL,
> +				     "unsupported ACPI bus speed %u\n", acpi_limit);
> +
> +	if (acpi_speed && t->bus_freq_hz)
> +		t->bus_freq_hz = min(t->bus_freq_hz, acpi_speed);
> +	else if (acpi_speed || t->bus_freq_hz)
> +		t->bus_freq_hz = max(t->bus_freq_hz, acpi_speed);
> +	else
> +		t->bus_freq_hz = I2C_MAX_FAST_MODE_FREQ;
>  
>  	return 0;

This reminds me 1:1 copy from the other driver. I don't think it actually
depends on the I²C host controller IP and can be factored out into
i2c-core-acpi.c.

-- 
With Best Regards,
Andy Shevchenko


