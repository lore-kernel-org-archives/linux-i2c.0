Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798591794;
	b=lPZl4U8RwqRH9ztGUliGsrqcGkg+Xv6XOph9/ABkUz0Sgjfc36pZa1RNylHm8ge96w+r
	 s6TlJljcnjNTTOPPhcCvNnVuiIM8jLRbnPGUwdGds9thnu4yvMmrL8DnYgcHVjuxhFMNV
	 GyEhElqIEoZtQxiQYUFzmQ8VZDLVKrBV/WTr9Lay1k+PZ6DC4hM9+d43SUD5/Ji3xRpOX
	 MuDm+NLxcHQ9mVyONp6VCjlAwSq/88kunzgCN7uYX0UzCZOU4P49YqoLQDFVLNRvlpTi7
	 aqH8mz+uBQjDvmPuQFYzhvl6IolUGl0uaXeAjnNl/S7dBvhseaSbHtQAufvUDKn6ekw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798591794;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4S/40oxWcJ/+LkpMQ6yz356VsynHFiBFA9uB1GY+wSA=;
	b=wxQZA0ZQhID1Cxbie1gscD2cduAclLIDOH6YFq9fduA0yW88zG/3Qi/lHQfSmLIUeufk
	 l3RYNMxOk9EKH5UjsnHa0btnGhzB2N57eTU4VhA9cDIWiV+hDn8E+FTYgv261zSImHETF
	 fpUdba1FZe3dXCRmqbAVekkWsiD5UOgNNtn9I/nJie1uUCIaMSmQfVZKhFOk5dbeVE9Yt
	 tDln9fdGYvLTQoTY3J7Uu+6ufS3LHk6fHjl8OAFCo41JUM0jA0JQHRuLOfCXky64jleIo
	 sJMMRENw/vrsvDNzhrKZJ3bxx3WBEZe1F3yn26OR4pTTgWqTxeZv9LLm2ktZw/bKJZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lIhiV/gG";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6764F606A31F
	for <linux-i2c@vger.kernel.org>; Wed, 30 Dec 2026 00:49:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lIhiV/gG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798591794;
	b=GMx7Q+VDSCy/S7a8892LQB4AqDaRHSotgQ0V54dYfeSBeL9yKK+7R7BftUEwlAq3Z03s
	 voAUChCe7eJSgWYrnJ6ysuy87FlVI9LeCRG0geCEEtmNHQwXu6l2L/d9Q6UGhCOg0A+MX
	 cd5SOPEtsNYRlScsNV6Z+plD3hetx4vJWhG42cr8YfXQ+Jb4yfFBRSmW3BVHX+g0K+Bqa
	 84R4XkoR8dbg/xHivsW59fKsxO4OBuWn2boOXc7GBd0m+7541pIZ30loPEHh73eVQXqPQ
	 xmrn2cB/jV8himzHnHX01F0+JS+K68vnyjOnaV5Kv/z5ny5V/eS6YAZUx65Eo+RgS6w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798591794;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4S/40oxWcJ/+LkpMQ6yz356VsynHFiBFA9uB1GY+wSA=;
	b=ID2ddUZHm6cgm3MvocZvtQl8kb3vmj+O4l7n5F2XrYdvvPHGXW9f/4B6uLhK7aFSlUrK
	 uXdBw15B5rLXweykPritc1ogTR76GdefCz3ite9llQnEjiemTeWtS/dHRpF++x0LgzCEO
	 NiH5RiPaOEDTyhFVVIp+2AgOTZW9jOkuBBGhYZwztEGezYRwShAxEMiNdbmFkylRe33Qi
	 cMXAB5q4wWnFD1L2s/Gc86pdT8nZBfx2FuYp8z3Cnf/vHTPZ3cqDFZMZN4DALML+gB9Xy
	 EnjCTBQ0C9oYkirDvSxlAV+vBq8vVs8FLVxWxB6w0cAlHdxGJteb/opU9OOmDB5TDTw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B84221F000D9;
	Wed, 30 Dec 2026 00:49:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798591794;
	bh=4S/40oxWcJ/+LkpMQ6yz356VsynHFiBFA9uB1GY+wSA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=lIhiV/gGtzPvdo5YS2Wh7emsvKw+KHTpkPeAhQA/bTCiZke333h6rZgEst5xFJ+kf
	 n+SfzTIKxzmoDLA6SRyoCHG8NORa21Lq8rhZTDklcrTaHLUh6/HCCZbwPnPFDBI04X
	 1LmytiB2juxuWd/CYXS3s8R7IyGqWLg7gNB10G6C+uq1O2qd0Y1R2S6BE0xCMUTkHZ
	 dpkC9q8bHQB92EgPgZHD1dE3q393JUk1x6BAssROKbAgZ+bPLXUWR3GPYKAvzWSHG3
	 C5geo1PRMU3H9TBfxbUzFF2B7IGhtuCke5CyoM8b/Ho2HKfmB/jT9Uh5IkkK3ITzLJ
	 JE9x4bYNT4JIg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3B5A65892E;
	Wed, 30 Dec 2026 00:49:53 +0000 (UTC)
