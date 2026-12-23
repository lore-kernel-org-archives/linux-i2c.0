Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798017032;
	b=qf2tbjAOZMxdMJymY0ryiVavoUjMlf5CnMwZgfJdwGRCQsQaWXmPFWvzbQepvCAIp+xX
	 /ptSeSkdgGkeU5HEDq3xcfLQfti+7o1P767MDWEdrpm64waUPnnZP2ClSb+kMkr7vBGb8
	 aekgVNpcgp3haccJkwzEWCxlw3MEsjvZ1Sja6Hzx73R9FsTFxBkLmbTY1LqWgD/yxcFG6
	 mA8Y/jhQhzp7v+WaMDZ3+I0WBfeUA4Rnb5OL9STQ4CjW9BjumwPHN0ep4H85FtFQYcDGm
	 g1v8aybbxIHFYAQ023z1+SvkwjQGUjMj5ErzWpKLFXHCZpfn7gzY4cB2H7Eh2yBvrVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798017032;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZZFRudlcDrm0l6ZNlZifmIueVpRIJk7b4Ty9xiDEdJg=;
	b=zHh3KL4VFgbPiaOYkroSvRcq2bK2X+PI/hBP5EZDVFgL8jEHIQtcS1IAJCpWYGhRE+vX
	 jHEZMzd0dtcUs4QXcs/A6ffMCWk8YvqIyod+E/Srfnb6zpn2agKjbTL1bM2K8qtJ79tCK
	 hArtCQUz55DM3RgpGmpFSEZ1T6qkhXdgVQVX1yoTwcrO35kbMpT/zEPbJxM8BEQm352YC
	 1JArT+Smzrwweqv0WWBmq1T4IWWma8do+24/7QhEoXe08Oqj6qqnOYDPylZoVOCyunjQe
	 HxHTF53MHReGX6/Eo6e0EZWeFZhz/BxiaKDN5lou39n6TLpevFsXEbM8AFOLiMFgdRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dVAfgHuF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5609F606A334;
	Wed, 23 Dec 2026 09:10:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dVAfgHuF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798017032;
	b=gFh2Y2ql8DhINILzXhq6nrbdUS12wPX6MaW4ifYsNBfDk+xji0sgrQC6z6a52K3XrySK
	 24G2Bkvv9EUyZ2irxs74iYEZ80AiN5qLsAu/Ylq//5LogK0OuCcjy+TZ/CzSil8isFMpr
	 x02FSS66sxI0cxS2wQZcF77UPaWZWY56bTwJUj8+177EOVKCf3kyL9/UpVA/wrPwxQyEb
	 PfHT0VrGhSDrYiC+aEEQROYdFWonsa2XzDsg9GLADZP8F6NvSh24Kq9jxjn/SCO3mZsF5
	 j+rzOc2YdBOGOLE2Qw2jwTMFM0kjR8YXCTAnp6h5h71Q9rMdcVhCnV9mYL9xKY7SeZg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798017032;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZZFRudlcDrm0l6ZNlZifmIueVpRIJk7b4Ty9xiDEdJg=;
	b=Gn9XELynst9GQWcbGxe3sbl5J9E1xMj6+bFSVF5qjpto1I3JP5lThxj74sCc9HfWHgEL
	 mRXXxyoCtFDjiWdHO05hppNAeNzo8cLCSi6PxS9gdBX3iDTgTph7oZOVn8rbwbuwPQ7Qa
	 Fx0mpMq2snY1v0vGHB85xbvgd0vOEGryezIVzp9jYZoz7YuXAGsK4q5XxPMTsd9pB+o5p
	 cS3YU567DDvVR5uylFK5CC9CwGOFhBHo1MlagyVf57BqBcitEQZli7dDooMO++xb2K+sI
	 YzIzLbG8v4xbWWR8jRwS2ZnryGy51qCkseGNjwUPgEwPIXXjiMxbujnEvPG+ymoPXUA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 654A71F000DA;
	Wed, 23 Dec 2026 09:10:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798017032;
	bh=ZZFRudlcDrm0l6ZNlZifmIueVpRIJk7b4Ty9xiDEdJg=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=dVAfgHuF0DgHiSDVO3APk1QX7cS9XENanKCc7TIi9joBR6Zz2G8NsNueeF8+gD1+n
	 Vb1v/AycbzNgsv77ol461NeJDFc99KAsRo5rRHR/CF8psleJIJvsDTPIGgYauJsPOX
	 TQs1SRcDJ3QuIUROIV5uNLW2s75EO/+KQ1Lq8Yw8GDO2sDZfAfVwJxcTJMGpB8EDCH
	 kzxWOajbcbnsf2DQ/OHVI7aZWFsCotj4SQ+7QcDuAZr0vcHN05OjOQR038qmGH8Jaa
	 3DoQ1yFF8LAfWdEuRKfGLwPbd5ShB2mBnO1iyBSCaGtf2Y5kgbnUpI4y5MFbUcTTS2
	 fILN8Bw31OwXQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BBC2A56ECF;
	Wed, 23 Dec 2026 09:10:30 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Wed, 23 Dec 2026 09:10:30 +0000
