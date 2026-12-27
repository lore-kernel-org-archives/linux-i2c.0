Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798363886;
	b=wRovgJg6F/yRVlx72c5wlFdpdnJ5suwzERy1y6Opcjw6nVpVtDPAc2xu8IGPPFC05F/d
	 yKteB0rPYxrhZ5pRW6BDwM9Y0sjsZTQmxI8jrKC1gjfyS+ROYWg4hk/TUKwtI14RkpX9S
	 WslQNDu3Ax8gE0ZjNkb2dszaroE3eRdvXHGjmW+E9H7dIRY3+OqfwdV/Rv7j67gr7HLBU
	 22C+0sDO6F1uWne8BnDJtzW4vpx+yoQlbvzpHEKzt8XnIvsBpywEvOefBqb8pndCvBoIp
	 ET+IOOdSYpa139k9kJtIrjbLE9wuJipZlajbmzmkvO5rdRAWJZdFv/bmBbylx7dSDRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798363886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=I0Ob81HIZAd5wtklpN5OCEDVbPyThQ+ZVRmdHw99YuA=;
	b=gwICGhqqEUsbqR+jSP9LtYgO8nC2y52VrMw1IwAE+rSILpUugTjiVe14PZVhXBF6QbLz
	 KBzQumoYTjvMPyW2lPP+i+hbSG6eBR+tMdKugC2RohPZLb6arzYjQbw+EvA/GSmuWjICS
	 EYdrHwH4riYhjghnjixoKIzDt1KwImmJkXtIvElMBiRuW6xA3TzF8JooFaL9OHZ0bTFbv
	 aSG2taOvhFRqgrnOplvYrGcUcUInzLyQnQ6F6BZF4HrCONcKKwXCLnfuXmOGx7PgC8DYh
	 IYZOgyWLhWn4ayd7nQi4UXsBZz6sL3dA/3NVOh2elHvUSUm/3DNzIQmdrCPuCdWINDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NwsPVrKs;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7B6D606A31F
	for <linux-i2c@vger.kernel.org>; Sun, 27 Dec 2026 09:31:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7B6D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NwsPVrKs
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f738ca2c22so27441105ad.2
        for <linux-i2c@vger.kernel.org>; Sun, 27 Dec 2026 01:31:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798363885; x=1798968685; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I0Ob81HIZAd5wtklpN5OCEDVbPyThQ+ZVRmdHw99YuA=;
        b=NwsPVrKsGVg7+TxgXGpFIlT6HRB7yhoYMDD5IHQHQrtmEZ3KMtqqk/yW7iTSzTe+IV
         yJzkMqhWcYOZIOf0Y14hqtoxawFHi3Nlr19G8D1YeRF1bmtqgHRXnPHLW6sdgMQjPI3z
         lZ9AkcirolOJWg5phKXXt2OwhpVsNkU1sL4pjV6lIeJLZFnA1uxG7vNo7X7AIVtZLfAk
         gsRC6QArkL6ADxgrWcRJxIQiU4jrn/lEHUBA64pirFUZMBVPYcEs0f9Sb2rs4Z6XtbKV
         LRJUL/r4uBcP7aJLuredr7k7S2g4KSw3UumUxQzoNW/wKDfzd5esX5azhA9+nBrjF98y
         0Gbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798363885; x=1798968685;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I0Ob81HIZAd5wtklpN5OCEDVbPyThQ+ZVRmdHw99YuA=;
        b=smXBLW0SqMycWUUvS1M7LCYE8nwkqH4go6uVyCVF1R/I6pJxIN+D3sH0RQyLk3WR08
         Pile1hEjsY3dOsvv4CXf4OpqNA7TOAMaGvauYYFb5vpwVVT0OuSDplPdeEvGWpw62CTA
         o1zNkrYdc/BLHMQ1E5ym6zj+Mhc1j+xqw3RReM+DYEwAZUUbb6hEDzrV9FGHEYurDUHe
         Zs9o+Tb9riFyZmCqxQc4V2QhNsDrCHeIozGJfksStet141iM2vDJrmNfgBD8hmjfldDJ
         LzpH6nAnkLsq6NZEba5NZABA436RH2IV6RqDvk6FcvK39T0xosAsd4l5eAfZqlHrQBBH
         Z2bw==