From: Yash Rachamalla via B4 Relay <devnull+rshailu.yash.gmail.com@kernel.org>
Date: Tue, 29 Dec 2026 19:49:52 -0500
Subject: [PATCH] i2c: piix4: Serialize with Gigabyte GSA1 firmware via its
 ACPI mutex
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
Message-Id: <20261229-master-v1-1-8815c7c3e4c6@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyNL3dzE4pLUIt20REOz5FRDC+MkkxQloOKCotS0zAqwQdGxEH5xaVJ
 WanIJSLdSbS0ApAjVPWoAAAA=
X-Change-ID: 20261229-master-fa16ce183b4d
To: Jean Delvare <jdelvare@suse.com>, Andi Shyti <andi.shyti@kernel.org>
Cc: linux-i2c@vger.kernel.org, Yash Rachamalla <rshailu.yash@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4692;
 i=rshailu.yash@gmail.com; h=from:subject:message-id;
 bh=X9/a6XqHRnRtbLA4wz2LBwPH11wcAuwxZ53G5/N6Aps=;
 b=owGbwMvMwCW2rTjtme/7pEzG02pJDNkmoQYG3pfD3hiKTdj7RVZQK+GhwbtyvfC5HU/ZEru/f
 jlnE5jaUcrCIMbFICumyDL7hrqaVF2uad3u1ftg5rAygQxh4OIUgIm8PcvwP/nh+RN7nuy26Jx/
 0yl+tkm91563wRFZTf5FTXcfaaYz3WD4xXxeMN0+5fTmKV4ik92X6D+7ZZ1Zzqtguu+tNufK125
 HuQA=
X-Developer-Key: i=rshailu.yash@gmail.com; a=openpgp;
 fpr=9BD827261A7E6D357EBBABBEB67366E64DEF6269
X-Endpoint-Received: by B4 Relay for rshailu.yash@gmail.com/default with
 auth_id=2049
X-Original-From: Yash Rachamalla <rshailu.yash@gmail.com>
Reply-To: rshailu.yash@gmail.com
Content-Transfer-Encoding: 7bit

From: Yash Rachamalla <rshailu.yash@gmail.com>

Gigabyte's GSWApp SSDT (\GSA1) claims the SB800 SMBus registers, so
the driver does not bind and nothing on the bus is usable

  ACPI Warning: SystemIO range 0x0000000000000B00-0x0000000000000B08 conflicts with OpRegion 0x0000000000000B00-0x0000000000000B0F (\GSA1.SMBI)

The AML writes the main controller only while holding \GSA1.SME0, and
never changes the port select. On listed boards, bind anyway and hold
that mutex around each transfer.

Tested on a B850I AORUS PRO, BIOS FA9, kernel 7.3.11. Written with an
AI assistant (Claude Opus 5.5), reviewed and tested by me.

Signed-off-by: Yash Rachamalla <rshailu.yash@gmail.com>
---
 drivers/i2c/busses/i2c-piix4.c | 87 ++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 84 insertions(+), 3 deletions(-)

diff --git a/drivers/i2c/busses/i2c-piix4.c b/drivers/i2c/busses/i2c-piix4.c
index a21e6d377b..8b3d34d26f 100644
--- a/drivers/i2c/busses/i2c-piix4.c
+++ b/drivers/i2c/busses/i2c-piix4.c
@@ -136,6 +136,59 @@ static const struct dmi_system_id piix4_dmi_ibm[] = {
 	{ }
 };
 
