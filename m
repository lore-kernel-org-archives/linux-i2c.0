Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067839;
	b=PWrUQWJzLzhJ90WFhV8t9dzdNP8kU3e0yFxBDwEFq39/LqSu1XO8mSgGzAb1gWGefG+5
	 LVNLVPC1/1osVwJy0WWG88YTa+OwmXea75DiVO6cGJmZ9TxD/q2V2Qk6UayRRDd62oqXF
	 NSCWtZPMK5FU/KJTN1LGrbVYPfSoJpsAemBMtMDAt/jBngxSWEoHdnIy6DqCYoaqxAkrg
	 fSQe3WbGXOWYQTa5fVscZumZ0k2M16OSQt0HhlV6IE658CZd7qm0uqxvkPdbbzlt/as7L
	 QugZXYDClmv91Yku3/zMvRBqJ+GF/zuLZrM35vw43ccGIq0/9W15yz/mpVOtSI74g2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067839;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=BmKYH3ipFLhZ+NRfZxSDEeSwuJfWYAo/nQQe8XeJu9Q=;
	b=2G8jxjpmLvD96A7lqsN3mzgfzlyBmsVT1YU8BYXauvKqCkSxOFmjQ6P+4HEqcTr20nO5
	 Uwv87nlG/kMob8Y+YrveqaOuJh1DcVgDDk075aJUSpwzZ1/j2Wzhp9u1wH+a5nLMms5f4
	 F/r+SMbPXwLdi/MJczHchxxvBZYzpyaxaHGFkfBk4Pb5gbI9RvPUpudmbAgdT8zuPzoru
	 pVJJV7BAQsqneZNhe4wd9GZZ+r4XmcNqcwzHev9AjSc0rHC9nwEjd+Tow7jJQkywGtSGT
	 3afQw78tlzV8pmwT2f+j6Z8/+E7dbeaBzWUQOQ3qMGRjp7GV7wDeV/FfScJg8mZfCfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b="Ke/7A92+";
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09719606A334;
	Sat, 12 Dec 2026 09:30:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09719606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Ke/7A92+
Received: from PKU.. (unknown [61.148.245.227])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad97406;
	Sat, 12 Dec 2026 17:30:34 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] i2c: iop3xx: free the IRQ before unmapping
Date: Sat, 12 Dec 2026 17:30:33 +0800
Message-Id: <20261212093033.2754100-1-haojiang@stu.pku.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa26997049303a1kunm69589d23111299
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaGBhIVktNGU8aQhhLH08dTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKT0NVSU9OVUlJTFlXWRYaDxIVHRRZQVlPS0hVSktISk
	9ITFVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=Ke/7A92+xmdSSGvn32wEYhEgwP50WH42ZNdoPzmLjUWYCNVQBtmDB5wKQNqZU7U9okiqzODh3z+9qfyHRAY3x4PwYtuslO5ReqnawBjD0Kf4URJfb53eA+NDpfIAGdnvGWK+1rU6xQiHXFh8bliedQfD8TJNQjxQ1LB2eWHmxEY=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=BmKYH3ipFLhZ+NRfZxSDEeSwuJfWYAo/nQQe8XeJu9Q=;
	h=date:mime-version:subject:message-id:from;

iop3xx_i2c_remove() unmaps adapter_data->ioaddr and then frees
adapter_data and the i2c_adapter, but it never calls free_irq() or
i2c_del_adapter().  The interrupt handler is registered by
iop3xx_i2c_probe() with request_irq(irq, iop3xx_i2c_irq_handler, 0,
pdev->name, adapter_data), and the adapter is published with
i2c_add_numbered_adapter(), so both remain live while the driver tears
their backing store down.

An interrupt delivered in that window runs iop3xx_i2c_irq_handler(),
which reads __raw_readl(iop3xx_adap->ioaddr + SR_OFFSET) after ioaddr
has been unmapped, and the read faults on the vmalloc address.  The
same window also leaves a freed struct i2c_adapter registered in the
i2c core, which later shows up as a use-after-free in kobject_get()
from device_shutdown().

