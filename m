Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221793;
	b=BX+vPArxZKnRx5ShuTJdaZ+cAKje2uykxhNkVgJrNv6YjAF8O4ork3+vt8YF+igGwStz
	 wcQibYLqWDxbp1FoP7dMKOXfBvxNJNWqj/1L3wzcK6cT/io1acS5lb+4y0WzuKkbZRkMI
	 zFvY+csajBPys8BPbAtL92e9Ml4flnz/4TmhR1+0E6EDDzYxAIT5ef1TMf2My+Acf4yiw
	 fUVZuQYDU/YV0cc7FVB+wp9GDhTIJTdLwzYhSeZa5TBJhln1EMPrJp7d/0m4ry2tMNhf9
	 LibL1/Q64OnrcZ9QtYd/jZG+R+cwoSRG/0ITinsWf9zyv/7l/ifXC+13Y0aqnuSgedw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221793;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=sNQO1+slvCFse9yzNLOtYIUweMKSecPnw0eQwWeddvo=;
	b=xs3cREZV38paZhAKflQAes9JR9M4NaCXiybmk5KLJ9CelJHIU31FLfXvbaqzNxqzjc8a
	 veb8gecnJF43Mf5v+DNY7FfjWkVBiHjHXhb3J3rOVGVFCinOtt5BlL3ysbTerRk+XloPL
	 AD/TWuVgXZPQrnSMBX3LgcrmxTAkCwXzuLI1gxY2pcOuovW5Z+tni32tCczCpLe2xMqSl
	 HmAP8zOg+EzqIGkd2fUYtytHk06IrRXcpSaCcI1jZQlJV8hbbd0jiiI9UuyfRYkozBCfw
	 7GWbEBrbHLhPKUsWwH94AkG+AFWDm3kkpryCezoLb2LE8PJ8StNOg0dzeIXrnDAxaRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OpdrsVDT;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A93F606A32A;
	Wed,  2 Dec 2026 14:29:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A93F606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OpdrsVDT
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 95C9BC01332;
	Wed,  2 Dec 2026 14:30:00 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 972226075F;
	Wed,  2 Dec 2026 14:29:49 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8E53811EA1B6B;
	Wed, 02 Dec 2026 15:29:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796221784; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=sNQO1+slvCFse9yzNLOtYIUweMKSecPnw0eQwWeddvo=;
	b=OpdrsVDT38imABFyQ3aPpFsNhpo0C9MHuc+iduseeoSQMQ8cutjU9fUQhDSvYsewOpjFIc
	U7HSRszCzELurbpX4+0iuCjXgy1GUUnZyrrq0Cqs2JjYtuECxLBMBVbQO1GD6NZcU8vzmd
	fhEL2mIiYOeC4HCLgnBMzrPEyJu6CKU3RnIwneoSpfJnpE/yCtji9zemHx4kDIeYJcUgQa
	pMDx60k/W9IK+4cmmHbv4Bv8ymF+QQxKQ7L69g+XUYGBxmNg19H3prNQQn1ZEotxCDzoKB
	4p22m4+c475xIMfLDuJUK2AnQjaDNgzGXLrnimdbCfOmR6JFWXbL4Bret35BHw==
Message-ID: <a153e246-df84-43bf-b079-b9b28df77636@bootlin.com>
Date: Wed, 2 Dec 2026 15:29:42 +0100
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 00/11] Congatec Board Controller: Add storage devices
 support
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Lee Jones <lee@kernel.org>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Werner Gartner <Werner.Gartner@congatec.com>, mfd@lists.linux.dev,
 linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org,
 stable@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>,
 Markus Haberlander <markus.haberlander@rosenberger.com>
References: <20261130-cgbc-i2c-storage-devices-support-v8-0-83734a668a98@bootlin.com>
 <axApzd_cVguO1VWn@zenone.zhora.eu>
Content-Language: en-US
From: Thomas Richard <thomas.richard@bootlin.com>
In-Reply-To: <axApzd_cVguO1VWn@zenone.zhora.eu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

On 12/2/26 3:25 PM, Andi Shyti wrote:
> Hi Thomas,
> 
>> Lee Jones (1):
>>       i2c: cgbc: Propagate hardware errors when polling read status
>>
>> Markus Haberlander (1):
>>       i2c: cgbc: Fetch the status of a write transfer
>>
>> Thomas Richard (congatec GmbH) (9):
>>       mfd: cgbc: Fix use of negative error code as valid session handle
>>       i2c: cgbc: Use real I2C bus names
>>       mfd: cgbc: Add I2C platform data
>>       i2c: cgbc: Use plateform data to get bus ID and adapter name
>>       mfd: cgbc: Use PLATFORM_DEVID_AUTO for child device registration
>>       i2c: cgbc: Add support for fixed frequency buses
>>       mfd: cgbc: Add virtual I2C bus support
>>       mfd: cgbc: Add virtual storage devices on the virtual I2C bus
>>       i2c: cgbc: Register known I2C devices on the bus
> 
> How are we going to merge this series?
> 
> While we agree, can I take patch 2 and 11 through fixes? They
> look to me independent from the rest.
11 is independent. But patch 5 depends on 2.
The read_poll_timeout which is modified in patch 2 is also modified in
patch 5.

Best Regards,
Thomas
