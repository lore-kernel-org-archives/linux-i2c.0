Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.191
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797062798;
	b=vcJUVqm/sX9lPAMSXrgwPwhLVZBuuN8zgBZekQ72W967EghHkIBnOsebrZzEXwSD9JU6
	 DGIRYZ24D4aSFu0DRwED4mcGxRH4/2lOwxFMDtAuggRHt6/oQbLfn59Gs076rhbXELWZz
	 LeEvCAbeqJhq9l+E7V5kVnVqncOvaBaXgNGJb3xGLYmbDf8GuxWTi5PyT7No+MdPOGa7V
	 9jO/+v6Ngzb+bcxpi+q8xdlu/elhgjcG0V8B8fuFfkeiDELyZUX3ZsVzq1vSQ9/Ykb/Hf
	 cwchWGv7SGIxuqkQUff2ec4mEFVhsM8EtIW+ACHRFFZktiYuMPgXqvVQvQqz1yei05g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797062798;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ygwVHpk65Z29UrCvU+rjs/IZj66LGr+rnwWaLJmxvxw=;
	b=sot/4XMRcl9EkSQa3V8CIoxTKuxPUI7mqaTXm5mJkrp/TTaveGLHAoyeSbHVE+AjLd+o
	 fDzZ1n55QlKnyD7HZ3Ks5snZkqzrTcU61i1f3iJKsOaXKliBJB45nX0qTKASVkqmWBiYr
	 6N8Wsxy2lzkuoalUNWDbqaD8u3qgJFR08vA3fltwrCnTFQRsT1YRxtUgG/CrIwFBLcJ/E
	 87jeDOHuAD+LWKLGcWyKGCKXC/DxXjKLzhCvunhbL2AFiSTdUU8AOIO3RSj4zLWaGzMX0
	 /Y9Xkn5kt7gvPMkt7nnB+0uJ4xO6PtXLWURsz+8Yjq6DMZ1IemFg8S0s76iSRg9TTmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=r77EM6oh;
	arc=none smtp.remote-ip=203.205.221.191
Received: from out203-205-221-191.mail.qq.com (out203-205-221-191.mail.qq.com [203.205.221.191])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A026606A31D;
	Sat, 12 Dec 2026 08:06:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A026606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=r77EM6oh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797062787;
	bh=ygwVHpk65Z29UrCvU+rjs/IZj66LGr+rnwWaLJmxvxw=;
	h=From:To:Cc:Subject:Date;
	b=r77EM6ohGQba0IqVda8I4e8/whtLjiWCjZHqjeR8FtRiDmQTqeZKGQS/rM3qKE76N
	 nk4c+YLdkItS8UlbSfpVEdUny2Owef9CwZR+XMEKqThyCM96kt/D8xng64ylnlOTe2
	 HQamqwu045eUnkVmiLKLYBdmc+q3t8ghoxoWHsU8=
