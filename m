Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.96
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428563;
	b=Y83fZjSip/M/0Zsz4N5O1NAxCiANmUJxrDWGYiW26FfaE3Z8AjrImuAo6855WWByhZWj
	 VMXS3Z286k/LUxMAOcSDRpQzEacORHTcTvACCNShrrXZ3XTvJMFXhKTqbHV78vE4nAb+B
	 W8rFP3XsPagYpTQ1RyLZ9kLnyYFLfCPmc40VksIg7+6oKTVE0bJV4l9RcNLrB6V5eduQA
	 E5oXsLNYfjons5PTU1XpZO3mhJUTO9PSMVKSnKTDHovc7K4obe+/kiYgSeH2y4Hq9Slzo
	 KZ6YhUNlNAW7Sckp2fiJ7Hfu2JsPCV7vG/Ogf+NxMoyK43kgdW0P4nu1bUgsxwHdk+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428563;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=oHjbLVU1NENfIj3e7utZyZsXve7lthbxh6qCTf990fE=;
	b=mur147dW1sQJyls8vBX9AYmHAAfBGY6pfINctmhYDhdf5MR3wvHtvAXAsjhPTt1OQLOd
	 dD5TBGgZ+2l/YbKPSFuwg6aM3G3w7Bt1Yb5H0SsGWMoOKNHR4yk9nv+hCE+0GpTmKv0yX
	 3GBMFVmdm3qOTanGbcqnEQqnWaFmyf2y2exeicn1xMFga4lxeCjJF1T9nWjNYDmvTlEb3
	 U4waQs8F1S/EPpCMgrq9ynEltT/wsoPvueNMs78Xj4ewu5HHEFM5wbFdhKnZ1mYgHPe6h
	 8XYE/JyU/r57IcWw9AvoRDpvez38+LQmtxmBXwg801y+eagpJeJ/CVNeZGjFvN6pp5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	arc=none smtp.remote-ip=79.135.106.96
Received: from mail-10696.protonmail.ch (mail-10696.protonmail.ch [79.135.106.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 003BC606A320
	for <linux-i2c@vger.kernel.org>; Wed, 16 Dec 2026 13:42:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 003BC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=t4uzhojpt5c3jngtfpcr7zyeje.protonmail2; t=1797428559;
	x=1797687759; bh=oHjbLVU1NENfIj3e7utZyZsXve7lthbxh6qCTf990fE=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=ozcYpVGRAox3kA1mg5esMSck+Lo10EqZRtDnOIf4buEy6Xe/ZENj21EqEQwWB1JmL
	 Y+mapzSiy2T8glBkDwfP/SxvDeEkK/iii+2QUG2AwX8VbMOyWKforOx8XOlPzjU3/V
	 8ghhdVhhvr+LS4QYvXfylnLJXz7XsW4Z29hFDjW3ERN6Ia+2O44eSAzmgz1Ra2kGsY
	 uBah9/X1OXL/ayVKL3KDHDU4I5P51XmAqUAocQnuLFMSRMiKQQRVQlvC9l72rkUDHL
	 d0WT6NuGl2hsKNcSDW0TeQCwkiSBVy2HNdtYRjmjq/xixgjrCMeZ/IlOpSa/VBxdaf
	 J4TipZikc98uw==
Date: Wed, 16 Dec 2026 13:42:33 +0000
To: Andi Shyti <andi.shyti@kernel.org>
From: Minwoo Choi <binast.c@proton.me>
Cc: "linux-i2c@vger.kernel.org" <linux-i2c@vger.kernel.org>, Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Wolfram Sang <wsa+renesas@sang-engineering.com>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Subject: [PATCH] i2c: pxa-pci: release child OF node after platform device assignment
Message-ID: <ble-gUWb00n43_bTwZhjly2kw3EuVHMSHMnqyfHy2YVr4VOCxkwAgsiTeCXh-5HiwwwORdLiQuc-YRLBZAXpo8d7DSBJCS4FQyn7Kusc_9Q=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: 7a2dd2807e74eaa06137e7c306b1ba92cd93bafb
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
Content-Transfer-Encoding: quoted-printable

The child selected by for_each_child_of_node() retains the iterator's
reference when the loop breaks. platform_device_set_of_node() takes its
own reference, and platform_device_put() or unregister() releases only
that device-owned reference. Each matched BAR therefore leaks one child
node reference on both success and later failure paths.

Drop the iterator reference immediately after assigning the node to the
platform device. A KUnit reproducer using the OF test tree on QEMU i386
measured the child reference count rising from 3 to 4 after unregister
before this change; with the fix it remains at 3.

AI-assisted analysis identified the candidate. OpenAI Codex assisted with
source analysis, code and commit-message drafting, and KUnit test
preparation. KUnit was run in QEMU.

Fixes: 34934e7cd1be ("i2c: pxa-pci: use platform_device_set_of_node()")

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 drivers/i2c/busses/i2c-pxa-pci.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/i2c/busses/i2c-pxa-pci.c b/drivers/i2c/busses/i2c-pxa-=
pci.c
index 92a0647f08c69f841ca99caca757c1728b3f6fce..63e8b7c045d796b10c25275440f=
e279b5e12c7c9 100644
--- a/drivers/i2c/busses/i2c-pxa-pci.c
+++ b/drivers/i2c/busses/i2c-pxa-pci.c
@@ -78,6 +78,7 @@ static struct platform_device *add_i2c_device(struct pci_=
dev *dev, int bar)
 =09pdev->dev.parent =3D &dev->dev;
=20
 =09platform_device_set_of_node(pdev, child);
+=09of_node_put(child);
=20
 =09ret =3D platform_device_add_resources(pdev, res, ARRAY_SIZE(res));
 =09if (ret)

base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
--=20
2.54.0 (Apple Git-157)


