Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439023;
	b=hSB0gZFqZdTBtUz3eUvbZMBX31g5pKYd4ho2iI1RRQnwhYEsuujJ2O15q42UvEjfcvOk
	 46SKiWFqi7GdVBJAGFrlNeATiGexcne9TxNK3Un7ysv00u+K8Aq9AI7se72ghvAsMQn9+
	 D+HhQl6bvmT91RwHesMYebUgM1cxAnjCmtGYpIFcA2DoD8g5Apt5EcotmVJKeRL37wQQh
	 2y6irREghFBg+ql9j21dS7nzo7pi9dFQZys9p3elzFbdytzYosY7I/DjeVqlCfkGL+OAO
	 lKitTRM0IwWv3zMaKz/u/Uv/BhKF2vKA4wMTk7tkcXj3kqoN+xnrkMa9XLTpCqxM2pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439023;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=vEXbauAiBK6wFbfhQXyEGpEIvhpT4qk1HtQOBGNkc3Q=;
	b=C8n4Oeldrc4MMLjcl1lKBu5rafQzHvNGUf6EW9Oz/Ip/H8yp9FBC7KtJOHnoLd/WvcGL
	 dguMGwELbbzp5l/EbI2HU1CIK8iU9J8LiD0eldeXuTmzR0cl6nMYV1vGrn+vNX6DLA8VC
	 oyDb+6FXJ1AQDcZMlN2esQ075+mMHR90DEAY64+eE8XuCjW8QH5TTrrCYYewHNg/aHGqC
	 8B6eBD6DoOaCbx2ytYrudPaumYzcAUC9UR/LYAPhSE12WenZKlcl9BnU8nZ/WaYjp3UOz
	 RTAuB4pNtH5hxvqT+WQmHPuZ6/G8JclJ4GTf3HcjEoVJNhSix6fZdGO8xioI9WSPPOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jc0E9FkA;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF00B606A31D
	for <linux-i2c@vger.kernel.org>; Wed, 16 Dec 2026 16:37:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF00B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jc0E9FkA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797439023; x=1828975023;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=vEXbauAiBK6wFbfhQXyEGpEIvhpT4qk1HtQOBGNkc3Q=;
  b=jc0E9FkA2ZXHGJHcRenAmTQ24pMsq3RSx7yg5ZkPfINrhcJA24OCESSp
   zuM1PpFpcOJELGORWL9J0guIRQ3iT+YC/KEfMJETU4UTgn/8g3kGmbBQx
   jmOwgxqroDpoqZ/gX5eG+nw03v9uNxiiHjNwZIhVhbHwZWvHDbPiOz2S9
   9SSDpOvjNhvAGj4ZhyQuTJBLnyVvDH55PGY/dyY1MWnM2GBxGv7ht0bk9
   aKX5vFUTVSIUb2c4JCIxaDcu7DtLwazx2f87zdTgZAGRiYhOKi6sUODGO
   8rXoMCCz6wSXdevvQjF1PN/YMj9VyWFhbG3i6v3jWezEzQgldr+d6elXg
   A==;
X-CSE-ConnectionGUID: o5MprCYnRwqXg11sl3eDcA==
X-CSE-MsgGUID: oWj5GcKySSOfizVFAfso6g==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6430551"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6430551"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 08:37:02 -0800
X-CSE-ConnectionGUID: buWvYaH3QXuRhI9N8mRIgg==
X-CSE-MsgGUID: usm4VBnTQFC06VxiSeiung==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17563322"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.4])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 08:37:01 -0800
Date: Wed, 16 Dec 2026 18:36:58 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Minwoo Choi <binast.c@proton.me>
Cc: Andi Shyti <andi.shyti@kernel.org>,
	"linux-i2c@vger.kernel.org" <linux-i2c@vger.kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>
Subject: Re: [PATCH] i2c: pxa-pci: release child OF node after platform
 device assignment
Message-ID: <ayK-KvlbDW8qTnF6@ashevche-desk.local>
References: <ble-gUWb00n43_bTwZhjly2kw3EuVHMSHMnqyfHy2YVr4VOCxkwAgsiTeCXh-5HiwwwORdLiQuc-YRLBZAXpo8d7DSBJCS4FQyn7Kusc_9Q=@proton.me>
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
In-Reply-To: <ble-gUWb00n43_bTwZhjly2kw3EuVHMSHMnqyfHy2YVr4VOCxkwAgsiTeCXh-5HiwwwORdLiQuc-YRLBZAXpo8d7DSBJCS4FQyn7Kusc_9Q=@proton.me>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 16, 2026 at 01:42:33PM +0000, Minwoo Choi wrote:
> The child selected by for_each_child_of_node() retains the iterator's
> reference when the loop breaks. platform_device_set_of_node() takes its
> own reference, and platform_device_put() or unregister() releases only
> that device-owned reference. Each matched BAR therefore leaks one child
> node reference on both success and later failure paths.
> 
> Drop the iterator reference immediately after assigning the node to the
> platform device. A KUnit reproducer using the OF test tree on QEMU i386
> measured the child reference count rising from 3 to 4 after unregister
> before this change; with the fix it remains at 3.

> AI-assisted analysis identified the candidate. OpenAI Codex assisted with
> source analysis, code and commit-message drafting, and KUnit test
> preparation. KUnit was run in QEMU.

Move this paragraph to the comment block. Greg already explained about tag
block (and I did twice and told you to avoid sending a bunch of patches without
a confirmation that you are doing okay).

> Fixes: 34934e7cd1be ("i2c: pxa-pci: use platform_device_set_of_node()")
> 
> Signed-off-by: Minwoo Choi <binast.c@proton.me>

...

>  	platform_device_set_of_node(pdev, child);
> +	of_node_put(child);

Maybe this should use simple API and just switch the flag for OF node reuse?
But you should understand why OF node reuse is set to begin with. Maybe it
shouldn't at all?

-- 
With Best Regards,
Andy Shevchenko