+/*
+ * Some Gigabyte firmware drives the main SB800 SMBus from AML (\GSA1 SSDT)
+ * and so claims its I/O range, guarding every AML transaction with a mutex.
+ * On boards verified to do so, bind anyway and hold that mutex per transfer.
+ */
+#define PIIX4_ACPI_MUTEX_TIMEOUT_MS	1000
+
+static const struct dmi_system_id piix4_dmi_acpi_mutex[] = {
+	{
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR,
+				  "Gigabyte Technology Co., Ltd."),
+			DMI_MATCH(DMI_BOARD_NAME, "B850I AORUS PRO"),
+		},
+		.driver_data = "\\GSA1.SME0",
+	},
+	{ }
+};
+
+static acpi_handle piix4_acpi_mutex;
+
+static int piix4_acpi_mutex_init(struct device *dev, unsigned short smba)
+{
+	const struct dmi_system_id *id;
+	const char *mutex_path;
+	acpi_object_type type;
+	acpi_handle handle;
+	acpi_status status;
+
+	id = dmi_first_match(piix4_dmi_acpi_mutex);
+	if (!id)
+		return -ENODEV;
+	mutex_path = id->driver_data;
+
+	status = acpi_get_handle(NULL, (acpi_string)mutex_path, &handle);
+	if (ACPI_FAILURE(status)) {
+		dev_warn(dev, "Failed to get ACPI mutex %s: %s\n",
+			 mutex_path, acpi_format_exception(status));
+		return -ENODEV;
+	}
+
+	status = acpi_get_type(handle, &type);
+	if (ACPI_FAILURE(status) || type != ACPI_TYPE_MUTEX) {
+		dev_warn(dev, "ACPI object %s is not a mutex\n", mutex_path);
+		return -ENODEV;
+	}
+
+	piix4_acpi_mutex = handle;
+	dev_info(dev, "SMBus 0x%x shared with ACPI, serializing on %s\n",
+		 smba, mutex_path);
+	return 0;
+}
+
 /*
  * SB800 globals
  */
@@ -403,8 +456,14 @@ static int piix4_setup_sb800(struct pci_dev *PIIX4_dev,
 	if (retval)
 		return retval;
 
-	if (acpi_check_region(piix4_smba, SMBIOSIZE, piix4_driver.name))
-		return -ENODEV;
+	if (acpi_check_region(piix4_smba, SMBIOSIZE, piix4_driver.name)) {
+		if (aux)
+			return -ENODEV;
+
+		retval = piix4_acpi_mutex_init(&PIIX4_dev->dev, piix4_smba);
+		if (retval)
+			return retval;
+	}
 
 	if (!request_region(piix4_smba, SMBIOSIZE, piix4_driver.name)) {
 		dev_err(&PIIX4_dev->dev, "SMBus region 0x%x already in use!\n",
@@ -777,7 +836,7 @@ EXPORT_SYMBOL_NS_GPL(piix4_sb800_port_sel, "PIIX4_SMBUS");
  * Note: The selected port must be returned to the initial selection to avoid
  * problems on certain systems.
  */
-static s32 piix4_access_sb800(struct i2c_adapter *adap, u16 addr,
+static s32 __piix4_access_sb800(struct i2c_adapter *adap, u16 addr,
 		 unsigned short flags, char read_write,
 		 u8 command, int size, union i2c_smbus_data *data)
 {
@@ -863,6 +922,28 @@ static s32 piix4_access_sb800(struct i2c_adapter *adap, u16 addr,
 	return retval;
 }
 
+static s32 piix4_access_sb800(struct i2c_adapter *adap, u16 addr,
+			      unsigned short flags, char read_write,
+			      u8 command, int size, union i2c_smbus_data *data)
+{
+	s32 retval;
+
+	if (!piix4_acpi_mutex)
+		return __piix4_access_sb800(adap, addr, flags, read_write,
+					    command, size, data);
+
+	/* Also covers port selection: the AML expects the port it left */
+	if (ACPI_FAILURE(acpi_acquire_mutex(piix4_acpi_mutex, NULL,
+					    PIIX4_ACPI_MUTEX_TIMEOUT_MS)))
+		return -EBUSY;
+
+	retval = __piix4_access_sb800(adap, addr, flags, read_write,
+				      command, size, data);
+
+	acpi_release_mutex(piix4_acpi_mutex, NULL);
+	return retval;
+}
+
 static u32 piix4_func(struct i2c_adapter *adapter)
 {
 	return I2C_FUNC_SMBUS_QUICK | I2C_FUNC_SMBUS_BYTE |

---
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
change-id: 20261229-master-fa16ce183b4d

Best regards,
--  
Yash Rachamalla <rshailu.yash@gmail.com>


