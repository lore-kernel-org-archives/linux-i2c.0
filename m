Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245275;
	b=qZaq16vhtcq6XHG3HXE4ciHj3GX2j0o8noMhjJadeTmNKg6JTPGKjlEocNN6uCAvLBQh
	 vANgK3nG1PBpuiyUc/U+SzCNGqFcLEazCkaV4eiJ9fUe9vU2tLaiMSmmpOuC3q9jZYCDN
	 ZNqVzgeKmz+QdYGOGjmgxI9w6bsxgTo4gvWntj6uJ2QManLu2xKJJ4/uk+08stRGLJSM9
	 faN9eE5CC4USIrRTIHPX2crnMm3o0PeC7Zt8VcyovmFHrdYPrsyZ67no+8v8b3EzwAFOH
	 9Xtsjz4qxVZSBxRsehA95vWuxSlOd0UzhAhkJ6pfzwGHhI+SvtzETWbjKZd52Wjstyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245275;
	h=DMARC-Filter:DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=5jPvRSmnwSRtpPi2qGfqKiYo40ae/JGJoIxSzpEC6a4=;
	b=LkozpoVyu22Xjcf5n2ojW5ulCpDa8hgnGMk1lOW9eEb8TCwOHAdpcLY1ii6c0UcXxq3W
	 hBNEPFN5v1igTrCsDoE/FcCREei5Mh+SbUhXgvfCnR4H/VgxABrucG4p5XHWPyg0z15f1
	 j1OzV6GPjnDsuZL1rPAyv6pVQpmKNPGkvfQY9TWVmVLmWaeOWISEFOjPuI3+s3MNYjdYA
	 mOlu4Di9aM4JTEEC9zLpFatfTV4gmjuIfa/SOBZhy2/OBBaIyy65452L1rhtPIPyasiS3
	 zbuAMUN+eoy0SIdgW27CLVhK20fLlkshzt235TJ8glnIgMe/JNhTfOY+zZ/qkpmJPDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=korsgaard.com;
	spf=pass smtp.mailfrom=korsgaard.com;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=GJfbWbBU;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77A2B606A334
	for <linux-i2c@vger.kernel.org>; Wed,  2 Dec 2026 21:01:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77A2B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=korsgaard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=GJfbWbBU
DKIM-Signature: a=rsa-sha256; b=GJfbWbBUxSm7jfwYJHuZHkR4bOct0G2WD9sXLTzV/2YhXfFRmLVPdokHSmOGCR2ral7GwG00RZ7JhCIEr0f8HLF5gkfxc744m/1+8TUalcnA3Cddf7ldRK0/kjbKMt6inUXzCgK9r6JIiQ1SDSntFXJYpu/DsDPrTHPUVKTi/xKa4p6ZTA+oEUY38hdqW5/tVk7gEC7Cy9p/ekjuA1GAymC3pkKyhQ8shp65EDsa14+bUcowswwEQV6sEsN7NDyFnmhm6vPV44Cyh+ghZjwUKNDgj3wEzkZD4JvucOM954afpr40wRD7RyfYNBpLJ2xS9l0XeBUunwpK+t+DYKIS9w==; s=purelymail3; d=purelymail.com; v=1; bh=k7Z9+HbdA6rft2Nn7WwNxW6Y0VFlJhymDrGCCGj32WY=; h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: linux-i2c@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -678305924;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Wed, 02 Dec 2026 21:00:41 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
	(envelope-from <peter@korsgaard.com>)
	id 1xYrRQ-00000005WJU-0Xs8;
	Wed, 02 Dec 2026 22:00:40 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: "Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>,  Lee
 Jones <lee@kernel.org>,  Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
  Werner Gartner <Werner.Gartner@congatec.com>,  mfd@lists.linux.dev,
  linux-kernel@vger.kernel.org,  linux-i2c@vger.kernel.org
Subject: Re: [PATCH v8 05/11] i2c: cgbc: Use plateform data to get bus ID
 and adapter name
In-Reply-To: <axAkO0pVqJYOlm5x@zenone.zhora.eu> (Andi Shyti's message of "Wed,
	2 Dec 2026 14:59:40 +0100")
References: <20261130-cgbc-i2c-storage-devices-support-v8-0-83734a668a98@bootlin.com>
	<20261130-cgbc-i2c-storage-devices-support-v8-5-83734a668a98@bootlin.com>
	<axAkO0pVqJYOlm5x@zenone.zhora.eu>
Date: Wed, 02 Dec 2026 22:00:40 +0100
Message-ID: <87ld67v1mv.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

>>>>> "Andi" == Andi Shyti <andi.shyti@kernel.org> writes:

 > Hi Thomas,
 > On Mon, Nov 30, 2026 at 03:28:13PM +0100, Thomas Richard (congatec GmbH) wrote:
 >> Obtain the bus ID (from the BC point of view) and adapter name from
 >> platform data. This allows the specific definitions to be removed, leaving
 >> only a generic adapter definition.
 >> 
 >> Signed-off-by: Thomas Richard (congatec GmbH) <thomas.richard@bootlin.com>

NIT: s/plateform/platform/ in the title.

-- 
Bye, Peter Korsgaard
