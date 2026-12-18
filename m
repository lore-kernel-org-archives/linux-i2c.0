Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797632004;
	b=tdOCptZZADEJpl1hy0DCp1sKp9DiPY++X4/Em+Uzh3eL3BCqFprFdWA3zfJcFC3zn2vN
	 FjltiwP1qTQq/IIZ0juvudRxkKtqDFgS44VlJWVWIb8MOHl9t9DP6MX5Q5GAx5hawN1m/
	 hH6bci4R9horzti9v8hs3AHGQwZnm0TkAFKYDfI03PEXbIkAOiTgM/KT+x9WJVtykNeIe
	 0nj0MgCGmc2eWM4oUXFnQYjDj3KBw2lnj/Abjs5fVJXAGZqTia1pPjvNB3teUq2d62oXo
	 d6DXpKyqbAyWuI+Nj9G0ymKQ6WGN78RskXUvNfwK3C6Z52/llewdr//9HAru9c2uYAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632004;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=Glm+FGblziRG7PlUXvIE8c+RvO/u1PsOgsYmHcUhkt8=;
	b=LX/vbirKX46wIn4fqSOoM6JGqUQah6/h3oUUkxCWSpOmLOPNcbQ7xL8DxNlB8EohyAoh
	 LdCIQaotAegx4QO2MpUMnDgSVzO6Sk/T/EfaSAYYW7+DYmw3fFN6KX18j+AyMmbKjuKk1
	 fZPCcLUOdIGKIhkFhap91OWTbtYaKNbUzc3W0pzN+aKE4VzwC6TcExersw2lTOPgpzeRx
	 zrqfrJyFdDHt8J1IFHj8f2+tkJHTlwSPX2N1thyjvRsyQHDye/LbXiOxNjZtq6DZE5yJo
	 6MWVu94cHEwK7TTK7I6qMtmLMbZhG6c2/Y+RB4ajzQ4Ngqs00MkRTLhkAQJ3tBjaAyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TX15wkek;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7A27606A32D;
	Fri, 18 Dec 2026 22:13:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7A27606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TX15wkek
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797632004; x=1829168004;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Glm+FGblziRG7PlUXvIE8c+RvO/u1PsOgsYmHcUhkt8=;
  b=TX15wkek72ogt1m+F8BedrX11EpCuVljYfpT/kuYpqTSu1VElOeqpvBY
   wIKrJHs8W0vzNbgMkW4w9fOKjf5LNEQ0twyAqGvdA5LkI/O7tQ9SzbFwW
   aPVNTUNJOIvXWlssc661WfuxVvKWEhIQ1QB0rmONB4nxQrox4SSvVosU5
   C1LIaREkO5Zrwl8fcOq2z1DX/ePtgH/jLO8yFg9fsEY+8zk6s+nxKdIoK
   zVzt6ASFjK6I+q6fhNhbpWrxBfskAtwkyhHqeP9rOQESXeJnYGlYokZcX
   a572RVAHqHsdBm/rxSVYHq3b+hyFbeeUMTA+o7td4DDyk1OJkKbK8nyB3
   A==;
X-CSE-ConnectionGUID: t7ULmHzmRdiPd/WtBhVttg==
X-CSE-MsgGUID: iRys5tvlRfG1fshO1gBniA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6687429"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6687429"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 14:13:24 -0800
X-CSE-ConnectionGUID: 9aqs5vXzRxWgiC0NfbkNYA==
X-CSE-MsgGUID: txR7YGd/T3CKUe85nyx8qQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18218144"
Received: from amilburn-desk.amilburn-desk (HELO localhost) ([10.245.244.193])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 14:13:20 -0800
Date: Sat, 19 Dec 2026 00:13:17 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Aniket Limaye <a-limaye@ti.com>
Cc: Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>, linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	gehariprasath@ti.com, u-kumar1@ti.com, broonie@kernel.org,
	s-jain1@ti.com, lianfeng.ouyang@starfivetech.com
