Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798236125;
	b=gy6T0Ob8cO1wpJQgDV79zAKR/hb+R/LVmN+04lpReZH67VqWdtnws1FxdKGSyXfMinm9
	 DuE8E3/ET+hrMKzA3CsxAT/IZ+TtEE4mou2PKv2MzYQ5weBg8VS/LUrTlFXzBI78ChI7G
	 54ztIGOLiaCKzpLwI+MBanHb73XwyPDfye9F0TK04hj3v26Exr+RK9n4xgWmVgYLvNRuy
	 Xici9dvrLhMjsBtXhBrSbhzwmdg1CNsbkOPIQ4HW8Ke+TsxbfMUURs770QmJuo9+0v4bb
	 c9UQuP2+UNX4nh8QtbE2Zd5zax8iq6KIL5oNdkuGGnyjLjuwCal7tQkQp9sex1khI9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798236125;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=EmP1tTOuwsZwbLGkZsxGD/cFXB/Rtw8r6Uds/arUJRY=;
	b=rVvHhjdEqKTzpIyxjzU6lMw61VRZUuEOg9izq8Me666rWTc8jbMNO2RDgC07UdsY/IY6
	 hebuDAPh8mdl3v2h8GiHB9NLOjqba9Mdu93z+Xxi1o2iDIZEZonO17fto1uTCS6Fw86uZ
	 3VwHd4X7h48hCvG8vcYiRdPxjtknRb2IwLLLfREnDRUpjrWLSlanPkn++yWyQwFAPoPTm
	 yNOJkhI+0xKtt3G23JQD4ouTZ2Ja5Fm/seN7uC1+l4bsaLu4olFXM3HTm7uSZ5a1lNqGK
	 CSeG7bgapf/Au6JYQWTak9XeyjNv5cy6CNg/bEAgytqth3F9bUg7LyXWpi1VKqjQEyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bkI9EsT5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00ECE606A31A;
	Fri, 25 Dec 2026 22:02:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bkI9EsT5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 934371F000D9;
	Fri, 25 Dec 2026 22:02:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798236124;
	bh=EmP1tTOuwsZwbLGkZsxGD/cFXB/Rtw8r6Uds/arUJRY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bkI9EsT53YXse1zSiJS7x+ZCcQ58EGtTHSgsjoOLz6889JagYf9C9JiiPnOLJkn9D
	 Os1r8bcFI/fpgVH3VnopM914Rf6fWW9OBIyMHXgB4jGDZZRX2xTTNXhtRIRRmQloVw
	 1Aae9eliCLTqdP2Ru7HAvUa4MhtGV4z5tDONRfZd7rNU5fjr5tqFwS4pFDcpNRsuKS
	 0Yxyhwmfuo68a5pjdDWPlQsN1CyPg2iIDQnHAeDmyuibLyQNjI+23MxCZXERZIBfn5
	 Y4VeaQiFg1ZcpMk2es635Xcr3jtZJdEg8S75CnKiXy0FafJRFCNLuz2Tue3ZuqXEdx
	 OeS5y4Tgkr61A==
Date: Fri, 25 Dec 2026 23:02:00 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Bowen Yu <yubowen8@huawei.com>
Cc: linuxarm@huawei.com, linux-i2c@vger.kernel.org, 
	linux-kernel@vger.kernel.org, liudingyuan@h-partners.com, zhanjie9@hisilicon.com, 
	prime.zeng@hisilicon.com, wanghuiqiang@huawei.com, xuwei5@huawei.com, ouyiyong1@huawei.com, 
	dengtao44@huawei.com, tangbin55@huawei.com, mojunjun4@huawei.com, 
	wuzhanlong@h-partners.com
Subject: Re: [PATCH v7] i2c: hisi: Add I2C bus recovery support
Message-ID: <ay7nxZvugTXbxYVV@zenone.zhora.eu>
References: <20261207034123.494155-1-yubowen8@huawei.com>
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
In-Reply-To: <20261207034123.494155-1-yubowen8@huawei.com>

Hi Bowen,

On Mon, Dec 07, 2026 at 11:41:23AM +0800, Bowen Yu wrote:
> When the I2C bus is stuck due to a slave device holding SDA low
> (e.g. during an incomplete transfer), the master has no way to recover
> the bus through normal operation. Add bus recovery support using the
> subctrl register to manually toggle SCL and generate clock pulses to
> release the bus.
> 
> The recovery is performed via a second register resource (sctrl_base)
> that provides direct control over SCL/SDA lines through mux and
> output-enable bits. After recovery, the I2C controller is reset through
> the ACPI _RST method and reconfigured.
> 
> Recovery is only registered when the subctrl resource is provided in
> the firmware description, keeping backward compatibility with existing
> platforms.
> 
> Signed-off-by: Bowen Yu <yubowen8@huawei.com>
> Reviewed-by: Jie Zhan <zhanjie9@hisilicon.com>

pushed to i2c/i2c-2.

Thanks,
Andi