X-Gm-Message-State: AB4q+uHlLnCwCaB5BdCYtIYufIkEuscbQ4RRvb3ths2XUmR7JNufzCKk
	siHAhJxVCfBMLaIN23qtuaBSO8CT21vWmApPsAHCt17+zyeFsOSoyM2O
X-Gm-Gg: AZFdTZcYQyFUYLE3KKyJwJiGn/v0uW902E7NweZz8AFAhtyLcPIfzREMO8hvAya3JXx
	g9LKaDlMmLhXqm2bUiGdvcpEdJlf4DJp9DHr+4p/BcvEWc2rrNoQio6vnIK+jeH5o7+MRky7NBg
	1n2nvopCmjkI/WP4jcHzI5hvG277yHgCnuVUijUknBF3/HZgIGfoO1lmsGnUpehIarhUqKTrMHz
	RdxGdTfmxNz+aaYPhkvyNthd3LaZ1KOqt7Htx+/85BzECOet60PPL936QO/vzEbvR5QEG//b30a
	T/S5Ntr3SWIE+xhw8YEoG42fV06a1dMP4UF45wR9x1rIG2q6DF2FbFZKafjXbcetKVaOuUyfaAr
	fwB/gOWD3cvU+WaV1fmDcykh6o1SUyEYz77UoG44CY1bHg2V9KddhYbMOwCPopDFucyvHXahvHm
	AnjEnBwg6bNTyaS73Zva3Kr+7wX4KVxZF3i74qYyev0Sek5710cETeWEyiFCy5Q9t/pO9k+cWre
	IGhIvfdMbvFz8hG80AFtupyf7da15gxpe2lUievDGBzadF/sLfBYur26wVYGEX8aur9G6R//g2P
	v9srtFBufQbavDtzDPx7YNvCPUmhn7gvkdtsuSgveLRnJrnR2mieX4zUTA==
X-Received: by 2002:a17:90b:54cb:b0:3bc:5add:4db4 with SMTP id 98e67ed59e1d1-3bc5add5698mr2844045a91.29.1798363884824;
        Sun, 27 Dec 2026 01:31:24 -0800 (PST)
Received: from [192.168.1.199] ([129.225.209.75])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc08e62bd5sm17232621a91.9.2026.12.27.01.31.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 01:31:24 -0800 (PST)
From: Taiqi Ding <yinshibai114@gmail.com>
To: =?UTF-8?Q?Bence_Cs=C3=B3k=C3=A1s?= <bence98@sch.bme.hu>, Andi Shyti <andi.shyti@kernel.org>
Cc: linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org, syzbot+d64bae125494a928c0d3@syzkaller.appspotmail.com
Subject: [PATCH] i2c: cp2615: validate IOP response length in
 cp2615_i2c_recv()
Date: Sun, 27 Dec 2026 17:31:10 +0800
Message-ID: <179836387029.23876.919982508418025366@gmail.com>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cp2615_i2c_recv() passes NULL for actual_length to usb_bulk_msg() and
unconditionally copies i2c_r->read_len bytes from i2c_r->data into the
caller's buffer without validating either the received USB packet length
or the reported read length against the expected transfer size.

A short response leaves trailing bytes of the caller's read buffer
uninitialized, triggering a KMSAN kernel-infoleak in
i2cdev_ioctl_smbus(). A truncated response shorter than the IOP and I2C
result headers causes msg->msg, i2c_r->tag, and i2c_r->status to be read
from zero-filled padding instead of device data, and an oversized
i2c_r->read_len overflows both i2c_r->data and the caller's buffer.

Pass actual_len to usb_bulk_msg(), verify actual_len covers the IOP and
I2C transfer result headers before inspecting the message fields, and
on success require i2c_r->read_len to match the requested read_len with
actual_len covering the payload before copying read_len bytes (guarded
by read_len > 0).

