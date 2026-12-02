Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219983;
	b=CIq1Jn7Er10u7DQ3klA40MG4d3SzmJZnUQDO3Q4bsKvcf1ymNXIeXNb8gWvWGOMz5X7V
	 2D8JW0ysfXhpGbF0saBheCnbP5InSLZXLlF41fz7XeTaUZgVOC13b+WOGPI3xHslvYgvd
	 zGFNzOIGpa5Y7PUOwfUXRZq/BLLM+Vlu7ojTvZwKoMqphkdopL90OlSqU6FQH+XxbCoSl
	 CMXLmyD7EPpvndx6HvQwlUxxEp+a4XUQVZjRW3LAvBR4O4iSHjyWoe/GlzMU0agO3X7gk
	 xjr3c1oln9hqaoRxZvddZijo3tnzbtEU0MFKiZKSnoO1WJMtKbeAz4CX/Bz3Qbv3WsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219983;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zCSeo/GrKb7wA+2GypzpAw+73pA6yEqkGYrwVJIZvXs=;
	b=IKGmZPuh/APz+UU927TFxC2gvfgEc0vLoQraIk5TB9a8n/Xni14bz0sViWRz7IfdS4ZX
	 7/YaDMd2fW/5dssubX62LkzF3k0kxd5HTYyJ7uE/H84OJfPywoDoRc6vdZXOUWwpmXA7m
	 tvTt9gsB1pXRZsZsI4rTn9ux2BUQPsLD8L2dOuZ/ivsSNhr3yzFfqfqgLIxOnUaXClHYZ
	 zs5Y63nUQqglbCHcAMPHLEJ6b9wysE1KqwSr3Opj7BxjPuKEE6SJhkDiGlhldxqSJ0/8B
	 JVD0IaaWLGTSTLejidXkZzdQ+3/irzG164C3NuThErqmg6mIvLySXClb/0R4N3ygfvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gYZHEAoC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6AF0606A322;
	Wed,  2 Dec 2026 13:59:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gYZHEAoC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C11771F000C1;
	Wed,  2 Dec 2026 13:59:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219983;
	bh=zCSeo/GrKb7wA+2GypzpAw+73pA6yEqkGYrwVJIZvXs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gYZHEAoCJPz9LrhvbXhab951IhE6Pwj2RQH4S1qoQrYFTdcgtU6RBorostnlQEW/G
	 SIqDkM6mUHhAtefL2JmuSZIOdoITRDPyaNlsqAeIcv3FSezwbOiSRsmEm8YluMsGeI
	 ksjnE5boGXAxQ/NDCNQ+BNfJsf19JkDC6sH5xwBB/BSo1x/4yYxGeVfl6vjF3ucjgB
	 O1cJIgDlyoDwCGjJxw2bL37W1C0H8mpApa3GAJ79/xyhxCt/KHkZ+PtBlNINRbjeVf
	 q89qBsPgNla5WWzUhbCDfaT0ITH+VbelYhvEZAMdJ5FrSOu+RgfRXhzpjFfuxwOQv3
	 4OLtEDtuBKzHQ==
Date: Wed, 2 Dec 2026 14:59:40 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: "Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>
Cc: Lee Jones <lee@kernel.org>, 
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>, Werner Gartner <Werner.Gartner@congatec.com>, 
	mfd@lists.linux.dev, linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org
Subject: Re: [PATCH v8 05/11] i2c: cgbc: Use plateform data to get bus ID and
 adapter name
Message-ID: <axAkO0pVqJYOlm5x@zenone.zhora.eu>
References: <20261130-cgbc-i2c-storage-devices-support-v8-0-83734a668a98@bootlin.com>
 <20261130-cgbc-i2c-storage-devices-support-v8-5-83734a668a98@bootlin.com>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130-cgbc-i2c-storage-devices-support-v8-5-83734a668a98@bootlin.com>

Hi Thomas,

On Mon, Nov 30, 2026 at 03:28:13PM +0100, Thomas Richard (congatec GmbH) wrote:
> Obtain the bus ID (from the BC point of view) and adapter name from
> platform data. This allows the specific definitions to be removed, leaving
> only a generic adapter definition.
> 
> Signed-off-by: Thomas Richard (congatec GmbH) <thomas.richard@bootlin.com>

Reviewed-by: Andi Shyti <andi.shyti@kernel.org>

Thanks,
Andi