Subject: [PATCH] nvmem: ee1004: Fail probe when page select is not
 acknowledged
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261223-b4-ee1004-page-select-v1-1-850ca6f35dcd@jamessawyer.co.uk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWM0Q6CMAxFf4X02SZbHTP6K8YHNgrUGCQrGhLCv
 1Pl8eTec1ZQLsIKt2qFwl9ReY8G/lRBHpqxZ5TWGMhR9ERnTAGZvXMBp8ZW5RfnGbvURn+t6ZJ
 jAHOnwp0s/+79cbB+0tOuvxhs2w4UjQmUeQAAAA==
X-Change-ID: 20261223-b4-ee1004-page-select-fbd619527c64
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Jean Delvare <jdelvare@suse.de>, Guenter Roeck <linux@roeck-us.net>, 
 Armin Wolf <W_Armin@gmx.de>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Eddie James <eajames@linux.ibm.com>, linux-i2c@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 1110749@bugs.debian.org, 
 James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798017030; l=4765;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=WOY6FsxIT/VpxJIvdqhC8LFhbGAoqJW6ER5HtNCqcaI=;
 b=Gf1dYZJcldxAp9o6UjDhsQ92YxqR+hrzaP5oi+eXPQvbUrGoyK/Uat0zUJAXC5ShA/PKvz83v
 LUQGrgTD1DlD1W6ZSM/ChjhAee3Bi2dNkqHvPiqXTyJYqhYRICftFSZ
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk
Content-Transfer-Encoding: 7bit

From: James Sawyer <james@jamessawyer.co.uk>

ee1004_get_current_page() reads from the page 0 select address (0x36)
and takes a nack to mean that page 1 is selected. A nack is also what
the driver gets when nothing on the bus answers page select commands at
all, and the driver does not tell the two cases apart.

i2c_register_spd() instantiates ee1004 devices for whatever answers at
0x50-0x57 when DMI reports DDR4 memory. On an HP ProLiant ML350 Gen9
(two-socket Haswell-EP, 12 DDR4 RDIMMs) four devices at 0x50-0x53 on the
i801 SMBus answer a receive byte, so they pass the chip check added by
commit d9406677428e ("eeprom: ee1004: Check chip before probing"), but
the page 0 select address 0x36 acknowledges neither a read nor a write.
The driver concludes that page 1 is selected and registers four 512-byte
EEPROMs. Every page 0 access then fails:

  ee1004 0-0050: Failed to select page 0 (-6)
  ee1004 0-0050: 512 byte EE1004-compliant SPD EEPROM, read-only

The temperature sensor probe hits this at boot, and every later read of
the nvmem file logs the error again and returns -ENXIO.