Fixes: 4a7695429ead ("i2c: cp2615: add i2c driver for Silicon Labs' CP2615 Digital Audio Bridge")
Reported-by: syzbot+d64bae125494a928c0d3@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/6b2ce0bd.a70a0220.23e4d7.001e.GAE@google.com/
Signed-off-by: Taiqi Ding <yinshibai114@gmail.com>
---
AI assistance: Antigravity/Gemini assisted with root-cause analysis,
reproducing the short-read and oversized-read bugs in QEMU x86_64 with
usb_raw_gadget and dummy_hcd, writing the fix and changelog, and
verifying the patch before and after the change.

 drivers/i2c/busses/i2c-cp2615.c | 26 +++++++++++++++++++++-----
 1 file changed, 21 insertions(+), 5 deletions(-)

diff --git a/drivers/i2c/busses/i2c-cp2615.c b/drivers/i2c/busses/i2c-cp2615.c
index 5032198ae..a5a5a62aa 100644
--- a/drivers/i2c/busses/i2c-cp2615.c
+++ b/drivers/i2c/busses/i2c-cp2615.c
@@ -136,11 +136,15 @@ cp2615_i2c_send(struct usb_interface *usbif, struct cp2615_i2c_transfer *i2c_w)
 }
 
 static int
-cp2615_i2c_recv(struct usb_interface *usbif, unsigned char tag, void *buf)
+cp2615_i2c_recv(struct usb_interface *usbif, unsigned char tag, void *buf,
+		u8 read_len)
 {
 	struct usb_device *usbdev = interface_to_usbdev(usbif);
 	struct cp2615_iop_msg *msg;
 	struct cp2615_i2c_transfer_result *i2c_r;
+	const int header_len = offsetof(struct cp2615_iop_msg, data) +
+			       offsetof(struct cp2615_i2c_transfer_result, data);
+	int actual_len;
 	int res;
 
 	msg = kzalloc_obj(*msg);
@@ -148,12 +152,17 @@ cp2615_i2c_recv(struct usb_interface *usbif, unsigned char tag, void *buf)
 		return -ENOMEM;
 
 	res = usb_bulk_msg(usbdev, usb_rcvbulkpipe(usbdev, IOP_EP_IN), msg,
-			   sizeof(struct cp2615_iop_msg), NULL, 0);
+			   sizeof(struct cp2615_iop_msg), &actual_len, 0);
 	if (res < 0) {
 		kfree(msg);
 		return res;
 	}
 
+	if (actual_len < header_len) {
+		kfree(msg);
+		return -EIO;
+	}
+
 	i2c_r = (struct cp2615_i2c_transfer_result *)&msg->data;
 	if (msg->msg != htons(iop_I2cTransferResult) || i2c_r->tag != tag) {
 		kfree(msg);
@@ -161,8 +170,15 @@ cp2615_i2c_recv(struct usb_interface *usbif, unsigned char tag, void *buf)
 	}
 
 	res = cp2615_check_status(i2c_r->status);
-	if (!res)
-		memcpy(buf, &i2c_r->data, i2c_r->read_len);
+	if (!res) {
+		if (i2c_r->read_len != read_len ||
+		    actual_len < header_len + read_len) {
+			kfree(msg);
+			return -EIO;
+		}
+		if (read_len)
+			memcpy(buf, &i2c_r->data, read_len);
+	}
 
 	kfree(msg);
 	return res;
@@ -236,7 +252,7 @@ cp2615_i2c_xfer(struct i2c_adapter *adap, struct i2c_msg *msgs, int num)
 		ret = cp2615_i2c_send(usbif, &i2c_w);
 		if (ret)
 			break;
-		ret = cp2615_i2c_recv(usbif, i2c_w.tag, msg->buf);
+		ret = cp2615_i2c_recv(usbif, i2c_w.tag, msg->buf, i2c_w.read_len);
 	}
 	if (ret < 0)
 		return ret;

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.47.3