Subject: Re: [PATCH v6 2/5] i2c: Add Synopsys Advanced I2C (DWC_i2c) driver
Message-ID: <ayWv_VL7yL3mSNmC@ashevche-desk.local>
References: <20261218-tda54-upstream-i2c-v6-0-3d9453e0ba9c@ti.com>
 <20261218-tda54-upstream-i2c-v6-2-3d9453e0ba9c@ti.com>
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
In-Reply-To: <20261218-tda54-upstream-i2c-v6-2-3d9453e0ba9c@ti.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 18, 2026 at 06:22:45PM +0530, Aniket Limaye wrote:
> Add a new platform driver for the Synopsys Advanced I2C (DWC_i2c),
> controller mode only.
> 
> The register offsets are defined with respect to header registers for
> each block. These header registers are discovered at runtime by walking
> the block header chain.

...

> +#include <linux/array_size.h>
> +#include <linux/bitfield.h>
> +#include <linux/bits.h>
> +#include <linux/clk.h>
> +#include <linux/completion.h>
> +#include <linux/delay.h>
> +#include <linux/err.h>
> +#include <linux/gpio/consumer.h>
> +#include <linux/i2c.h>
> +#include <linux/interrupt.h>

> +#include <linux/io.h>
> +#include <linux/iopoll.h>

iopoll.h guarantees including io.h, no need to have it explicitly.

> +#include <linux/math.h>
> +#include <linux/math64.h>

math64.h does guarantee math.h.

> +#include <linux/minmax.h>
> +#include <linux/module.h>
> +#include <linux/pinctrl/consumer.h>
> +#include <linux/platform_device.h>
> +#include <linux/pm_runtime.h>
> +#include <linux/property.h>
> +#include <linux/reset.h>
> +#include <linux/units.h>

...

> +#define DWC_ADV_I2C_ABORT_POLL_US		10
> +#define DWC_ADV_I2C_ABORT_TIMEOUT_US		100
> +#define DWC_ADV_I2C_DISABLE_POLL_US		250
> +#define DWC_ADV_I2C_DISABLE_TIMEOUT_US		25000

25 * USEC_PER_MSEC?

> +
> +#define DWC_ADV_I2C_XFER_TIMEOUT_MS		1000

1 * USEC_PER_MSEC?

> +#define DWC_ADV_I2C_AUTOSUSPEND_DELAY_MS	1000

Ditto.

...

> +struct dwc_adv_i2c_dev {

Just in case, run `pahole` to see if the layout is optimal.

> +	struct device *dev;
> +	void __iomem *base;
> +	struct clk *clk;
> +	struct clk *pclk;
> +	struct reset_control *rst;
> +	int irq;
> +	struct i2c_adapter adap;
> +	struct completion cmd_complete;
> +	struct i2c_bus_recovery_info rinfo;
> +
> +	struct dwc_adv_i2c_regs regs;
> +	u32 tx_fifo_depth;
> +	u32 rx_fifo_depth;
> +
> +	struct i2c_timings timings;
> +	bool hs_loading_400pf;
> +	u32 sda_hold_time;
> +
> +	u32 ctrlr_cfg;
> +	u32 ss_hcnt;
> +	u32 ss_lcnt;
> +	u32 fs_hcnt;
> +	u32 fs_lcnt;
> +	u32 hs_hcnt;
> +	u32 hs_lcnt;
> +
> +	struct i2c_msg *msgs;
> +	int msgs_num;
> +	int msg_write_idx;
> +	int msg_read_idx;
> +	int msg_err;
> +	int cmd_err;
> +	unsigned int status;
> +	unsigned int abort_source;
> +	int rx_outstanding;
> +	bool need_restart;
> +
> +	u8 *tx_buf;
> +	size_t tx_buf_len;
> +	u8 *rx_buf;
> +	size_t rx_buf_len;
> +};

