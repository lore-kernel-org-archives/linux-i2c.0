Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.180.104.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812818;
	b=vkSPNtXL0bD2YR/j6hG5b0GOoaXPDR3Qs+QwVKrGwpFdIn0BzLLN9LdcB9vAy/WaBwye
	 3feZeIo1lKBTcEifxCxnG8B7O7qsimA2MLsx19gWPAA/3Ce8+iKdP9xrYV6ylfvs2YUNv
	 7YNag7qU7+GdGBlVxtRPNjuHXzsMZnAOtTwrgKg0IWK9LvlH+0Lzb8dMPwg7C7brIDFnd
	 kkE0hXSo73okvhvL3S53tKySolJE/axY15JnuvKZwVJlvg7GbV6pDawJ8Wu01dalP1RBX
	 MGJK43MLLkscdRhXJSMAL6+q6PK0tle6SpX8FEX2KZ1HHvY8hQvVefOc/rCcrjaAjCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812818;
	h=DMARC-Filter:Received:From:Subject:To:Cc:Organization:Message-ID:
	 Date:User-Agent:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Authenticated-Id;
	bh=HsdRtoz/MsRJiYjLIXCaXSIdZ8Hxaltt/mClXGfdqTg=;
	b=D0Psxxvg0OYGzYOecyn9StXBA+naeBJyam1nSXAycbEaz0WAoUqmG2QQawvoN52vKoia
	 zBWmOl09RBw5keH8TcmdGcqbKwmmtk82wKmq7R5gyeIjE+yLA/c/WOqw5uRCmL3l20WXZ
	 0QyXbEHROWp3Ilwkl5buvh/7FKpSNjkUVXqEq7+C2KfD778uhpbBO2Vf5E5FrQViQjvxI
	 b2Fatj9R3WqFZ/+6CBrNOLKJkpXIl0h34uX8vrDOWJJ7SSNttjhSvQfDU6WEaLWwwriaD
	 7Qcdir5lAP1rcIu/WxYEkOzXpWCkWi02VnuAWEoIHNyk14uLrwJh4fAk17za7YZ0BUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sensorsoft.com;
	spf=pass smtp.mailfrom=sensorsoft.com;
	arc=none smtp.remote-ip=23.180.104.115
Received: from sensorsoft.stormweb.cloud (sensorsoft.stormweb.cloud [23.180.104.115])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8DC2606A339
	for <linux-i2c@vger.kernel.org>; Wed,  9 Dec 2026 10:40:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8DC2606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sensorsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sensorsoft.com
Received: from [45.2.250.69] (helo=[172.16.0.61])
	by sensorsoft.stormweb.cloud with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.100.3)
	(envelope-from <md@sensorsoft.com>)
	id 1xbF5t-00000002CiP-0uRr;
	Wed, 09 Dec 2026 03:40:17 -0700
From: Michael Demerling <md@sensorsoft.com>
Subject: Using i2cset/get tool to read SHT31 in single shot mode
To: linux-i2c@vger.kernel.org
Cc: jdelvare@suse.de
Organization: Sensorsoft Corporation
Message-ID: <6B19300F.80504@sensorsoft.com>
Date: Wed, 9 Dec 2026 05:40:15 -0500
User-Agent: Mozilla/5.0 (Windows NT 5.1; rv:38.0) Gecko/20100101
 Thunderbird/38.5.0
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authenticated-Id: md@sensorsoft.com


Jean,

Thank for creating the i2cset/i2cget tools. I wonder if my question 
might be in uncharted territory (not possible with this tool).

We want to read from a Sensirion SHT31 I2C humidity sensor with your 
tool. It requires a 2 byte command to be sent in write mode and then 
receive 6 bytes immediately after in read mode. The datasheet covers 
this single shot method on pages 9-10.

Could this work?

*i2cset -y 1 0x45 0x2c06 ; i2cget -y 1 0x45 i 6*

Best regards,
SENSORSOFT CORP.

Michael Demerling