Received: from inspur.tailcf5bc0.ts.net ([58.206.232.74])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 199384F2; Sat, 12 Dec 2026 16:06:25 +0800
X-QQ-mid: xmsmtpt1797062785th2lx5z6u
Message-ID: <tencent_493C0A71123F99903960EB3A71A234D8AC08@qq.com>
X-QQ-XMAILINFO: MR/iVh5QLeie7OnOOhWcnecIxofh4OFDpYXnrE+dcWqDrB3lajZcW4/KCuFwbs
	 jlzB7BKeYBC4WkFsxbRHIGIw7NB+qGpLHxho5rI30ZzDWBl58Yo1Q6SRUpm+XW3JFSgFzjp2zWdn
	 Pn+JhXDUGGizWf5Ig3Lz9sMPPsWvl8hcHSC2VYlsUWmTQKGDUAEzTiyyerE5lHKUL6K1LkMqgQ9r
	 oIYk40qSXDo8MyBj5nVDXa6zjGKEn/0JExIJ11ZjFWNtzcPqlpZzxQZtjnDlIY5BASpGEbuhqTTh
	 db4h6VbSE/h4vzWXGgdLdeLR3vqWPGqKDUfplyOANsdcq6fgKFvTifimMx2hYiajWEwE/1gpsxsi
	 a5nOyPxYgEUygy3I+GsVi4GRIcyz9dHLVsRMumlTBboNbllk/3uWFnZ+W1JYLPQ1iqv6WHOgDzzs
	 OMirN9CAQuGj070m/7IAUZgcLPNWjnlO7QwnDWTTmMTuJ8BglcjJI3iaXs6PnFfm28RQjuXwmxDB
	 KSScKp0Bo9XA0rPdy2ftXrFqei75PeX//zyJ0tUsIlvbiPEAgYN4iIrLSoUChKb0h6TO4JUjOY9p
	 7rs5cC2hZdFcuXeskKUY3xxqXgUZkMrccdWKKkHph8dGavbcWGLKMUpvA4wQbs0nUmaRDXcyuOKY
	 i7GPsV3DqjoMpmKWGk5zpeag2uCNE8810ANNU8OkGYCTBoJKMQ+vQyiXYrHREQr8gbyz5X0x0YmC
	 7D0NzPhXx10EaMUscr4qCAicSEN1mPm6uu9APRjDQnj8YQuTmP5C0kPh+yM9PDmss1XfJUh+/PVl
	 LzvBs6MO6ixqkxgBsSifB/dJm7dwICmnRiEBiKguGJuFXMgg2ECR7BDvLKr4sMbtByEypv9RTKG+
	 38/zfKtGPNhS09TSQhZtJcr9fL2oBInUU5Mwe6jXbev+qVqg5RWRtd1EH4dEh1fEqfPWK/FYUTmV
	 S3vOnulem8D8DK7+sLJa4SXQouVtWQUliss6UoXDfpCLTRjAB1SSHuq43KTEJ576PVJtazxYVnJ7
	 7thludP8G2m0MQWyWoUdcdo0S/NcglyErT2wXj+E/AQ52y+f0VikHuTb3nQh92KoHcNg+a2C6w1k
	 szpOdm18fILtGESatx+P0/xdF2jGoHGfuQycbtf+Hfw2CiD6w=
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Lingfei Cheng <chenglingfei@foxmail.com>
To: Peter Rosin <peda@lysator.liu.se>,
	linux-i2c@vger.kernel.org
Cc: Phil Reid <preid@electromag.com.au>,
	linux-kernel@vger.kernel.org,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Subject: [PATCH] i2c: muxes: pca954x: Free the parent IRQ before removing the IRQ domain
Date: Sat, 12 Dec 2026 08:06:22 +0000
X-OQ-MSGID: <20261212080622.865296-1-chenglingfei@foxmail.com>
X-Mailer: git-send-email 2.43.0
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

pca954x_cleanup() removes the IRQ domain before the managed parent IRQ
is freed. A concurrent pca954x_irq_handler() can therefore dereference
the freed domain, causing a use-after-free.

Free the parent IRQ in pca954x_remove() before calling pca954x_cleanup()
so any running handler finishes before the domain is removed. Check
data->irq to match the condition used when requesting the IRQ.

Fixes: f2114795f721 ("i2c: mux: pca954x: Add interrupt controller support")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: stable@vger.kernel.org
Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>
---
Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa) with KASAN and
CONFIG_DEBUG_TEST_DRIVER_REMOVE enabled. With synthetic IRQ injection,
the unmodified driver triggered a KASAN slab-use-after-free in
__irq_resolve_mapping() during probe-time removal in all three runs.

With this patch, the pca9542 test completed without the KASAN report
or a devm_free_irq() warning. The pca9540 test also completed without
that warning, even with an IRQ specified for a chip that has no
interrupt controller.

A reproducer is available privately on request.

 drivers/i2c/muxes/i2c-mux-pca954x.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/i2c/muxes/i2c-mux-pca954x.c b/drivers/i2c/muxes/i2c-mux-pca954x.c
index 8fca709ed279..4240c868b789 100644
--- a/drivers/i2c/muxes/i2c-mux-pca954x.c
+++ b/drivers/i2c/muxes/i2c-mux-pca954x.c
@@ -677,6 +677,10 @@ static int pca954x_probe(struct i2c_client *client)
 static void pca954x_remove(struct i2c_client *client)
 {
 	struct i2c_mux_core *muxc = i2c_get_clientdata(client);
+	struct pca954x *data = i2c_mux_priv(muxc);
+
+	if (data->irq)
+		devm_free_irq(&client->dev, client->irq, data);
 
 	device_remove_file(&client->dev, &dev_attr_idle_state);
 