The fault was reproduced on Linux 7.4-rc6 (292ac9b693fa) with the
unmodified i2c-iop3xx module and an interrupt injected while the
remove() window was widened; the fault address is ioaddr + SR_OFFSET
and the faulting instruction is the readl() inlined into
iop3xx_i2c_irq_handler() at +0x1a.  An excerpt is included below.  The
same fault reproduces on current mainline (07aa4b02beee).

Free the IRQ and delete the adapter before the mapping and the objects
are released.  free_irq() drops the action from the IRQ descriptor and
waits for an in-flight handler to finish, so the handler cannot run
after iounmap(); the irq and dev_id arguments match what probe()
registered (platform_get_irq(pdev, 0) and adapter_data).
i2c_del_adapter() unregisters the adapter before kfree(padapter),
which closes the kobject_get() path at shutdown.  The probe() error
paths only reach iounmap() before request_irq() succeeds, so the IRQ
is never registered there.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa) and on current mainline
(07aa4b02beee), with CONFIG_KASAN=y and CONFIG_DEBUG_SHIRQ=y.  Without
the patch the unmodified module reports the fault below in 3 of 3 runs
on 7.4-rc6 and in 2 of 2 runs on mainline; with the patch applied it
does not appear in 1 of 1 run using the same test setup and interrupt
timing.
A reproducer is available privately on request.

Frames marked [test_env] in the reports below are from the test helper
module that models the missing hardware; they are not part of the driver
under test.

[   10.916624] BUG: unable to handle page fault for address: ffffc90000045004
[   10.917739] #PF: supervisor read access in kernel mode
[   10.918564] #PF: error_code(0x0000) - not-present page
[   10.919393] PGD 10001067 P4D 10001067 PUD 101dd067 PMD 101f2067 PTE 0
[   10.920495] Oops: Oops: 0000 [#1] SMP KASAN NOPTI
[   10.926146] RIP: 0010:iop3xx_i2c_irq_handler+0x1a/0x80 [i2c_iop3xx]
[   10.931575] RAX: ffffc90000045000 RBX: ffff88800b530900 RCX: ffffffffc000f123
[   10.934497] R10: ffffffff84d0519f R11: 0000000000000000 R12: ffffc90000045004
[   10.938340] CR2: ffffc90000045004 CR3: 000000000428e003 CR4: 0000000000370ef0
[   10.939318] Call Trace:
[   10.940006]  ? __pfx_iop3xx_i2c_irq_handler+0x10/0x10 [i2c_iop3xx]
[   10.940572]  __handle_irq_event_percpu+0x110/0x430
[   10.941515]  handle_irq_event+0x54/0xc0
[   10.941883]  handle_simple_irq+0xda/0x100
[   10.942259]  handle_irq_desc+0x5b/0x70
[   10.942618]  generic_handle_irq_safe+0x47/0x60
[   10.943035]  inject_kthread+0x42/0x90 [test_env]
[   10.943466]  kthread+0x1d7/0x220
[   10.946309]  </TASK>

 drivers/i2c/busses/i2c-iop3xx.c | 2 ++
 1 file changed, 2 insertions(+)
diff --git a/drivers/i2c/busses/i2c-iop3xx.c b/drivers/i2c/busses/i2c-iop3xx.c
--- a/drivers/i2c/busses/i2c-iop3xx.c
+++ b/drivers/i2c/busses/i2c-iop3xx.c
@@ -401,6 +401,8 @@
 		IOP3XX_ICR_RXFULL_IE | IOP3XX_ICR_TXEMPTY_IE);
 	__raw_writel(cr, adapter_data->ioaddr + CR_OFFSET);
 
+	i2c_del_adapter(padapter);
+	free_irq(platform_get_irq(pdev, 0), adapter_data);
 	iounmap(adapter_data->ioaddr);
 	release_mem_region(res->start, IOP3XX_I2C_IO_SIZE);
 	kfree(adapter_data);
-- 
2.43.0
