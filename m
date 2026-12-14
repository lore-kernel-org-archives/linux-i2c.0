Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239281;
	b=pNaK9l+zjp/Z3K53qslat12Oh02NoSGwFDovUYk44vCKr8hj+GR740Wj/sT9bSglgu4U
	 IqBD+gYT4wHXUQHVnbRs96KI+V46BEImy1OjExSxPwAWbgDKYDPqrrN7rUdWmH3V1KcKA
	 4N7AJZfFmGY3FCpSQWWqEwIqcSQQaZmiISkjTbZPU7LsQv+51h2FPASehrt64XeWczXKq
	 XmwNYas75+ZaIFUfaLBU4upcj07PZcjBxpofg9IZ+00jZUVsNldXPwTVWskb+kewriBok
	 pFifesAODdZ5+ny+5ElCD6g0ECEl4M8Vt0aqIVMRJW26lzOOCa8gSPkMb1eB2nYbTRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239281;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zoD79dB1vHhfWMj7MYEpa6KiDDuyP1tE2KtFMSPuIjY=;
	b=VTEAg6N6WMGR8RQfKFDkXb3PUBPZ62rmf5lnL9J/YnqcWwkKykgQ1oCWAcK5NATmDygx
	 pe6WInGDdcpZSZkrAjk792B9OW04SrWMzgvHTkxfjJ6nkbgFIufliB4VgUYyGBK8YBj8e
	 o9zijdOqE1I2Zyff+skq7TGMNM9Tmf1LJqgDNMC8gFDy6O6lnCLx4UI5S8ZzXzP9hlKT5
	 2bYqa6obhDgK51dfDz8eKhEFyErWHhF5wqLMxN+NP3gT7AtaVHsAVla1WK+pMrb1TwpRV
	 JAqBjAXUD8ZX7gpNyIGUThIXKsyM8RqJbhqWT3g+Ze+2uZUDF/m5SMnINzc/ojEHbUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EorGtpLi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64AE5607043B;
	Mon, 14 Dec 2026 09:08:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EorGtpLi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF67B1F0180E;
	Mon, 14 Dec 2026 09:08:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239281;
	bh=zoD79dB1vHhfWMj7MYEpa6KiDDuyP1tE2KtFMSPuIjY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EorGtpLil7LVQiYmQR4sxwuea4YOEx/S3xcaSDmOc+4nNOXQ+YGyZR/ejbXSVS1fX
	 DA21XqwsYPdpZEUPHcW6oYRIsQtK4a566IY4KDYt4UQ+fLdI1sXBS4dkjgdicvK4ra
	 wstqjRV1sWgUKApKRKNCFnNA/+teVFHrSL0737hJOHOxsRDSeESbP+w+bKb+P/cowJ
	 gKkTnsqZ6Mm10A0N28Zub8VlwO1+IMFLjAmj6m9Ds+i29yGper0s28BY67ZDylUIPx
	 sxIrBEZae4lPmy0VkFSUNOrx5P7E2mYIp236+WM8imZLVrxsuqnNZogvY0npYQw7lL
	 WnUg5XBLk9SeQ==
Date: Mon, 14 Dec 2026 10:07:58 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: linux-kernel@vger.kernel.org, Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, 
	Andi Shyti <andi.shyti@kernel.org>, linux-i2c@vger.kernel.org
Subject: Re: [PATCH] i2c: iop3xx: free the IRQ before unmapping
Message-ID: <20261214-daffy-stylish-wolverine-c45c57@quoll>
References: <20261212093033.2754100-1-haojiang@stu.pku.edu.cn>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212093033.2754100-1-haojiang@stu.pku.edu.cn>


