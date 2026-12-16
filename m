Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429052;
	b=z3uKlss8LLE5s8m343Wy6FBzYKBNBlYW84cbkXQ+f3SH1fR+oh1slS8X9xekkSTNuT90
	 3qdoYBfgBeIMF62TNpc4Vm0XZ/tYwiQaq61IAQoAZhxWD/Dhp8cMaEVBz/nfuwsNJURO6
	 V6jKEA2SMys0992yFRgBkNbs1arLHEtwByCrMZ3dkh/C5q7ffPRFGYSrG+yddrw+D6gRc
	 ENOdzvR5lSgdBo9UvX5vEtIY3IjlGD2iLN8oSP5P/iMzItnlTEyro52HEEYwxlPMV1FvL
	 nA9uc221KMnobU8BIutpVO96K9OUZlkoli6P3y72tDPp0krFQdhZAawWcHbYtCNyTAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429052;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1akogc1R9gk5iLhovjxStCvQ5srxa1fACeIolG8Hjb0=;
	b=Q1HqKSNRg8ddV8Hw6VzsuZ69cGGZQj+kcSBz1O/dSBReRYmdHWLIjTBePB1i941W3FHt
	 xQ/7eyvAxZnQVEtka9aW++z0+c8PCFEn6VVp9VwAgBpyApuTjxOuUxUrKVqiY8fmHMola
	 lCo4BAHcFJtxFC26ZQm/wPPmyn53rAK0K/aGuTFYWnXIYNtygWvLd7bxzP8YmPVf7eqXV
	 BGsTiDLw61S6Ca/57wzkEVGzqp6zpWT/fkvPUJdOYekyko0gLSe+5+b5sqVNjFSFbgq4T
	 kHexb+MkXiOPuwCdTonZLnmpa3/w/NtySe2LVo2fHD2gMqYgCTh/pYNrKMcpcLeaM6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=B4DYB0mr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABAC6606A320
	for <linux-i2c@vger.kernel.org>; Wed, 16 Dec 2026 13:50:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=B4DYB0mr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E878D1F00936;
	Wed, 16 Dec 2026 13:50:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797429052;
	bh=1akogc1R9gk5iLhovjxStCvQ5srxa1fACeIolG8Hjb0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=B4DYB0mreIlhq+4bArMgK5mjsql3poUOQGNysy1iTdmGVvZY9i36/uq5r3usf+PcM
	 aPXSYIFVGwrYMSgrqT9N4Ui49fbXOjCwg420f/XTfstmri3vSXEN2YOfPpAbPset+P
	 /GIoie0LiZh1ILIJk1KqGwiMEKTCnDf/rXRIERlY=
Date: Wed, 16 Dec 2026 14:50:34 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Minwoo Choi <binast.c@proton.me>
Cc: Andi Shyti <andi.shyti@kernel.org>,
	"linux-i2c@vger.kernel.org" <linux-i2c@vger.kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Subject: Re: [PATCH] i2c: pxa-pci: release child OF node after platform
 device assignment
Message-ID: <2026121621-alkaline-unseemly-80ac@gregkh>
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
> 
> AI-assisted analysis identified the candidate. OpenAI Codex assisted with
> source analysis, code and commit-message drafting, and KUnit test
> preparation. KUnit was run in QEMU.
> 
> Fixes: 34934e7cd1be ("i2c: pxa-pci: use platform_device_set_of_node()")
> 
> Signed-off-by: Minwoo Choi <binast.c@proton.me>

No blank line after Fixes: please.