The same failure has been reported on an ASUS WS C422 PRO/SE, where a
device at 0x56 that is not an SPD EEPROM gets bound and 0x36/0x37 do not
respond, and it was suggested there that ee1004 detection be made more
reliable.

When the first device on a bus finds page 1 selected, select page 0
once, using the existing logic that accepts a select that took effect
without an ack. If that fails, return -ENODEV instead of registering an
EEPROM that cannot be read. On a working EE1004 bus page 0 can always
be selected, so only buses whose page 0 reads already failed are
affected.

Split the page select itself out of ee1004_set_current_page() so the
probe path can use it without logging an error for each address that
is tried.

Tested on the ProLiant: the four dead EEPROMs are no longer registered,
the page select dummies are released, and repeated module reloads leave
nothing behind.

Link: https://bugs.debian.org/1110749
Link: https://lore.kernel.org/all/20260911135604.6c2451e7@endymion/
Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
---
Found on an HP ProLiant ML350 Gen9, where the four dead devices were
registered on every boot. The symptom matches Debian bug #1110749
(ASUS WS C422 PRO/SE, discussed on linux-i2c in August/September);
going by the i2cdetect output in that report this patch should stop the
bogus bind at 0x56 there as well, but I have no such board to test on.
---
 drivers/nvmem/ee1004.c | 36 ++++++++++++++++++++++++++++++------
 1 file changed, 30 insertions(+), 6 deletions(-)

diff --git a/drivers/nvmem/ee1004.c b/drivers/nvmem/ee1004.c
index 923f404a4..fb87d1f0c 100644
--- a/drivers/nvmem/ee1004.c
+++ b/drivers/nvmem/ee1004.c
@@ -96,14 +96,10 @@ static int ee1004_get_current_page(struct ee1004_bus_data *bd)
 	return 0;
 }
 
-static int ee1004_set_current_page(struct i2c_client *client, int page)
+static int ee1004_select_page(struct ee1004_bus_data *bd, int page)
 {
-	struct ee1004_bus_data *bd = i2c_get_clientdata(client);
 	int ret;
 
-	if (page == bd->current_page)
-		return 0;
-
 	/* Data is ignored */
 	ret = i2c_smbus_write_byte(bd->set_page[page], 0x00);
 	/*
@@ -112,13 +108,29 @@ static int ee1004_set_current_page(struct i2c_client *client, int page)
 	 */
 	if (ret == -ENXIO && ee1004_get_current_page(bd) == page)
 		ret = 0;
+	if (ret < 0)
+		return ret;
+
+	bd->current_page = page;
+
+	return 0;
+}
+
+static int ee1004_set_current_page(struct i2c_client *client, int page)
+{
+	struct ee1004_bus_data *bd = i2c_get_clientdata(client);
+	int ret;
+
+	if (page == bd->current_page)
+		return 0;
+
+	ret = ee1004_select_page(bd, page);
 	if (ret < 0) {
 		dev_err(&client->dev, "Failed to select page %d (%d)\n", page, ret);
 		return ret;
 	}
 
 	dev_dbg(&client->dev, "Selected page %d\n", page);
-	bd->current_page = page;
 
 	return 0;
 }
@@ -265,6 +277,18 @@ static int ee1004_init_bus_data(struct i2c_client *client)
 
 		dev_dbg(&client->dev, "Currently selected page: %d\n", err);
 		bd->current_page = err;
+
+		/*
+		 * A nack at the page 0 address is also what we get when nothing
+		 * answers page select commands at all, so make sure page 0 can
+		 * actually be selected. Otherwise we would register EEPROMs which
+		 * fail every read.
+		 */
+		if (bd->current_page && ee1004_select_page(bd, 0) < 0) {
+			dev_dbg(&client->dev, "Page select not acknowledged\n");
+			err = -ENODEV;
+			goto err_out;
+		}
 	}
 
 	return 0;

---
base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
change-id: 20261223-b4-ee1004-page-select-fbd619527c64

Best regards,
--  
James Sawyer <james@jamessawyer.co.uk>