On Sat, 12 Dec 2026 17:30:33 +0800, Hao Jiang wrote:
> iop3xx_i2c_remove() unmaps adapter_data->ioaddr and then frees
> adapter_data and the i2c_adapter, but it never calls free_irq() or
> i2c_del_adapter().  The interrupt handler is registered by
> iop3xx_i2c_probe() with request_irq(irq, iop3xx_i2c_irq_handler, 0,
> pdev->name, adapter_data), and the adapter is published with
> i2c_add_numbered_adapter(), so both remain live while the driver tears
> their backing store down.
> 
> An interrupt delivered in that window runs iop3xx_i2c_irq_handler(),
> which reads __raw_readl(iop3xx_adap->ioaddr + SR_OFFSET) after ioaddr
> has been unmapped, and the read faults on the vmalloc address.  The
> same window also leaves a freed struct i2c_adapter registered in the
> i2c core, which later shows up as a use-after-free in kobject_get()
> from device_shutdown().
> 
> The fault was reproduced on Linux 7.4-rc6 (292ac9b693fa) with the
> unmodified i2c-iop3xx module and an interrupt injected while the
> remove() window was widened; the fault address is ioaddr + SR_OFFSET
> and the faulting instruction is the readl() inlined into
> iop3xx_i2c_irq_handler() at +0x1a.  An excerpt is included below.  The
> same fault reproduces on current mainline (07aa4b02beee).
> 
> Free the IRQ and delete the adapter before the mapping and the objects
> are released.  free_irq() drops the action from the IRQ descriptor and
> waits for an in-flight handler to finish, so the handler cannot run
> after iounmap(); the irq and dev_id arguments match what probe()
> registered (platform_get_irq(pdev, 0) and adapter_data).
> i2c_del_adapter() unregisters the adapter before kfree(padapter),
> which closes the kobject_get() path at shutdown.  The probe() error
> paths only reach iounmap() before request_irq() succeeds, so the IRQ
> is never registered there.
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa) and on current mainline
> (07aa4b02beee), with CONFIG_KASAN=y and CONFIG_DEBUG_SHIRQ=y.  Without
> the patch the unmodified module reports the fault below in 3 of 3 runs
> on 7.4-rc6 and in 2 of 2 runs on mainline; with the patch applied it
> does not appear in 1 of 1 run using the same test setup and interrupt
> timing.
> A reproducer is available privately on request.
> 
> Frames marked [test_env] in the reports below are from the test helper
> module that models the missing hardware; they are not part of the driver
> under test.
> 
> [   10.916624] BUG: unable to handle page fault for address: ffffc90000045004
> [   10.917739] #PF: supervisor read access in kernel mode
> [   10.918564] #PF: error_code(0x0000) - not-present page
> [   10.919393] PGD 10001067 P4D 10001067 PUD 101dd067 PMD 101f2067 PTE 0
> [   10.920495] Oops: Oops: 0000 [#1] SMP KASAN NOPTI
> [   10.926146] RIP: 0010:iop3xx_i2c_irq_handler+0x1a/0x80 [i2c_iop3xx]
> [   10.931575] RAX: ffffc90000045000 RBX: ffff88800b530900 RCX: ffffffffc000f123
> [   10.934497] R10: ffffffff84d0519f R11: 0000000000000000 R12: ffffc90000045004
> [   10.938340] CR2: ffffc90000045004 CR3: 000000000428e003 CR4: 0000000000370ef0
> [   10.939318] Call Trace:
> [   10.940006]  ? __pfx_iop3xx_i2c_irq_handler+0x10/0x10 [i2c_iop3xx]
> [   10.940572]  __handle_irq_event_percpu+0x110/0x430
> [   10.941515]  handle_irq_event+0x54/0xc0
> [   10.941883]  handle_simple_irq+0xda/0x100
> [   10.942259]  handle_irq_desc+0x5b/0x70
> [   10.942618]  generic_handle_irq_safe+0x47/0x60
> [   10.943035]  inject_kthread+0x42/0x90 [test_env]
> [   10.943466]  kthread+0x1d7/0x220
> [   10.946309]  </TASK>
> 
>  drivers/i2c/busses/i2c-iop3xx.c | 2 ++
>  1 file changed, 2 insertions(+)

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof




