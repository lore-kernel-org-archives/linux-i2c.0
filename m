Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798118486;
	b=YG9rqWzQWxetxus+gcfvjK5n8q2ELiOqkcqM0zkFin+pkQdrhyWZjkSrOZQUlnPXRhL/
	 F7o67vXtvv2Gc/9jqccRnptTVqI8Fa3KxxvoHRd7Vvjp5erc4Y2HnVqHCjM4CPe4hkVOh
	 U4ulCPXrk8wd6B07RcablHyD8vxzaidiFjL6KEww5Z1p8AEVkZrkUuA6OnIOMvXZ77b4e
	 KEU5aJllS5wuHaAP52ChaFUXEsGPyyqVl8ZFFbuafo+Ak16UlvrzDQa+Pk3BvRyB1nxWs
	 9aI3pQpy1Ce+8YTdFsX2QhIxIbLnxuJcbXRyd0o+BEjtQowTknQk2rM8S8sHOHbtzcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798118486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=pBDP85rmSi0+7Q5pRlpLZ5bLMBdrDauZ/hWFhDSdq8s=;
	b=lOh6eohtgLGEvqrV6PlrGctYlwDXbpTh2MZgWUiUA/rz1Pg2DQzq1SdAq3JNVwdZ4Nu7
	 9YzdHeVaKG3rhDccQm/sFDK96YfORFoNkqK1cOYk7uyiokDLVbSaEj5Wx9wE1ljr53jEP
	 Bkv6NBtH3aslrbvSicgIy2+rQW5g6um+/gReJotS4DVZbytZN0msdUzMUIYVFMlcJ+JWT
	 L2qptbqLVY9Vb4caoy4DaEg7WT6LyFDGG396ErmRcmyyhyOu44WgDCR9sv1rTa1TgUsJA
	 E73nv9mbQTyUpvI0DpqmrRR18i9+ycvYIjCEGFpqZYDzi+oG8K786GlrGEmQjFUwkaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fgSJGhOD;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 848B6606A31F
	for <linux-i2c@vger.kernel.org>; Thu, 24 Dec 2026 13:21:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 848B6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fgSJGhOD
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38d01d7e090so2085133eec.1
        for <linux-i2c@vger.kernel.org>; Thu, 24 Dec 2026 05:21:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798118486; x=1798723286; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pBDP85rmSi0+7Q5pRlpLZ5bLMBdrDauZ/hWFhDSdq8s=;
        b=fgSJGhODz+VoUErvetB/c5HMNrEXBCw0HwmNjBx86gnedYmq9wTD5bOF8FbQuAR9k1
         84UpXIVUmAiqp05gWaxc9HrfW14lUih1W4zk26d19p27f0OmhEsIVP7ljcOq42zWQiQ7
         nTawhRN5ncD2FNpMV5brrXTjNNKL02Wvc4d0n8qXkHLd5GM9COyGfu4Ur5LgWLzvTJ2K
         YfgBArdHUdUZc2OowKsKRa5B9eH9X85+GGiqlFwLbKD92Ckiyayzt4I5hLIzQcdGj8fe
         jip40LpOI0L5ZMDQMiVSBN98XwRhprXbdNWwdAS4Di2SccXHPC6lWOqY1cj6f8EeuEAX
         IwYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798118486; x=1798723286;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pBDP85rmSi0+7Q5pRlpLZ5bLMBdrDauZ/hWFhDSdq8s=;
        b=uPQVDZH2Hvv+yqoxozxwI5RsfltW6QNHGGR/DyL6OjMeil5mr0MNQrwP114D+45OgK
         UpOVU+pawAycT+HWjnQBzYQY6xB43O9coaoZ+pXN2miaYh8fWM9sLTWnrl5FmDlRRfcr
         fwcqPhgfTwSo2groap9AYcAXepA8nGb8T150iz2dVv8gAG7j6in4cZsyDpqH11xz4JNo
         4RcFO1kJrfb4ryJCdf2knL04keSYkU920lzzZDvqnFF9OszV5D6Hopn9hLAY2bqx0kj/
         iSpYo1Lb9qnCgSG+y+VM+FCBLvffT8bKK8OysXWnGqb4c1o1zaJ3KoH1pRIuy4ftQLvi
         +9Pg==
X-Forwarded-Encrypted: i=1; AL+hErFdScbjBb57PUB02XjsnHkfkoAgmR6SXOWxcrk6jNUaspNEXCtGlvc9k9vGsjw3Cc+Y3GVnpPdMOPM=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7ZAqEoZQWMDbkqN57RUlPSGLryNH7ELA3YrSKLdgsdqeQYlsd
	477Ae8TWjhed1JBc4j3ywqcMyhXnsv5E9DKOyV8dLvhNIXsOkn9u1fmY
X-Gm-Gg: AZFdTZciXhjgs1ff6SXaoOh3JOnA3VCHBzXbRTYlC910OHf47bcfHtpQDqu3cAs+xen
	dVfl1t1462rlGUo+zWz5ZEf07mBeqjbGOt2RSPoGvaVaoERF/NVNRyFHlPTj2JMo/dM/Jf6+uw5
	WNSo18T1+12V0JgiWSdemj1FIvuA4qa3yb4ns31FkfyQQ4yvTYo3iTwYLZsUt7y75h5TKzx9S5v
	/Cr8rsrPyfK8qdLRLV5seyfK7TKDrUb1658CJodcd9/0hMfoO+JAyY8ESbqtZ0lksCs77g5br7N
	RdlcCRiXmpxYs2+Ck9Nzfx6o93/+ry6PWLd89wofr+XcwWE/GVsa1M/H7LgUcYmULEHLojNMFN0
	VhTnOC3WeqqYzhh+M/swO8o20zTiawTeKLzfoJnVUdaJL/PIkiCBZMMHzd6zkh/vuhgxBfJC5KP
	zPEMqL6xutxIwBP0kY7t8ID5dbeCsVC76y2VF/shEiFl1v1QphbR2KbndNqmZseyb5jacaUkdTe
	Fmwysm9lcNJwU+wIFiZXh0/XO08lZPMKG/hWVPF+aHzruMKthQrB0vyLoiulZuZC5Q8LBlhl1Y0
	U/EMfusb/6BRBEjTcicMTF9tY/6sZumphzOIa3KfhWQofntcg0bNq+qDV7yT
X-Received: by 2002:a05:7300:fd13:b0:38a:b66c:f8ef with SMTP id 5a478bee46e88-38b181e8bbbmr15386582eec.2.1798118485538;
        Thu, 24 Dec 2026 05:21:25 -0800 (PST)
Received: from [192.168.29.85] ([2405:201:a414:19d6:26e4:d370:f06c:7003])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38bfd67a38asm26358266eec.3.2026.12.24.05.21.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:21:25 -0800 (PST)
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] i2c: scmi: fix memory leak on invalid block length
From: mdshahid03@gmail.com
To: mdshahid03@gmail.com
Cc: Andi Shyti <andi.shyti@kernel.org>, linux-i2c@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <179552496489.186639.4680455408849151360.b4-reply@b4>
References: <20261120054138.194076-1-mdshahid03@gmail.com>
 <179552496489.186639.4680455408849151360.b4-reply@b4>
Date: Thu, 24 Dec 2026 18:51:01 +0530
Message-Id: <179811846178.11555.16725935669446147745.b4-reply@b4>
X-Mailer: b4 0.16.0

Hi ,

Could you please review and give your feedback, when time permits.

Thanks
Shahid.

On 2026-11-24 18:26 +0530, mdshahid03@gmail.com wrote:
> Hi,
> 
> could you please review and give your feedback ,when time permits.
> 
> Thanks
> Shahid.
> 
> On 2026-11-20 11:11 +0530, mdshahid03@gmail.com wrote:
> > From: Mohammad Shahid <mdshahid03@gmail.com>
> > 
> > When the returned block length is invalid,the function returns
> > -EPROTO directly without freeing the ACPI response buffer.
> > 
> > Use goto out instead, so the allocated buffer is freed before
> > returning the error.
> > 
> > Signed-off-by: Mohammad Shahid <mdshahid03@gmail.com>
> > ---
> >  drivers/i2c/busses/i2c-scmi.c | 6 ++++--
> >  1 file changed, 4 insertions(+), 2 deletions(-)
> > 
> > diff --git a/drivers/i2c/busses/i2c-scmi.c b/drivers/i2c/busses/i2c-scmi.c
> > index 37442c9ee222..b65771d31a28 100644
> > --- a/drivers/i2c/busses/i2c-scmi.c
> > +++ b/drivers/i2c/busses/i2c-scmi.c
> > @@ -248,8 +248,10 @@ acpi_smbus_cmi_access(struct i2c_adapter *adap, u16 addr, unsigned short flags,
> >  			result = -EIO;
> >  			goto out;
> >  		}
> > -		if (len == 0 || len > I2C_SMBUS_BLOCK_MAX)
> > -			return -EPROTO;
> > +		if (len == 0 || len > I2C_SMBUS_BLOCK_MAX) {
> > +			result = -EPROTO;
> > +			goto out;
> > +		}
> >  		data->block[0] = len;
> >  		memcpy(data->block + 1, obj->buffer.pointer, len);
> >  		break;
> > -- 
> > 2.43.0
> > 
> > 
> > 
> 
> 
> 
> 