...

> +static int dwc_adv_i2c_next_header(struct dwc_adv_i2c_dev *dev, u32 hdr_offset,
> +				   u32 expected_id, u32 *next_offset)
> +{
> +	u32 hdr = dwc_adv_reg_read(dev, hdr_offset);
> +	u32 id = FIELD_GET(DWC_ADV_I2C_HEADER_ID, hdr);
> +	u32 length_words = FIELD_GET(DWC_ADV_I2C_HEADER_LENGTH, hdr);
> +
> +	if (id != expected_id) {
> +		return dev_err_probe(dev->dev, -ENODEV,
> +				     "header at offset 0x%x has ID 0x%x, expected 0x%x\n",
> +				     hdr_offset, id, expected_id);
> +	}
> +
> +	if (!length_words) {
> +		return dev_err_probe(dev->dev, -ENODEV,

Perhaps EPROTO?

> +				     "zero length header at offset 0x%x\n", hdr_offset);
> +	}
> +
> +	if (next_offset)
> +		*next_offset = hdr_offset + length_words * 4;
> +
> +	return 0;
> +}

...

> +			/* Let ENABLE take effect: 10 signaling periods */
> +			fsleep(DIV_ROUND_CLOSEST_ULL(10 * MICRO, dev->timings.bus_freq_hz));

MICRO --> USEC_PER_SEC ?

...

> +	ret = read_poll_timeout(dwc_adv_i2c_try_disable, status,
> +				!(status & DWC_ADV_I2C_ENABLE_ENABLE),
> +				DWC_ADV_I2C_DISABLE_POLL_US,
> +				DWC_ADV_I2C_DISABLE_TIMEOUT_US, false, dev);

readx_poll_timeout() should suffice.

> +	if (ret)
> +		dev_warn(dev->dev, "timeout in disabling adapter\n");

...

> +static int dwc_adv_i2c_wait_bus_not_busy(struct dwc_adv_i2c_dev *dev)
> +{
> +	u32 status;
> +	int ret;
> +
> +	ret = readl_poll_timeout(dev->base + dev->regs.status, status,
> +				 !(status & DWC_ADV_I2C_STATUS_ACTIVITY),
> +				 1000, 20000);

1 * USEC_PER_MSEC, 20 * USEC_PER_MSEC

> +	if (ret) {
> +		dev_warn(dev->dev, "timeout waiting for bus ready\n");
> +		disable_irq(dev->irq);
> +		i2c_recover_bus(&dev->adap);
> +
> +		status = dwc_adv_reg_read(dev, dev->regs.status);
> +		enable_irq(dev->irq);
> +		if (!(status & DWC_ADV_I2C_STATUS_ACTIVITY))
> +			ret = 0;
> +	}
> +
> +	return ret;
> +}

...

> +static bool dwc_adv_i2c_is_controller_active(struct dwc_adv_i2c_dev *dev)
> +{
> +	u32 status;
> +
> +	status = dwc_adv_reg_read(dev, dev->regs.status);
> +	if (!(status & DWC_ADV_I2C_STATUS_CTRLR_ACTIVITY))
> +		return false;
> +
> +	return readl_poll_timeout(dev->base + dev->regs.status, status,
> +				  !(status & DWC_ADV_I2C_STATUS_CTRLR_ACTIVITY),
> +				  1100, 20000) != 0;

Can we also use the same as above?

1 * USEC_PER_MSEC, 20 * USEC_PER_MSEC

> +}

...

> +	if (dev->timings.sda_hold_ns)
> +		dev->sda_hold_time =
> +			DIV_S64_ROUND_CLOSEST((s64)clk_get_rate(dev->clk) / 1000 *

HZ_PER_KHZ ?

> +					      dev->timings.sda_hold_ns, MICRO);



-- 
With Best Regards,
Andy Shevchenko


